local lib = lib
local Utils = require("modules.utils.client")
local Target = require("modules.target.client")

local builderConfig = lib.load("config.builder")

PourConcreteClient = {}

local state = {
    stepBlips = {},
    zoneThread = false,
    isWorking = false,
    needsUpdateForProcessedZones = false,
    concreteObjects = {},
    markers = {},
    activeParticles = {}
}

local function __init_state__()
    state.stepBlips = {}
    state.zoneThread = false
    state.isWorking = false
    state.needsUpdateForProcessedZones = false
    state.concreteObjects = {}
    state.markers = {}
    state.activeParticles = {}
end

local function spawnConcreteObjectImmediate(zoneIndex, zone)
    if not zone then return end
    if not zoneIndex then return end

    local asphalt = Utils.createObject({
        model = zone.model,
        coords = zone.coords,
        isNetwork = true,
        doorFlag = false,
        freeze = true,
        rotation = zone.rotation or zone.coords.w or 0.0,
    })

    if asphalt then
        state.concreteObjects[zoneIndex] = {}

        local asphaltObjectNetId = Utils.waitFor(function()
            if not NetworkGetEntityIsNetworked(asphalt) then
                NetworkRegisterEntityAsNetworked(asphalt)
            else
                local netId = ObjToNet(asphalt)
                if NetworkDoesNetworkIdExist(netId) then
                    return netId
                end
            end
        end, 3000)

        if asphaltObjectNetId then
            lib.callback.await(_e("server:builder:pour_concrete:registerAsphaltObject"), false, {
                lobbyId = client.lobby.id,
                asphaltObjectNetId = asphaltObjectNetId
            })
        else
            state.concreteObjects[zoneIndex].entity = asphalt
        end
    end

    lib.callback.await(_e("server:builder:pour_concrete:pourConcrete"), false, {
        lobbyId = client.lobby.id,
        zoneIndex = zoneIndex,
    })

    state.isWorking = false
end

local function updateProcessedZones()
    local currentTask = client.currentTask
    if not currentTask then return {} end
    local activeStep = currentTask.scenario.steps[currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "pour_concrete" then return {} end

    local zones = activeStep.zones or {}
    local processedZones = {}

    for zoneIndex, zone in pairs(zones) do
        if not zone.done then
            processedZones[zoneIndex] = zone
        end
    end

    return processedZones
end

local function createConcreteMarkers(zone, zoneIndex)
    local markers = {}

    local centerCoords = zone.coords
    if not centerCoords then return markers end

    local centerX, centerY, centerZ = centerCoords.x, centerCoords.y, centerCoords.z

    local gap = 1.5 -- Marker'lar arası mesafe

    -- 3x2 grid
    local gridPositions = {
        -- Ön sıra (front) - 3 nokta
        { x = -gap, y = -gap, z = 0.5 }, -- Sol ön
        { x = 0,    y = -gap, z = 0.5 }, -- Orta ön
        { x = gap,  y = -gap, z = 0.5 }, -- Sağ ön

        -- Arka sıra (back) - 3 nokta
        { x = -gap, y = gap,  z = 0.5 }, -- Sol arka
        { x = 0,    y = gap,  z = 0.5 }, -- Orta arka
        { x = gap,  y = gap,  z = 0.5 }, -- Sağ arka
    }

    -- Zone'un rotasyonunu al
    local zoneRotation = zone.rotation and zone.rotation.z or centerCoords.w or 0.0
    local radians = math.rad(zoneRotation)
    local cosR = math.cos(radians)
    local sinR = math.sin(radians)

    for i, gridPos in ipairs(gridPositions) do
        -- Grid pozisyonunu zone rotasyonuna göre döndür
        local rotatedX = (gridPos.x * cosR) - (gridPos.y * sinR)
        local rotatedY = (gridPos.x * sinR) + (gridPos.y * cosR)

        local markerCoords = vector3(
            centerX + rotatedX,
            centerY + rotatedY,
            centerZ + gridPos.z
        )

        local marker = {
            coords = markerCoords,
            filled = false,
            zoneIndex = zoneIndex,
        }

        table.insert(markers, marker)
    end

    return markers
end

-- Renk geçişi (kırmızı -> sarı -> yeşil
local function calculateMarkerColor(fillPercentage)
    if fillPercentage <= 0.5 then
        -- Kırmızı -> Sarı (0-50%)
        local t = fillPercentage * 2
        return {
            math.floor(255),
            math.floor(255 * t),
            0
        }
    else
        -- Sarı -> Yeşil (50-100%)
        local t = (fillPercentage - 0.5) * 2
        return {
            math.floor(255 * (1 - t)),
            255,
            0
        }
    end
end

-- Marker'ın scoop rotasyonuna göre hedeflenmesini kontrol et
local function isMarkerTargeted(marker, scoopRotationZ, scoopBoneCoords, vehicle)
    local markerCoords = marker.coords
    local distance = #(vector2(markerCoords.x, markerCoords.y) - vector2(scoopBoneCoords.x, scoopBoneCoords.y))

    if distance > 8.0 then
        return false
    end

    local markerDirection = vector2(markerCoords.x - scoopBoneCoords.x, markerCoords.y - scoopBoneCoords.y)
    local markerAngleFromScoop = math.deg(math.atan2(markerDirection.y, markerDirection.x))

    if markerAngleFromScoop < 0 then
        markerAngleFromScoop = markerAngleFromScoop + 360
    end

    local vehicleHeading = GetEntityHeading(vehicle)

    local scoopLookingAngle = scoopRotationZ - 120.0

    if scoopLookingAngle < 0 then
        scoopLookingAngle = scoopLookingAngle + 360
    elseif scoopLookingAngle >= 360 then
        scoopLookingAngle = scoopLookingAngle - 360
    end
    local angleDifference = math.abs(markerAngleFromScoop - scoopLookingAngle)

    if angleDifference > 180 then
        angleDifference = 360 - angleDifference
    end

    local tolerance = 30.0
    local isTargeted = angleDifference <= tolerance

    return isTargeted
end

local function startPouringEffects(playerVehicle, isPouring, nearestZoneIndex)
    -- marker filling
    Citizen.CreateThread(function()
        local scoopBoneIndex = GetEntityBoneIndexByName(playerVehicle, "scoop")

        if scoopBoneIndex == -1 then
            return
        end

        while isPouring[1] do
            local boneRotation = GetEntityBoneRotation(playerVehicle, scoopBoneIndex)
            local scoopRotationZ = boneRotation.z

            local scoopBoneCoords = GetWorldPositionOfEntityBone(playerVehicle, scoopBoneIndex)
            if state.markers[nearestZoneIndex] then
                for _, marker in pairs(state.markers[nearestZoneIndex]) do
                    if not marker.filled and isMarkerTargeted(marker, scoopRotationZ, scoopBoneCoords, playerVehicle) then
                        marker.fillProgress = (marker.fillProgress or 0) + 0.004

                        if marker.fillProgress >= 1.0 then
                            marker.filled = true
                            marker.fillProgress = 1.0
                        end
                    end
                end
            end

            Citizen.Wait(10)
        end
    end)

    -- Araçtan çıkmayı engelle
    Citizen.CreateThread(function()
        while isPouring[1] do
            if cache.vehicle then
                DisableControlAction(0, 75, true) -- F tuşu (Exit Vehicle)
                DisableControlAction(0, 23, true) -- Enter tuşu (Exit Vehicle)
            end
            Citizen.Wait(0)
        end
    end)

    -- Araç tavanı kontrolü
    Citizen.CreateThread(function()
        while isPouring[1] do
            local roofState = GetConvertibleRoofState(playerVehicle)

            if roofState == 0 then -- RAISED
                LowerConvertibleRoof(playerVehicle, false)
                while isPouring[1] do
                    roofState = GetConvertibleRoofState(playerVehicle)
                    if roofState == 2 then break end -- LOWERED
                    Citizen.Wait(100)
                end
            elseif roofState == 2 then -- LOWERED
                RaiseConvertibleRoof(playerVehicle, false)
                while isPouring[1] do
                    roofState = GetConvertibleRoofState(playerVehicle)
                    if roofState == 0 then break end -- RAISED
                    Citizen.Wait(100)
                end
            end

            Citizen.Wait(100)
        end
    end)
end

local function startPouringProcess(playerVehicle, nearestZoneIndex, zones)
    if playerVehicle then
        SetVehicleExtra(playerVehicle, 2, 0)
    end

    local zone = zones[nearestZoneIndex]
    if zone.completeImmediately then
        return spawnConcreteObjectImmediate(nearestZoneIndex, zone)
    end

    local concreteObject = nil

    if zone and zone.model and zone.coords then
        concreteObject = Utils.createObject({
            model = zone.model,
            coords = zone.coords,
            isNetwork = true,
            doorFlag = false,
            freeze = true,
            rotation = zone.rotation or zone.coords.w or 0.0,
        })
        SetEntityAlpha(concreteObject, 0, false)

        state.concreteObjects[nearestZoneIndex] = {
            alpha = 0,
            filledMarkers = 0,
        }
    end

    local activeStepConfig = BuilderJobClient.getActiveStepConfig()

    local isPouring = { true }
    local pouringStartTime = GetGameTimer()

    -- Pouring başladığını server'a bildir (tüm ekip üyelerine broadcast edilecek)
    local vehicleNetId = VehToNet(playerVehicle)
    lib.callback.await(_e("server:builder:pour_concrete:startPouring"), false, {
        lobbyId = client.lobby.id,
        zoneIndex = nearestZoneIndex,
        vehicleNetId = vehicleNetId
    })

    startPouringEffects(playerVehicle, isPouring, nearestZoneIndex)

    local totalMarkers = 6

    while isPouring[1] do
        local filledMarkers = 0
        local totalFillProgress = 0

        if state.markers[nearestZoneIndex] then
            for _, marker in pairs(state.markers[nearestZoneIndex]) do
                if marker.filled then
                    filledMarkers = filledMarkers + 1
                    totalFillProgress = totalFillProgress + 1
                else
                    totalFillProgress = totalFillProgress + (marker.fillProgress or 0)
                end
            end
        end

        if concreteObject and state.concreteObjects[nearestZoneIndex] then
            local overallProgress = totalFillProgress / totalMarkers
            local newAlpha = math.floor(overallProgress * 255)
            SetEntityAlpha(concreteObject, newAlpha, false)
            state.concreteObjects[nearestZoneIndex].alpha = newAlpha
        end

        if filledMarkers >= totalMarkers then
            isPouring[1] = false
            break
        end

        Citizen.Wait(100)
    end

    -- Pouring durduğunu server'a bildir (tüm ekip üyelerine broadcast edilecek)
    lib.callback.await(_e("server:builder:pour_concrete:stopPouring"), false, {
        lobbyId = client.lobby.id,
        zoneIndex = nearestZoneIndex,
        vehicleNetId = vehicleNetId
    })

    local result = lib.callback.await(_e("server:builder:pour_concrete:pourConcrete"), false, {
        lobbyId = client.lobby.id,
        zoneIndex = nearestZoneIndex,
    })

    if result.success then
        state.needsUpdateForProcessedZones = true
    elseif result.message then
        Utils.notify(result.message, "error")
    end

    if concreteObject then
        local asphaltObjectNetId = Utils.waitFor(function()
            if not NetworkGetEntityIsNetworked(concreteObject) then
                NetworkRegisterEntityAsNetworked(concreteObject)
            else
                local netId = ObjToNet(concreteObject)
                if NetworkDoesNetworkIdExist(netId) then
                    return netId
                end
            end
        end, 3000)

        if asphaltObjectNetId then
            lib.callback.await(_e("server:builder:pour_concrete:registerAsphaltObject"), false, {
                lobbyId = client.lobby.id,
                asphaltObjectNetId = asphaltObjectNetId
            })
        else
            state.concreteObjects[nearestZoneIndex].entity = concreteObject
        end
    end

    state.isWorking = false
end

local function validateVehicleAndPlayer(playerVehicle, requiredVehicleModel)
    if not playerVehicle or cache.seat ~= -1 then
        return false
    end

    if not DoesEntityExist(playerVehicle) or not IsVehicleModel(playerVehicle, requiredVehicleModel) then
        return false
    end

    return true
end

local function findNearestZone(vehicleCoords, processedZones)
    local nearestDistance = math.huge
    local nearestZoneIndex = nil

    for zoneIndex, zone in pairs(processedZones) do
        if zone.coords then
            local distance = #(vehicleCoords - vector3(zone.coords.x, zone.coords.y, zone.coords.z))
            if distance < nearestDistance then
                nearestDistance = distance
                nearestZoneIndex = zoneIndex
            end
        end
    end

    return nearestZoneIndex, nearestDistance
end

local function drawZoneMarkers(zoneIndex)
    if not state.markers[zoneIndex] then return end

    for _, marker in pairs(state.markers[zoneIndex]) do
        local fillPercentage = marker.fillProgress or 0
        local color

        if marker.filled then
            color = { 138, 109, 227 }                    -- Tam mor
        elseif fillPercentage > 0 then
            color = calculateMarkerColor(fillPercentage) -- Kırmızı->Sarı->Yeşil geçişi
        else
            color = { 255, 0, 0 }                        -- Kırmızı
        end

        DrawMarker(28,
            marker.coords.x, marker.coords.y, marker.coords.z,
            0.0, 0.0, 0.0,
            0.0, 0.0, 0.0,
            .1, .1, .1,
            color[1], color[2], color[3], 200,
            false, true, 2, false, nil, nil, false)
    end
end

local function startZoneMonitoring(activeStepConfig)
    local requiredVehicleModel = activeStepConfig.mixerVehicleModel
    local zones = activeStepConfig.zones or {}

    local lastVehicleCheck = 0
    local lastCoordUpdate = 0
    local VEHICLE_CHECK_INTERVAL = 1000
    local COORD_UPDATE_INTERVAL = 100

    local playerPed, playerVehicle, vehicleCoords = cache.ped, cache.vehicle, nil
    local textShown = false
    local processedZones = updateProcessedZones()
    local nearestZoneIndex, nearestDistance = nil, nil

    while client.currentTask and state.zoneThread do
        local currentTime = GetGameTimer()
        local wait = 1000

        -- Processed zones güncelleme kontrolü
        if state.needsUpdateForProcessedZones then
            processedZones = updateProcessedZones()
            state.needsUpdateForProcessedZones = false
        end

        -- Periyodik araç kontrolü
        if currentTime - lastVehicleCheck > VEHICLE_CHECK_INTERVAL then
            playerVehicle = cache.vehicle
            lastVehicleCheck = currentTime
        end

        -- Koordinat güncelleme
        if currentTime - lastCoordUpdate > COORD_UPDATE_INTERVAL then
            playerPed = cache.ped
            vehicleCoords = playerVehicle and
                GetOffsetFromEntityInWorldCoords(playerVehicle, 0.0, -3.0, 0.0) or
                GetEntityCoords(playerPed)
            lastCoordUpdate = currentTime
        end

        -- En yakın zone'u bul
        nearestZoneIndex, nearestDistance = findNearestZone(vehicleCoords, processedZones)

        -- Zone marker çizimi (her zaman, yakınsa)
        if nearestZoneIndex and nearestDistance < 60.0 then
            wait = 0
            drawZoneMarkers(nearestZoneIndex)
        end

        -- Araç validasyonu ve işlem kontrolü
        local isValidVehicle = validateVehicleAndPlayer(playerVehicle, requiredVehicleModel)

        if not isValidVehicle then
            -- Araç geçersiz - TextUI'yi gizle
            if textShown then
                textShown = false
                Utils.textUI(false)
            end
        else
            -- Araç geçerli - İşlem kontrollerine geç
            if not state.isWorking then
                if nearestZoneIndex and nearestDistance < 6.5 then
                    -- Etkileşim mesafesinde
                    if not textShown then
                        textShown = true
                        Utils.textUI(true, locale("pour_concrete.press_to_pour_concrete"))
                    end

                    -- E tuşu kontrolü
                    if IsControlJustReleased(0, 38) then
                        state.isWorking = true
                        textShown = false
                        Utils.textUI(false)

                        Citizen.CreateThread(function()
                            startPouringProcess(playerVehicle, nearestZoneIndex, zones)
                        end)
                    end
                else
                    -- Etkileşim mesafesi dışında
                    if textShown then
                        textShown = false
                        Utils.textUI(false)
                    end
                end
            end
        end

        Citizen.Wait(wait)
    end

    -- Thread sonlandırma temizliği
    if textShown then
        Utils.textUI(false)
    end
    state.zoneThread = false
end

local function initializeZonesAndUI()
    local zones = BuilderJobClient.getActiveStepConfig().zones or {}

    for zoneIndex, zone in pairs(zones) do
        if zone.coords then
            local blip = Utils.addBlip(zone.coords, builderConfig.blips.point, zoneIndex == 1)
            state.stepBlips["zone_" .. zoneIndex] = blip
        end

        local zoneMarkers = createConcreteMarkers(zone, zoneIndex)
        state.markers[zoneIndex] = zoneMarkers
    end

    client.sendReactMessage("ui:setInfoBox", {
        progress = { current = 0, total = #zones }
    })
end

function PourConcreteClient.clear(triggeredByCompletedStep)
    if state.stepBlips then
        for _, blip in pairs(state.stepBlips) do
            if DoesBlipExist(blip) then
                RemoveBlip(blip)
            end
        end
    end

    if state.stepPoints then
        for _, point in pairs(state.stepPoints) do
            if point and point.remove then
                point:remove()
            end
        end
    end

    if state.activeParticles then
        for particleKey, particleData in pairs(state.activeParticles) do
            if particleData.particle then
                StopParticleFxLooped(particleData.particle, 0)
            end
            if particleData.asset then
                RemoveNamedPtfxAsset(particleData.asset)
            end
        end
    end

    if not triggeredByCompletedStep then
        if state.concreteObjects then
            for _, concreteData in pairs(state.concreteObjects) do
                if concreteData.entity and DoesEntityExist(concreteData.entity) then
                    DeleteEntity(concreteData.entity)
                end
            end
        end
        __init_state__()
    end
end

function PourConcreteClient.init()
    initializeZonesAndUI()

    Citizen.CreateThread(function()
        if state.zoneThread then return end
        state.zoneThread = true

        local activeStepConfig = BuilderJobClient.getActiveStepConfig()
        if not activeStepConfig or not activeStepConfig.mixerVehicleModel then
            state.zoneThread = false
            return
        end

        startZoneMonitoring(activeStepConfig)
    end)
end

RegisterNetEvent(_e("client:builder:pour_concrete:zoneConcretePoured"), function(params)
    local lobbyId = params.lobbyId
    local zoneIndex = params.zoneIndex
    local isZoneCompleted = params.isZoneCompleted
    local areAllZonesCompleted = params.areAllZonesCompleted

    if not client.currentTask then return end
    if lobbyId ~= client.lobby.id then return end

    local blipKey = "zone_" .. zoneIndex
    if state.stepBlips and state.stepBlips[blipKey] then
        local blip = state.stepBlips[blipKey]
        if DoesBlipExist(blip) then
            RemoveBlip(blip)
        end
        state.stepBlips[blipKey] = nil
    end

    local activeStep = client.currentTask.scenario.steps[client.currentTask.activeStepIndex]
    if isZoneCompleted then
        activeStep.zones[zoneIndex].done = true
    end

    if isZoneCompleted then
        Utils.notify(locale("pour_concrete.zone_completed"), "success")
    end

    state.needsUpdateForProcessedZones = true

    client.sendReactMessage("ui:incrementInfoBoxProgress", {
        value = 1,
    })

    if areAllZonesCompleted then
        Utils.notify(locale("pour_concrete.all_zones_completed"), "success")
        state.zoneThread = false
    end
end)

RegisterNetEvent(_e("client:builder:pour_concrete:startPouring"), function(params)
    local lobbyId = params.lobbyId
    local zoneIndex = params.zoneIndex
    local vehicleNetId = params.vehicleNetId
    local playerSource = params.playerSource

    if not client.currentTask then return end
    if lobbyId ~= client.lobby.id then return end

    local vehicle = NetworkGetEntityFromNetworkId(vehicleNetId)
    if not DoesEntityExist(vehicle) then return end

    Citizen.CreateThread(function()
        local ptfxAsset = "core"
        local ptfxName = "water_cannon_jet"
        local scoopBoneIndex = GetEntityBoneIndexByName(vehicle, "scoop")

        if scoopBoneIndex == -1 then
            print("Scoop bone bulunamadı!")
            return
        end

        lib.requestNamedPtfxAsset(ptfxAsset)

        local baseOffset = vector3(0.70, 0.10, 0.05)
        local baseRotation = vector3(740.0, 370.0, -935.0)

        UseParticleFxAssetNextCall(ptfxAsset)
        local particle = StartNetworkedParticleFxLoopedOnEntityBone(
            ptfxName,
            vehicle,
            baseOffset.x, baseOffset.y, baseOffset.z,       -- offset
            baseRotation.x, baseRotation.y, baseRotation.z, -- rotation
            scoopBoneIndex,
            1.0,                                            -- scale
            false, false, false
        )

        local particleKey = vehicleNetId .. "_" .. zoneIndex
        state.activeParticles[particleKey] = {
            particle = particle,
            asset = ptfxAsset
        }
    end)
end)

RegisterNetEvent(_e("client:builder:pour_concrete:stopPouring"), function(params)
    local lobbyId = params.lobbyId
    local zoneIndex = params.zoneIndex
    local vehicleNetId = params.vehicleNetId
    local playerSource = params.playerSource

    if not client.currentTask then return end
    if lobbyId ~= client.lobby.id then return end

    -- Particle'ı durdur
    local particleKey = vehicleNetId .. "_" .. zoneIndex
    local particleData = state.activeParticles[particleKey]

    if particleData then
        if particleData.particle then
            StopParticleFxLooped(particleData.particle, 0)
        end
        if particleData.asset then
            RemoveNamedPtfxAsset(particleData.asset)
        end
        state.activeParticles[particleKey] = nil
    end
end)

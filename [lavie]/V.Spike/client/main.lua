local propModel = `p_ld_stinger_s`
local spawnedProps = {}
local propNetIds = {}

local function setupSpikeBehavior(prop, itemName, relatedProps)
    local netId = ObjToNet(prop)
    table.insert(spawnedProps, {
        prop = prop,
        netId = netId,
        itemName = itemName,
        relatedProps = relatedProps or {}
    })
    propNetIds[netId] = prop
    TriggerServerEvent('V.Spike:addSpikeServer', netId)

    CreateThread(function()
        local wheelIndexMap = {
            wheel_lf = 0, wheel_rf = 1,
            wheel_lm = 2, wheel_rm = 3, -- For some vehicles
            wheel_lr = 4, wheel_rr = 5
        }
        local wheelBones = {}
        for bone, _ in pairs(wheelIndexMap) do table.insert(wheelBones, bone) end

        while DoesEntityExist(prop) do
            Wait(20) -- Reduced wait time for better reliability
            local propCoords = GetEntityCoords(prop)
            local vehicles = GetVehiclesInArea(propCoords, 5.0)

            for _, vehicle in pairs(vehicles) do
                if DoesEntityExist(vehicle) then
                    -- Per user request, only affect vehicles driven by players
                    local driver = GetPedInVehicleSeat(vehicle, -1)
                    if DoesEntityExist(driver) and IsPedAPlayer(driver) then
                        for _, boneName in ipairs(wheelBones) do
                            local wheelId = wheelIndexMap[boneName]
                            -- Directly check if the tire is already burst to prevent redundant events
                            if not IsVehicleTyreBurst(vehicle, wheelId, false) then
                                local boneIndex = GetEntityBoneIndexByName(vehicle, boneName)
                                if boneIndex ~= -1 then
                                    local wheelCoords = GetWorldPositionOfEntityBone(vehicle, boneIndex)
                                    local distance2D = #(vector2(wheelCoords.x, wheelCoords.y) - vector2(propCoords.x, propCoords.y))
                                    local heightDifference = math.abs(wheelCoords.z - propCoords.z)

                                    if distance2D < Config.DetectionRadius and heightDifference < Config.DetectionHeight then
                                        -- No longer tracking burst wheels locally, just send the event.
                                        TriggerServerEvent('V.Spike:syncBurst', VehToNet(vehicle), wheelId)
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end)
end

function GetClosestSpike()
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)
    local closestDistance = -1
    local closestSpike = nil

    for i = #spawnedProps, 1, -1 do
        local spike = spawnedProps[i]
        if DoesEntityExist(spike.prop) then
            local spikeCoords = GetEntityCoords(spike.prop)
            local distance = #(playerCoords - spikeCoords)
            if closestDistance == -1 or distance < closestDistance then
                closestDistance = distance
                closestSpike = spike
            end
        else
            table.remove(spawnedProps, i)
            propNetIds[spike.netId] = nil
        end
    end

    if closestSpike and closestDistance <= 3.0 then
        return closestSpike
    end
    return nil
end

CreateThread(function()
    while true do
        Wait(0)
        local closestSpike = GetClosestSpike()
        if closestSpike then
            if IsControlJustReleased(0, 38) then -- Key E
                local playerPed = PlayerPedId()
                local animDict = "random@domestic"
                RequestAnimDict(animDict)
                while not HasAnimDictLoaded(animDict) do Wait(10) end

                TaskPlayAnim(playerPed, animDict, "pickup_low", 8.0, -8.0, -1, 0, 0, false, false, false)

                local success = lib.progressBar({
                    duration = Config.PickupDuration,
                    label = 'Đang thu hồi spike',
                    useWhileDead = false,
                    canCancel = false
                })

                ClearPedTasks(playerPed)

                if success then
                    TriggerServerEvent('spike_strip:addItem', closestSpike.itemName, closestSpike.netId)
                    DeleteEntity(closestSpike.prop)

                    for _, relatedPropNetId in ipairs(closestSpike.relatedProps) do
                        local relatedProp = propNetIds[relatedPropNetId]
                        if relatedProp and DoesEntityExist(relatedProp) then
                            DeleteEntity(relatedProp)
                        end
                    end

                    lib.notify({
                        title = 'V-Spike System',
                        description = 'Spike đã được thêm vào túi đồ của bạn',
                        type = 'success'
                    })
                else
                    lib.notify({
                        type = 'error',
                        description = 'The pickup was canceled.'
                    })
                end
            end
        else
            Wait(500)
        end
    end
end)


RegisterNetEvent('V.Spike:syncBurst', function(vehicleNetId, wheelId)
    local vehicle = NetToVeh(vehicleNetId)
    if DoesEntityExist(vehicle) and not IsVehicleTyreBurst(vehicle, wheelId, false) then
        SetVehicleTyreBurst(vehicle, wheelId, true, 1000.0)
    end
end)

RegisterNetEvent('V.Spike:removeSpikeClient', function(netId)
    local prop = NetToObj(netId)
    if DoesEntityExist(prop) then
        DeleteEntity(prop)
    end
    for i, spike in ipairs(spawnedProps) do
        if spike.netId == netId then
            table.remove(spawnedProps, i)
            break
        end
    end
    propNetIds[netId] = nil
end)

local function spawnSpikeStrip(itemName)
    local playerPed = PlayerPedId()
    local coords = GetEntityCoords(playerPed)
    local forward = GetEntityForwardVector(playerPed)
    local heading = GetEntityHeading(playerPed)

    local modelHash = propModel
    RequestModel(modelHash)
    while not HasModelLoaded(modelHash) do
        Wait(100)
    end

    if itemName == 'spike_strip_long' then
        local min, max = GetModelDimensions(modelHash)
        local propLength = max.y - min.y

        local startDistance = 0.3
        local coords1 = coords + forward * (startDistance + propLength / 2)
        local coords2 = coords1 + forward * propLength
        local coords3 = coords2 + forward * propLength

        local prop1 = CreateObject(propModel, coords1.x, coords1.y, coords1.z - 1.0, true, true, true)
        local prop2 = CreateObject(propModel, coords2.x, coords2.y, coords2.z - 1.0, true, true, true)
        local prop3 = CreateObject(propModel, coords3.x, coords3.y, coords3.z - 1.0, true, true, true)

        PlaceObjectOnGroundProperly(prop1)
        SetEntityHeading(prop1, heading)
        SetEntityAsMissionEntity(prop1, true, true)

        PlaceObjectOnGroundProperly(prop2)
        SetEntityHeading(prop2, heading)
        SetEntityAsMissionEntity(prop2, true, true)

        PlaceObjectOnGroundProperly(prop3)
        SetEntityHeading(prop3, heading)
        SetEntityAsMissionEntity(prop3, true, true)

        local netId1 = ObjToNet(prop1)
        local netId2 = ObjToNet(prop2)
        local netId3 = ObjToNet(prop3)

        setupSpikeBehavior(prop1, itemName, {netId2, netId3})
        setupSpikeBehavior(prop2, itemName, {netId1, netId3})
        setupSpikeBehavior(prop3, itemName, {netId1, netId2})
    else
        local spawnCoords = coords + forward * 2.0
        local prop = CreateObject(propModel, spawnCoords.x, spawnCoords.y, spawnCoords.z - 1.0, true, true, true)

        PlaceObjectOnGroundProperly(prop)
        SetEntityHeading(prop, heading)
        SetEntityAsMissionEntity(prop, true, true)

        setupSpikeBehavior(prop, itemName, nil)
    end

    lib.notify({
        title = 'V-Spike System',
        description = 'Spike đã được đặt ra',
        type = 'success'
    })
end

function GetVehiclesInArea(coords, radius)
    local vehicles = {}
    local vehiclesPool = GetGamePool('CVehicle')

    for _, vehicle in pairs(vehiclesPool) do
        if #(GetEntityCoords(vehicle) - coords) <= radius then
            table.insert(vehicles, vehicle)
        end
    end

    return vehicles
end

RegisterNetEvent('spike_strip:use', function(item)
    local itemName
    if type(item) == 'table' then
        itemName = item.name
    else
        itemName = item
    end

    local playerPed = PlayerPedId()

    if IsPedInAnyVehicle(playerPed, false) then
        lib.notify({
            type = 'error',
            description = 'Bạn không thể đặt spike strip khi đang ở trong xe'
        })
        return
    end

    local success = lib.progressBar({
        duration = Config.PlaceDuration,
        label = 'Đang đặt spike',
        useWhileDead = false,
        canCancel = true
    })

    if success then
        TriggerServerEvent('spike_strip:removeItem', itemName)
        spawnSpikeStrip(itemName)
    else
        lib.notify({
            type = 'error',
            description = 'Quá trình đặt spike đã bị hủy bỏ'
        })
    end
end)

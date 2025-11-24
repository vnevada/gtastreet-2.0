local lib = lib
local Utils = require("modules.utils.client")
local Target = require("modules.target.client")

local builderConfig = lib.load("config.builder")

BuildingWallClient = {}

local state = {
    stepBlips = {},
    holdingObject = false,
    temporaryWallPanels = {},
    materialStackingZones = {},
    materialStackingObjects = {},
    wallObjects = {},
}

local function __init_state__()
    state.stepBlips = {}
    state.holdingObject = false
    state.temporaryWallPanels = {}
    state.materialStackingZones = {}
    state.materialStackingObjects = {}
    state.wallObjects = {}
end

local function deleteHoldingObject()
    if state.holdingObject then
        DeleteEntity(state.holdingObject)
    end
    state.holdingObject = false
end

local function deleteAllTemporaryObjects()
    for index, tempObj in pairs(state.temporaryWallPanels) do
        if DoesEntityExist(tempObj) then
            DeleteEntity(tempObj)
        end
    end
    state.temporaryWallPanels = {}
end

local function deleteAllMaterialStackingObjects()
    for index, stackingObjects in pairs(state.materialStackingObjects) do
        if stackingObjects then
            for _, obj in pairs(stackingObjects) do
                if DoesEntityExist(obj) then
                    DeleteEntity(obj)
                end
            end
        end
    end
    state.materialStackingObjects = {}
end

local function createMaterialStackingObjects(stackingPointIndex, stackingPoint)
    local baseCoords = stackingPoint.coords
    local gap = stackingPoint.gap or { x = 1.0, y = 0.0, z = 0.0 }
    local count = stackingPoint.count or 6
    local model = stackingPoint.model

    state.materialStackingObjects[stackingPointIndex] = {}

    local halfCount = math.floor(count / 2)

    for i = 1, count do
        local offsetIndex = i - halfCount - 0.5

        -- offset ayarı
        local offsetX = offsetIndex * gap.x
        local offsetY = offsetIndex * gap.y
        local offsetZ = offsetIndex * gap.z

        -- offsetlere heading ayarı
        local heading = math.rad(baseCoords.w or 0.0)
        local rotatedX = offsetX * math.cos(heading) - offsetY * math.sin(heading)
        local rotatedY = offsetX * math.sin(heading) + offsetY * math.cos(heading)

        local finalCoords = vector4(
            baseCoords.x + rotatedX,
            baseCoords.y + rotatedY,
            baseCoords.z + offsetZ,
            baseCoords.w or 0.0
        )

        local tempObject = Utils.createObject({
            coords = finalCoords,
            model = model,
            doorFlag = false,
            freeze = true,
            isNetwork = false,
            rotation = finalCoords.w,
        })

        if tempObject then
            SetEntityInvincible(tempObject, true)
            table.insert(state.materialStackingObjects[stackingPointIndex], tempObject)
        end
    end
end

local function isWallPanelIndexPlaced(index)
    local currentTask = client.currentTask
    if not currentTask then return false end
    local activeStep = currentTask.scenario.steps[currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "building_wall" then return false end

    return activeStep.wallPanels[index] and activeStep.wallPanels[index].isPlaced
end

local function placeWallPanel(nearbyValidPoint)
    local canPlaceResponse = lib.callback.await(
        _e("server:builder:building_wall:canPlaceWallPanel"), false,
        {
            lobbyId = client.lobby.id,
            wallPanelIndex = nearbyValidPoint.index,
        })

    if not canPlaceResponse.success then
        if canPlaceResponse.message then
            Utils.notify(canPlaceResponse.message, "error")
        end
        return
    end

    local playerPed = cache.ped

    if builderConfig.specialSkillbars and
        builderConfig.specialSkillbars.active and
        builderConfig.specialSkillbars.list["building_wall"] and
        math.random() < (builderConfig.specialSkillbars.chance or 0)
    then
        TaskStartScenarioInPlace(cache.ped, "WORLD_HUMAN_HAMMERING", 0, true)
        local skillbarSuccess = SkillbarClient.show("nails")
        if not skillbarSuccess then
            ClearPedTasks(playerPed)
            Utils.notify(locale("building_wall.nailing_failed"), "error")
            TriggerServerEvent(_e("server:builder:building_wall:cancelPlacement"), {
                lobbyId = client.lobby.id,
                wallPanelIndex = nearbyValidPoint.index
            })
            return
        end
    else
        Utils.progressBar({
            duration = 3500,
            label = locale("building_wall.panel_placing"),
            useWhileDead = false,
            canCancel = false,
            disable = {
                car = true,
                move = true,
                combat = true,
            },
            anim = {
                scenario = "WORLD_HUMAN_HAMMERING"
            }
        })
    end

    ClearPedTasksImmediately(playerPed)

    local networkedObject = Utils.createObject({
        coords = nearbyValidPoint.panel.coords,
        model = nearbyValidPoint.panel.model,
        doorFlag = false,
        freeze = true,
        isNetwork = true,
        rotation = nearbyValidPoint.panel.rotation or nearbyValidPoint.panel.coords.w,
    })

    local networkedObjectNetId = Utils.waitFor(function()
        if not NetworkGetEntityIsNetworked(networkedObject) then
            NetworkRegisterEntityAsNetworked(networkedObject)
        else
            local netId = ObjToNet(networkedObject)
            if NetworkDoesNetworkIdExist(netId) then
                return netId
            end
        end
    end, 3000)

    if not networkedObjectNetId then
        state.wallObjects[nearbyValidPoint.index] = networkedObject
    end

    lib.callback.await(
        _e("server:builder:building_wall:placeWallPanel"), false,
        {
            lobbyId = client.lobby.id,
            wallPanelIndex = nearbyValidPoint.index,
            objectNetId = networkedObjectNetId
        })
end

local function holdObject(stackingPointIndex, stackingPoint)
    if state.holdingObject then
        deleteHoldingObject()
        ClearPedTasks(cache.ped)
        return
    end

    local model = stackingPoint.model
    local playerPed = cache.ped
    local coords = GetEntityCoords(playerPed)

    local entity = Utils.createObject({
        coords = coords,
        model = model,
        doorFlag = false,
        freeze = false,
        isNetwork = true,
        rotation = false
    })

    local carryDict = "anim@heists@box_carry@"
    local carryAnim = "idle"

    lib.requestAnimDict(carryDict)
    TaskPlayAnim(playerPed, carryDict, carryAnim, 8.0, 8.0, -1, 50, 0, false, false, false)

    AttachEntityToEntity(entity, playerPed,
        GetPedBoneIndex(playerPed, 28422),
        stackingPoint.holding.offset or vector3(0.0, 0.0, 0.0),
        stackingPoint.holding.rotation or vector3(0.0, 0.0, 0.0),
        true, true, false, true, 1, true)

    state.holdingObject = entity

    Citizen.CreateThread(function()
        local textShown = false
        while state.holdingObject do
            local wait = 500
            local playerPed = cache.ped
            local coords = GetEntityCoords(playerPed)

            local wallPanels = BuilderJobClient.getActiveStepConfig().wallPanels
            local nearbyValidPoint = nil
            local closestDistance = 2.0

            if wallPanels then
                for index, panel in ipairs(wallPanels) do
                    if not isWallPanelIndexPlaced(index) then
                        local distance = #(vector3(panel.coords.x, panel.coords.y, panel.coords.z) - coords)
                        if distance < closestDistance then
                            nearbyValidPoint = { index = index, panel = panel }
                            closestDistance = distance
                        end
                    end
                end
            end

            if nearbyValidPoint then
                wait = 0

                if not textShown then
                    Utils.textUI(true, locale("building_wall.place_panel"))
                    textShown = true
                end

                if IsControlJustReleased(0, 38) then
                    textShown = false
                    Utils.textUI(false)

                    DetachEntity(state.holdingObject, true, true)
                    deleteHoldingObject()
                    ClearPedTasksImmediately(playerPed)

                    placeWallPanel(nearbyValidPoint)

                    break
                end
            elseif textShown then
                Utils.textUI(false)
                textShown = false
            end

            Citizen.Wait(wait)
        end

        ClearPedTasks(cache.ped)
    end)
end

local function removeMaterialStackingZones()
    for index, zoneId in pairs(state.materialStackingZones) do
        Target.removeZone(zoneId)
    end
    state.materialStackingZones = {}
end

local function createMaterialStackingZones()
    local stepConfig = BuilderJobClient.getActiveStepConfig()
    if not stepConfig or not stepConfig.materialStackingPoints then
        return
    end

    for index, stackingPoint in ipairs(stepConfig.materialStackingPoints) do
        local zoneName = "building_wall_material_" .. index
        Target.addBoxZone(zoneName, {
            name = zoneName,
            coords = stackingPoint.coords,
            size = stackingPoint.zone.size,
            rotation = stackingPoint.zone.rotation,
            debug = false,
            options = {
                {
                    name = "pickup_wall_panel",
                    label = locale("building_wall.pickup_panel"),
                    icon = "fa-solid fa-hand",
                    onSelect = function(data)
                        holdObject(index, stackingPoint)
                    end,
                    distance = 2.0,
                },
            }
        })

        state.materialStackingZones[index] = zoneName
    end
end

function BuildingWallClient.clear(triggeredByCompletedStep)
    removeMaterialStackingZones()

    if state.stepBlips then
        for _, blip in pairs(state.stepBlips) do
            if DoesBlipExist(blip) then
                RemoveBlip(blip)
            end
        end
    end

    deleteHoldingObject()
    deleteAllTemporaryObjects()
    deleteAllMaterialStackingObjects()

    ClearPedTasks(cache.ped)

    if not triggeredByCompletedStep then
        if state.wallObjects then
            for _, wallObj in pairs(state.wallObjects) do
                if DoesEntityExist(wallObj) then
                    DeleteEntity(wallObj)
                end
            end
        end
        __init_state__()
    end
end

function BuildingWallClient.init()
    local stepConfig = BuilderJobClient.getActiveStepConfig()
    if not stepConfig or not stepConfig.wallPanels then
        return
    end

    for index, panel in ipairs(stepConfig.wallPanels) do
        local blip = Utils.addBlip(panel.coords, builderConfig.blips.point, index == 1)
        state.stepBlips["wallPanel_" .. index] = blip

        if not panel.isPlaced then
            local tempObject = Utils.createObject({
                coords = panel.coords,
                model = panel.model,
                doorFlag = false,
                freeze = true,
                isNetwork = false,
                rotation = panel.rotation or panel.coords.w,
            })

            if tempObject then
                SetEntityAlpha(tempObject, 150, false)
                SetEntityDrawOutline(tempObject, true)
                SetEntityDrawOutlineColor(255, 165, 0, 255)
                SetEntityDrawOutlineShader(1)
                SetEntityInvincible(tempObject, true)
                SetEntityCollision(tempObject, false, true)
                state.temporaryWallPanels[index] = tempObject
            end
        end
    end

    if stepConfig.materialStackingPoints then
        for index, stackingPoint in ipairs(stepConfig.materialStackingPoints) do
            createMaterialStackingObjects(index, stackingPoint)
        end
    end

    createMaterialStackingZones()

    client.sendReactMessage("ui:setInfoBox", {
        progress = {
            current = 0,
            total = #stepConfig.wallPanels,
        },
    })
end

RegisterNetEvent(_e("client:builder:building_wall:wallPanelPlaced"), function(data)
    if not data or not data.lobbyId or not data.wallPanelIndex then
        return
    end
    if not client.lobby or client.lobby.id ~= data.lobbyId then
        return
    end

    local wallPanelIndex = data.wallPanelIndex

    local currentTask = client.currentTask
    local activeStep = currentTask.scenario.steps[currentTask.activeStepIndex]
    activeStep.wallPanels[wallPanelIndex].isPlaced = true

    if state.stepBlips["wallPanel_" .. wallPanelIndex] then
        RemoveBlip(state.stepBlips["wallPanel_" .. wallPanelIndex])
        state.stepBlips["wallPanel_" .. wallPanelIndex] = nil
    end

    if state.temporaryWallPanels[wallPanelIndex] then
        DeleteEntity(state.temporaryWallPanels[wallPanelIndex])
        state.temporaryWallPanels[wallPanelIndex] = nil
    end

    client.sendReactMessage("ui:incrementInfoBoxProgress", {
        value = 1,
    })
end)

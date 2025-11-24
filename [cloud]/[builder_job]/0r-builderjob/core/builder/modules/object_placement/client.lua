local lib = lib
local Utils = require("modules.utils.client")
local Target = require("modules.target.client")

local builderConfig = lib.load("config.builder")

ObjectPlacementClient = {}

local state = {
    stepBlips = {},
    holdingObject = false,
    temporaryObjects = {},
    currentObjectPointIndex = nil,
    currentObjectPoint = nil,
    placedObjects = {},
}

local function __init_state__()
    state.stepBlips = {}
    state.holdingObject = false
    state.temporaryObjects = {}
    state.currentObjectPointIndex = nil
    state.currentObjectPoint = nil
    state.placedObjects = {}
end

local function deleteHoldingObject()
    if state.holdingObject then
        DeleteEntity(state.holdingObject)
        state.holdingObject = false
    end
end

local function deleteAllTemporaryObjects()
    for index, tempObj in pairs(state.temporaryObjects) do
        if DoesEntityExist(tempObj) then
            DeleteEntity(tempObj)
        end
    end
    state.temporaryObjects = {}
end

local function isObjectIndexPlaced(index)
    local currentTask = client.currentTask
    if not currentTask then return false end
    local activeStep = currentTask.scenario.steps[currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "object_placement" then return false end

    return activeStep.objects[index] and activeStep.objects[index].isPlaced
end

local function updateTemporaryObjectsOutlines()
    for index, tempObj in pairs(state.temporaryObjects) do
        if DoesEntityExist(tempObj) then
            if state.currentObjectPointIndex then
                if index == state.currentObjectPointIndex then
                    SetEntityDrawOutline(tempObj, true)
                    SetEntityDrawOutlineColor(0, 255, 0, 255)
                else
                    SetEntityDrawOutline(tempObj, false)
                end
            else
                if not isObjectIndexPlaced(index) then
                    SetEntityDrawOutline(tempObj, true)
                    SetEntityDrawOutlineColor(255, 165, 0, 255)
                else
                    SetEntityDrawOutline(tempObj, false)
                end
            end
        end
    end
end

local function holdObject()
    if state.holdingObject then
        deleteHoldingObject()
        ClearPedTasks(cache.ped)
        return
    end

    local objectPointIndex, objectPoint, error = lib.callback.await(
        _e("server:builder:object_placement:getAvailableObjectPoint"), false,
        { lobbyId = client.lobby.id })

    if not objectPointIndex then
        if error then Utils.notify(error, "error") end
        return
    end

    state.currentObjectPointIndex = objectPointIndex
    state.currentObjectPoint = objectPoint

    updateTemporaryObjectsOutlines()

    local model = objectPoint.model
    local playerPed = cache.ped
    local coords = GetEntityCoords(playerPed)

    local entity = Utils.createObject({
        coords = coords,
        model = model,
        doorFlag = false,
        freeze = false,
        isNetwork = true,
        rotation = objectPoint.rotation or coords.w,
    })

    local carryDict = "anim@heists@box_carry@"
    local carryAnim = "idle"
    lib.requestAnimDict(carryDict)
    TaskPlayAnim(playerPed, carryDict, carryAnim, 8.0, 8.0, -1, 50, 0, false, false, false)

    local holdingOffset = vector3(0.0, 0.0, 0.0)
    local holdingRotation = vector3(0.0, 0.0, 0.0)

    if objectPoint.holding then
        if objectPoint.holding.offset then
            holdingOffset = vector3(objectPoint.holding.offset.x or 0.0,
                objectPoint.holding.offset.y or 0.0,
                objectPoint.holding.offset.z or 0.0
            )
        end
        if objectPoint.holding.rotation then
            holdingRotation = vector3(objectPoint.holding.rotation.x or 0.0,
                objectPoint.holding.rotation.y or 0.0,
                objectPoint.holding.rotation.z or 0.0
            )
        end
    end

    AttachEntityToEntity(entity, playerPed,
        GetPedBoneIndex(playerPed, 28422),
        holdingOffset.x, holdingOffset.y, holdingOffset.z,
        holdingRotation.x, holdingRotation.y, holdingRotation.z,
        true, true, false, true, 1, true)

    state.holdingObject = entity

    Citizen.CreateThread(function()
        local textShown = false
        while state.holdingObject do
            Citizen.Wait(0)
            local playerPed = cache.ped
            local coords = GetEntityCoords(playerPed)

            if not client.currentTask then
                return
            end

            local objects = BuilderJobClient.getActiveStepConfig().objects
            local nearbyValidPoint = nil
            local closestDistance = 2.0

            if state.currentObjectPointIndex and state.currentObjectPoint then
                local point = state.currentObjectPoint
                local distance = #(vector3(point.coords.x, point.coords.y, point.coords.z) - coords)
                if distance < closestDistance then
                    nearbyValidPoint = { index = state.currentObjectPointIndex, point = point }
                end
            end

            if nearbyValidPoint then
                if not textShown then
                    Utils.textUI(true, locale("object_placement.place_object"))
                    textShown = true
                end

                if IsControlJustReleased(0, 38) then
                    Utils.textUI(false)
                    DetachEntity(state.holdingObject, true, true)
                    deleteHoldingObject()
                    ClearPedTasks(playerPed)

                    Utils.progressBar({
                        duration = 2500,
                        label = locale("object_placement.object_placing"),
                        useWhileDead = false,
                        canCancel = false,
                        disable = {
                            car = true,
                            move = true,
                            combat = true,
                        },
                        anim = {
                            dict = "anim@mp_fireworks",
                            clip = "place_firework_box2",
                            flag = 50,
                        }
                    })

                    ClearPedTasksImmediately(playerPed)

                    local targetCoords = nearbyValidPoint.point.coords
                    local networkedObject = Utils.createObject({
                        coords = targetCoords,
                        model = model,
                        doorFlag = false,
                        freeze = true,
                        isNetwork = true,
                        rotation = nearbyValidPoint.point.rotation or targetCoords.w,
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
                        state.placedObjects[nearbyValidPoint.index] = networkedObject
                    end

                    lib.callback.await(
                        _e("server:builder:object_placement:placeObject"), false,
                        {
                            lobbyId = client.lobby.id,
                            objectPointIndex = nearbyValidPoint.index,
                            objectNetId = networkedObjectNetId
                        })

                    state.currentObjectPointIndex = nil
                    state.currentObjectPoint = nil

                    updateTemporaryObjectsOutlines()
                end
            elseif textShown then
                Utils.textUI(false)
                textShown = false
            end
        end

        state.currentObjectPointIndex = nil
        state.currentObjectPoint = nil
        updateTemporaryObjectsOutlines()

        ClearPedTasks(cache.ped)
    end)
end

function ObjectPlacementClient.clear(triggeredByCompletedStep)
    Target.removeGlobalVehicle("object_placement_collect_object", locale("object_placement.collect_object"))

    if state.stepBlips then
        for _, blip in pairs(state.stepBlips) do
            if DoesBlipExist(blip) then
                RemoveBlip(blip)
            end
        end
    end

    deleteHoldingObject()
    deleteAllTemporaryObjects()

    ClearPedTasks(cache.ped)

    if not triggeredByCompletedStep then
        if state.placedObjects then
            for _, placedObj in pairs(state.placedObjects) do
                if DoesEntityExist(placedObj) then
                    DeleteEntity(placedObj)
                end
            end
        end
        __init_state__()
    end
end

function ObjectPlacementClient.init()
    local objects = BuilderJobClient.getActiveStepConfig().objects
    if not objects then return end

    for index, point in pairs(objects) do
        local blip = Utils.addBlip(point.coords, builderConfig.blips.point, index == 1)
        state.stepBlips["objectPoint_" .. index] = blip

        if not point.isPlaced then
            local tempObject = Utils.createObject({
                coords = point.coords,
                model = point.model,
                doorFlag = false,
                freeze = true,
                isNetwork = false,
                rotation = point.rotation or point.coords.w,
            })

            if tempObject then
                SetEntityAlpha(tempObject, 150, false)
                SetEntityInvincible(tempObject, true)
                SetEntityCollision(tempObject, false, true)
                state.temporaryObjects[index] = tempObject
            end
        end
    end

    updateTemporaryObjectsOutlines()

    local taskVehicleNetIds = {}
    for _, value in pairs(client.currentTask.game.taskVehicles or {}) do
        table.insert(taskVehicleNetIds, value.vehicleNetId)
    end

    if #taskVehicleNetIds > 0 then
        Target.addGlobalVehicle({
            {
                name = "object_placement_collect_object",
                label = locale("object_placement.collect_object"),
                icon = "fa-solid fa-helmet-safety",
                onSelect = function(data)
                    holdObject()
                end,
                canInteract = function(entity, distance)
                    local isVehicle = IsEntityAVehicle(entity)
                    if not isVehicle then return false end
                    if not NetworkGetEntityIsNetworked(entity) then return false end
                    local vehicleNetId = VehToNet(entity)
                    return lib.table.contains(taskVehicleNetIds, vehicleNetId) and distance < 3.0
                end,
            },
        })
    else
        print("No task vehicles found for object placement.")
    end

    client.sendReactMessage("ui:setInfoBox", {
        progress = {
            current = 0,
            total = #objects,
        },
    })
end

RegisterNetEvent(_e("client:builder:object_placement:objectPointPlaced"), function(data)
    if not data or not data.lobbyId or not data.objectPointIndex then
        return
    end
    if not client.lobby or client.lobby.id ~= data.lobbyId then
        return
    end

    local objectPointIndex = data.objectPointIndex

    local currentTask = client.currentTask
    local activeStep = currentTask.scenario.steps[currentTask.activeStepIndex]
    activeStep.objects[objectPointIndex].isPlaced = true

    if state.stepBlips["objectPoint_" .. objectPointIndex] then
        RemoveBlip(state.stepBlips["objectPoint_" .. objectPointIndex])
        state.stepBlips["objectPoint_" .. objectPointIndex] = nil
    end

    if state.temporaryObjects[objectPointIndex] then
        DeleteEntity(state.temporaryObjects[objectPointIndex])
        state.temporaryObjects[objectPointIndex] = nil
    end

    updateTemporaryObjectsOutlines()

    client.sendReactMessage("ui:incrementInfoBoxProgress", {
        value = 1,
    })

    local nonPlacedNextPoint = nil
    for index, point in pairs(activeStep.objects) do
        if not point.isPlaced then
            nonPlacedNextPoint = index
            break
        end
    end
    if nonPlacedNextPoint and state.stepBlips["objectPoint_" .. nonPlacedNextPoint] then
        local pointCoords = activeStep.objects[nonPlacedNextPoint].coords
        SetNewWaypoint(pointCoords.x, pointCoords.y)
    end
end)

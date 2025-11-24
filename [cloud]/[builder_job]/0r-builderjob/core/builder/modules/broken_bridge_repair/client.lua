local lib = lib
local Utils = require("modules.utils.client")
local Target = require("modules.target.client")

local builderConfig = lib.load("config.builder")

BrokenBridgeRepairClient = {}

local state = {
    stepBlips = {},
    temporaryObjects = {},
    finalObjectPlaced = false,
    isPlacing = false,
    wallObjects = {},
    finalObjects = {}
}

local function __init_state__()
    state.stepBlips = {}
    state.temporaryObjects = {}
    state.finalObjectPlaced = false
    state.isPlacing = false
    state.wallObjects = {}
    state.finalObjects = {}
end

local function deleteAllTemporaryObjects()
    for index, tempObj in pairs(state.temporaryObjects) do
        if DoesEntityExist(tempObj) then
            Target.removeLocalEntity(tempObj, "broken_bridge_repair_place_object_" .. index,
                locale("broken_bridge_repair.place_object")
            )
            DeleteEntity(tempObj)
        end
    end
    state.temporaryObjects = {}
end

local function setObjectAlphaFull(networkedObject)
    local alpha = 0
    while alpha < 255 do
        Citizen.Wait(10)
        alpha = math.min(255, alpha + 5)
        if DoesEntityExist(networkedObject) then
            SetEntityAlpha(networkedObject, alpha, false)
        end
    end
end

local function placeObject(objectIndex, objectPoint)
    if state.isPlacing then return end

    local canOpenResponse = lib.callback.await(
        _e("server:builder:broken_bridge_repair:canPlaceObject"),
        false,
        { lobbyId = client.lobby.id, objectPointIndex = objectIndex })

    if not canOpenResponse.success then
        if canOpenResponse.message then
            Utils.notify(canOpenResponse.message, "error")
        end
        return
    end

    state.isPlacing = true

    lib.playAnim(cache.ped, "amb@medic@standing@tendtodead@idle_a", "idle_a", nil, nil, -1, 1, nil, false, nil, nil)

    if builderConfig.specialSkillbars and
        builderConfig.specialSkillbars.active and
        builderConfig.specialSkillbars.list["broken_bridge_repair"] and
        math.random() < (builderConfig.specialSkillbars.chance or 0)
    then
        local skillbarSuccess = SkillbarClient.show("plaster")

        if not skillbarSuccess then
            state.isPlacing = false
            ClearPedTasks(cache.ped)
            Utils.notify(locale("broken_bridge_repair.placement_cancelled"), "error")
            TriggerServerEvent(_e("server:builder:broken_bridge_repair:cancelPlacement"), {
                lobbyId = client.lobby.id,
                objectPointIndex = objectIndex
            })
            return
        end
    end

    Utils.progressBar({
        duration = 7500,
        label = locale("broken_bridge_repair.hammering"),
        useWhileDead = false,
        canCancel = false,
        disable = {
            car = true,
            move = true,
            combat = true,
        },
    })

    local networkedObject = Utils.createObject({
        coords = objectPoint.coords,
        model = objectPoint.model,
        doorFlag = false,
        freeze = true,
        isNetwork = true,
        rotation = objectPoint.rotation or objectPoint.coords.w,
        alpha = 0,
    })

    if state.temporaryObjects[objectIndex] then
        Target.removeLocalEntity(state.temporaryObjects[objectIndex],
            "broken_bridge_repair_place_object_" .. objectIndex,
            locale("broken_bridge_repair.place_object")
        )
        DeleteEntity(state.temporaryObjects[objectIndex])
        state.temporaryObjects[objectIndex] = nil
    end

    ClearPedTasks(cache.ped)
    Citizen.CreateThread(function()
        setObjectAlphaFull(networkedObject)
    end)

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
        state.wallObjects[objectIndex] = networkedObject
    end

    lib.callback.await(
        _e("server:builder:broken_bridge_repair:placeObject"), false,
        {
            lobbyId = client.lobby.id,
            objectPointIndex = objectIndex,
            objectNetId = networkedObjectNetId
        })

    state.isPlacing = false
end

local function createTemporaryObjects()
    local activeStepConfig = BuilderJobClient.getActiveStepConfig()
    if not activeStepConfig or not activeStepConfig.objects then return end

    for index, point in pairs(activeStepConfig.objects) do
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
                SetEntityDrawOutline(tempObject, true)
                SetEntityDrawOutlineColor(255, 165, 0, 255)
                SetEntityDrawOutlineShader(1)
                SetEntityInvincible(tempObject, true)
                state.temporaryObjects[index] = tempObject

                Target.addLocalEntity(tempObject, {
                    {
                        name = "broken_bridge_repair_place_object_" .. index,
                        label = locale("broken_bridge_repair.place_object"),
                        icon = "fa-solid fa-hammer",
                        onSelect = function(data)
                            placeObject(index, point)
                        end,
                        distance = 2.5,
                    }
                })
            end
        end
    end
end

function BrokenBridgeRepairClient.clear(triggeredByCompletedStep)
    if state.stepBlips then
        for _, blip in pairs(state.stepBlips) do
            if DoesBlipExist(blip) then
                RemoveBlip(blip)
            end
        end
    end

    for index, tempObj in pairs(state.temporaryObjects) do
        if DoesEntityExist(tempObj) then
            Target.removeLocalEntity(tempObj, "broken_bridge_repair_place_object_" .. index,
                locale("broken_bridge_repair.place_object")
            )
        end
    end

    deleteAllTemporaryObjects()

    if not triggeredByCompletedStep then
        if state.wallObjects then
            for _, wallObj in pairs(state.wallObjects) do
                if DoesEntityExist(wallObj) then
                    DeleteEntity(wallObj)
                end
            end
        end

        if state.finalObjects then
            for _, finalObj in pairs(state.finalObjects) do
                if DoesEntityExist(finalObj) then
                    DeleteEntity(finalObj)
                end
            end
        end
        __init_state__()
    end
end

function BrokenBridgeRepairClient.init()
    local activeStepConfig = BuilderJobClient.getActiveStepConfig()
    if not activeStepConfig or not activeStepConfig.objects then return end

    for index, point in pairs(activeStepConfig.objects) do
        local blip = Utils.addBlip(point.coords, builderConfig.blips.point, index == 1)
        state.stepBlips["objectPoint_" .. index] = blip
    end

    createTemporaryObjects()

    state.finalObjectPlaced = false

    client.sendReactMessage("ui:setInfoBox", {
        progress = {
            current = 0,
            total = #activeStepConfig.objects,
        },
    })
end

RegisterNetEvent(_e("client:builder:broken_bridge_repair:objectPointPlaced"), function(data)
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

    client.sendReactMessage("ui:incrementInfoBoxProgress", {
        value = 1,
    })

    if state.temporaryObjects[objectPointIndex] then
        Target.removeLocalEntity(state.temporaryObjects[objectPointIndex],
            "broken_bridge_repair_place_object_" .. objectPointIndex,
            locale("broken_bridge_repair.place_object")
        )
        DeleteEntity(state.temporaryObjects[objectPointIndex])
        state.temporaryObjects[objectPointIndex] = nil
    end

    if data.allPlaced and not state.finalObjectPlaced and data.placedBy == cache.serverId then
        placeFinalObject()
    end
end)

function placeFinalObject()
    local activeStepConfig = BuilderJobClient.getActiveStepConfig()
    if not activeStepConfig.finalObject then return end

    state.finalObjectPlaced = true

    local finalObject = Utils.createObject({
        coords = activeStepConfig.finalObject.coords,
        model = activeStepConfig.finalObject.model,
        doorFlag = false,
        freeze = true,
        isNetwork = true,
        rotation = activeStepConfig.finalObject.rotation or activeStepConfig.finalObject.coords.w,
    })

    lib.callback.await(
        _e("server:builder:broken_bridge_repair:clearPlacedObjects"), false,
        { lobbyId = client.lobby.id }
    )

    local finalObjectNetId = Utils.waitFor(function()
        if not NetworkGetEntityIsNetworked(finalObject) then
            NetworkRegisterEntityAsNetworked(finalObject)
        else
            local netId = ObjToNet(finalObject)
            if NetworkDoesNetworkIdExist(netId) then
                return netId
            end
        end
    end, 3000)

    if not finalObjectNetId then
        state.finalObjects[#state.finalObjects + 1] = finalObject
    end

    lib.callback.await(
        _e("server:builder:broken_bridge_repair:placeFinalObject"), false,
        {
            lobbyId = client.lobby.id,
            finalObjectNetId = finalObjectNetId
        })
end

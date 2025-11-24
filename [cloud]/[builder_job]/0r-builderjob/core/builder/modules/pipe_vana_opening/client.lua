local lib = lib
local Utils = require("modules.utils.client")
local Target = require("modules.target.client")

local builderConfig = lib.load("config.builder")

PipeValveOpeningClient = {}

local state = {
    stepBlips = {},
    valveObjects = {},
    isOpening = false,
}

local function __init_state__()
    state.stepBlips = {}
    state.valveObjects = {}
    state.isOpening = false
end

local function openValve(valveIndex)
    if state.isOpening then return end

    local canOpenResponse = lib.callback.await(_e("server:builder:pipe_valve_opening:canOpen"),
        false,
        { lobbyId = client.lobby.id, valveIndex = valveIndex })

    if not canOpenResponse.success then
        if canOpenResponse.message then
            return Utils.notify(canOpenResponse.message, "error")
        else
            return
        end
    end

    state.isOpening = true

    if builderConfig.specialSkillbars and
        builderConfig.specialSkillbars.active and
        builderConfig.specialSkillbars.list["pipe_valve_opening"] and
        math.random() < (builderConfig.specialSkillbars.chance or 0)
    then
        local skillbarSuccess = SkillbarClient.show("valve")
        if not skillbarSuccess then
            state.isOpening = false
            Utils.notify(locale("pipe_valve_opening.opening_cancelled"), "error")
            TriggerServerEvent(_e("server:builder:pipe_valve_opening:cancelOpening"),
                { lobbyId = client.lobby.id, valveIndex = valveIndex })
            return
        end
    end

    Utils.progressBar({
        duration = 3000,
        label = locale("pipe_valve_opening.opening_valve"),
        useWhileDead = false,
        canCancel = false,
        disable = {
            car = true,
            move = true,
            combat = true,
        },
        anim = {
            dict = "mp_car_bomb",
            clip = "car_bomb_mechanic",
            flag = 50,
        }
    })

    ClearPedTasksImmediately(cache.ped)

    local result = lib.callback.await(
        _e("server:builder:pipe_valve_opening:openValve"),
        false,
        { lobbyId = client.lobby.id, valveIndex = valveIndex })

    if result.success then
        Utils.notify(locale("pipe_valve_opening.valve_opened"), "success")

        if state.stepBlips["valve_" .. valveIndex] then
            RemoveBlip(state.stepBlips["valve_" .. valveIndex])
            state.stepBlips["valve_" .. valveIndex] = nil
        end

        if state.valveObjects[valveIndex] then
            local valveData = state.valveObjects[valveIndex]

            if type(valveData) == "table" then
                if valveData.zoneName then
                    Target.removeZone(valveData.zoneName)
                    state.valveObjects[valveIndex].zoneName = nil
                end

                if valveData.coords and valveData.model then
                    local spawnedValveObject = GetClosestObjectOfType(
                        valveData.coords.x, valveData.coords.y, valveData.coords.z, 5.0,
                        valveData.model,
                        false, false, false
                    )
                    if DoesEntityExist(spawnedValveObject) then
                        SetEntityDrawOutline(spawnedValveObject, false)
                    end
                end
            elseif type(valveData) == "number" then
                if DoesEntityExist(valveData) then
                    Target.removeLocalEntity(valveData,
                        "open_valve_" .. valveIndex,
                        locale("pipe_valve_opening.open_valve")
                    )
                    SetEntityDrawOutline(valveData, false)
                end
            end
        end
    elseif result.message then
        Utils.notify(result.message, "error")
    end

    state.isOpening = false
end

function PipeValveOpeningClient.clear(triggeredByCompletedStep)
    if state.stepBlips then
        for _, blip in pairs(state.stepBlips) do
            if DoesBlipExist(blip) then
                RemoveBlip(blip)
            end
        end
        state.stepBlips = {}
    end

    state.isOpening = false

    if state.valveObjects then
        for valveIndex, valveData in pairs(state.valveObjects) do
            if valveData then
                if type(valveData) == "table" then
                    if valveData.zoneName then
                        Target.removeZone(valveData.zoneName)
                        state.valveObjects[valveIndex].zoneName = nil
                    end

                    if valveData.coords and valveData.model then
                        local spawnedValveObject = GetClosestObjectOfType(
                            valveData.coords.x, valveData.coords.y, valveData.coords.z, 5.0,
                            valveData.model,
                            false, false, false
                        )
                        if DoesEntityExist(spawnedValveObject) then
                            SetEntityDrawOutline(spawnedValveObject, false)
                        end
                    end
                elseif type(valveData) == "number" then
                    if DoesEntityExist(valveData) then
                        SetEntityDrawOutline(valveData, false)
                        Target.removeLocalEntity(valveData,
                            "open_valve_" .. valveIndex,
                            locale("pipe_valve_opening.open_valve")
                        )

                        if not triggeredByCompletedStep then
                            DeleteEntity(valveData)
                        end
                    end
                end
            end
        end
    end

    if not triggeredByCompletedStep then
        __init_state__()
    end
end

function PipeValveOpeningClient.init()
    local activeStepConfig = BuilderJobClient.getActiveStepConfig()
    if not activeStepConfig or not activeStepConfig.valves then return end

    local valves = activeStepConfig.valves

    client.sendReactMessage("ui:setInfoBox", {
        progress = { current = 0, total = #valves }
    })

    for valveIndex, valve in pairs(valves) do
        local blip = Utils.addBlip(valve.coords, builderConfig.blips.point, valveIndex == 1)
        state.stepBlips["valve_" .. valveIndex] = blip

        if valve.spawned then
            local zoneName = "pipe_valve_opening_zone_" .. valveIndex
            Target.addBoxZone(zoneName, {
                name = zoneName,
                coords = vector3(valve.coords.x, valve.coords.y, valve.coords.z),
                size = vector3(.6, .6, .6),
                rotation = valve.coords.w or 0.0,
                debug = false,
                options = {
                    {
                        name = "open_valve_" .. valveIndex,
                        label = locale("pipe_valve_opening.open_valve"),
                        icon = "fa-solid fa-valve",
                        onSelect = function()
                            openValve(valveIndex)
                        end,
                        canInteract = function()
                            return not state.isOpening
                        end,
                    },
                }
            })

            state.valveObjects[valveIndex] = {
                spawned = true,
                zoneName = zoneName,
                coords = valve.coords,
                model = valve.model
            }

            local spawnedValveObject = GetClosestObjectOfType(
                valve.coords.x, valve.coords.y, valve.coords.z, 5.0,
                valve.model,
                false, false, false
            )
            if DoesEntityExist(spawnedValveObject) then
                SetEntityDrawOutline(spawnedValveObject, true)
                SetEntityDrawOutlineColor(255, 165, 0, 255)
                SetEntityDrawOutlineShader(1)
                SetEntityInvincible(spawnedValveObject, true)
            end
        else
            local valveObject = Utils.createObject({
                coords = valve.coords,
                model = valve.model,
                doorFlag = false,
                freeze = true,
                isNetwork = false,
                rotation = valve.coords.w,
            })

            if valveObject then
                SetEntityDrawOutline(valveObject, true)
                SetEntityDrawOutlineColor(255, 165, 0, 255)
                SetEntityDrawOutlineShader(1)
                SetEntityInvincible(valveObject, true)

                state.valveObjects[valveIndex] = valveObject

                Target.addLocalEntity(valveObject, {
                    {
                        name = "open_valve_" .. valveIndex,
                        label = locale("pipe_valve_opening.open_valve"),
                        icon = "fa-solid fa-valve",
                        onSelect = function()
                            openValve(valveIndex)
                        end,
                        canInteract = function(entity, distance)
                            return distance < 3.0 and not state.isOpening
                        end,
                    },
                })
            end
        end
    end
end

RegisterNetEvent(_e("client:builder:pipe_valve_opening:valveOpened"), function(data)
    if not data or not data.lobbyId or not data.valveIndex then
        return
    end
    if not client.lobby or client.lobby.id ~= data.lobbyId then
        return
    end

    local currentTask = client.currentTask
    if not currentTask then return end
    local activeStep = currentTask.scenario.steps[currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "pipe_valve_opening" then return end

    local valveIndex = data.valveIndex

    if state.stepBlips["valve_" .. valveIndex] then
        RemoveBlip(state.stepBlips["valve_" .. valveIndex])
        state.stepBlips["valve_" .. valveIndex] = nil
    end

    activeStep.valves[valveIndex].isOpened = true

    if state.valveObjects[valveIndex] then
        local valveData = state.valveObjects[valveIndex]

        if type(valveData) == "table" then
            if valveData.zoneName then
                Target.removeZone(valveData.zoneName)
                state.valveObjects[valveIndex].zoneName = nil
            end

            if valveData.coords and valveData.model then
                local spawnedValveObject = GetClosestObjectOfType(
                    valveData.coords.x, valveData.coords.y, valveData.coords.z, 5.0,
                    valveData.model,
                    false, false, false
                )
                if DoesEntityExist(spawnedValveObject) then
                    SetEntityDrawOutline(spawnedValveObject, false)
                end
            end
        elseif type(valveData) == "number" then
            if DoesEntityExist(valveData) then
                Target.removeLocalEntity(valveData,
                    "open_valve_" .. valveIndex,
                    locale("pipe_valve_opening.open_valve")
                )
                SetEntityDrawOutline(valveData, false)
            end
        end
    end

    client.sendReactMessage("ui:incrementInfoBoxProgress", {
        value = 1,
    })
end)

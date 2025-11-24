local lib = lib
local Utils = require("modules.utils.client")

local builderConfig = lib.load("config.builder")

WeldingClient = {}

local state = {
    stepBlips = {},
    markers = {},
    isWelding = false,
    textUIShown = false,
}

local function __init_state__()
    state.stepBlips = {}
    state.markers = {}
    state.isWelding = false
    state.textUIShown = false
end

local function weldPoint(pointIndex)
    if state.isWelding then return end

    state.isWelding = true

    if builderConfig.specialSkillbars and
        builderConfig.specialSkillbars.active and
        builderConfig.specialSkillbars.list["welding"] and
        math.random() < (builderConfig.specialSkillbars.chance or 0)
    then
        local skillbarSuccess = SkillbarClient.show("weld")
        if not skillbarSuccess then
            state.isWelding = false
            return Utils.notify(locale("welding.welding_failed"), "error")
        end
    end

    Utils.progressBar({
        duration = 4000,
        label = locale("welding.welding_in_progress"),
        useWhileDead = false,
        canCancel = false,
        disable = {
            car = true,
            move = true,
            combat = true,
        },
        anim = {
            scenario = "WORLD_HUMAN_WELDING"
        }
    })

    ClearPedTasksImmediately(cache.ped)

    local result = lib.callback.await(
        _e("server:builder:welding:weldPoint"), false,
        {
            lobbyId = client.lobby.id,
            pointIndex = pointIndex,
        })

    if result.success then
        Utils.notify(locale("welding.point_welded"), "success")

        if state.stepBlips["welding_" .. pointIndex] then
            RemoveBlip(state.stepBlips["welding_" .. pointIndex])
            state.stepBlips["welding_" .. pointIndex] = nil
        end

        state.markers[pointIndex] = nil
    elseif result.message then
        Utils.notify(result.message, "error")
    end

    state.isWelding = false
end

local function checkNearbyWeldingPoints()
    if state.isWelding then return end

    local currentTask = client.currentTask
    if not currentTask then return end
    local activeStep = currentTask.scenario.steps[currentTask.activeStepIndex]
    if not activeStep or not activeStep.points then return end

    local playerPed = cache.ped
    local playerCoords = GetEntityCoords(playerPed)

    local nearbyPoint = nil
    local closestDistance = 2.0

    for pointIndex, point in pairs(activeStep.points) do
        if not point.isWelded then
            local distance = #(vector3(point.coords.x, point.coords.y, point.coords.z) - playerCoords)
            if distance < closestDistance then
                nearbyPoint = pointIndex
                closestDistance = distance
            end
        end
    end

    if nearbyPoint then
        if not state.textUIShown then
            Utils.textUI(true, locale("welding.press_to_weld"))
            state.textUIShown = true
        end

        if IsControlJustReleased(0, 38) then -- E tuşu
            Utils.textUI(false)
            state.textUIShown = false
            weldPoint(nearbyPoint)
        end
    else
        if state.textUIShown then
            Utils.textUI(false)
            state.textUIShown = false
        end
    end
end

function WeldingClient.clear(triggeredByCompletedStep)
    if state.stepBlips then
        for _, blip in pairs(state.stepBlips) do
            if DoesBlipExist(blip) then
                RemoveBlip(blip)
            end
        end
        state.stepBlips = {}
    end

    if state.textUIShown then
        Utils.textUI(false)
        state.textUIShown = false
    end

    state.isWelding = false
    state.markers = {}

    if not triggeredByCompletedStep then
        __init_state__()
    end
end

function WeldingClient.init()
    local activeStepConfig = BuilderJobClient.getActiveStepConfig()
    if not activeStepConfig or not activeStepConfig.points then return end

    local points = activeStepConfig.points

    client.sendReactMessage("ui:setInfoBox", {
        progress = { current = 0, total = #points }
    })

    for pointIndex, point in pairs(points) do
        local blip = Utils.addBlip(point.coords, builderConfig.blips.point, pointIndex == 1)
        state.stepBlips["welding_" .. pointIndex] = blip

        if not point.isWelded then
            state.markers[pointIndex] = {
                coords = point.coords,
                active = true
            }
        end
    end

    Citizen.CreateThread(function()
        while state.markers and next(state.markers) do
            Citizen.Wait(0)

            for pointIndex, marker in pairs(state.markers) do
                if marker.active then
                    DrawMarker(
                        28,
                        marker.coords.x, marker.coords.y, marker.coords.z,
                        0.0, 0.0, 0.0,
                        0.0, 0.0, 0.0,
                        .1, .1, .1,
                        255, 0, 0, 150,
                        false, false, 2, true, nil, false
                    )
                end
            end

            checkNearbyWeldingPoints()
        end
    end)
end

RegisterNetEvent(_e("client:builder:welding:pointWelded"), function(data)
    if not data or not data.lobbyId or not data.pointIndex then
        return
    end
    if not client.lobby or client.lobby.id ~= data.lobbyId then
        return
    end

    local pointIndex = data.pointIndex

    if state.stepBlips["welding_" .. pointIndex] then
        RemoveBlip(state.stepBlips["welding_" .. pointIndex])
        state.stepBlips["welding_" .. pointIndex] = nil
    end

    local currentTask = client.currentTask
    if not currentTask then return end
    local activeStep = currentTask.scenario.steps[currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "welding" then return end

    activeStep.points[pointIndex].isWelded = true

    if state.markers[pointIndex] then
        state.markers[pointIndex] = nil
    end

    client.sendReactMessage("ui:incrementInfoBoxProgress", {
        value = 1,
    })
end)

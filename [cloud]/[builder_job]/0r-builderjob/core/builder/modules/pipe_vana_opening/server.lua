local lib = lib
local Utils = require("modules.utils.server")

PipeValveOpeningServer = {}

function PipeValveOpeningServer.clear(lobbyId)
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby.currentTask then return end

    local scenario = lobby.currentTask.scenario
    if not scenario then return end
    if not scenario.steps then return end

    for _, step in pairs(scenario.steps) do
        if step.key == "pipe_valve_opening" and step.valves then
            for _, valve in pairs(step.valves) do
                valve.openingBy = nil
                valve.isOpened = false
            end
        end
    end
end

lib.callback.register(_e("server:builder:pipe_valve_opening:openValve"), function(source, params)
    local lobbyId = params.lobbyId
    local valveIndex = params.valveIndex

    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return { success = false, message = "Lobby not found" } end

    if not lobby.currentTask then
        return { success = false, message = "No active task" }
    end

    local scenario = lobby.currentTask.scenario
    if not scenario then return { success = false, message = "No scenario found" } end

    local activeStep = scenario.steps[lobby.currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "pipe_valve_opening" then
        return { success = false, message = "Invalid step" }
    end

    local valve = activeStep.valves[valveIndex]
    if not valve then return { success = false, message = "Valve not found" } end

    if valve.isOpened then
        return { success = false, message = locale("pipe_valve_opening.valve_already_opened") }
    end

    valve.isOpened = true

    local allOpened = true
    for _, v in pairs(activeStep.valves) do
        if not v.isOpened then
            allOpened = false
            break
        end
    end

    for _, member in pairs(lobby.members) do
        TriggerClientEvent(_e("client:builder:pipe_valve_opening:valveOpened"), member.source, {
            lobbyId = lobbyId,
            valveIndex = valveIndex,
        })
    end

    Lobby.incMemberScore(lobbyId, source)

    if allOpened then
        BuilderJobServer.completeActiveStep(lobbyId)
    end

    return { success = true }
end)

lib.callback.register(_e("server:builder:pipe_valve_opening:canOpen"), function(source, params)
    local lobbyId = params.lobbyId
    local valveIndex = params.valveIndex

    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return { success = false, message = "Lobby not found" } end

    if not lobby.currentTask then
        return { success = false, message = "No active task" }
    end

    local scenario = lobby.currentTask.scenario
    if not scenario then return { success = false, message = "No scenario found" } end

    local activeStep = scenario.steps[lobby.currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "pipe_valve_opening" then
        return { success = false, message = "Invalid step" }
    end

    local valve = activeStep.valves[valveIndex]
    if not valve then return { success = false, message = "Valve not found" } end

    if valve.isOpened then
        return { success = false, message = locale("pipe_valve_opening.valve_already_opened") }
    end

    if valve.openingBy and valve.openingBy ~= source then
        local openingBy = Lobby.isPlayerInLobby(lobbyId, valve.openingBy) and valve.openingBy or nil
        if openingBy then
            return { success = false, message = locale("pipe_valve_opening.opening_in_progress") }
        else
            valve.openingBy = nil
        end
    end

    valve.openingBy = source

    return { success = true }
end)

RegisterNetEvent(_e("server:builder:pipe_valve_opening:cancelOpening"), function(params)
    local lobbyId = params.lobbyId
    local valveIndex = params.valveIndex

    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return end

    if not lobby.currentTask then
        return
    end

    local scenario = lobby.currentTask.scenario
    if not scenario then return end

    local activeStep = scenario.steps[lobby.currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "pipe_valve_opening" then
        return
    end

    local valve = activeStep.valves[valveIndex]
    if not valve then return end

    valve.openingBy = nil
end)

local lib = lib
local Utils = require("modules.utils.server")

WeldingServer = {}

function WeldingServer.clear(lobbyId)
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby.currentTask then return end

    local scenario = lobby.currentTask.scenario
    if not scenario then return end
    if not scenario.steps then return end

    for _, step in pairs(scenario.steps) do
        if step.key == "welding" and step.points then
            for _, point in pairs(step.points) do
                point.weldedBy = nil
                point.isWelded = false
            end
        end
    end
end

lib.callback.register(_e("server:builder:welding:weldPoint"), function(source, params)
    local lobbyId = params.lobbyId
    local pointIndex = params.pointIndex
    
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return { success = false, message = "Lobby not found" } end
    
    if not lobby.currentTask then
        return { success = false, message = "No active task" }
    end
    
    local scenario = lobby.currentTask.scenario
    if not scenario then return { success = false, message = "No scenario found" } end
    
    local activeStep = scenario.steps[lobby.currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "welding" then
        return { success = false, message = "Invalid step" }
    end
    
    local point = activeStep.points[pointIndex]
    if not point then return { success = false, message = "Point not found" } end
    
    if point.isWelded then
        return { success = false, message = "Point already welded" }
    end
    
    point.isWelded = true
    point.weldedBy = source
    
    local allWelded = true
    for _, p in pairs(activeStep.points) do
        if not p.isWelded then
            allWelded = false
            break
        end
    end
    
    for _, member in pairs(lobby.members) do
        TriggerClientEvent(_e("client:builder:welding:pointWelded"), member.source, {
            lobbyId = lobbyId,
            pointIndex = pointIndex,
        })
    end

    Lobby.incMemberScore(lobbyId, source)
    
    if allWelded then
        BuilderJobServer.completeActiveStep(lobbyId)
    end
    
    return { success = true }
end)
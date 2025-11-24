local lib = lib
local Utils = require("modules.utils.server")

RepairHydrantsServer = {}

function RepairHydrantsServer.clear(lobbyId)
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby.currentTask then return end

    local scenario = lobby.currentTask.scenario
    if not scenario then return end
    if not scenario.steps then return end

    for _, step in pairs(scenario.steps) do
        if step.key == "repair_hydrants" and step.hydrants then
            for _, hydrant in pairs(step.hydrants) do
                hydrant.repairedBy = nil
                hydrant.isRepaired = false
            end
        end
    end
end

lib.callback.register(_e("server:builder:repair_hydrants:repairHydrant"), function(source, params)
    local lobbyId = params.lobbyId
    local hydrantIndex = params.hydrantIndex
    
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return { success = false, message = "Lobby not found" } end
    
    if not lobby.currentTask then
        return { success = false, message = "No active task" }
    end
    
    local scenario = lobby.currentTask.scenario
    if not scenario then return { success = false, message = "No scenario found" } end
    
    local activeStep = scenario.steps[lobby.currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "repair_hydrants" then
        return { success = false, message = "Invalid step" }
    end
    
    local hydrant = activeStep.hydrants[hydrantIndex]
    if not hydrant then return { success = false, message = "Hydrant not found" } end
    
    if hydrant.isRepaired then
        return { success = false, message = "Hydrant already repaired" }
    end
    
    hydrant.isRepaired = true
    hydrant.repairedBy = source
    
    local allRepaired = true
    for _, h in pairs(activeStep.hydrants) do
        if not h.isRepaired then
            allRepaired = false
            break
        end
    end
    
    for _, member in pairs(lobby.members) do
        TriggerClientEvent(_e("client:builder:repair_hydrants:hydrantRepaired"), member.source, {
            lobbyId = lobbyId,
            hydrantIndex = hydrantIndex,
        })
    end

    Lobby.incMemberScore(lobbyId, source)
    
    if allRepaired then
        BuilderJobServer.completeActiveStep(lobbyId)
    end
    
    return { success = true }
end)
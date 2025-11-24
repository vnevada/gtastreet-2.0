local lib = lib
local Utils = require("modules.utils.server")

RepairElectricBoxServer = {}

function RepairElectricBoxServer.clear(lobbyId)
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby.currentTask then return end

    local scenario = lobby.currentTask.scenario
    if not scenario then return end
    if not scenario.steps then return end

    for _, step in pairs(scenario.steps) do
        if step.key == "repair_electric_box" and step.boxes then
            for _, box in pairs(step.boxes) do
                box.repairedBy = nil
                box.isRepaired = false
            end
        end
    end
end

lib.callback.register(_e("server:builder:repair_electric_box:repairElectricBox"), function(source, params)
    local lobbyId = params.lobbyId
    local boxIndex = params.boxIndex
    
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return { success = false, message = "Lobby not found" } end
    
    if not lobby.currentTask then
        return { success = false, message = "No active task" }
    end
    
    local scenario = lobby.currentTask.scenario
    if not scenario then return { success = false, message = "No scenario found" } end
    
    local activeStep = scenario.steps[lobby.currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "repair_electric_box" then
        return { success = false, message = "Invalid step" }
    end
    
    local box = activeStep.boxes[boxIndex]
    if not box then return { success = false, message = "Electric box not found" } end
    
    if box.isRepaired then
        return { success = false, message = "Electric box already repaired" }
    end
    
    box.isRepaired = true
    box.repairedBy = source
    
    local allRepaired = true
    for _, b in pairs(activeStep.boxes) do
        if not b.isRepaired then
            allRepaired = false
            break
        end
    end
    
    for _, member in pairs(lobby.members) do
        TriggerClientEvent(_e("client:builder:repair_electric_box:electricBoxRepaired"), member.source, {
            lobbyId = lobbyId,
            boxIndex = boxIndex,
        })
    end

    Lobby.incMemberScore(lobbyId, source)
    
    if allRepaired then
        BuilderJobServer.completeActiveStep(lobbyId)
    end
    
    return { success = true }
end)
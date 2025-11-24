local lib = lib
local Utils = require("modules.utils.server")

BrokenBridgeRepairServer = {}

function BrokenBridgeRepairServer.clear(lobbyId)
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby.currentTask then return end

    local scenario = lobby.currentTask.scenario
    if not scenario then return end
    if not scenario.steps then return end

    for _, step in pairs(scenario.steps) do
        if step.key == "broken_bridge_repair" then
            if step.objects then
                for _, objectPoint in pairs(step.objects) do
                    if objectPoint.netId then
                        Utils.deleteNetworkedObject(objectPoint.netId)
                    end
                    objectPoint.netId = nil
                    objectPoint.isPlaced = false
                    objectPoint.placingBy = nil
                end
            end

            if step.finalObjectNetId then
                Utils.deleteNetworkedObject(step.finalObjectNetId)
                step.finalObjectNetId = nil
            end
        end
    end
end

lib.callback.register(_e("server:builder:broken_bridge_repair:placeObject"), function(source, params)
    local lobbyId = params.lobbyId
    local objectPointIndex = params.objectPointIndex
    local objectNetId = params.objectNetId

    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return false end
    if not lobby.currentTask then return false end

    local scenario = lobby.currentTask.scenario
    if not scenario then return false end

    local activeStep = scenario.steps[lobby.currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "broken_bridge_repair" then
        return false
    end

    local objectPoint = activeStep.objects[objectPointIndex]
    if not objectPoint then return false end

    if objectPoint.isPlaced then
        if objectNetId then Utils.deleteNetworkedObject(objectNetId) end
        return false
    end

    objectPoint.netId = objectNetId
    objectPoint.isPlaced = true
    objectPoint.placedBy = source

    local allPlaced = true
    for _, ep in pairs(activeStep.objects) do
        if not ep.isPlaced then
            allPlaced = false
            break
        end
    end

    for _, member in pairs(lobby.members) do
        TriggerClientEvent(_e("client:builder:broken_bridge_repair:objectPointPlaced"), member.source, {
            lobbyId = lobbyId,
            objectPointIndex = objectPointIndex,
            objectNetId = objectNetId,
            allPlaced = allPlaced,
            placedBy = source,
        })
    end

    Lobby.incMemberScore(lobbyId, source)

    return true
end)

lib.callback.register(_e("server:builder:broken_bridge_repair:clearPlacedObjects"), function(source, params)
    local lobbyId = params.lobbyId

    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return false end
    if not lobby.currentTask then return false end

    local scenario = lobby.currentTask.scenario
    if not scenario then return false end

    local activeStep = scenario.steps[lobby.currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "broken_bridge_repair" then
        return false
    end

    if activeStep.objects then
        for _, objectPoint in pairs(activeStep.objects) do
            if objectPoint.netId then
                Utils.deleteNetworkedObject(objectPoint.netId)
                objectPoint.netId = nil
            end
        end
    end

    return true
end)

lib.callback.register(_e("server:builder:broken_bridge_repair:placeFinalObject"), function(source, params)
    local lobbyId = params.lobbyId
    local finalObjectNetId = params.finalObjectNetId

    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return false end
    if not lobby.currentTask then return false end

    local scenario = lobby.currentTask.scenario
    if not scenario then return false end

    local activeStep = scenario.steps[lobby.currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "broken_bridge_repair" then
        return false
    end

    activeStep.finalObjectNetId = finalObjectNetId

    BuilderJobServer.completeActiveStep(lobbyId)

    return true
end)

lib.callback.register(_e("server:builder:broken_bridge_repair:canPlaceObject"), function(source, params)
    local lobbyId = params.lobbyId
    local objectPointIndex = params.objectPointIndex

    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return { success = false, message = "Lobby not found" } end
    if not lobby.currentTask then return { success = false, message = "No active task" } end

    local scenario = lobby.currentTask.scenario
    if not scenario then return { success = false, message = "No scenario found" } end

    local activeStep = scenario.steps[lobby.currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "broken_bridge_repair" then
        return { success = false, message = "Invalid step" }
    end

    local objectPoint = activeStep.objects[objectPointIndex]
    if not objectPoint then return { success = false, message = "Object point not found" } end

    if objectPoint.isPlaced then
        return { success = false, message = locale("broken_bridge_repair.object_point_already_placed") }
    end

    if objectPoint.placingBy and objectPoint.placingBy ~= source then
        local placingBy = Lobby.isPlayerInLobby(objectPoint.placingBy) and objectPoint.placingBy or nil
        if placingBy then
            return { success = false, message = locale("broken_bridge_repair.object_point_being_placed") }
        else
            objectPoint.placingBy = nil
        end
    end

    objectPoint.placingBy = source

    return { success = true }
end)

RegisterNetEvent(_e("server:builder:broken_bridge_repair:cancelPlacement"), function(params)
    local lobbyId = params.lobbyId
    local objectPointIndex = params.objectPointIndex

    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return end
    if not lobby.currentTask then return end

    local scenario = lobby.currentTask.scenario
    if not scenario then return end

    local activeStep = scenario.steps[lobby.currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "broken_bridge_repair" then
        return
    end

    local objectPoint = activeStep.objects[objectPointIndex]
    if not objectPoint then return end

    objectPoint.placingBy = nil
end)

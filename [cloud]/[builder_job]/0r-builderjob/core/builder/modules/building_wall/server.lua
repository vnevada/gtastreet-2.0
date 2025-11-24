local lib = lib
local Utils = require("modules.utils.server")

BuildingWallServer = {}

function BuildingWallServer.clear(lobbyId)
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby.currentTask then return end

    local scenario = lobby.currentTask.scenario
    if not scenario then return end
    if not scenario.steps then return end

    for _, step in pairs(scenario.steps) do
        if step.key == "building_wall" then
            if step.wallPanels then
                for _, wallPanel in ipairs(step.wallPanels) do
                    if wallPanel.netId then
                        Utils.deleteNetworkedObject(wallPanel.netId)
                    end
                    wallPanel.netId = nil
                    wallPanel.isPlaced = false
                    wallPanel.placingBy = nil
                    wallPanel.placedBy = nil
                end
            end
        end
    end
end

lib.callback.register(_e("server:builder:building_wall:placeWallPanel"), function(source, params)
    local lobbyId = params.lobbyId
    local wallPanelIndex = params.wallPanelIndex
    local objectNetId = params.objectNetId

    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return false end
    if not lobby.currentTask then return false end

    local scenario = lobby.currentTask.scenario
    if not scenario then return false end

    local activeStep = scenario.steps[lobby.currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "building_wall" then
        return false
    end

    local wallPanel = activeStep.wallPanels[wallPanelIndex]
    if not wallPanel then return false end
    if wallPanel.isPlaced then
        if objectNetId then Utils.deleteNetworkedObject(objectNetId) end
        return false
    end

    wallPanel.netId = objectNetId
    wallPanel.isPlaced = true
    wallPanel.placedBy = source

    local allPlaced = true
    for _, panel in ipairs(activeStep.wallPanels) do
        if not panel.isPlaced then
            allPlaced = false
            break
        end
    end

    for _, member in pairs(lobby.members) do
        TriggerClientEvent(_e("client:builder:building_wall:wallPanelPlaced"), member.source, {
            lobbyId = lobbyId,
            wallPanelIndex = wallPanelIndex,
            objectNetId = objectNetId,
        })
    end

    Lobby.incMemberScore(lobbyId, source)

    if allPlaced then
        BuilderJobServer.completeActiveStep(lobbyId)
    end

    return true
end)

lib.callback.register(_e("server:builder:building_wall:canPlaceWallPanel"), function(source, params)
    local lobbyId = params.lobbyId
    local wallPanelIndex = params.wallPanelIndex

    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return { success = false } end
    if not lobby.currentTask then return { success = false } end

    local scenario = lobby.currentTask.scenario
    if not scenario then return { success = false } end

    local activeStep = scenario.steps[lobby.currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "building_wall" then
        return { success = false }
    end

    local wallPanel = activeStep.wallPanels[wallPanelIndex]
    if not wallPanel then return { success = false } end

    if wallPanel.isPlaced then return { success = false } end

    if wallPanel.placingBy and wallPanel.placingBy ~= source then
        local placingBy = Lobby.isPlayerInLobby(wallPanel.placingBy) and wallPanel.placingBy or nil
        if placingBy then
            return { success = false, message = locale("building_wall.panel_already_being_placed") }
        else
            wallPanel.placingBy = nil
        end
    end

    wallPanel.placingBy = source

    return { success = true }
end)

RegisterNetEvent(_e("server:builder:building_wall:cancelPlacement"), function(params)
    local lobbyId = params.lobbyId
    local wallPanelIndex = params.wallPanelIndex

    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return end
    if not lobby.currentTask then return end
    local scenario = lobby.currentTask.scenario
    if not scenario then return end

    local activeStep = scenario.steps[lobby.currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "building_wall" then
        return
    end

    local wallPanel = activeStep.wallPanels[wallPanelIndex]
    if not wallPanel then return end

    wallPanel.placingBy = nil
end)

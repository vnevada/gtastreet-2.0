local lib = lib
local Utils = require("modules.utils.server")

ObjectPlacementServer = {}

local function findAvailableObjectPoint(activeStep, lobby, playerCoords, playerId)
    local availableObjectPoint = {
        index = nil,
        objectPoint = nil
    }

    for index, objectPoint in pairs(activeStep.objects) do
        if not objectPoint.isPlaced and not objectPoint.placingBy then
            local distance = #(playerCoords - vector3(objectPoint.coords.x, objectPoint.coords.y, objectPoint.coords.z))
            if distance <= 50.0 then
                availableObjectPoint.index = index
                availableObjectPoint.objectPoint = objectPoint
                break
            end
        end
    end

    if not availableObjectPoint.index then
        local lobbyMembers = {}
        for _, member in pairs(lobby.members) do
            lobbyMembers[member.source] = true
        end

        local cleaned = false
        for _, objectPoint in pairs(activeStep.objects) do
            if objectPoint.placingBy and not lobbyMembers[objectPoint.placingBy] then
                objectPoint.placingBy = nil
                cleaned = true
            elseif objectPoint.placingBy and objectPoint.placingBy == playerId then
                objectPoint.placingBy = nil
                cleaned = true
                break
            end
        end

        if cleaned then
            for index, objectPoint in pairs(activeStep.objects) do
                if not objectPoint.isPlaced and not objectPoint.placingBy then
                    local distance = #(playerCoords - vector3(objectPoint.coords.x, objectPoint.coords.y, objectPoint.coords.z))
                    if distance <= 50.0 then
                        availableObjectPoint.index = index
                        availableObjectPoint.objectPoint = objectPoint
                        break
                    end
                end
            end
        end
    end

    return availableObjectPoint
end

function ObjectPlacementServer.clear(lobbyId)
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby.currentTask then return end

    local scenario = lobby.currentTask.scenario
    if not scenario then return end
    if not scenario.steps then return end

    for _, step in pairs(scenario.steps) do
        if step.key == "object_placement" and step.objects then
            for _, objectPoint in pairs(step.objects) do
                if objectPoint.netId then
                    Utils.deleteNetworkedObject(objectPoint.netId)
                end
                objectPoint.netId = nil
                objectPoint.isPlaced = false
                objectPoint.placedBy = nil
                objectPoint.placingBy = nil
            end
        end
    end
end

lib.callback.register(_e("server:builder:object_placement:getAvailableObjectPoint"), function(source, params)
    local lobbyId = params.lobbyId
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return nil end

    if not lobby.currentTask then
        return nil
    end

    local scenario = lobby.currentTask.scenario
    if not scenario then return nil end

    local activeStep = scenario.steps[lobby.currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "object_placement" then
        return nil
    end

    local playerPed = GetPlayerPed(source)
    local playerCoords = GetEntityCoords(playerPed)

    local availableObjectPoint = findAvailableObjectPoint(activeStep, lobby, playerCoords, source)
    if not availableObjectPoint.index then
        return nil, nil, locale("object_placement.no_available_object_point")
    end

    activeStep.objects[availableObjectPoint.index].placingBy = source

    return availableObjectPoint.index, availableObjectPoint.objectPoint
end)

lib.callback.register(_e("server:builder:object_placement:placeObject"), function(source, params)
    local lobbyId = params.lobbyId
    local objectPointIndex = params.objectPointIndex
    local objectNetId = params.objectNetId

    local resultState = true

    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return false end
    if not lobby.currentTask then return false end

    local scenario = lobby.currentTask.scenario
    if not scenario then return false end

    local activeStep = scenario.steps[lobby.currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "object_placement" then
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
    objectPoint.placingBy = nil

    local allPlaced = true
    for _, ep in pairs(activeStep.objects) do
        if not ep.isPlaced then
            allPlaced = false
            break
        end
    end

    for _, member in pairs(lobby.members) do
        TriggerClientEvent(_e("client:builder:object_placement:objectPointPlaced"), member.source, {
            lobbyId = lobbyId,
            objectPointIndex = objectPointIndex,
            objectNetId = objectNetId,
        })
    end

    Lobby.incMemberScore(lobbyId, source)

    if allPlaced then
        BuilderJobServer.completeActiveStep(lobbyId)
    end

    return true
end)

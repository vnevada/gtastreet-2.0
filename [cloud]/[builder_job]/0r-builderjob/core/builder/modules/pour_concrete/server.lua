local Utils = require "modules.utils.server"

PourConcreteServer = {}

local function validateLobbyAndTask(lobbyId)
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby or not lobby.currentTask then
        return nil, nil
    end

    local scenario = lobby.currentTask.scenario
    if not scenario then
        return nil, nil
    end

    local activeStep = scenario.steps[lobby.currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "pour_concrete" then
        return nil, nil
    end

    return lobby, activeStep
end

local function checkAllZonesCompletion(zones)
    for _, zone in pairs(zones) do
        if not zone.done then
            return false
        end
    end
    return true
end

local function broadcastZonePoured(lobby, data)
    for _, member in pairs(lobby.members) do
        TriggerClientEvent(_e("client:builder:pour_concrete:zoneConcretePoured"), member.source, data)
    end
end

local function broadcastPouringStart(lobby, data)
    for _, member in pairs(lobby.members) do
        TriggerClientEvent(_e("client:builder:pour_concrete:startPouring"), member.source, data)
    end
end

local function broadcastPouringStop(lobby, data)
    for _, member in pairs(lobby.members) do
        TriggerClientEvent(_e("client:builder:pour_concrete:stopPouring"), member.source, data)
    end
end

function PourConcreteServer.clear(lobbyId)
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby.currentTask then return end

    local scenario = lobby.currentTask.scenario
    if not scenario then return end
    if not scenario.steps then return end

    for _, step in pairs(scenario.steps) do
        if step.key == "pour_concrete" and step.asphaltObjects then
            for _, asphalt in pairs(step.asphaltObjects) do
                Utils.deleteNetworkedObject(asphalt.netId)
            end
            step.asphaltObjects = nil
        end
    end
end

lib.callback.register(_e("server:builder:pour_concrete:pourConcrete"), function(source, params)
    local lobbyId = params.lobbyId
    local zoneIndex = params.zoneIndex

    local lobby, activeStep = validateLobbyAndTask(lobbyId)
    if not lobby then
        return { success = false, message = "Invalid lobby or task" }
    end

    local zone = activeStep.zones and activeStep.zones[zoneIndex]
    if not zone then
        return { success = false, message = "Invalid zone" }
    end

    if zone.done then
        return { success = false, message = locale("pour_concrete.already_poured") }
    end

    zone.done = true

    local areAllZonesCompleted = checkAllZonesCompletion(activeStep.zones)

    broadcastZonePoured(lobby, {
        lobbyId = lobbyId,
        zoneIndex = zoneIndex,
        isZoneCompleted = true,
        areAllZonesCompleted = areAllZonesCompleted,
    })

    Lobby.incMemberScore(lobbyId, source)

    if areAllZonesCompleted then
        BuilderJobServer.completeActiveStep(lobbyId)
    end

    return {
        success = true,
        isZoneCompleted = true,
        areAllZonesCompleted = areAllZonesCompleted
    }
end)

lib.callback.register(_e("server:builder:pour_concrete:registerAsphaltObject"), function(source, params)
    local lobbyId = params.lobbyId
    local asphaltObjectNetId = params.asphaltObjectNetId

    local lobby, activeStep = validateLobbyAndTask(lobbyId)
    if not lobby then
        return false
    end

    local asphaltObject = {
        netId = asphaltObjectNetId,
        createdAt = os.time()
    }

    activeStep.asphaltObjects = activeStep.asphaltObjects or {}
    table.insert(activeStep.asphaltObjects, asphaltObject)

    return true
end)

lib.callback.register(_e("server:builder:pour_concrete:startPouring"), function(source, params)
    local lobbyId = params.lobbyId
    local zoneIndex = params.zoneIndex
    local vehicleNetId = params.vehicleNetId

    local lobby, activeStep = validateLobbyAndTask(lobbyId)
    if not lobby then
        return { success = false, message = "Invalid lobby or task" }
    end

    broadcastPouringStart(lobby, {
        lobbyId = lobbyId,
        zoneIndex = zoneIndex,
        vehicleNetId = vehicleNetId,
        playerSource = source
    })

    return { success = true }
end)

lib.callback.register(_e("server:builder:pour_concrete:stopPouring"), function(source, params)
    local lobbyId = params.lobbyId
    local zoneIndex = params.zoneIndex
    local vehicleNetId = params.vehicleNetId

    local lobby, activeStep = validateLobbyAndTask(lobbyId)
    if not lobby then
        return { success = false, message = "Invalid lobby or task" }
    end

    -- Tüm ekip üyelerine pouring durduğunu bildir
    broadcastPouringStop(lobby, {
        lobbyId = lobbyId,
        zoneIndex = zoneIndex,
        vehicleNetId = vehicleNetId,
        playerSource = source
    })

    return { success = true }
end)

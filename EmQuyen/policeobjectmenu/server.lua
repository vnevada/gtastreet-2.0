local placedObjects = {}

RegisterNetEvent("policeobj:registerObject", function(model, coords, heading, netId)
    local src = source
    table.insert(placedObjects, {
        model = model,
        coords = coords,
        heading = heading,
        netId = netId,
        owner = src
    })
end)

RegisterNetEvent("policeobj:requestDeleteObject", function(netId)
    local src = source
    for i, obj in ipairs(placedObjects) do
        if obj.netId == netId and obj.owner == src then
            table.remove(placedObjects, i)
            TriggerClientEvent("policeobj:deleteObjectForAll", -1, netId)
            break
        end
    end
end)

AddEventHandler("playerJoining", function(playerId)
    for _, obj in ipairs(placedObjects) do
        TriggerClientEvent("policeobj:spawnObjectForAll", playerId, obj.model, obj.coords, obj.heading)
    end
end)


RegisterNetEvent('peuren_deliveries:server:CreateInteraction', function(id, type, netId, data)
    lib.Groups.SendEvent(source, id, 'peuren_deliveries:client:CreateInteraction', { id = id, type = type, netId = netId, data = data })
end)

RegisterNetEvent('peuren_deliveries:server:RemoveInteraction', function(id, type, netId)
    lib.Groups.SendEvent(source, id, 'peuren_deliveries:client:RemoveInteraction', { id = id, type = type, netId = netId })
end)
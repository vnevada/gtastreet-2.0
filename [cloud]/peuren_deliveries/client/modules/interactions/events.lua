---Event that is sent from the server side, ment to create new interaction for a group
---@param data any
RegisterNetEvent('peuren_deliveries:client:CreateInteraction', function(data)
    Interactions.Set[data.type](data.id, data.netId, data.data)
end)

---Event that is sent from the server side, ment to delete a given interaction
---@param data any
RegisterNetEvent('peuren_deliveries:client:RemoveInteraction', function(data)
    Interactions.Remove[data.type](data.id, data.netId, data.data)
end)
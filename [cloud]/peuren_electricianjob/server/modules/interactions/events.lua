---@param id string
---@param type string
---@param netId number
---@param data table
RegisterNetEvent('peuren_electricianjob:server:CreateInteraction', function(id, type, netId, data)
    lib.Groups.SendEvent(source, id, 'peuren_electricianjob:client:CreateInteraction', {
        id = id,
        type = type,
        netId = netId,
        data = data
    })
end)

---@param id string
---@param type string
---@param netId number
---@param data table
RegisterNetEvent('peuren_electricianjob:server:RemoveInteraction', function(id, type, netId, data)
    lib.Groups.SendEvent(source, id, 'peuren_electricianjob:client:RemoveInteraction', {
        id = id,
        type = type,
        netId = netId,
        data = data
    })
end)
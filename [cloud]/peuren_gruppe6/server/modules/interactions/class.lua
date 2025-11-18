Interactions = {
    Register = function(id, type, netId, data)
        if not id or not type then return end
        lib.Groups.SendEvent(id, 'peuren_gruppe6:client:CreateInteraction', { id = id, type = type, netId = netId, data = data })
    end,
    
    Delete = function(id, type, netId, data)
        if not id or not type then return end
        lib.Groups.SendEvent(id, 'peuren_gruppe6:client:RemoveInteraction', { id = id, type = type, netId = netId, data = data })
    end
}
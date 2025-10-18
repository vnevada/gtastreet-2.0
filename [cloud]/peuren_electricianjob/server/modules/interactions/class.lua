Interactions = {
    ---@param id string
    ---@param type string
    ---@param netId number
    ---@param data table
    ---@return nil
    Register = function(id, type, netId, data)
        if not id or not type then return end
        lib.Groups.SendEvent(id, 'peuren_electricianjob:client:CreateInteraction', { id = id, type = type, netId = netId, data = data })
    end,
    
    ---@param id string
    ---@param type string
    ---@param netId number
    ---@param data table
    ---@return nil
    Delete = function(id, type, netId, data)
        if not id or not type then return end
        lib.Groups.SendEvent(id, 'peuren_electricianjob:client:RemoveInteraction', { id = id, type = type, netId = netId, data = data })
    end
}
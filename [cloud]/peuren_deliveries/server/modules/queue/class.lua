Queue = {
    Active = {},
    Pending = {},

    Add = function(groupId)
        if not groupId then return false end
        
        if not Queue.Pending[groupId] then
            Queue.Pending[groupId] = true
            Queue.ProcessNext()
        end
        
        return true
    end,

    Remove = function(groupId)
        Queue.Active[groupId] = nil
        Queue.Pending[groupId] = nil
        Queue.ProcessNext()
    end,

    ProcessNext = function()
        if #Queue.Active >= Config.MaxConcurrentStarts then return end

        for groupId, _ in pairs(Queue.Pending) do
            if not Queue.Active[groupId] then
                Queue.Active[groupId] = {
                    startTime = os.time(),
                    vehicleSpawned = false
                }
                Queue.Pending[groupId] = nil
                
                local group = lib.Groups.Get(nil, groupId)
                if group then
                    for _, player in pairs(group.players) do
                        TriggerClientEvent('peuren_deliveries:client:StartJob', player.source, group)
                    end
                end
                break
            end
        end
    end,

    SetVehicleSpawned = function(groupId)
        if Queue.Active[groupId] then
            Queue.Active[groupId].vehicleSpawned = true
            Queue.Remove(groupId)
        end
    end
}

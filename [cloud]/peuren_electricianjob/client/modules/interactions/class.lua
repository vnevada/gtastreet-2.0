Interactions = {
    Data = {},
    
    Set = {
        ['vehicle'] = function(id, netId, bedNetId)
            if not id or not netId or not bedNetId then return end

            lib.Target.AddNetworkedEntity(netId, {
                {
                    name = lib.Locale("vehicle_toolbox_interact"),
                    label = lib.Locale("vehicle_toolbox_interact"),
                    icon = 'fas fa-box-open',
                    canInteract = function()
                        if not Cache.Get(id, 'carrying') then return true end
                        return not Cache.Get(id, 'carrying').state
                    end,
                    onSelect = function(entity)
                        Vehicle.OpenToolBoxMenu(entity)
                    end,
                },
                {
                    name = lib.Locale("vehicle_toolbox_return_interact"),
                    label = lib.Locale("vehicle_toolbox_return_interact"),
                    icon = 'fas fa-box-open',
                    canInteract = function()
                        if not Cache.Get(id, 'carrying') then return end
                        return Cache.Get(id, 'carrying').state
                    end,
                    onSelect = function(entity)
                        local tool = Cache.Get(id, 'carrying').tool
                        if not tool then return end

                        Entity(entity).state:set(tool, false, true)
                        Cache.Set(id, 'carrying', { state = false, entity = nil, tool = nil })
                    end,
                },
            }, 2)
        end,
    },

    Remove = {
        ['vehicle'] = function(id, netId, data)
            lib.Target.RemoveEntityZone(netId, {
                lib.Locale("vehicle_toolbox_interact"),
                lib.Locale("vehicle_toolbox_return_interact"),
            })
        end,
    },

    Register = function(id, type, netId, data)
        if not id or not type then return end
        TriggerServerEvent('peuren_electricianjob:server:CreateInteraction', id, type, netId, data or {})
    end,
    
    Delete = function(id, type, netId, data)
        if not id or not type then return end
        TriggerServerEvent('peuren_electricianjob:server:RemoveInteraction', id, type, netId, data)
    end
}
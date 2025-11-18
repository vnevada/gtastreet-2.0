Interactions = {
    Data = {},
    
    Set = {
        ['vehicle'] = function(id, netId, data)
            local bones = {}
            local taking = false

            for _, bone in pairs(data.cargo.trunkBones) do
                bones[#bones + 1] = "door_"..bone
                bones[#bones + 1] = "seat_"..bone
            end

            lib.Target.AddBone(bones, {
                {
                    name = lib.Locale("interaction_take_bag"),
                    label = lib.Locale("interaction_take_bag"),
                    bones = bones,
                    icon = 'fas fa-hand-holding',
                    canInteract = function(entity)
                        local veh = NetworkGetEntityFromNetworkId(netId)
                        if veh ~= entity then return end
                        if not Cache.Get(id, 'carrying') then return true end
                        return not Cache.Get(id, 'carrying').state and not taking
                    end,
                    onSelect = function(entity)
                        if taking then return end
                        taking = true
                        Vehicle.TakeCargo(id, entity, data.cargo)
                        taking = false
                    end
                },
                {
                    name = lib.Locale("interaction_place_bag"),
                    label = lib.Locale("interaction_place_bag"),
                    bones = bones,
                    icon = 'fas fa-truck-ramp-box',
                    canInteract = function(entity)
                        local veh = NetworkGetEntityFromNetworkId(netId)
                        if veh ~= entity then return end
                        if not Cache.Get(id, 'carrying') then return end
                        return Cache.Get(id, 'carrying').state and not taking
                    end,
                    onSelect = function(entity)
                        if taking then return end
                        taking = true
                        Vehicle.PlaceCargo(id, entity, data.cargo)
                        taking = false
                    end
                },
            }, 1.2)
        end,

        ['pickup'] = function(id, ped, data)
            if not DoesEntityExist(ped) then
                print('Failed to get ped entity for pickup interaction, ped:', ped)
                return
            end

            Entity(ped).state:set('busy', false, true)
            lib.Target.AddEntity(ped, {
                {
                    name = lib.Locale("interaction_take_money"),
                    icon = 'fas fa-handshake',
                    label = lib.Locale("interaction_take_money"),
                    canInteract = function()
                        if Entity(ped).state.busy then return false end
                        local carrying = Cache.Get(id, 'carrying')
                        
                        if not carrying then return true end
                        return not carrying.state and not carrying.pickedUp
                    end,
                    onSelect = function(entity)
                        if not Jobs.Data.args or Entity(entity).state.busy then return end

                        Wait(math.random(100, 250))

                        local result = Tasks.Get(id, 'contract')
                        if not result then return end

                        Entity(entity).state:set('busy', true, true)
                        Tasks.AddProgress(id, 'contract', 1)

                        Cache.Set(id, 'carrying', { state = true, type = 'bag', pickedUp = true })
                        Props.CarryingThread()

                        Entity(entity).state:set('busy', false, true)
                    end,
                }
            }, 2)
        end,

        ['deliver'] = function(id, ped, data)
            if not DoesEntityExist(ped) then
                print('Failed to get ped entity for deliver interaction, netId:', netId)
                return
            end

            Entity(ped).state:set('busy', false, true)
            lib.Target.AddEntity(ped, {
                {
                    name = lib.Locale("interaction_deliver_money"),
                    icon = 'fas fa-handshake',
                    label = lib.Locale("interaction_deliver_money"),
                    canInteract = function()
                        if Entity(ped).state.busy then return false end
                        if not Cache.Get(id, 'carrying') then return false end
                        return Cache.Get(id, 'carrying').state
                    end,
                    onSelect = function(entity)
                        if not Jobs.Data.args or Entity(entity).state.busy then return end

                        Wait(math.random(100, 250))

                        local result = Tasks.Get(id, 'contract')
                        if not result then return end
                        
                        Tasks.AddProgress(id, 'contract', 1)
                        Entity(entity).state:set('busy', true, true)
                        local cargo = Config.Contracts[Jobs.Data.args.job].bag
                        local playerPed = PlayerPedId()

                        Cache.Set(id, 'carrying', { state = false, entity = nil, netId = nil, pickedUp = false })
                        
                        Utils.LoadAnimDict("veh@common@motorbike@low@ps")
                        TaskPlayAnim(playerPed, "veh@common@motorbike@low@ps", "pickup", 2.0, 2.0, -1, 51, 0, false, false, false)
                        Wait(500)
                        ClearPedTasks(playerPed)

                        local item = Config.Contracts[Jobs.Data.args.job].bag.item
                        if item then
                            Utils.RemoveBag()
                        elseif cargo.clothing then
                            local clohting = IsPedMale(playerPed) and cargo.clothing.male or cargo.clothing.female
                            SetPedComponentVariation(playerPed, clohting.id, 0, 0, 0)
                        end

                        Entity(entity).state:set('busy', false, true)
                    end,
                }
            }, 2)
        end,

        ['trolley'] = function(id, netId, data)
            local trolley = NetworkGetEntityFromNetworkId(netId)

            lib.Target.AddEntity(netId, {
                {
                    name = lib.Locale("interaction_take_money"),
                    icon = 'fas fa-handshake',
                    label = lib.Locale("interaction_take_money"),
                    canInteract = function()
                        if not Cache.Get(id, 'carrying') then return end
                        return Cache.Get(id, 'carrying').state and not Entity(trolley).state.busy
                    end,
                    onSelect = function(entity)
                        Entity(trolley).state.opened = true
                        Utils.TakeFromTrolley(entity)
                        Tasks.AddProgress(id, 'pickup', 1)
                        Entity(trolley).state.opened = false
                    end,
                }
            }, 2)
        end,

        ['bag'] = function(id, netId, data)
            lib.Target.AddEntity(netId, {
                {
                    name = lib.Locale("interaction_pickup"),
                    label = lib.Locale("interaction_pickup"),
                    icon = 'fas fa-box',
                    canInteract = function()
                        if not Cache.Get(id, 'carrying') then return true end
                        return not Cache.Get(id, 'carrying').state
                    end,
                    onSelect = function(entity)
                        local job = Jobs.Data
                        if not next(job) then return end

                        if job.args.job == 'vault' then
                            Tasks.AddProgress(id, 'contract', 1)
                        end

                        Props.CarryingThread(entity)
                    end
                }
            }, 2)
        end,

        ['container'] = function(id, container, data)
            local netId = NetworkGetNetworkIdFromEntity(container)
            lib.Target.AddEntity({ data.leftDoor, data.rightDoor }, {
                {
                    name = lib.Locale("interaction_open_container"),
                    label = lib.Locale("interaction_open_container"),
                    icon = 'fas fa-hand-holding',
                    canInteract = function()
                        return not Entity(container).state.opened and not Entity(container).state.opening
                    end,
                    onSelect = function()
                        TriggerServerEvent('peuren_gruppe6:toggleContainerDoors', netId, true)
                    end
                },
                {
                    name = lib.Locale("interaction_close_container"),
                    label = lib.Locale("interaction_close_container"),
                    icon = 'fas fa-truck-ramp-box',
                    canInteract = function()
                        return Entity(container).state.opened and not Entity(container).state.opening
                    end,
                    onSelect = function()
                        TriggerServerEvent('peuren_gruppe6:toggleContainerDoors', netId, false)
                    end
                }
            }, 2)
        end,

        ['money_crate'] = function(id, netId, container)
            lib.Target.AddEntity(netId, {
                {
                    name = lib.Locale("interaction_pickup"),
                    label = lib.Locale("interaction_pickup"),
                    icon = 'fas fa-box',
                    canInteract = function()
                        if not Cache.Get(id, 'carrying') then return true end
                        return not Cache.Get(id, 'carrying').state
                    end,
                    onSelect = function(entity)
                        local cargo = Entity(container).state.cargo
                        if not cargo then return end

                        Props.CarryingThread()
                        Cache.Set(id, 'carrying', { state = true, type = 'bag', pickedUp = true })
                        Tasks.AddProgress(id, 'contract', 1)

                        cargo[#cargo] = nil

                        local containerNetId = NetworkGetNetworkIdFromEntity(container)
                        Entity(container).state:set('cargo', cargo, true)
                        TriggerServerEvent('peuren_gruppe6:updateContainerState', containerNetId, cargo)
                    end
                }
            }, 2)
        end,
    },

    Remove = {
        ['pickup'] = function(id, netId, data)
            lib.Target.RemoveEntityZone(netId, lib.Locale("interaction_take_money"))
        end,

        ['deliver'] = function(id, netId, data)
            lib.Target.RemoveEntityZone(netId, lib.Locale("interaction_deliver_money"))
        end,

        ['trolley'] = function(id, netId, data)
            lib.Target.RemoveEntityZone(netId, lib.Locale("interaction_take_money"))
        end,

        ['money_crate'] = function(id, netId, data)
            lib.Target.RemoveEntityZone(netId, lib.Locale("interaction_pickup"))
        end,

        ['container'] = function(id, netId, data)
            for _,door in pairs(data) do
                lib.Target.RemoveEntityZone(door, {
                    lib.Locale("interaction_open_container"),
                    lib.Locale("interaction_close_container")
                })
            end
        end,
    },

    Register = function(id, type, netId, data)
        if not id or not type then return end
        TriggerServerEvent('peuren_gruppe6:server:CreateInteraction', id, type, netId, data)
    end,
    
    Delete = function(id, type, netId, data)
        if not id or not type then return end
        TriggerServerEvent('peuren_gruppe6:server:RemoveInteraction', id, type, netId, data)
    end
}
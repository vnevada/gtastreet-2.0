Interactions = {
    Data = {},
    
    Set = {
        ['pallet'] = function(id, netId, data)
            lib.Target.AddNetworkedEntity(netId, {
                {
                    name = 'pallet:move',
                    label = lib.Locale("interaction_move_pallet"),
                    icon = 'fas fa-hands-holding',
                    canInteract = function()
                        if not Cache.Get(id, 'carrying') then return true end
                        return not Cache.Get(id, 'carrying').state
                    end,
                    onSelect = function(entity)
                        Props.MovePallet(id, entity)
                    end
                },
                {
                    name = 'pallet:take:package',
                    label = lib.Locale("interaction_take_package"),
                    icon = 'fas fa-box',
                    canInteract = function()
                        if not Cache.Get(id, 'carrying') then return true end
                        return not Cache.Get(id, 'carrying').state
                    end,
                    onSelect = function(entity)
                        Props.TakePackage(id, entity)
                    end
                },
            }, 2)
        end,

        ['vehicle'] = function(id, netId, data)
            lib.Target.AddNetworkedEntity(netId, {
                {
                    name = 'vehicle:take:package',
                    label = lib.Locale("interaction_take_package"),
                    icon = 'fas fa-box',
                    canInteract = function()
                        if not Cache.Get(id, 'carrying') then return true end
                        return not Cache.Get(id, 'carrying').state
                    end,
                    onSelect = function(entity)
                        Vehicle.TakeCargo(id, entity)
                    end
                },
                {
                    name = 'vehicle:place:package',
                    label = lib.Locale("interaction_place_package"),
                    icon = 'fas fa-box',
                    canInteract = function()
                        if not Cache.Get(id, 'carrying') then return end
                        return Cache.Get(id, 'carrying').state
                    end,
                    onSelect = function(entity)
                        Vehicle.PlaceCargo(id, entity, data.cargo)
                    end
                }
            }, 2)
        end,

        ['package'] = function(id, netId, data)
            lib.Target.AddNetworkedEntity(netId, {
                {
                    name = 'package:pickup:'..netId,
                    label = lib.Locale("interaction_pickup"),
                    icon = 'fas fa-box',
                    onSelect = function(entity)
                        Props.CarryingThread('package', entity)
                    end
                }
            }, 2)
        end,

        ['deliver'] = function(id, netId, data)
            lib.Target.AddEntity(netId, {
                {
                    name = lib.Locale('interact_deliver_npc'),
                    icon = 'fas fa-handshake',
                    label = lib.Locale('interact_deliver_npc'),
                    canInteract = function()
                        if not Jobs.Data.args then return end
                        local result = Cache.Get(id, 'carrying')
                        if not result then return end
                        return result.type == 'package' and result.state and not IsPedInAnyVehicle(PlayerPedId(), true)
                    end,
                    onSelect = function()
                        if not Jobs.Data.args then return end
                        local result = Cache.Get(id, 'carrying')
                        if not result then return end

                        Wait(50 + math.random(100, 300))

                        local isBusy = lib.Framework.Callbacks.Trigger("peuren_deliveries:getBusyState", {
                            id = id, task = 'deliver'
                        })

                        if isBusy then
                            return
                        end

                        lib.Notify(lib.Locale('delivered_warehouse_package'), nil, "success")
                        Cache.Set(id, 'carrying', { state = false, type = nil, netId = nil })
                        Cache.Set(id, 'holding', { state = false })

                        lib.TextUI.Stop()
                        Tasks.AddProgress(id, 'deliver', 1, {})
                        TriggerServerEvent('peuren_deliveries:resetBusyState', id, 'deliver')
                    end,
                }
            }, 2)
        end,

        ['pickup'] = function(id, netId, data)
            lib.Target.AddEntity(netId, {
                {
                    name = lib.Locale('interact_collect_packages'),
                    icon = 'fas fa-box',
                    label = lib.Locale('interact_collect_packages'),
                    canInteract = function()
                        if not Jobs.Data.args then return end
                        local result = Cache.Get(id, 'carrying')
                        if not result then return true end
                        return not result.state and not IsPedInAnyVehicle(PlayerPedId(), true)
                    end,
                    onSelect = function(entity)
                        local cargo = Config.Jobs[data.args.job].cargo
                        if not cargo then return end

                        Wait(50 + math.random(100, 300))

                        local isBusy = lib.Framework.Callbacks.Trigger("peuren_deliveries:getBusyState", {
                            id = id, task = 'pickup'
                        })

                        if isBusy then
                            return
                        end

                        Tasks.AddProgress(id, 'pickup', 1)
                        Props.CarryingThread('package')
                        TriggerServerEvent('peuren_deliveries:resetBusyState', id, 'pickup')
                    end,
                }
            }, 2)
        end,

        ['pickup-box'] = function(id, object, data)
            lib.Target.AddEntity(object, {
                {
                    icon = 'fas fa-envelope-open-text',
                    label = lib.Locale('interact_collect_mail'),
                    name = lib.Locale('interact_collect_mail'),
                    canInteract = function()
                        return not IsPedInAnyVehicle(PlayerPedId(), true)
                    end,
                    onSelect = function()
                        Wait(50 + math.random(100, 300))

                        local isBusy = lib.Framework.Callbacks.Trigger("peuren_deliveries:getBusyState", {
                            id = id, task = 'pickup-box'
                        })

                        if isBusy then
                            return
                        end

                        Utils.LoadAnimDict("amb@prop_human_bum_bin@base")
                        TaskPlayAnim(PlayerPedId(), "amb@prop_human_bum_bin@base", "base", 8.0, 8.0, Config.MailCollectingProgress, 1, 1, false, false, false)
                        Interactions.Remove['pickup-box'](id, object)

                        local success = lib.ProgressBar(lib.Locale("progress_collecting_mail"), Config.MailCollectingProgress, {
                            useWhileDead = false,
                            canCancel = false,
                            disableCarMovement = true,
                            disableMovement = true,
                            disableMouse = false,
                            disableCombat = true,
                        })

                        ClearPedTasks(PlayerPedId())

                        if not success then
                            Interactions.Set['pickup-box'](id, object, data.location)
                            return
                        end

                        Tasks.AddProgress(id, 'pickup', data.amount)
                        TriggerServerEvent('peuren_deliveries:resetBusyState', id, 'pickup-box')
                    end,
                }
            }, 2)
        end,
    },

    Remove = {
        ['pallet'] = function(id, pallet, data)
            lib.Target.RemoveEntityZone(pallet, {
                lib.Locale("interaction_move_pallet"),
                lib.Locale("interaction_take_package")
            })
        end,

        ['vehicle'] = function(id, vehicle, data)
            lib.Target.RemoveEntityZone(vehicle, {
                lib.Locale("interaction_take_package"),
                lib.Locale("interaction_place_package")
            })
        end,

        ['package'] = function(id, netId, data)
            lib.Target.RemoveEntityZone(netId, lib.Locale("interaction_pickup"))
        end,

        ['deliver'] = function(id, netId, data)
            lib.Target.RemoveEntityZone(netId, lib.Locale('interact_deliver_npc'))
        end,

        ['pickup'] = function(id, netId, data)
            lib.Target.RemoveEntityZone(netId, lib.Locale('interact_collect_packages'))
        end,

        ['pickup-box'] = function(id, netId, data)
            lib.Target.RemoveEntityZone(netId, lib.Locale('interact_collect_mail'))
        end,
    },

    Register = function(id, type, netId, data)
        if not id or not type then return end
        TriggerServerEvent('peuren_deliveries:server:CreateInteraction', id, type, netId, data)
    end,
    
    Delete = function(id, type, netId)
        if not id or not type then return end
        TriggerServerEvent('peuren_deliveries:server:RemoveInteraction', id, type, netId)
    end
}
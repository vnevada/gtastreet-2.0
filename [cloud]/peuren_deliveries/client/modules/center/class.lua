JobCenter = {
    Data = {},

    LoadNpcs = function()
        for k, _ in pairs(Config.Center.Npc) do 
            JobCenter.SpawnNpc(k)
        end
    end,

    ---Spawns job npc
    ---@param type string
    SpawnNpc = function(type)
        local pedData = Config.Center.Npc[type]
        local ped = nil

        Utils.LoadModel(pedData.model)        
        ped = CreatePed(4, pedData.model, pedData.pos.x, pedData.pos.y, pedData.pos.z - 1.0, pedData.heading, false, true)

        JobCenter.Data = ped

        if type == 'manager' then
            lib.Target.AddEntity(ped, {
                {
                    name = 'DeliveryNpcPed',
                    icon = 'fas fa-user',
                    label = lib.Locale('interact_with_job_npc'),
                    jobs = Config.RequiredJob and { Config.RequiredJob } or nil,
                    onSelect = JobCenter.OpenMenu,
                }
            }, 3)
        elseif type == 'warehouse_manager' then
            lib.Target.AddEntity(ped, {
                {
                    name = 'WarehouseNpcPed',
                    icon = 'fas fa-truck-fast',
                    label = lib.Locale('interact_with_warehouse_npc_vehicle'),
                    canInteract = function()
                        if not Jobs.Data.args then return end
                        local result = Cache.Get(Jobs.Data.args.groupId, 'return-vehicle')
                        if not result then return end
                        return result.state
                    end,
                    onSelect = function()
                        if not Jobs.Data.args then return end
                        local id = Jobs.Data.args.groupId

                        local result = Cache.Get(id, 'return-vehicle')
                        if not result then return end

                        math.randomseed(GetGameTimer())
                        Wait(1 * math.random(100, 400))

                        Cache.Remove(id, 'return-vehicle')
                        Tasks.AddProgress(id, 'finished', 1)

                        local result = lib.Framework.Callbacks.Trigger("peuren_deliveries:server:EndJob", { id = id, finished = true })
                        if not result then return end
                        
                        lib.Notify(lib.Locale('vehicle_returned'), nil, "success")
                    end,
                },
                {
                    name = 'WarehouseNpcPed',
                    icon = 'fas fa-bag-shopping',
                    label = lib.Locale('interact_with_warehouse_npc_return_bag'),
                    canInteract = function()
                        if not Jobs.Data.args then return end
                        local result = Cache.Get(Jobs.Data.args.groupId, 'return-bag')
                        if not result then return end
                        return result.state
                    end,
                    onSelect = function()
                        if not Jobs.Data.args then return end
                        local id = Jobs.Data.args.groupId

                        local hasBagOn = Cache.Get(id, 'holding')
                        if not hasBagOn then
                            lib.Notify(lib.Locale('need_to_have_bag_on_you'), nil, "error")
                            return
                        end

                        local result = Cache.Get(id, 'return-bag')
                        if not result then return end

                        local cargo = Config.Jobs[Jobs.Data.args.job].cargo
                        if not cargo then return end
                
                        if cargo.package.clothing then
                            local ped = PlayerPedId()
                            local clohting = IsPedMale(ped) and cargo.package.clothing.male or cargo.package.clothing.female
                            SetPedComponentVariation(ped, clohting.id, -1, 0, 0)
                            Cache.Set(id, 'carrying', { state = false, type = nil, netId = nil })
                            Cache.Set(id, 'holding', { state = false })
                            lib.TextUI.Stop()
                            Cache.Remove(id, 'return-bag')
                            Tasks.AddProgress(id, 'return-bag', 1)
                            lib.Notify(lib.Locale('bag_returned'), nil, "success")
                        end
                    end,
                },
                {
                    name = 'WarehouseNpcPed',
                    icon = 'fas fa-pallet',
                    label = lib.Locale('interact_with_warehouse_npc_return'),
                    canInteract = function()
                        if not Jobs.Data.args then return end
                        local pallet = Cache.Get(Jobs.Data.args.groupId, 'carrying')
                        local finished = Cache.Get(Jobs.Data.args.groupId, 'return-pallet')
                        if not pallet or not finished then return end
                        return pallet.type == 'pallet' and pallet.state and finished.state
                    end,
                    onSelect = function()
                        if not Jobs.Data.args then return end
                        local result = Cache.Get(Jobs.Data.args.groupId, 'carrying')
                        if not result then return end
 
                        local pallet = NetworkGetEntityFromNetworkId(result.netId)
                        DeleteEntity(pallet)
                        Cache.Set(Jobs.Data.args.groupId, 'carrying', { state = false, type = nil, netId = nil })
                        Cache.Set(Jobs.Data.args.groupId, 'holding', { state = false })
                        lib.TextUI.Stop()
                        Tasks.AddProgress(Jobs.Data.args.groupId, 'return-pallet', 1)
                    end,
                },
                {
                    name = 'WarehouseNpcPed',
                    icon = 'fas fa-handshake',
                    label = lib.Locale('interact_with_warehouse_delivery'),
                    canInteract = function()
                        if not Jobs.Data.args then return end
                        local package = Cache.Get(Jobs.Data.args.groupId, 'carrying')
                        local finished = Cache.Get(Jobs.Data.args.groupId, 'finished')
                        if not package or not finished then return end
                        return package.type == 'package' and package.state and finished.state and Jobs.Data.args.type == 'pickup'
                    end,
                    onSelect = function()
                        if not Jobs.Data.args then return end
                        local id = Jobs.Data.args.groupId

                        local result = Cache.Get(id, 'carrying')
                        if not result then return end 

                        local cargo = Config.Jobs[Jobs.Data.args.job].cargo
                        if not cargo then return end
                
                        if cargo.package.clothing then
                            local clohting = cargo.package.clothing
                            SetPedComponentVariation(PlayerPedId(), clohting.id, 0, 0, 0)
                            Cache.Set(id, 'carrying', { state = false, type = nil, netId = nil })
                            Cache.Set(id, 'holding', { state = false })
                            Tasks.AddProgress(id, 'stock', Jobs.Data.args.packages) 
                        else
                            Cache.Set(id, 'carrying', { state = false, type = nil, netId = nil })
                            Cache.Set(id, 'holding', { state = false })           
                            lib.TextUI.Stop()
                            Tasks.AddProgress(id, 'stock', 1)
                        end

                        lib.Notify(lib.Locale('delivered_warehouse_package'), nil, "success")
                    end,
                }
            }, 3)
        end

        if pedData.animation then
            if pedData.animation.dict then
                RequestAnimDict(pedData.animation.dict)
                TaskPlayAnim(ped, pedData.animation.dict, pedData.animation.clip, 3.0, 1.0, -1, 49, 0, false, false, false)
                RemoveAnimDict(pedData.animation.dict)
            elseif pedData.animation.scenario then
                TaskStartScenarioInPlace(ped, pedData.animation.scenario, 0, true)
            end
        end

        SetEntityAsMissionEntity(ped, true, false)
        FreezeEntityPosition(ped, true)
        SetPedCanRagdoll(ped, false)
        SetBlockingOfNonTemporaryEvents(ped, true)
        SetPedFleeAttributes(ped, 0, false)
        SetPedCombatAttributes(ped, 17, true)
        SetEntityInvincible(ped, true)
        SetPedSeeingRange(ped, 0)

        if type == 'warehouse_manager'  then return end
        local blipData = Config.Center.Blip
        if blipData.disable then return end

        local blip = AddBlipForCoord(pedData.pos)
        SetBlipSprite(blip, blipData.sprite)
        SetBlipDisplay(blip, 4)
        SetBlipColour(blip, blipData.color)
        SetBlipScale(blip, blipData.scale + 0.0)
        SetBlipAsShortRange(blip, true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString(lib.Locale('delivery_job_blip_name'))
        EndTextCommandSetBlipName(blip)
    end,

    OpenMenu = function()
        local profile = lib.Framework.Callbacks.Trigger("peuren_deliveries:getProfile")
        if not profile then return end

        local stock = lib.Framework.Callbacks.Trigger("peuren_deliveries:getStock")
        if not stock then return end

        if Jobs.Data then
            Interface.Open('center', {
                page = next(Jobs.Data) and 'start-job' or 'job',
                current = next(Jobs.Data) and Jobs.Data or nil,
                profile = profile,
                stock = stock,
                jobs = Config.Jobs,
                ranks = Config.Ranks,
            })
            return
        end

        Interface.Open('center', {
            page = 'job',
            current = nil,
            profile = profile,
            stock = stock,
            jobs = Config.Jobs,
            ranks = Config.Ranks,
        })
    end,

    ---Deletes all created job npc peds
    ClearAllNpcs = function()
        for k,v in pairs(JobCenter.Data) do
            lib.Target.RemoveEntityZone(v, 'DeliveryNpcPed:'..k)
            DeletePed(v)
            JobCenter.Data[k] = nil
        end
    end,
}
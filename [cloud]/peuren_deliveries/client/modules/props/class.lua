Props = {
    Data = {},
    Pallet = {},

    CarryingThread = function(type, entity)
        local id, job = Jobs.Data.args.groupId, Jobs.Data.args.job
        if not id or not job then return end

        local data = Config.Jobs[job].cargo[type]
        if not data then return end

        local ped = PlayerPedId()
        local dropped = false
        local netId = type == 'pallet' and NetworkGetNetworkIdFromEntity(entity) or 0

        -- Handle initial object setup
        if entity and DoesEntityExist(entity) and type ~= 'pallet' then
            DeleteEntity(entity)
        end

        if entity and type == 'pallet' then
            local offset, bone = data.carrying.offset, data.carrying.bone
            if not offset or not bone then
                print('Invalid offset or bone for carrying:', offset, bone)
                return
            end
            
            AttachEntityToEntity(entity, ped, GetPedBoneIndex(ped, bone),
            offset.x, offset.y, offset.z, 0.0, 0.0, 181.0, true, false, false, true, 1, true)
        end

        local function handleAnimation(dict, anim)
            Utils.LoadAnimDict(dict)
            TaskPlayAnim(ped, dict, anim, 2.0, 2.0, -1, 51, 0, false, false, false)
        end

        local function handleClothing(remove)
            if not data.clothing then return end
            local clothing = IsPedMale(ped) and data.clothing.male or data.clothing.female
            SetPedComponentVariation(ped, clothing.id, remove and 0 or clothing.drawable, remove and 0 or clothing.texture, 0)
        end

        local function handleDrop()
            DetachEntity(entity, true, true)
            PlaceObjectOnGroundProperly(entity)
        end

        -- Initial animation sequence
        if type ~= 'pallet' then
            handleAnimation("veh@common@motorbike@low@ps", "pickup")
            Wait(500)
            ClearPedTasks(ped)
        end

        if data.clothing then
            handleClothing(false)
            Tasks.AddProgress(id, 'load-veh', 1)
        else
            handleAnimation("anim@heists@box_carry@", "idle")
        end

        -- Main carrying loop
        CreateThread(function()
            Cache.Set(id, 'holding', { state = false })
            Cache.Set(id, 'carrying', { state = true, type = type, netId = netId })

            if type ~= 'pallet' then
                TriggerServerEvent('peuren_deliveries:setCarryingState', { job = job, type = type })
            end

            while Cache.Get(id, 'carrying')?.state do
                local isDeliverActive = not Cache.Get(id, 'finished') and Jobs.Data.args.type == 'deliver'
                
                if not data.clothing and not IsEntityPlayingAnim(ped, "anim@heists@box_carry@", "idle", 51) and Cache.Get(id, 'carrying').state then
                    handleAnimation("anim@heists@box_carry@", "idle")
                end

                if data.clothing and isDeliverActive then
                    local holdState = Cache.Get(id, 'holding').state
                    if GetSelectedPedWeapon(ped) ~= `WEAPON_ACIDPACKAGE` and holdState then
                        Cache.Set(id, 'holding', { state = false })
                    end

                    lib.TextUI.Draw(lib.Locale(holdState and 'textui_carry_bag_return' or 'textui_carry_bag'))

                    if IsControlJustPressed(1, Config.Keybinds.takeMail) then
                        handleAnimation("weapons@heavy@minigun", "aim_2_holster")
                        Wait(180)
                        ClearPedTasks(PlayerPedId())
                        
                        local newState = not holdState
                        Cache.Set(id, 'holding', { state = newState })
                        
                        if newState then
                            GiveWeaponToPed(PlayerPedId(), `WEAPON_ACIDPACKAGE`, 1, false, true)
                            SetCurrentPedWeapon(PlayerPedId(),`WEAPON_ACIDPACKAGE`, true)
                        else
                            RemoveAllPedWeapons(PlayerPedId(), true) 
                        end
                    end
                elseif type == 'pallet' and not data.clothing then
                    lib.TextUI.Draw(lib.Locale('textui_carry_place'))
                end

                if IsControlJustPressed(1, Config.Keybinds.placePallet) and not IsPedInAnyVehicle(ped, true) and type == 'pallet' then
                    FreezeEntityPosition(ped, true)
                    
                    lib.TextUI.Stop()
                    Cache.Set(id, 'carrying', { state = false, type = nil, netId = nil })
                    dropped = true

                    if not data.pallet then
                        handleAnimation("veh@common@motorbike@low@ps", "pickup")
                        Wait(500)
                        ClearPedTasks(ped)
                    end

                    handleDrop()
                    FreezeEntityPosition(ped, false)
                end

                Wait(1)
            end

            TriggerServerEvent('peuren_deliveries:setCarryingState', false)
            lib.TextUI.Stop()
            handleAnimation("veh@common@motorbike@low@ps", "pickup")
            Wait(500)
            ClearPedTasks(ped)

            if not dropped and data.clothing then
                handleClothing(true)
            end
        end)
    end,

    MovePallet = function(groupId, pallet)
        if not groupId or not pallet then return end

        local netId = NetworkGetNetworkIdFromEntity(pallet)
        local success = lib.EntitySync.RequestEntityControl(netId)
        if not success then
            print('Failed to request control of pallet entity:', netId)
            return
        end

        Props.CarryingThread('pallet', pallet)
    end,

    TakePackage = function(groupId, pallet)
        if not groupId or not pallet then return end

        local packages = Entity(pallet).state.packages
        if not packages then return end

        local netId = NetworkGetNetworkIdFromEntity(pallet)
        local success = lib.EntitySync.RequestEntityControl(netId)
        if not success then
            print('Failed to request control of pallet entity:', netId)
            return
        end

        if #packages <= 0 then
            return
        end

        local package = Props.Pallet[groupId][#Props.Pallet[groupId]]
        if package == 0 then return end

        DetachEntity(package, true, true)
        Props.CarryingThread('package', package)

        packages[#packages] = nil
        Entity(pallet).state:set('packages', packages, true)

        TriggerServerEvent('peuren_deliveries:updatePalletState', netId, packages)
    end,

    CreateJobEntities = function(groupId, data)
        if not groupId or not data then return end

        local entities = {}

        for i = 1, data.pallets do
            local pos, heading = Utils.GetAvailableSpawn(data.spawns)
            if pos and heading then
                pos = vector4(pos.x, pos.y, pos.z - 1.0, heading)
                local cargo = data.cargo.pallet or data.cargo.package

                local metadata = Jobs.Data.args
                metadata.freeze = true

                local result = lib.EntitySync.CreateEntity(cargo.model, pos, metadata)
                while not result or not result.netId do
                    Wait(100)
                end

                local entity = NetworkGetEntityFromNetworkId(result.netId)
                while not DoesEntityExist(entity) do
                    Wait(100)
                    entity = NetworkGetEntityFromNetworkId(result.netId)
                end

                local success = lib.EntitySync.RequestEntityControl(result.netId)
                if not success then
                    print('Failed to request control of spawned pallet/bag entity:', entity, result.netId)
                    return
                end

                Wait(1500)

                if not DoesEntityExist(entity) or entity == 0 then
                    print('Pallet/bag entity does not exist after waiting:', result.netId)
                    goto continue
                end

                entities[#entities + 1] = result.netId

                Utils.CreateBlip(data.cargo.pallet and 'pallet' or 'bag', pos)
                Entity(entity).state:set('carrying', false, true)
                Entity(entity).state:set('id', Jobs.Data.groupId, true)
                
                if data.cargo.pallet then
                    if not success then
                        print('Failed to request control of pallet/bag entity after 10 attempts:', result.netId)
                        goto continue
                    end

                    result.entity = entity
                    data.amount = (i == 1) and math.floor(data.packages / data.pallets) or data.packages - math.floor(data.packages / data.pallets)

                    local packages = {}

                    for j = 1, data.amount do
                        local offset, newOffsets = Vehicle.GetCargoTrunkOffset(data.cargo.pallet, packages)
                        if not offset or not newOffsets then return end
                        
                        packages = newOffsets
                    end

                    Entity(entity).state:set('packages', packages, true)       
                end
                
                Entity(entity).state:set('args', data, true)
                TriggerServerEvent('peuren_deliveries:updatePalletState', result.netId, true)
                Interactions.Register(groupId, data.cargo.pallet and 'pallet' or 'package', result.netId)
                
                :: continue ::
            end
        end

        TriggerServerEvent('peuren_deliveries:server:EntitiesSpawned', groupId, entities)
    end,

    CleanupCarryProp = function(serverId)
        local prop = Props.Data[serverId]
        if not prop then return end

        if DoesEntityExist(prop) then
            SetEntityAsMissionEntity(prop, true, true)
            DeleteEntity(prop)
        end

        Props.Data[serverId] = nil
    end,

    CleanUpPallet = function(groupId)
        if not Props.Pallet[groupId] then return end

        for i = 1, #Props.Pallet[groupId] do
            local cargo = Props.Pallet[groupId][i]
            DeleteEntity(cargo)
        end

        Props.Pallet[groupId] = {}
    end,

    RemoveOldPalletObjects = function(groupId, newCargo)
        if not Props.Pallet[groupId] then return end

        for i = 1, #Props.Pallet[groupId] do
            if not newCargo[i] then
                local cargo = Props.Pallet[groupId][i]
                DeleteEntity(cargo)
                Props.Pallet[groupId][i] = nil
            end
        end
    end,
}
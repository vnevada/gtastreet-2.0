Props = {
    Data = {},
    Container = {},

    CarryingThread = function(entity)
        local jobData = Jobs.Data.args
        if not jobData then return end

        local groupId, job = jobData.groupId, jobData.job
        if not groupId or not job then return end

        local data = Config.Contracts[job].bag
        if not data then return end

        local ped = PlayerPedId()
        if entity then
            local bagNetId = NetworkGetNetworkIdFromEntity(entity)
            while not NetworkDoesNetworkIdExist(bagNetId) do
                Wait(100)
                bagNetId = NetworkGetNetworkIdFromEntity(entity)
            end

            local success = lib.EntitySync.RequestEntityControl(bagNetId)
            if not success then
                print('Failed to request control of carrying bag entity:', entity)
                return
            end

            DeleteEntity(entity)
        end

        if data.item then
            Utils.LoadAnimDict("veh@common@motorbike@low@ps")
            TaskPlayAnim(ped, "veh@common@motorbike@low@ps", "pickup", 2.0, 2.0, -1, 51, 0, false, false, false)
            Wait(500)
            ClearPedTasks(ped)
            Utils.GiveBag()
        end

        if not data.clothing and not data.item then
            Utils.LoadAnimDict("anim@heists@box_carry@")
            TaskPlayAnim(ped, "anim@heists@box_carry@", "idle", 2.0, 2.0, -1, 51, 0, false, false, false)
        elseif data.clothing then
            local clohting = IsPedMale(ped) and data.clothing.male or data.clothing.female
            SetPedComponentVariation(ped, clohting.id, clohting.drawable, clohting.texture, 0)
        end

        CreateThread(function()
            TriggerServerEvent('peuren_gruppe6:setBagCarryingState', job)
            Cache.Set(groupId, 'carrying', { state = true, pickedUp = true })

            while Cache.Get(groupId, 'carrying').state do
                if not data.clothing and not data.item and not IsEntityPlayingAnim(ped, "anim@heists@box_carry@", "idle", 51) and Cache.Get(groupId, 'carrying').state then
                    Utils.LoadAnimDict("anim@heists@box_carry@")
                    TaskPlayAnim(ped, "anim@heists@box_carry@", "idle", 2.0, 2.0, -1, 51, 0, false, false, false)
                end

                Wait(1)
            end

            Cache.Set(groupId, 'carrying', { state = false, entity = nil, pickedUp = false, netId = nil })
            TriggerServerEvent('peuren_gruppe6:setBagCarryingState', false)
            ClearPedTasks(ped)

            if data.item then
                Utils.RemoveBag()
            end

            if data.clothing then
                local clohting = IsPedMale(ped) and data.clothing.male or data.clothing.female
                SetPedComponentVariation(ped, clohting.id, 0, 0, 0)
            end
        end)
    end,

    ToggleContainerDoor = function(container, open)
        if not container then return end

        Entity(container).state:set('opened', open, false)
        Entity(container).state:set('opening', true, false)
        
        local leftDoor = Props.Container[container].leftDoor
        while not DoesEntityExist(leftDoor) do Wait(100) end

        local rightDoor = Props.Container[container].rightDoor
        while not DoesEntityExist(rightDoor) do Wait(100) end

        local rotationDiff = 0
        local rotatePerTick = 1.0
        while rotationDiff < 100.0 do
            local currRotOne = GetEntityHeading(leftDoor)
            local currRotTwo = GetEntityHeading(rightDoor)
            rotationDiff = rotationDiff + rotatePerTick
            if open then
                SetEntityHeading(leftDoor, currRotOne - rotatePerTick)
                SetEntityHeading(rightDoor, currRotTwo + rotatePerTick)
            else
                SetEntityHeading(leftDoor, currRotOne + rotatePerTick)
                SetEntityHeading(rightDoor, currRotTwo - rotatePerTick)
            end

            Wait(10)
        end

        Entity(container).state:set('opening', false, false)
    end,

    SpawnMoneyCrates = function(groupId, pos, container, crates, data)
        if not groupId or not pos or not container or not crates or not data then return end

        local cargo = Entity(container).state.cargo
        if not cargo then return end

        for i = 1, crates do
            local offset, newOffsets = Vehicle.GetCargoTrunkOffset(data, cargo)
            if not offset or not newOffsets then return end

            local metadata = Jobs.Data.args
            metadata.freeze = true

            local result = lib.EntitySync.CreateEntity(data.model, pos, metadata)
            while not result do Wait(100) end

            Wait(1000)

            local success = lib.EntitySync.RequestEntityControl(result.netId)
            if not success then
                print('Failed to request control of money crate entity:', result.netId)
                return
            end

            local crate = NetworkGetEntityFromNetworkId(result.netId)
            while not DoesEntityExist(crate) do Wait(100) end

            PlaceObjectOnGroundProperly(crate)
            AttachEntityToEntity(crate, container, 0, offset.x, offset.y, offset.z, 0.0, 0.0, 0.0, true, false, true, false, 1, true)
            newOffsets[#newOffsets].netId = result.netId
            Interactions.Register(groupId, 'money_crate', result.netId, {})
            Entity(container).state:set('cargo', newOffsets, true)
        end
    end,

    SpawnContainer = function(groupId, pos, crates)
        if not groupId or not pos then return end
        
        pos = vector4(pos.x, pos.y, pos.z - 1.0, pos.w)
        local rot = pos.w

        local cSettings = Config.Contracts[Jobs.Data?.args?.job].container
        if not cSettings then return end

        local metadata = Jobs.Data.args
        metadata.freeze = true

        local result = lib.EntitySync.CreateEntity(cSettings.model, pos, metadata)
        while not result or not result.netId do Wait(100) end

        Wait(2000)

        local success = lib.EntitySync.RequestEntityControl(result.netId)
        if not success then
            print('Failed to request control of container netId:', result.netId)
            return
        end

        local container = NetworkGetEntityFromNetworkId(result.netId)
        local attempts = 0
        while not DoesEntityExist(container) and attempts < 50 do
            Wait(100)
            container = NetworkGetEntityFromNetworkId(result.netId)
            attempts = attempts + 1
        end

        if not DoesEntityExist(container) then
            print('Container entity failed to spawn after 5 seconds')
            return
        end

        PlaceObjectOnGroundProperly(container)
        SetEntityHeading(container, rot)
        
        if DoesEntityExist(container) then
            Entity(container).state:set('opened', false, true)
            Entity(container).state:set('opening', false, true)
            Entity(container).state:set('cargo', {}, true)
            Entity(container).state:set('id', Jobs.Data.args.groupId, true)
            Entity(container).state:set('job', Jobs.Data?.args?.job, true)
            local cargo = Entity(container).state.cargo
            
            for i = 1, crates do
                local offset, newOffsets = Vehicle.GetCargoTrunkOffset(cSettings.cargo, cargo)
                if not offset or not newOffsets then return end
                
                newOffsets[#newOffsets].model = cSettings.cargo.model
                Entity(container).state:set('cargo', newOffsets, true)
            end
            
            Jobs.Data.args.container = result.netId
            TriggerServerEvent('peuren_gruppe6:updateContainerState', result.netId, Entity(container).state.cargo)
        end
        
        return result.netId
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

    RemoveOldContainerCrates = function(entity, newCargo)
        if not Props.Container[entity] then return end
        if not Props.Container[entity].cargo then return end

        for i = 1, #Props.Container[entity].cargo do
            if not newCargo[i] then
                local cargo = Props.Container[entity].cargo[i]
                DeleteEntity(cargo)
                Props.Container[entity].cargo[i] = nil
            end
        end
    end,

    CleanupContainerProps = function(entity)
        if not Props.Container[entity] then return end
        
        local prop = Props.Container[entity].entity
        if not prop then return end

        if DoesEntityExist(entity) then
            SetEntityAsMissionEntity(entity, true, true)
            DeleteEntity(entity)
        end

        local leftDoor = Props.Container[entity].leftDoor
        if leftDoor and DoesEntityExist(leftDoor) then
            SetEntityAsMissionEntity(leftDoor, true, true)
            DeleteEntity(leftDoor)
        end

        local rightDoor = Props.Container[entity].rightDoor
        if rightDoor and DoesEntityExist(rightDoor) then
            SetEntityAsMissionEntity(rightDoor, true, true)
            DeleteEntity(rightDoor)
        end

        for i = 1, #Props.Container[entity].cargo do
            local cargo = Props.Container[entity].cargo[i]
            if cargo and DoesEntityExist(cargo.object) then
                SetEntityAsMissionEntity(cargo.object, true, true)
                DeleteEntity(cargo.object)
            end
        end

        Props.Container[entity] = nil
    end,
}
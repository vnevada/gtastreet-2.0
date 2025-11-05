Vehicle = {
    Data = {},

    ---Spawns vehicles for given job and location
    ---@param spawns table
    ---@param data table
    SapwnVehicle = function(spawns, data)
        local id = Jobs.Data.groupId
        local pos, heading = Utils.GetAvailableSpawn(spawns)
        if not pos or not heading then return end

        data.pos = pos
        data.heading = heading
        pos = vec4(pos.x, pos.y, pos.z, heading)
        Jobs.Data.args.freeze = false

        local result = lib.EntitySync.CreateVehicle(data.model, pos, Jobs.Data.args)
        while not result or not result.netId do
            Wait(100)
        end

        local vehicle = NetworkGetEntityFromNetworkId(result.netId)
        while not DoesEntityExist(vehicle) do
            Wait(100)
            vehicle = NetworkGetEntityFromNetworkId(result.netId)
        end

        local success = lib.EntitySync.RequestEntityControl(result.netId)
        if not success then
            print('Failed to request control of spawned vehicle entity:', vehicle, result.netId)
            return
        end

        Wait(1500)

        local plate = GetVehicleNumberPlateText(vehicle)
        lib.Fuel.SetFuel(vehicle, plate, 100.0)
        -- lib.VehicleKeys.Give(vehicle, plate)
        TriggerEvent('VehicleControl:client:AddKey', plate)

        for extra, disable in pairs(data.extras) do
            SetVehicleExtra(vehicle, extra, disable)
        end

        SetVehicleLivery(vehicle, data.livery)
        Cache.Set(id, 'vehicle', { netId = result.netId })
        Interactions.Register(id, 'vehicle', result.netId, data)
        Utils.CreateBlip('vehicle', pos)

        Entity(vehicle).state:set('cargo', {}, true)
        Entity(vehicle).state:set('id', id, true)
        Entity(vehicle).state:set('args', Jobs.Data.args, true)
        Entity(vehicle).state:set('busy', false, true)
        
        if vehicle ~= 0 then
            TriggerServerEvent('peuren_deliveries:server:VehicleSpawned', id, result.netId)
        end
        
        return result.netId
    end,

    GetCargoTrunkOffset = function(data, offsets)
        if not data then return end

        local offset = vec3(0.0, 0.0, 0.0)
        if next(offsets) then offset = offsets[#offsets].offset end
        local result = {}

        if math.abs(offset.x) <= data.areaSize.x and math.abs(offset.y) <= data.areaSize.y and offset.z <= data.areaSize.z then
            result = vec3(offset.x - data.offsetPos.x, offset.y - data.offsetPos.y, offset.z + data.offsetPos.z)
    
            offset = vec3(offset.x + data.spacing.x, offset.y, offset.z)
            if offset.x > data.areaSize.x then
                offset = vec3(0.0, offset.y + data.spacing.y, offset.z)
                if offset.y > data.areaSize.y then
                    offset = vec3(0.0, 0.0, offset.z + data.spacing.z)
                end
            end
        else
            offset = vec3(0.0, 0.0, offset.z + data.spacing.z)
            result = vec3(offset.x - data.offsetPos.x, offset.y - data.offsetPos.y, offset.z + data.offsetPos.z)
        end

        offsets[#offsets + 1] = {
            offset = offset,
            result = result,
            entity = false,
            netId = nil,
            states = {}
        }

        return result, offsets
    end,
    
    PlaceCargo = function(id, vehicle, data)
        if not id or not vehicle or not data then return end

        if Entity(vehicle).state.busy then
            lib.Notify(lib.Locale('job_vehicle_trunk_busy'), nil, "error")
            return
        end

        local doors = Config.Jobs[Jobs.Data.args.job]?.vehicle?.cargo?.trunkBones
        if doors then
            for door,_ in pairs(doors) do
                SetVehicleDoorOpen(vehicle, door, false, false)
            end
        end

        local ped = PlayerPedId()
        Entity(vehicle).state:set('busy', true, true)

        local carrying = Cache.Get(id, 'carrying')
        if not carrying or not carrying.state then return end

        local veh = NetworkGetNetworkIdFromEntity(vehicle)
        local success = lib.EntitySync.RequestEntityControl(veh)
        if not success then
            print('Failed to request control of vehicle entity:', veh)
            Entity(vehicle).state:set('busy', false, true)
            return
        end

        local cargo = Entity(vehicle).state.cargo
        if not cargo then
            Entity(vehicle).state:set('busy', false, true)
            return
        end

        local offset, newOffsets = Vehicle.GetCargoTrunkOffset(data, cargo)
        if not offset or not newOffsets then return end

        Entity(vehicle).state:set('cargo', newOffsets, true)
        Entity(vehicle).state:set('busy', false, true)
        Tasks.AddProgress(id, 'load-veh', 1)

        TriggerServerEvent('peuren_deliveries:updateTrunkState', veh, cargo)
        Cache.Set(id, 'carrying', { state = false, entity = nil, netId = nil, pickedUp = false })
    
        if doors then
            Wait(1000)
            for door,_ in pairs(doors) do 
                SetVehicleDoorShut(vehicle, door, false)
            end
        end
    end,

    ---Taking cargo from vehicle
    ---@param id string
    ---@param vehicle number
    TakeCargo = function(id, vehicle)
        if not id or not vehicle then return end

        if Entity(vehicle).state.busy then
            lib.Notify(lib.Locale('job_vehicle_trunk_busy'), nil, "error")
            return
        end

        local veh = NetworkGetNetworkIdFromEntity(vehicle)
        Entity(vehicle).state:set('busy', true, true)

        local success = lib.EntitySync.RequestEntityControl(veh)
        if not success then
            print('Failed to request control of vehicle entity:', vehicle, veh)
            Entity(vehicle).state:set('busy', false, true)
            return
        end

        local doors = Config.Jobs[Jobs.Data.args.job]?.vehicle?.cargo?.trunkBones
        if doors then
            for door,_ in pairs(doors) do
                SetVehicleDoorOpen(vehicle, door, false, false)
            end
        end

        local cargo = Entity(vehicle).state.cargo
        if not cargo or #cargo <= 0 then
            Entity(vehicle).state:set('busy', false, true)
            return
        end

        cargo[#cargo] = nil
        Entity(vehicle).state:set('cargo', cargo, true)
        Entity(vehicle).state:set('busy', false, true)

        Tasks.RemoveProgress(id, 'load-veh', 1)
        Props.CarryingThread('package')
        TriggerServerEvent('peuren_deliveries:updateTrunkState', veh, cargo)

        if doors then
            Wait(1000)
            for door,_ in pairs(doors) do
                SetVehicleDoorShut(vehicle, door, false)
            end
        end
    end,

    RemoveOldTrunkObjects = function(groupId, newCargo)
        if not Vehicle.Data[groupId] then return end

        for i = 1, #Vehicle.Data[groupId] do
            if not newCargo[i] then
                local cargo = Vehicle.Data[groupId][i]
                DeleteEntity(cargo)
                Vehicle.Data[groupId][i] = nil
            end
        end
    end,

    CleanUpTrunk = function(groupId)
        if not Vehicle.Data[groupId] then return end

        for i = 1, #Vehicle.Data[groupId] do
            local cargo = Vehicle.Data[groupId][i]
            DeleteEntity(cargo)
        end

        Vehicle.Data[groupId] = {}
    end
}
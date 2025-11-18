Vehicle = {
    Data = {},
    Marker = nil,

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
        
        TriggerServerEvent('VehicleControl:server:SetPlayerKeys', GetPlayerServerId(PlayerId()), plate)

        for extra, disable in pairs(data.extras) do
            SetVehicleExtra(vehicle, extra, disable)
        end

        SetVehicleLivery(vehicle, data.livery)
        Interactions.Register(id, 'vehicle', result.netId, data)
        Entity(vehicle).state:set('cargo', {}, true)
        Entity(vehicle).state:set('id', id, true)
        Entity(vehicle).state:set('isRobbed', false, true)
        Entity(vehicle).state:set('busy', false, true)
        
        if vehicle ~= 0 then
            TriggerServerEvent('peuren_gruppe6:server:VehicleSpawned', id, result.netId)
        end
        
        return result.netId
    end,

    ReturnVehicleMarker = function()
        if not Vehicle.Marker then Vehicle.Marker = true end

        local pos = Config.Center.Return
        Utils.CreateMarker('vehicle-return', pos)
        Utils.CreateBlip('returnVehicle', pos)
        Interface.OpenTextUi(lib.Locale('task_return_job_vehicle'))
    
        CreateThread(function()
            while Vehicle.Marker do
                local wait = 500
                local ped = PlayerPedId()
                local pPos = GetEntityCoords(ped)
                local inVeh = IsPedInAnyVehicle(ped, false)
                local vehicle = GetVehiclePedIsIn(ped, false)
                pos = vector3(pos.x, pos.y, pos.z)
                
                if #(pos - pPos) < 3 and inVeh and GetPedInVehicleSeat(vehicle, -1) == ped then
                    lib.TextUI.Draw(lib.Locale('prompt_return_vehicle'))
                    wait = 0
                    if IsControlJustPressed(0, 38) then
                        if Jobs.Data.args.veh ~= VehToNet(vehicle) then
                            lib.Notify(lib.Locale('not_job_vehicle'), nil, "error")
                        else
                            Vehicle.Marker = nil
                            local result = lib.Framework.Callbacks.Trigger("peuren_gruppe6:job:GiveRewards", Jobs.Data.groupId)
                            if not result then print('DIDN\'T WORK, TRY AGAIN') return end
                            lib.TextUI.Stop()
                            return
                        end
                    end
                elseif #(pos - pPos) > 3 then
                    lib.TextUI.Stop()
                    wait = 500
                end

                Wait(wait)
            end
            lib.TextUI.Stop()
        end)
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
            netId = nil,
            states = {}
        }

        return result, offsets
    end,

    PlaceCargo = function(id, vehicle, data)
        if not id or not vehicle or not data then return end

        local doors = Config.Contracts[Jobs.Data.args.job]?.vehicle?.cargo?.trunkBones
        if not doors then return end

        if Entity(vehicle).state.busy then
            lib.Notify(lib.Locale('job_vehicle_trunk_busy'), nil, "error")
            return
        end

        local ped = PlayerPedId()
        Entity(vehicle).state:set('busy', true, true)

        local carrying = Cache.Get(id, 'carrying')
        if not carrying or not carrying.state then return end
        
        for door,_ in pairs(doors) do
            SetVehicleDoorOpen(vehicle, door, false, false)
        end
        
        Utils.LoadAnimDict("veh@common@motorbike@low@ps")
        TaskPlayAnim(ped, "veh@common@motorbike@low@ps", "pickup", 2.0, 2.0, -1, 51, 0, false, false, false)
        Wait(500)
        ClearPedTasks(ped)
        
        Entity(vehicle).state:set('busy', false, true)
        
        local veh = NetworkGetNetworkIdFromEntity(vehicle)
        TriggerServerEvent('peuren_gruppe6:addBagInVehicle', id, veh, data)
        Cache.Set(id, 'carrying', { state = false, entity = nil, netId = nil, pickedUp = false })

        Wait(1000)
        for door,_ in pairs(doors) do
            SetVehicleDoorShut(vehicle, door, false)
        end
    end,

    ---Taking cargo from vehicle
    ---@param id string
    ---@param vehicle number
    TakeCargo = function(id, vehicle)
        if not id or not vehicle then return end

        local doors = Config.Contracts[Jobs.Data.args.job]?.vehicle?.cargo?.trunkBones
        if Entity(vehicle).state.busy then
            lib.Notify(lib.Locale('job_vehicle_trunk_busy'), nil, "error")
            return
        end

        Entity(vehicle).state:set('busy', true, true)
        
        if doors then
            for door,_ in pairs(doors) do
                SetVehicleDoorOpen(vehicle, door, false, false)
            end
        end
        
        local veh = NetworkGetNetworkIdFromEntity(vehicle)
        Entity(vehicle).state:set('busy', false, true)

        Props.CarryingThread()
        TriggerServerEvent('peuren_gruppe6:removeBagFromVehicle', id, veh)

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
Vehicle = {
    Data = {},

    ---Spawns vehicles for given job and location
    ---@param spawns table
    ---@param data table
    SapwnVehicle = function(spawns, data)
        local id = Jobs.Data.args.groupId
        if not id then return end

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

        TriggerEvent('VehicleControl:client:AddKey', plate)
        
        for extra, disable in pairs(data.extras) do
            SetVehicleExtra(vehicle, extra, disable)
        end

        for mod, modId in pairs(data.mods) do
            SetVehicleMod(vehicle, mod, modId, false)
        end

        SetVehicleLivery(vehicle, data.livery)
        Interactions.Register(id, 'vehicle', result.netId, data)
        Entity(vehicle).state:set('id', id, true)
        Entity(vehicle).state:set('busy', false, true)
        
        if vehicle ~= 0 then
            TriggerServerEvent('peuren_electricianjob:server:VehicleSpawned', id, result.netId)
        end
        
        return result.netId
    end,

    TakeTool = function(tool, vehicle, disableCheck)
        if not tool or not vehicle then return end

        if Entity(vehicle).state[tool] and not disableCheck then
            return
        end

        local data = Config.Toolbox[tool]
        if not data then return end

        local carrying = data.carrying
        if not carrying then return end

        local job = Jobs.Data.args
        if not job then return end

        local ped = PlayerPedId()
        local pos = GetEntityCoords(ped)
        Utils.LoadAnimDict(carrying.dict)
        TaskPlayAnim(ped, carrying.dict, carrying.anim, 2.0, 2.0, -1, 51, 0, false, false, false)

        local prop = Utils.SpawnEntity({ model = carrying.model, pos = vec3(pos.x, pos.y, pos.z - 1.0) })
        if not prop then return end

        while not DoesEntityExist(prop) do
            Wait(100)
        end

        local offset = carrying.propPlacement
        AttachEntityToEntity(prop, ped, GetPedBoneIndex(ped, carrying.propBone), offset[1], offset[2], offset[3], offset[4], offset[5], offset[6], true, false, false, true, 1, true)
        
        if not disableCheck then 
            Entity(vehicle).state:set(tool, true, true)
        end

        CreateThread(function()
            Cache.Set(job.groupId, 'carrying', { state = true, entity = prop, tool = tool })

            while Cache.Get(job.groupId, 'carrying').state do
                if not IsEntityPlayingAnim(ped, carrying.dict, carrying.anim, 51) and Cache.Get(job.groupId, 'carrying').state then
                    Utils.LoadAnimDict(carrying.dict)
                    TaskPlayAnim(ped, carrying.dict, carrying.anim, 2.0, 2.0, -1, 51, 0, false, false, false)
                end

                Wait(1)
            end

            Cache.Set(job.groupId, 'carrying', { state = false, entity = nil, tool = nil })
            ClearPedTasks(ped)
            DeleteEntity(prop)
        end)
    end,

    OpenToolBoxMenu = function(vehicle)
        if not vehicle then return end

        local options = {}

        for k,v in pairs(Config.Toolbox) do
            if not Entity(vehicle).state[k] then
                options[#options + 1] = {
                    event = 'peuren_electricianjob:client:TakeTool',
                    description = v.description,
                    title = v.title,
                    icon = v.icon,
                    arrow = true,
                    args = { tool = k, vehicle = vehicle }
                }
            end
        end

        lib.Menu(lib.Locale('vehicle_toolbox_header'), options)
    end,
}
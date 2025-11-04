---Event that is executed when the group job is started | From server
---@param data any
RegisterNetEvent('peuren_electricianjob:client:StartJob', function(data, isOwner)
    if not data then return end

    local result = Jobs.Load(data)
    if not result then return end

    if Config.ApplyOutfit then
        local model = GetEntityModel(PlayerPedId())
        lib.Clothing.Set(Config.Outfits[model])
    end

    Utils.CreatePrompt({
        id = 'ReturnVehicle',
        label = lib.Locale("interaction_return_vehicle"),
        event = 'peuren_electricianjob:client:returnVehicle',
        pos = Config.Center.Return.pos,
        args = Jobs.Data,
        canInteract = function(ped)
            local vehicle = GetVehiclePedIsIn(ped, false)
            if not vehicle then return end
            if GetPedInVehicleSeat(vehicle, -1) ~= ped then return false end
            return true
        end
    })

    Utils.CreateMarker({
        pos = Config.Center.Return.pos,
        size = vec3(1.0, 1.0, 1.0),
        color = Config.MarkerColor,
        id = 'ReturnVehicle',
        sprite = 39,
    })

    if not isOwner then return end
    Vehicle.SapwnVehicle(Config.Center.Spawns, Config.Center.Vehicle)
    Interface.OpenTextUi(lib.Locale('task_use_tablet_to_start'))
    Calls.Init()
end)

RegisterNetEvent('peuren_electricianjob:group:Updated', function(data, isOwner)
    Jobs.Data = data

    Interface.Update('center', {
        page = 'start-job',
        current = data
    })
end)

RegisterNetEvent('peuren_electricianjob:group:Deleted', function(data, isOwner)
    lib.Print("Group deleting...", isOwner, json.encode(data, {indent = true}), json.encode(Config.ApplyOutfit, {indent = true}))

    if Config.ApplyOutfit then
        lib.Print("Triggering event to reset clothes")
        lib.Clothing.Reset()
    end

    Interface.Update('center', {
        page = 'job',
        current = nil
    })
    
    lib.Print("Clearing job data")
    SendNUIMessage({ type = 'page', value = 'job' })
    Jobs.Clear(isOwner)
    lib.Notify(lib.Locale('job_successfully_finished'), nil, "success")
end)

RegisterNetEvent('peuren_electricianjob:group:MemberAdded', function(data, isOwner)
    if not data then return end

    if Config.ApplyOutfit then
        local model = GetEntityModel(PlayerPedId())
        lib.Clothing.Set(Config.Outfits[model])
    end

    Jobs.Load(data)
    lib.Notify(lib.Locale('successfully_started_job'), nil, "success")
end)

RegisterNetEvent('peuren_electricianjob:group:MemberRemoved', function(data, isOwner)
    if Config.ApplyOutfit then
        lib.Clothing.Reset()
    end
    
    SendNUIMessage({ type = 'page', value = 'job' })
    Jobs.Clear(isOwner)
    lib.Notify(lib.Locale('job_successfully_finished'), nil, "success")
end)

RegisterNetEvent('peuren_electricianjob:client:EndGroupJob', function(id)
    if not id then return end
    Cache.Set(id, 'finished', { state = true })
    lib.Notify(lib.Locale('job_ended_return_vehicle'), nil, "success")
end)

RegisterNetEvent('peuren_electricianjob:client:returnVehicle', function(data)
    if not data then return end
    
    local ped = PlayerPedId()
    local vehicle = GetVehiclePedIsIn(ped, false)

    if GetPedInVehicleSeat(vehicle, -1) ~= ped then 
        lib.Notify(lib.Locale('not_in_driver_seat'), nil, "error")
        return
    end

    local netId = NetworkGetNetworkIdFromEntity(vehicle)
    if netId ~= Jobs.Data.args.veh then
        lib.Notify(lib.Locale('not_job_vehicle'), nil, "error")
        return
    end

    lib.TextUI.Stop()
    TriggerServerEvent('peuren_electricianjob:returnVehicle', data)
end)

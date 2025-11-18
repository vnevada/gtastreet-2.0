---Event that is executed when the group job is started | From server
---@param data any
RegisterNetEvent('peuren_gruppe6:client:StartJob', function(data, isOwner)
    if not data then return end

    local result = Jobs.Load(data)
    if not result then return end

    lib.Notify(lib.Locale('successfully_started_job'), nil, "success")

    if Config.ApplyOutfit then
        local model = GetEntityModel(PlayerPedId())
        lib.Clothing.Set(Config.Outfits[model])
        Interface.OpenTextUi(lib.Locale('task_use_table_to_start'))
    end
end)

RegisterNetEvent('peuren_gruppe6:group:Deleted', function(data, isOwner)
    if Config.ApplyOutfit then
        lib.Clothing.Reset()
    end

    Jobs.Clear(isOwner)
    lib.Notify(lib.Locale('job_successfully_finished'), nil, "success")
end)

RegisterNetEvent('peuren_gruppe6:group:MemberAdded', function(data, isOwner)
    if not data then return end
    Jobs.Load(data)
    lib.Notify(lib.Locale('successfully_started_job'), nil, "success")
end)

RegisterNetEvent('peuren_gruppe6:group:MemberRemoved', function(data, isOwner)
    if Config.ApplyOutfit then
        lib.Clothing.Reset()
    end

    Interface.Update('center', {
        page = 'job',
        current = nil
    })
    
    Jobs.Clear(isOwner)
    lib.Notify(lib.Locale('job_successfully_finished'), nil, "success")
end)

RegisterNetEvent('peuren_gruppe6:client:EndGroupJob', function(id)
    if not id then return end
    Cache.Set(id, 'finished', { state = true })
    lib.Notify(lib.Locale('job_ended_return_vehicle'), nil, "success")
end)

RegisterNetEvent('peuren_gruppe6:group:Updated', function(data, isOwner)
    Jobs.Data = data

    Interface.Update('center', {
        page = 'start-job',
        current = data
    })
end)

RegisterNetEvent('peuren_gruppe6:client:updateJobObject', function(data)
    if not data then return end
    Jobs.Load(data)
end)

RegisterNetEvent('peuren_gruppe6:client:returnVehicle', function(data, isOwner)
    Jobs.ClearEntities(isOwner)
end)
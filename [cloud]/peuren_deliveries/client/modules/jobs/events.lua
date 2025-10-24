---Event that is executed when the group job is started | From server
---@param data any
RegisterNetEvent('peuren_deliveries:client:StartJob', function(data, isOwner)
    if not data then return end

    local result = Jobs.Load(data)
    if not result then return end

    lib.Notify(lib.Locale('successfully_started_job'), nil, "success")

    if Config.ApplyOutfit then
        local model = GetEntityModel(PlayerPedId())
        lib.Clothing.Set(Config.Outfits[model])
    end

    if not isOwner then return end
    Jobs.HandleJob()
end)

RegisterNetEvent('peuren_deliveries:group:Updated', function(data, isOwner)
    Jobs.Data = data
end)

RegisterNetEvent('peuren_deliveries:group:Deleted', function(data, isOwner)
    Jobs.Clear(isOwner)
end)

RegisterNetEvent('peuren_deliveries:group:MemberAdded', function(data, isOwner)
    if not data then return end

    Jobs.Load(data)
    lib.Notify(lib.Locale('successfully_started_job'), nil, "success")
end)

RegisterNetEvent('peuren_deliveries:group:MemberRemoved', function(data, isOwner)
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

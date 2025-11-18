RegisterNetEvent('peuren_gruppe6:contract:pickup', function(data, isOwner)
    if isOwner then
        Vehicle.SapwnVehicle(Config.Center.Spawns, Config.Contracts[data.type].vehicle)
    end

    if not Vehicle.Marker then Vehicle.Marker = false end
    Jobs.Data.args.job = data.type
    Contracts.Create(data, isOwner)
end)

RegisterNetEvent('peuren_gruppe6:client:contract:next', function(data, isOwner)
    Contracts.Remove(isOwner)
    
    Wait(500)
    
    if not data then
        lib.Notify(lib.Locale('successfully_finished_order'), nil, "success")
        Vehicle.ReturnVehicleMarker()
        return
    end
    
    Jobs.Data.args.job = data.type
    lib.Notify(lib.Locale('finished_go_next_place'), nil, "success")
    Contracts.Create(data, isOwner)
end)
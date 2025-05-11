RegisterServerEvent('VehicleFaction:client:RestartVehicles', function( tag)
    local data = MySQL.query.await('SELECT * FROM vehicle_core WHERE type = ?', {tag})

    for i, v in pairs(data) do
        local vehicle = GetAllVehicles()
        for i = 1, #vehicle do
            if string.match(GetVehicleNumberPlateText(vehicle[i]), v.plate) then
                DeleteEntity(vehicle[i])
            end
        end
    end
    MySQL.Async.fetchAll('UPDATE vehicle_core SET status = 0 WHERE type = ?', {tag})
end)

ESX.RegisterServerCallback('VehicleFaction:server:GetFactionData', function(source, cb, tag)
    local data = MySQL.query.await('SELECT * FROM faction WHERE tag = ?', {tag})
    cb(data)
end)

ESX.RegisterServerCallback('VehicleFaction:server:GetGarageData', function(source, cb, id, tag, status)
    local data = MySQL.query.await('SELECT * FROM vehicle_core WHERE identifier = ? AND type = ? AND status = ?', {id, tag, status})
    cb(data)
end)

ESX.RegisterServerCallback('VehicleFaction:server:GetFactionVehicle', function(source, cb, plate)
    local data = MySQL.query.await('SELECT * FROM vehicle_core WHERE plate = ?', {plate})
    cb(data[1])
end)


ESX.RegisterServerCallback('VehicleFaction:server:Despawn', function(source, callback, plate, coords, colour, tires, body, windows, health, fuel)
    MySQL.Async.fetchAll('SELECT * FROM vehicle_core WHERE plate = @plate', {
        ['@plate'] = plate,
    }, function(results)
        ----------------------------- VEHICLE TIRES -----------------------------
        dataTires = json.decode(results[1].tires)
        for i, v in ipairs(dataTires) do
            for _, gv in ipairs(tires) do
                if v.name == gv.name then
                    v.status = gv.status
                end
            end
        end
        ----------------------------- VEHICLE BODY -----------------------------
        dataBody = json.decode(results[1].body)
        for i, v in ipairs(dataBody) do
            for _, gv in ipairs(body) do
                if v.name == gv.name then
                    v.status = gv.status
                end
            end
        end
        ----------------------------- VEHICLE WINDOWS -----------------------------
        dataWindows = json.decode(results[1].windows)
        for i, v in ipairs(dataWindows) do
            for _, gv in ipairs(windows) do
                if v.name == gv.name then
                    v.status = gv.status
                end
            end
        end

        local vehicle = GetAllVehicles()
        for i = 1, #vehicle do
            if GetVehicleNumberPlateText(vehicle[i]) then
                if string.match(GetVehicleNumberPlateText(vehicle[i]), plate) then
                    DeleteEntity(vehicle[i])
                end
            end
        end
        
        MySQL.Async.fetchAll('UPDATE vehicle_core SET status = 0, fuel = @fuel, tires = @tires, body = @body, windows = @windows, \n\
                                                          coords = @coords, colour = @colour, health = @health WHERE plate = @plate', {
            ['@fuel'] = tonumber(fuel),
            ['@tires'] = json.encode(dataTires),
            ['@body'] = json.encode(dataBody),
            ['@windows'] = json.encode(dataWindows),
            ['@coords'] = json.encode(coords),
            ['@colour'] = json.encode(colour),
            ['@health'] = json.encode(health),
            -- ['@glovebox'] = json.encode(items),
            ['@plate'] = plate,
        }, function(result)
            callback(result)
        end)
    end)
end)

lib.callback.register('VehicleFaction:server:GetVehicleFaction', function(source, tag)
    local vehicles = {}
    for i, v in pairs(GetAllVehicles()) do
        if Entity(v).state.FactionVehicle == tag then
            table.insert(vehicles, {plate = GetVehicleNumberPlateText(v), coords = GetEntityCoords(v)})
        end
    end
    return vehicles
end)
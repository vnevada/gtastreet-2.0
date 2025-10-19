RegisterServerEvent('VehicleFaction:server:RestartVehicles', function(tag)
    local data = MySQL.query.await('SELECT * FROM vehicle_core WHERE type = ?', {tag})
    if not data or #data == 0 then return end

    local platesToUpdate = {}

    for _, v in pairs(data) do
        local deleted = false
        local found = false

        for _, veh in pairs(GetAllVehicles()) do
            if string.match(GetVehicleNumberPlateText(veh), v.plate) then
                found = true
                local driver = GetPedInVehicleSeat(veh, -1)

                if not IsPedAPlayer(driver) then
                    DeleteEntity(veh)
                    Wait(50)
                    if not DoesEntityExist(veh) then
                        deleted = true
                    end
                end
            end
        end

        if (not found) or deleted then
            table.insert(platesToUpdate, v.plate)
        end
    end

    for _, plate in ipairs(platesToUpdate) do
        MySQL.update.await('UPDATE vehicle_core SET status = 0 WHERE plate = ? AND type = ?', {plate, tag})
    end
end)



ESX.RegisterServerCallback('VehicleFaction:server:GetFactionData', function(source, cb, tag)
    local data = MySQL.query.await('SELECT * FROM faction WHERE tag = ?', {tag})
    cb(data)
end)

ESX.RegisterServerCallback('VehicleFaction:server:GetGarageData', function(source, cb, id, tag, status)
    local query
    local params

    if tag == 'LSPD' then
        query = 'SELECT * FROM vehicle_core WHERE type = ? AND status = ?'
        params = {tag, status}
    else
        query = 'SELECT * FROM vehicle_core WHERE identifier = ? AND type = ? AND status = ?'
        params = {id, tag, status}
    end

    local data = MySQL.query.await(query, params)
    cb(data)
end)


ESX.RegisterServerCallback('VehicleFaction:server:GetFactionVehicle', function(source, cb, plate)
    local data = MySQL.query.await('SELECT * FROM vehicle_core WHERE plate = ?', {plate})
    cb(data[1])
end)


ESX.RegisterServerCallback('VehicleFaction:server:Despawn', function(source, callback, plate, coords, colour, colour2, tires, body, windows, health, fuel)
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
                                                          coords = @coords, colour = @colour, colour2 = @colour2, health = @health WHERE plate = @plate', {
            ['@fuel'] = tonumber(fuel) or 100,
            ['@tires'] = json.encode(dataTires),
            ['@body'] = json.encode(dataBody),
            ['@windows'] = json.encode(dataWindows),
            ['@coords'] = json.encode(coords),
            ['@colour'] = json.encode(colour),
            ['@colour2'] = json.encode(colour2),
            ['@health'] = json.encode(health),
            -- ['@glovebox'] = json.encode(items),
            ['@plate'] = plate,
        }, function(result)
            callback(result)
        end)
    end)
end)

ESX.RegisterServerCallback('FactionVehicle:server:GetLSPDVehicles', function(source, cb)
    local data = MySQL.query.await('SELECT plate, name FROM vehicle_core WHERE type = ?', {'LSPD'})
    cb(data)
end)

ESX.RegisterServerCallback('FactionVehicle:server:DeleteVehicle', function(source, cb, plate)
    for _, veh in pairs(GetAllVehicles()) do
        if GetVehicleNumberPlateText(veh) == plate then
            local driver = GetPedInVehicleSeat(veh, -1)

            if driver and IsPedAPlayer(driver) then
                print(('[FactionVehicle] Không xóa được xe %s vì đang có người lái.'):format(plate))
                return cb({ success = false, reason = 'vehicle_in_use' })
            else
                DeleteEntity(veh)
            end
        end
    end

    local deleted = MySQL.update.await('DELETE FROM vehicle_core WHERE plate = ? AND type = ?', {plate, 'LSPD'})
    if deleted > 0 then
        cb({ success = true })
    else
        cb({ success = false, reason = 'db_delete_fail' })
    end
end)


ESX.RegisterServerCallback('FactionVehicle:server:AddVehicle', function(source, cb, data)
    if not data or not data.model or not data.plate then
        print('[FactionVehicle] Thiếu dữ liệu khi thêm xe.')
        return cb(false)
    end

    local exists = MySQL.scalar.await('SELECT 1 FROM vehicle_core WHERE plate = ?', {data.plate})
    if exists then
        print(('[FactionVehicle] Biển số %s đã tồn tại, không thể thêm.'):format(data.plate))
        return cb(false)
    end

    local tires = {
        { name = "wheel_lf", id = 0, status = false },
        { name = "wheel_rf", id = 1, status = false },
        { name = "wheel_lm", id = 2, status = false },
        { name = "wheel_rm", id = 3, status = false },
        { name = "wheel_lr", id = 4, status = false },
        { name = "wheel_rr", id = 5, status = false }
    }

    local body = {
        { name = "door_lf", id = 0, status = 0 },
        { name = "door_rf", id = 1, status = 0 },
        { name = "door_lr", id = 2, status = 0 },
        { name = "door_rr", id = 3, status = 0 },
        { name = "hood",    id = 4, status = 0 },
        { name = "trunk",   id = 5, status = 0 }
    }

    local windows = {
        { name = "window_lf", id = 0, status = 1 },
        { name = "window_rf", id = 1, status = 1 },
        { name = "window_lr", id = 2, status = 1 },
        { name = "window_rr", id = 3, status = 1 }
    }

    local coords = json.encode({
        coords = {
            x = 441.0,
            y = -982.0,
            z = 29.0,
            heading = 90.0
        }
    })

    local insert = MySQL.insert.await([[
        INSERT INTO vehicle_core 
            (name, type, plate, status, fuel, health, colour, colour2, coords, tires, body, windows, garage) 
        VALUES 
            (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    ]], {
        data.model,
        'LSPD',
        data.plate,
        0,
        100.0,
        json.encode({ engine = 1000.0, body = 1000.0, tank = 1000.0 }),
        json.encode({ r = 255, g = 255, b = 255 }),     
        json.encode({ r = 0, g = 0, b = 0 }),    
        coords,
        json.encode(tires),
        json.encode(body),
        json.encode(windows),
        'BetsyoneilMall'
    })

    if insert > 0 then
        TriggerClientEvent('FactionVehicle:client:AddVehicleToNUI', source, {
            plate = data.plate,
            model = data.model,
            garageId = 0,
            status = 0,
            lastDriver = "Chưa sử dụng",
            type = 0
        })
        cb(true)
    else
        cb(false)
    end
end)









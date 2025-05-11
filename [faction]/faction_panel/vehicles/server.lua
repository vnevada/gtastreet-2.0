RegisterServerEvent('FactionVehicle:server:CreateVehicle', function(vehicleName, tag, id)
    local chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789'
    local length = 8
    local randomString = ''

    charTable = {}
    for c in chars:gmatch"." do
        table.insert(charTable, c)
    end

    for i = 1, length do
        randomString = randomString .. charTable[math.random(1, #charTable)]
    end

    local vehicleColour = {
        ["primaryColour"] = 131,
        ["secondColour"] = 0
    }
    local vehicleHealth = {
        ['engine'] = 1000.0,
        ['body'] = 1000.0,
        ['tank'] = 1000.0,
    }
    MySQL.insert.await('INSERT INTO vehicle_core (identifier, name, type, plate, status, colour, coords, health) VALUES\n\
                                                 (@identifier, @name, @type, @plate, 0, @colour, @coords, @health)', {
        ['@identifier'] = 'garage'..id,
        ['@name'] = vehicleName,
        ['@type'] = tag,
        ['@plate'] = randomString,
        ['@colour'] = json.encode(vehicleColour),
        ['@coords'] = json.encode(vehicleCoords),
        ['@health'] = json.encode(vehicleHealth)
    })
end)

RegisterServerEvent('FactionVehicle:server:RemoveVehicle', function(plate, tag)
    MySQL.Async.fetchAll('DELETE FROM vehicle_core WHERE plate = ? AND type = ?', {plate, tag})
end)

ESX.RegisterServerCallback('FactionVehicle:server:GetFactionVehicle', function(source, callback, plate, tag)
    MySQL.Async.fetchAll('SELECT * FROM vehicle_core WHERE plate = @plate and type = @tag', {
        ['@plate'] = plate,
        ['@tag'] = tag
    }, function(results)
        callback(results[1])
    end)
end)

ESX.RegisterServerCallback('FactionVehicle:server:UpdateStatusSpawn', function(source, callback, plate, playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    MySQL.Async.fetchAll('UPDATE vehicle_core SET status = 1, lastDriver = @lastDriver WHERE plate = @plate', {
        ['@plate'] = plate,
        ['@lastDriver'] = xPlayer.getName()
    }, function(result)
        MySQL.Async.fetchAll('SELECT * FROM vehicle_core WHERE plate = @plate', {['@plate'] = plate
        }, function(results)
            -- local items = json.decode(results[1].glovebox)
            -- for i = 1, #items do
            --     exports.ox_inventory:AddItem('glove'..plate, items[i].name, items[i].count, items[i].metadata, items[i].slot)
            -- end

            callback(results[1])
        end)
    end)
end)

ESX.RegisterServerCallback('FactionVehicle:server:Despawn', function(source, callback, plate, tag, coords, colour, tires, body, windows, health, fuel)
    MySQL.Async.fetchAll('SELECT * FROM vehicle_core WHERE plate = @plate AND type = @type', {
        ['@plate'] = plate,
        ['@type'] = tag
    }, function(results)
        ----------------------------- VEHICLE TIRES -----------------------------
        if results then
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

            local inv = exports.ox_inventory:GetInventory('glove'..plate, false)
            local items = {}
            for _, results in pairs(inv.items) do
                local metadata = {}
                if json.encode(results.metadata) ~= '[]' then
                    metadata = results.metadata
                end
                table.insert(items, {
                    ['name'] = results.name,
                    ['slot'] = results.slot,
                    ['count'] = results.count,
                    ['metadata'] = metadata
                })
            end
            exports.ox_inventory:ClearInventory('glove'..plate, false)

            MySQL.Async.fetchAll('UPDATE vehicle_core SET status = 0, fuel = @fuel, tires = @tires, body = @body, windows = @windows, \n\
                                                            coords = @coords, colour = @colour, health = @health, glovebox = @glovebox WHERE plate = @plate AND type = @type', {
                ['@fuel'] = tonumber(fuel),
                ['@tires'] = json.encode(dataTires),
                ['@body'] = json.encode(dataBody),
                ['@windows'] = json.encode(dataWindows),
                ['@coords'] = json.encode(coords),
                ['@colour'] = json.encode(colour),
                ['@health'] = json.encode(health),
                ['@glovebox'] = json.encode(items),
                ['@plate'] = plate,
                ['@type'] = tag
            }, function(result)
                callback(result)
            end)
        end
    end)
end)

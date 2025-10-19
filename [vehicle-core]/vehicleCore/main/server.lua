

local vCore
CreateThread(function()
    while GetResourceState('vCore') ~= 'started' do
        Wait(1000)
    end

    repeat
        vCore = exports['vCore']:getCore()
        Wait(1000)
    until vCore ~= nil

    print('[v] vCore loaded successfully!')
end)

function StringTrim(value)
    return (string.gsub(value, "^%s*(.-)%s*$", "%1"))
end

function GetHourTime(number)
    t = os.date ("*t")
    local time = t.hour + number
    if time >= 24 then
        time = time - 24
        if string.len(time) == 1 then
            time = ('0%s'):format(time)
        end
    end
    return time
end

function GetIdentifier(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    local identifier = xPlayer.getIdentifier()
    return identifier
end

local vehiclePersonal = {}

-- RegisterNetEvent("vehiclePersonal:server:UpdateDataToAll", function()
--     vehiclePersonal = MySQL.query.await('SELECT * FROM vehicle_core')
--     TriggerClientEvent("vehiclePersonal:client:UpdateDataToAll", -1, vehiclePersonal)
-- end)

-- RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
--     vehiclePersonal = MySQL.query.await('SELECT * FROM vehicle_core')
--     TriggerClientEvent("vehiclePersonal:client:UpdateDataToAll", player, vehiclePersonal)
-- end)

RegisterNetEvent('VehiclePersonal:server:UpdateDataToPlayer', function(playerId)
    print(playerId, GetPlayerName(playerId), 'đang yêu cầu Event từ phía Server (VehiclePersonal:server:UpdateDataToPlayer)')
    
    local xPlayer = ESX.GetPlayerFromId(tonumber(playerId))
    local pData = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
    local sqlid = pData[1].id
    
    
    vehiclePersonal = MySQL.query.await('SELECT * FROM vehicle_core WHERE identifier = ?', { sqlid })

    TriggerLatentClientEvent('vehiclePersonal:client:UpdateDataToAll', playerId, 50000, vehiclePersonal)

    -- TriggerClientEvent("vehiclePersonal:client:UpdateDataToAll", playerId, vehiclePersonal)
end)

ESX.RegisterServerCallback('VehicleCore:server:CheckVehicleAvaliable', function(source, callback, plate)
    local response = MySQL.query.await('SELECT status FROM vehicle_core WHERE plate = ?', {plate})
    local valid = false
    for i, v in pairs(GetAllVehicles()) do
        local vPlate = GetVehicleNumberPlateText(v)
        -- if response[1].fakeplate then
        --     if string.match(vPlate, response[1].fakeplate) then
        --         valid = true
        --         break
        --     end
        -- end
        if StringTrim(vPlate) == StringTrim(plate) and response[1].status == 1 then
            valid = true
            break
        end
    end
    callback({done = valid})
end)

ESX.RegisterServerCallback('vehiclePersonal:server:CreatePlayerVehicle', function(source, callback, vehicleInfo)
    local identifier = GetIdentifier(vehicleInfo.playerId)

    local vehicleColour = {
        r = math.random(1, 200),
        g = math.random(1, 200),
        b = math.random(1, 200),
    }
    local vehicleCoords = {
        ['posX'] = vehicleInfo.coords.x,
        ['posY'] = vehicleInfo.coords.y,
        ['posZ'] = vehicleInfo.coords.z,
        ['heading'] = vehicleInfo.heading
    }
    local vehicleHealth = {
        ['engine'] = 1000.0,
        ['body'] = 1000.0,
        ['tank'] = 1000.0,
    }
    MySQL.insert.await('INSERT INTO vehicle_core (identifier, name, type, plate, status, colour, coords, health) VALUES\n\
                                                     (@identifier, @name, @type, @plate, 1, @colour, @coords, @health)', {
        ['@identifier'] = identifier,
        ['@name'] = vehicleInfo.name,
        ['@type'] = 'personal',
        ['@plate'] = vehicleInfo.plate,
        ['@colour'] = json.encode(vehicleColour),
        ['@coords'] = json.encode(vehicleCoords),
        ['@health'] = json.encode(vehicleHealth)
    }, function(results)
        callback({results == true})
    end)
end)

ESX.RegisterServerCallback('vehiclePersonal:server:GetPlayerVehicles', function(source, callback, playerId)
    local identifier = GetIdentifier(playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)

    local pData = MySQL.query.await('SELECT id FROM users WHERE identifier = ?', {identifier})
    local VehicleData = MySQL.query.await('SELECT * FROM vehicle_core WHERE identifier = ?', {pData[1].id})

    for i, v in pairs(GetAllVehicles()) do
        for _, vData in pairs(VehicleData) do
            if vData.status == 0 then
                if StringTrim(GetVehicleNumberPlateText(v)) == StringTrim(vData.plate) then
                    VehicleData[_].status = 1
                end
            end
        end
    end

    for _, vData in pairs(VehicleData) do
        if vData.status == 1 then
            for _, v in pairs(GetAllVehicles()) do
                if DoesEntityExist(v) and StringTrim(GetVehicleNumberPlateText(v)) == StringTrim(vData.plate) then
                    for _, d in pairs(GetAllVehicles()) do
                        if DoesEntityExist(d) and StringTrim(GetVehicleNumberPlateText(d)) == StringTrim(vData.plate) then
                            if v ~= d then
                                if StringTrim(GetVehicleNumberPlateText(v)) == StringTrim(GetVehicleNumberPlateText(d)) and GetEntityModel(d) == GetEntityModel(v) then
                                    DeleteEntity(d)
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    callback(VehicleData)
end)

ESX.RegisterServerCallback('vehiclePersonal:server:GetPlayerVehicle', function(source, callback, plate)
    print(source, GetPlayerName(source), 'đang yêu cầu Callback từ phía Server (vehiclePersonal:server:GetPlayerVehicle)')
    MySQL.Async.fetchAll('SELECT * FROM vehicle_core WHERE plate = @plate', {['@plate'] = plate
    }, function(results)
        callback(results[1])
    end)
end)

ESX.RegisterServerCallback('vehiclePersonal:server:UpdateStatusSpawn', function(source, callback, entity, alarm, lock, vehiclePlate)
    entity = NetworkGetEntityFromNetworkId(entity)
    if DoesEntityExist(entity) then
        Entity(entity).state:set('Alarm', alarm, true)
        Entity(entity).state:set('LockLevel', alarm, true)
        Entity(entity).state:set('noSmashGrab', true, true)
        Entity(entity).state:set('spawnedBy', 'v_list', true)
        Entity(entity).state:set('spawnedAt', GetGameTimer(), true)
        local netId = NetworkGetNetworkIdFromEntity(entity)
        TriggerClientEvent('smashgrab:client:skipAndCleanup', source, netId)
    end

    local response = MySQL.query.await('SELECT garage FROM vehicle_core WHERE plate = ?', {vehiclePlate})

    if exports.mechGarage:CheckGarage(response[1].garage) then
        MySQL.query.await('UPDATE vehicle_core SET status = 1, garage = "BetsyoneilMall" WHERE plate = ?', {vehiclePlate})
    else
        MySQL.query.await('UPDATE vehicle_core SET status = 1 WHERE plate = ?', {vehiclePlate})
    end    
    print(source, GetPlayerName(source), 'đang yêu cầu Callback từ phía Server (vehiclePersonal:server:UpdateStatusSpawn)')
    response = MySQL.query.await('SELECT * FROM vehicle_core WHERE plate = ?', {vehiclePlate})
    TriggerEvent("VehiclePersonal:server:UpdateDataToPlayer", source)
    callback(response[1])
end)

ESX.RegisterServerCallback('vehiclePersonal:server:UpdateOnlyStatusDespawn', function(source, callback, vehiclePlate)
    local response = MySQL.query.await('UPDATE vehicle_core SET status = 0 WHERE plate = ?', {vehiclePlate})
    TriggerEvent("VehiclePersonal:server:UpdateDataToPlayer", source)
    callback(response)
end)

ESX.RegisterServerCallback('vehiclePersonal:server:UpdateStatusDespawn', function(source, callback, vehiclePlate, coords, colour, colour2, tires, body, windows, health, fuel, garage)
    MySQL.Async.fetchAll('SELECT tires, body, windows FROM vehicle_core WHERE plate = @plate', {['@plate'] = vehiclePlate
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
            if StringTrim(GetVehicleNumberPlateText(vehicle[i])) == StringTrim(vehiclePlate) then
                DeleteEntity(vehicle[i])
            end
        end

        MySQL.Async.fetchAll('UPDATE vehicle_core SET status = 0, garage = @garage, fuel = @fuel, tires = @tires, body = @body, windows = @windows, \n\
                                                          coords = @coords, colour = @colour, colour2 = @colour2, health = @health WHERE plate = @plate', {
            ['@garage'] = garage,
            ['@fuel'] = tonumber(fuel) or 100,
            ['@tires'] = json.encode(dataTires),
            ['@body'] = json.encode(dataBody),
            ['@windows'] = json.encode(dataWindows),
            ['@coords'] = json.encode(coords),
            ['@colour'] = json.encode(colour),
            ['@colour2'] = json.encode(colour2),
            ['@health'] = json.encode(health),
            ['@plate'] = vehiclePlate
        }, function(result)
            callback(result)
        end)
        TriggerEvent("VehiclePersonal:server:UpdateDataToPlayer", source)
    end)
end)

RegisterServerEvent("VehicleCore:server:SetEntityFakePlate", function(entity, realPlate, fakePlate)
    entity = NetworkGetEntityFromNetworkId(entity)
    if DoesEntityExist(entity) then
        Entity(entity).state:set('RealPlate', realPlate, true)
    end
end)

RegisterServerEvent("vehiclePersonal:server:DeleteEntityVehicle")
AddEventHandler("vehiclePersonal:server:DeleteEntityVehicle", function(plate)
    for i, v in pairs(GetAllVehicles()) do
        local vPlate = GetVehicleNumberPlateText(v)
        if Entity(v).state.RealPlate then
            if Entity(v).state.RealPlate == plate then
                DeleteEntity(v)
            end
        end
        if vPlate == plate then
            DeleteEntity(v)
        end
    end
end)

RegisterServerEvent('vehiclePersonal:server:UpdateExpireRental', function(plate)
    MySQL.Async.fetchAll('SELECT rental, name, plate FROM vehicle_core WHERE plate = @plate', {['@plate'] = plate
    }, function(results)
        if json.encode(results) ~= '[]' then
            local dataRental = json.decode(results[1].rental)
            
            hour = GetHourTime(1)

            local rental = {
                status = 0,
                renew = dataRental.renew,
                time = dataRental.time,
                timestamp = dataRental.time,
                expire = os.time()+600
            }
            local time = os.date('*t', os.time()+600)

            local content = ('Phương tiện **%s** (Plate: **%s**) đã hết hạn và chờ gia hạn, sẽ xóa vào lúc: %s:%s:%s - %s/%s/%s.'):format(results[1].name, results[1].plate, time.hour, time.min, time.sec, time.day, time.month, time.year)
            TriggerEvent('AdminLog:server:RentalLogs', 16754475, 'Phương tiện hết hạn thuê', content)

            MySQL.Async.fetchAll('UPDATE vehicle_core SET rental = @rental WHERE plate = @plate', {
                ['@rental'] = json.encode(rental),
                ['@plate'] = plate
            })
        end
    end)
end)

RegisterServerEvent('vehiclePersonal:server:RemoveVehicleRental', function(id, plate)
    local globalVehicles = GetAllVehicles()
    for i = 1, #globalVehicles, 1 do
        if StringTrim(GetVehicleNumberPlateText(globalVehicles[i])) == StringTrim(plate) then
            DeleteEntity(globalVehicles[i])
        end
    end
    local data = MySQL.query.await('SELECT name, plate FROM vehicle_core WHERE plate = @plate', {['@plate'] = plate})

    local content = ('Phương tiện **%s** (Plate: **%s**) đã bị xóa vì người thuê xe không gia hạn.'):format(data[1].name or 'Không xác định', data[1].plate)
    TriggerEvent('AdminLog:server:RentalLogs', 10369833, 'Xóa phương tiện', content)

    MySQL.Async.fetchAll('DELETE FROM vehicle_core WHERE id = @id', {['@id'] = id})

end)

RegisterServerEvent('vehiclePersonal:server:PaymentPocket', function(playerId, price)
    exports.ox_inventory:RemoveItem(playerId, 'money', price)
end)

RegisterServerEvent('vehiclePersonal:server:PaymentBank', function(playerId, price, reason)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    xPlayer.removeAccountMoney('bank', price, reason)
end)

RegisterServerEvent('vehiclePersonal:server:RenewVehicleRental', function(playerId, price, plate)
    local timestamp = os.time()+3600

    local time = os.date("*t", os.time()+3600)
    time = ('%s:%s:%s %s/%s/%s'):format(time.hour, time.min, time.sec, time.day, time.month, time.year)

    local rental = {
        renew = price,
        status = 1,
        time = time,
        timestamp = timestamp,
    }

    local xPlayer = ESX.GetPlayerFromId(playerId)
    local content = ('**%s** đã gia hạn phương tiện **%s** và sẽ hết hạn vào lúc: **%s**.'):format(xPlayer.getName(), plate, time)
    TriggerEvent('AdminLog:server:RentalLogs', 13216867, 'Phương tiện hết hạn thuê', content)

    MySQL.Async.fetchAll('UPDATE vehicle_core SET rental = @rental WHERE plate = @plate', {
        ['@rental'] = json.encode(rental),
        ['@plate'] = plate
    })
    -- local vehicle = GetAllVehicles()
    -- for v = 1, #vehicle do
    --     if string.match(GetVehicleNumberPlateText(vehicle[v]), plate) then
    --         FreezeEntityPosition(vehicle[v], false)
    --     end
    -- end
    TriggerClientEvent('vehiclePersonal:client:SendMessageRental', playerId, playerId, time)
end)

-- Citizen.CreateThread(function()
--     while true do
--         local response = MySQL.query.await('SELECT plate FROM vehicle_core')
--         local Sleep = 60000
--         if response then
--             for _, data in pairs(response) do
--                 if data.plate then
--                     Sleep = 10000
--                     for i, v in pairs(GetAllVehicles()) do
--                         if DoesEntityExist(v) and StringTrim(GetVehicleNumberPlateText(v)) == StringTrim(data.plate) then
--                             for _, d in pairs(GetAllVehicles()) do
--                                 if DoesEntityExist(d) and StringTrim(GetVehicleNumberPlateText(d)) == StringTrim(data.plate) then
--                                     -- print(GetVehicleNumberPlateText(v), GetVehicleNumberPlateText(d), v, d)
--                                     if GetVehicleNumberPlateText(v) == GetVehicleNumberPlateText(d) and v ~= d and GetEntityModel(d) == GetEntityModel(v) then
--                                         DeleteEntity(d)
--                                         -- MySQL.Async.fetchAll('UPDATE vehicle_core SET status = 0 WHERE plate = ? OR fakeplate = ?', {
--                                         --     GetVehicleNumberPlateText(d), Entity(d).state.RealPlate
--                                         -- })

--                                         TriggerEvent('AdminLog:server:AddLog', 'vehremove', 'red', ('Phương tiện %s (%s) đã bị xóa vì có sự trùng khớp.'):format(GetEntityModel(d), GetVehicleNumberPlateText(d)))
--                                         Wait(5000)
--                                     end
--                                 end
--                             end
--                         end
--                     end
--                 end
--             end
--         end
--         Citizen.Wait(Sleep)
--     end
-- end)

local vehRent = {}

Citizen.CreateThread(function()
    while true do
        local data = MySQL.query.await('SELECT * FROM vehicle_core WHERE status = 1')
        vehRent = data
        local Sleep = 60000
        for i, results in pairs(data) do
            if results.status == 1 then 
                local vehicle = GetAllVehicles()
                local vehicleNotSpawn = true

                for v = 1, #vehicle do
                    if StringTrim(GetVehicleNumberPlateText(vehicle[v])) == StringTrim(results.plate) then
                        vehicleNotSpawn = false
                    end
                    if results.fakeplate then 
                        if StringTrim(GetVehicleNumberPlateText(vehicle[v])) == StringTrim(results.fakeplate) then
                            vehicleNotSpawn = false
                        end
                    end
                end

                if vehicleNotSpawn and results.coords ~= 'null' then
                    local dataHealth = json.decode(results.health)
                    local dataColour = json.decode(results.colour)
                    local dataColour2 = json.decode(results.colour2)

                    local dataTires = json.decode(results.tires)
                    local dataBody = json.decode(results.body)
                    local dataWindows = json.decode(results.windows)

                    local dataCoords = json.decode(results.coords or "{}")        

                    if dataCoords and dataCoords.posX and dataCoords.posY and dataCoords.posZ then
                        coords = vector3(tonumber(dataCoords.posX),tonumber(dataCoords.posY),tonumber(dataCoords.posZ))
                    else
                        print("[vehicleNotSpawn] Invalid coords data, using fallback position", results.id, results.name, results.plate)
                        coords = vector3(0.0, 0.0, 0.0)
                    end

                    local properties = {
                        plate = results.plate,
                        bodyHealth = dataHealth.body,
                        engineHealth = dataHealth.engine,
                        tankHealth = dataHealth.tank,
                    }

                    local xPlayer = ESX.OneSync.GetClosestPlayer(coords, 300)

                    if xPlayer then
                        if results.fakeplate ~= nil then
                            properties.plate = results.fakeplate
                        end
                        if properties.plate ~= '' then
                            for v = 1, #vehicle do
                                if StringTrim(GetVehicleNumberPlateText(vehicle[v])) == StringTrim(properties.plate) then
                                    DeleteEntity(vehicle[v])
                                end
                            end
                            ESX.OneSync.SpawnVehicle(results.name, coords, dataCoords.heading, properties, function (NetworkId)
                                local Vehicle = NetworkGetEntityFromNetworkId(NetworkId) -- returns the vehicle handle, from the NetworkId.
                                local Exists = DoesEntityExist(Vehicle) -- returns true/false depending on if the vehicle exists.

                                for i = 1, #dataBody do
                                    if dataBody[i].status == 1 then SetVehicleDoorBroken(Vehicle, dataTires[i].id, false) end
                                end

                                SetVehicleDoorsLocked(Vehicle, 2)
                                Entity(Vehicle).state:set('Locked', true, true)
                                Entity(Vehicle).state:set('PlayerVehicle', true, true)

                                Entity(Vehicle).state:set('noSmashGrab', true, true)
                                Entity(Vehicle).state:set('spawnedBy', 'server_autospawn', true)
                                Entity(Vehicle).state:set('spawnedAt', GetGameTimer(), true)

                                local src = source
                                local netId = NetworkGetNetworkIdFromEntity(Vehicle)
                                if src then
                                    TriggerClientEvent('smashgrab:client:skipAndCleanup', src, netId)
                                end

                                Entity(Vehicle).state:set('RealPlate', results.plate, true)

                                SetVehicleCustomPrimaryColour(Vehicle, tonumber(dataColour.r), tonumber(dataColour.g), tonumber(dataColour.b))
                                SetVehicleCustomSecondaryColour(Vehicle, tonumber(dataColour2.r), tonumber(dataColour2.g), tonumber(dataColour2.b))

                                TriggerClientEvent('VehicleCore:client:SetVehicleStatus', tonumber(xPlayer.id), results.name, properties.plate, dataBody, dataWindows, results.fuel, results.mods)

                                Entity(Vehicle).state:set('RealPlate', results.plate, true)

                                local insurance = json.decode(results.insurance)
                                if insurance.alarm then
                                    if tonumber(insurance.alarm) > 0 then
                                        Entity(Vehicle).state:set('Alarm', tonumber(insurance.alarm), true)
                                    end
                                end
                                if insurance.lock then
                                    if tonumber(insurance.lock) > 0 then
                                        Entity(Vehicle).state:set('LockLevel', tonumber(insurance.lock), true)
                                    end
                                end

                                local LogData = {
                                    color = 'green',
                                    title = ('%s - Spawn Vehicle'):format(properties.plate),
                                    content = ('Đã được spawn ra bởi hệ thống.\n\n\
                                            Health hiện tại:\n\
                                            Body: %s\n\
                                            Engine: %s\n\
                                            Tank: %s'):format(dataHealth.body, dataHealth.engine, dataHealth.tank)
                                }
                                TriggerEvent('AdminLog:server:AddLog', 'vehicles', LogData.color, LogData.title, LogData.content)

                                print(Exists and 'Successfully Spawned Vehicle!' or 'Failed to Spawn Vehicle!', properties.plate, results.plate)
                                Sleep = 1000
                            end)
                        end
                    end
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 60000
        local data = MySQL.query.await('SELECT rental, type, id, plate FROM vehicle_core WHERE type = "rental"')
        for i = 1, #data do
            local rental = json.decode(data[i].rental)
            if data[i].type == 'rental' then
                if rental.status == 1 then
                    local rentalTime = rental.timestamp
                    if rentalTime and rentalTime < os.time() then
                        TriggerEvent("vehiclePersonal:server:UpdateExpireRental", data[i].plate)
                    end
                elseif rental.status == 0 then
                    local expireRental = rental.expire
                    if expireRental < os.time() then
                        TriggerEvent("vehiclePersonal:server:RemoveVehicleRental", data[i].id, data[i].plate)
                    end
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

Citizen.CreateThread(function()
    while true do
        local data = MySQL.query.await('SELECT status, plate, fakeplate FROM vehicle_core WHERE status = 1')
        local Sleep = 60000
        for i, results in pairs(data) do
            if results.status == 1 then
                local vehicle = GetAllVehicles()

                for v = 1, #vehicle do
                    if StringTrim(GetVehicleNumberPlateText(vehicle[v])) == StringTrim(results.plate) then
                        
                        local coords = GetEntityCoords(vehicle[v])
                        local heading = GetEntityHeading(vehicle[v])
                        local vehicleCoords = {
                            ['posX'] = coords.x,
                            ['posY'] = coords.y,
                            ['posZ'] = coords.z,
                            ['heading'] = heading or 0
                        }

                        MySQL.query.await('UPDATE vehicle_core SET coords = ? WHERE plate = ? OR fakeplate = ?', {json.encode(vehicleCoords), results.plate, results.fakeplate})

                    end
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

AddEventHandler('onResourceStart', function(resourceName)
    if (GetCurrentResourceName() ~= resourceName) then
        return
    end
    local response = MySQL.query.await('SELECT plate, fakeplate, garage, health FROM vehicle_core WHERE status = 1 AND type = "personal"')
    for i, results in pairs(response) do
        local health = nil
        for _, v in pairs(GetAllVehicles()) do
            if DoesEntityExist(v) then
                local vPlate = GetVehicleNumberPlateText(v)
                
                local checkPlate = results.plate
                if Entity(v).state.RealPlate then
                    checkPlate = results.fakeplate
                end

                if checkPlate then
                    if StringTrim(vPlate) == StringTrim(checkPlate) then
                        health = GetVehicleEngineHealth(v)
                        DeleteEntity(v)
                    end
                end
            end
        end
        if not string.match(results.garage, 'House Garage') then
            local GarageCoords = exports.vehicleGarage:GetGarageParking(results.garage)
            local random = math.random(#GarageCoords)
            local vehicleCoords = {
                ['posX'] = GarageCoords[random].x,
                ['posY'] = GarageCoords[random].y,
                ['posZ'] = GarageCoords[random].z,
                ['heading'] = GarageCoords[random].w
            }

            local vHealth = json.decode(results.health)
            if not health then
                health = vHealth.engine
            end
            local health = {
                ['engine'] = health/2,
                ['tank'] = vHealth.tank,
                ['body'] = vHealth.body,
            }
            MySQL.query.await('UPDATE vehicle_core SET status = 0, coords = ?, health = ? WHERE plate = ? OR fakeplate = ?', {json.encode(vehicleCoords), json.encode(health), results.plate, results.fakeplate})
        end
        -- MySQL.query.await('UPDATE vehicle_core SET status = 0 WHERE plate = ?', {response[i].plate})
    end
end)

RegisterNetEvent('esx:playerDropped', function(playerId, reason)
    for i, results in pairs(vehRent) do
        if results.status == 1 then
            local vehicle = GetAllVehicles()
            for v = 1, #vehicle do
                local vPlate = GetVehicleNumberPlateText(vehicle[v])
            
                local checkPlate = results.plate

                if results.fakeplate then
                    checkPlate = results.fakeplate
                end

                if StringTrim(vPlate) == StringTrim(checkPlate) then

                    local coords = GetEntityCoords(vehicle[v])
                    local heading = GetEntityHeading(vehicle[v])

                    local vehicleCoords = {
                        ['posX'] = coords.x,
                        ['posY'] = coords.y,
                        ['posZ'] = coords.z,
                        ['heading'] = heading
                    }

                    local wheel_lf, wheel_rf, wheel_lm, wheel_rm, wheel_lr, wheel_rr, wheel_45, wheel_47 = 0, 0, 0, 0, 0, 0, 0, 0
                    if IsVehicleTyreBurst(vehicle[v], 0, false) == 1 then wheel_lf = 1 end
                    if IsVehicleTyreBurst(vehicle[v], 1, false) == 1 then wheel_rf = 1 end
                    if IsVehicleTyreBurst(vehicle[v], 2, false) == 1 then wheel_lm = 1 end
                    if IsVehicleTyreBurst(vehicle[v], 3, false) == 1 then wheel_rm = 1 end
                    if IsVehicleTyreBurst(vehicle[v], 4, false) == 1 then wheel_lr = 1 end
                    if IsVehicleTyreBurst(vehicle[v], 5, false) == 1 then wheel_rr = 1 end
                    if IsVehicleTyreBurst(vehicle[v], 45, false) == 1 then wheel_45 = 1 end
                    if IsVehicleTyreBurst(vehicle[v], 47, false) == 1 then wheel_47 = 1 end
                    local vehicleTire = {
                        { ["name"] = "wheel_lf", ["id"] = 0,  ["status"] = wheel_lf },
                        { ["name"] = "wheel_rf", ["id"] = 1,  ["status"] = wheel_rf },
                        { ["name"] = "wheel_lm", ["id"] = 2,  ["status"] = wheel_lm },
                        { ["name"] = "wheel_rm", ["id"] = 3,  ["status"] = wheel_rm },
                        { ["name"] = "wheel_lr", ["id"] = 4,  ["status"] = wheel_lr },
                        { ["name"] = "wheel_rr", ["id"] = 5,  ["status"] = wheel_rr },
                        { ["name"] = "wheel_45", ["id"] = 45, ["status"] = wheel_45 },
                        { ["name"] = "wheel_47", ["id"] = 47, ["status"] = wheel_47 },
                    }
                    local window_lf, window_rf, window_lr, window_rr, window_lm, window_rm, window_sc, window_scr = 1, 1, 1, 1, 1, 1, 1, 1
                    if IsVehicleWindowIntact(vehicle[v], 0) ~= 1 then window_lf = 0 end
                    if IsVehicleWindowIntact(vehicle[v], 1) ~= 1 then window_rf = 0 end
                    if IsVehicleWindowIntact(vehicle[v], 2) ~= 1 then window_lr = 0 end
                    if IsVehicleWindowIntact(vehicle[v], 3) ~= 1 then window_rr = 0 end
                    if IsVehicleWindowIntact(vehicle[v], 4) ~= 1 then window_lm = 0 end
                    if IsVehicleWindowIntact(vehicle[v], 5) ~= 1 then window_rm = 0 end
                    if IsVehicleWindowIntact(vehicle[v], 6) ~= 1 then window_sc = 0 end
                    if IsVehicleWindowIntact(vehicle[v], 7) ~= 1 then window_scr = 0 end
                    local vehicleWindows = {
                        { ['name'] = 'window_lf',  ['id'] = 0, ['status'] = window_lf  },
                        { ['name'] = 'window_rf',  ['id'] = 1, ['status'] = window_rf  },
                        { ['name'] = 'window_lr',  ['id'] = 2, ['status'] = window_lr  },
                        { ['name'] = 'window_rr',  ['id'] = 3, ['status'] = window_rr  },
                        { ['name'] = 'window_lm',  ['id'] = 4, ['status'] = window_lm  },
                        { ['name'] = 'window_rm',  ['id'] = 5, ['status'] = window_rm  },
                        { ['name'] = 'window_sc',  ['id'] = 6, ['status'] = window_sc  },
                        { ['name'] = 'window_scr', ['id'] = 7, ['status'] = window_scr },
                    }
                    
                    local vehicleHealth = {
                        ['engine'] = GetVehicleEngineHealth(vehicle[v]),
                        ['body'] = GetVehicleBodyHealth(vehicle[v]),
                        ['tank'] = GetVehiclePetrolTankHealth(vehicle[v]),
                    }

                    local vehicleBody = {
                        { ['name'] = 'door_lf', ['id'] = 0, ['status'] = 0 },
                        { ['name'] = 'door_rf', ['id'] = 1, ['status'] = 0 },
                        { ['name'] = 'door_lr', ['id'] = 2, ['status'] = 0 },
                        { ['name'] = 'door_rr', ['id'] = 3, ['status'] = 0 },
                        { ['name'] = 'hood',    ['id'] = 4, ['status'] = 0 },
                        { ['name'] = 'trunk',   ['id'] = 5, ['status'] = 0 },
                    }

                    local fuel = vCore.Vehicle.GetFuel(vehicle[v])
                    if not fuel then fuel = Entity(vehicleId).state.fuel end

                    MySQL.Async.fetchAll('UPDATE vehicle_core SET coords = @coords,\n\
                                          \
                                          fuel = @fuel, tires = @tires, health = @health, windows = @windows, body = @body\n\
                                          \
                                          WHERE plate = @plate', {
                        ['@fuel'] = fuel or 70,
                        ['@tires'] = json.encode(vehicleTire),
                        ['@health'] = json.encode(vehicleHealth),
                        ['@windows'] = json.encode(vehicleWindows),
                        ['@body'] = json.encode(vehicleBody),

                        ['@coords'] = json.encode(vehicleCoords),
                        ['@plate'] = results.plate
                    })

                    local LogData = {
                        color = 'red',
                        title = ('%s - Update Vehicle'):format(results.plate),
                        content = ('Đã được cập nhật vị trí phương tiện chủ sở hữu đã thoát game.\n\n\
                                   Health hiện tại:\n\
                                   Body: %s\n\
                                   Engine: %s\n\
                                   Tank: %s'):format(GetVehicleEngineHealth(vehicle[v]), GetVehicleBodyHealth(vehicle[v]), GetVehiclePetrolTankHealth(vehicle[v]))
                    }
                    TriggerEvent('AdminLog:server:AddLog', 'vehicles', LogData.color, LogData.title, LogData.content)
                end
            end
        end
    end
end)


local allEvents = {
    ["VehicleCore:server:GivePlayerKeys"]   = false,
}

local fiveguard_resource = ""
AddEventHandler("fg:ExportsLoaded", function(fiveguard_res, res)
    if res == "*" or res == GetCurrentResourceName() then
        fiveguard_resource = fiveguard_res
        for event,cross_scripts in pairs(allEvents) do
            local retval, errorText = exports[fiveguard_res]:RegisterSafeEvent(event, {
                ban = true,
                log = true
            }, cross_scripts)
            if not retval then
                print("[fiveguard safe-events] "..errorText)
            end
        end
    end
end)

RegisterNetEvent('VehicleCore:server:GivePlayerKeys', function(plate, price)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end
    local xPlayer = ESX.GetPlayerFromId(source)
    exports.ox_inventory:RemoveItem(source, 'money', price)
    exports.ox_inventory:AddItem(source, 'vehiclekey', 1, {
        description = 'Chìa khóa xe '.. plate,
        plate = plate})

    TriggerEvent('AdminLog:server:AddLog', 'createkeys', 'green', ('Create Keys %s'):format(plate), ('%s đã tạo chìa khóa %s'):format(xPlayer.getName(), plate))
end)

lib.callback.register('VehicleCore:callback:GetVehicleHealth', function(source, plate)
    for i, v in pairs(GetAllVehicles()) do
        if StringTrim(GetVehicleNumberPlateText(v)) == StringTrim(plate) then
            return GetVehicleEngineHealth(v)
        end
    end
end)





function DumpTable(table, nb)
	if nb == nil then
		nb = 0
	end

	if type(table) == 'table' then
		local s = ''
		for _ = 1, nb + 1, 1 do
			s = s .. "    "
		end

		s = '{\n'
		for k, v in pairs(table) do
			if type(k) ~= 'number' then k = '"' .. k .. '"' end
			for _ = 1, nb, 1 do
				s = s .. "    "
			end
			s = s .. '[' .. k .. '] = ' .. DumpTable(v, nb + 1) .. ',\n'
		end

		for _ = 1, nb, 1 do
			s = s .. "    "
		end

		return s .. '}'
	else
		return tostring(table)
	end
end
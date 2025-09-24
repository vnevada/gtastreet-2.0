local timeRental = 1 -- 1 hours

function GetSQLId(xPlayer)
    local pData = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
    return pData[1].id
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

RegisterNetEvent("VehicleRental:server:UpdateDataToAll", function()
    local response = MySQL.query.await('SELECT * FROM vehicle_rental')
    TriggerClientEvent("VehicleRental:client:UpdateData", -1, response)
end)

lib.callback.register('VehicleRental:server:GetData', function()
    local response = MySQL.query.await('SELECT * FROM vehicle_rental')
    return response
end)

ESX.RegisterServerCallback('vehicle_rental:server:GetData', function(source, cb)
    MySQL.Async.fetchAll('SELECT * FROM vehicle_rental', {
    }, function(results)
        cb(json.decode(results[1]))
    end)
end)

ESX.RegisterServerCallback('vehicle_rental:server:CreateVehicle', function(src, cb, data, veh)
    local vehicle = {
        ['model'] = data.model,
        ['posX'] = data.posX,
        ['posY'] = data.posY,
        ['posZ'] = data.posZ,
        ['heading'] = data.heading
    }

    local rental = {
        ['price'] = data.price,
        ['stock'] = 0,
    }
    MySQL.insert.await('INSERT INTO vehicle_rental (plate, vehicle, rental) VALUES\n\
                                                     (@plate, @vehicle, @rental)', {
        ['@plate'] = veh.plate,
        ['@vehicle'] = json.encode(vehicle),
        ['@rental'] = json.encode(rental)
    }, function(results)
    end)
    cb(true)
end)

ESX.RegisterServerCallback('vehicle_rental:server:GetVehicleFromPlate', function(src, cb, veh)
    MySQL.Async.fetchAll('SELECT * FROM vehicle_rental WHERE plate = ?', {veh.plate}, function(results)
        cb(results[1])
    end)
end)

ESX.RegisterServerCallback('vehicle_rental:server:GetVehicleFromId', function(src, cb, rentalId)
    MySQL.Async.fetchAll('SELECT * FROM vehicle_rental WHERE id = ?', {rentalId}, function(results)
        cb(results[1])
    end)
end)

RegisterNetEvent('vehicle_rental:server:UpdateRentalPlate', function(rentalId, plate)
    MySQL.Async.fetchAll('UPDATE vehicle_rental SET plate = @plate WHERE id = @id', {
        ['@plate'] = plate,
        ['@id']    = rentalId
    })
end)

RegisterNetEvent('vehicle_rental:server:UpdateRentalStock', function(plate)
    MySQL.Async.fetchAll('SELECT * FROM vehicle_rental WHERE plate = @plate', {
        ['@plate'] = plate
    }, function(results)
        local rental = json.decode(results[1].rental)        

        if rental.stock > 0 then
            rental.stock = rental.stock - 1
        end
        MySQL.Async.fetchAll('UPDATE vehicle_rental SET rental = @rental WHERE plate = @plate', {
            ['@rental'] = json.encode(rental),
            ['@plate'] = plate
        })
        TriggerEvent('VehicleRental:server:UpdateDataToAll')
    end)
end)

RegisterNetEvent('vehicle_rental:server:UpdateRentalCoords', function(playerCoords, plate)
    MySQL.Async.fetchAll('SELECT * FROM vehicle_rental WHERE plate = @plate', {
        ['@plate'] = plate
    }, function(results)
        local vehicle = json.decode(results[1].vehicle)        
        vehicle.posX = playerCoords.x
        vehicle.posY = playerCoords.y
        vehicle.posZ = playerCoords.z
        MySQL.Async.fetchAll('UPDATE vehicle_rental SET vehicle = @vehicle WHERE plate = @plate', {
            ['@vehicle'] = json.encode(vehicle),
            ['@plate'] = plate
        })
        TriggerEvent('VehicleRental:server:UpdateDataToAll')
    end)
end)

RegisterNetEvent('vehicle_rental:server:UpdateRentalSpawn', function(playerCoords, playerHeading, plate)
    local spawn = {
        ['x'] = playerCoords.x,
        ['y'] = playerCoords.y,
        ['z'] = playerCoords.z,
        ['heading'] = playerHeading
    }

    MySQL.Async.fetchAll('UPDATE vehicle_rental SET spawn = @spawn WHERE plate = @plate', {
        ['@spawn'] = json.encode(spawn),
        ['@plate'] = plate
    })
    TriggerEvent('VehicleRental:server:UpdateDataToAll')
end)

RegisterNetEvent('vehicle_rental:server:UpdateRental', function(plate, configData)
    MySQL.Async.fetchAll('SELECT * FROM vehicle_rental WHERE plate = @plate', {
        ['@plate'] = plate
    }, function(results)
        local rental = json.decode(results[1].rental)    

        if rental.price ~= configData.price then
            rental.price = configData.price
        else rental.price = rental.price
        end
        if rental.stock ~= configData.stock then
            rental.stock = configData.stock
        else rental.stock = rental.stock
        end
        

        MySQL.Async.fetchAll('UPDATE vehicle_rental SET rental = @rental WHERE plate = @plate', {
            ['@rental'] = json.encode(rental),
            ['@plate'] = plate
        })
        TriggerEvent('VehicleRental:server:UpdateDataToAll')
    end)
end)

RegisterNetEvent('vehicle_rental:server:RemoveRental', function(plate)
    local globalVehicles = GetAllVehicles()
    for i = 1, #globalVehicles, 1 do
        if string.match(GetVehicleNumberPlateText(globalVehicles[i]), plate) then
            if DoesEntityExist(globalVehicles[i]) then
                DeleteEntity(globalVehicles[i])
                MySQL.Async.fetchAll('DELETE FROM vehicle_rental WHERE plate = @plate', {
                    ['@plate'] = plate
                }, function(results)
                end)
                TriggerEvent('VehicleRental:server:UpdateDataToAll')
            end
        end
    end
end)

function GetIdentifier(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    local identifier = xPlayer.getIdentifier()
    return identifier
end

-- Citizen.CreateThread(function()
--     local time = os.date('*t', os.time()+600)
--     print(time.hour, time.min, time.sec, time.day, time.month, time.year)
-- end)

RegisterServerEvent('vehicle_rental:server:CreatePlayerVehicle', function(vehicleInfo, playerId, price, time)
    local xPlayer = ESX.GetPlayerFromId(playerId)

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

    local rentTime
    local rentTimestamp

    if not time then
        local rentTimestamp = os.time()+3600
        local rentTime = os.date("*t", os.time()+3600)
        rentTime = ('%s:%s:%s %s/%s/%s'):format(rentTime.hour, rentTime.min, rentTime.sec, rentTime.day, rentTime.month, rentTime.year)

    else
        local rentTimestamp = os.time() + time
        local rentTime = os.date("*t", os.time() + time)
        rentTime = ('%s:%s:%s %s/%s/%s'):format(rentTime.hour, rentTime.min, rentTime.sec, rentTime.day, rentTime.month, rentTime.year)
    end

    

    local rentalData = {
        status = 1,
        renew = price,
        time = rentTime,
        timestamp = rentTimestamp
    }


    MySQL.insert.await('INSERT INTO vehicle_core (identifier, name, type, rental, plate, status, colour, coords, health) VALUES\n\
                                                     (@identifier, @name, @type, @rental, @plate, 0, @colour, @coords, @health)', {
        ['@identifier'] = GetSQLId(xPlayer),
        ['@name'] = vehicleInfo.name,
        ['@type'] = 'rental',
        ['@rental'] = json.encode(rentalData),
        ['@plate'] = 'RT'..playerId,
        ['@colour'] = json.encode(vehicleColour),
        ['@coords'] = json.encode(vehicleCoords),
        ['@health'] = json.encode(vehicleHealth)
    })
    MySQL.Async.fetchAll('SELECT * FROM vehicle_core WHERE plate = @plate', {['@plate'] = 'RT'..playerId
    }, function(results)
        MySQL.Async.fetchAll('UPDATE vehicle_core SET plate = @plate WHERE id = @id', {
            ['@plate'] = 'RT'..results[1].id,
            ['@id'] = results[1].id
        })

        local xPlayer = ESX.GetPlayerFromId(playerId)
        local content = ('**%s** đã thuê phương tiện **%s** (Plate: **%s**) với giá **$%s**.'):format(xPlayer.getName(), vehicleInfo.name, 'RT'..results[1].id, rentalData.renew)
        TriggerEvent('AdminLog:server:RentalLogs', 5942101, 'Thuê phương tiện', content)
    
        TriggerClientEvent('vehicle_rental:client:SendMessageRental', playerId, time, 'RT'..results[1].id)
    end)
end)

RegisterServerEvent('vehicle_rental:server:PaymentPocket', function(playerId, price)
    exports.ox_inventory:RemoveItem(playerId, 'money', price)
end)

RegisterServerEvent('vehicle_rental:server:PaymentBank', function(playerId, price)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    xPlayer.removeAccountMoney('bank', price, 'Thuê xe')
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        local data = MySQL.query.await('SELECT plate, vehicle FROM vehicle_rental')
        
        for i, results in pairs(data) do
            local dataRental = json.decode(results.vehicle)

            local coords = vector3(dataRental.posX, dataRental.posY, dataRental.posZ)
            local vehicle, vehicleCoords = lib.getClosestVehicle(coords, 1.3, false)
            if not vehicle then
                for _, v in ipairs(GetAllVehicles()) do
                    if string.match(GetVehicleNumberPlateText(v), results.plate) then
                        DeleteEntity(v)
                    end
                end
                ESX.OneSync.SpawnVehicle(dataRental.model, coords, dataRental.heading, {plate = results.plate}, function (NetworkId)
                    local Vehicle = NetworkGetEntityFromNetworkId(NetworkId) -- returns the vehicle handle, from the NetworkId.
                    local Exists = DoesEntityExist(Vehicle) -- returns true/false depending on if the vehicle exists.
                    SetEntityRoutingBucket(Vehicle, 0)
                    SetVehicleNumberPlateText(Vehicle, results.plate)
                
                    print('Rental', Exists and 'Successfully Spawned Vehicle!' or 'Failed to Spawn Vehicle!')
                end)
            end
        end
        Citizen.Wait(Sleep)
    end
end)

Citizen.CreateThread(function()
    while true do
        local RentData = MySQL.query.await('SELECT plate, vehicle FROM vehicle_rental')
        local Sleep = 30000
        for i, results in pairs(RentData) do
                
            local vehicle = GetAllVehicles()
            for v = 1, #vehicle do
                if GetVehicleNumberPlateText(vehicle[v]) then
                    if string.match(GetVehicleNumberPlateText(vehicle[v]), results.plate) then
                        local dataCoords = json.decode(results.vehicle)
                        local coords = vec3(dataCoords.posX, dataCoords.posY, dataCoords.posZ)
                        local xPlayer = ESX.OneSync.GetClosestPlayer(coords, 300)

                        if xPlayer then
                            local id = string.gsub(GetVehicleNumberPlateText(vehicle[v]), "VR", '')
                            if tonumber(id) == results.id then
                                Sleep = 0
                                if not IsPedAPlayer(GetPedInVehicleSeat(vehicle[v], -1)) then
                                    TaskLeaveVehicle(GetPedInVehicleSeat(vehicle[v], -1), vehicle[v], 0)
                                    Sleep = 5
                                end
                            end
                        end

                    end
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

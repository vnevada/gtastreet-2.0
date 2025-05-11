RegisterServerEvent('PoliceImpound:server:debug', function(playerPed, coords, vehicle)
    local vehicles = GetAllVehicles()
    for i = 1, #vehicles do
        local vehicleCoords = GetEntityCoords(vehicles[i])
        local dist = #(coords - vehicleCoords)
        if dist < 5 then
            print(vehicles[i], GetVehicleIndexFromEntityIndex(vehicle))
        end
    end
end)

ESX.RegisterServerCallback('PoliceImpound:server:CheckVehiclePersonal', function(src, callback, plate, data)
    local xPlayer = ESX.GetPlayerFromId(src)
    MySQL.Async.fetchAll('SELECT * FROM vehicle_core WHERE plate = ?', {plate}, function(results)
        print(json.encode(results), plate)
        if json.encode(results) == '[]' then callback({results = 'false1'}) end
        if results[1].type ~= 'personal' and results[1].type ~= 'business' then callback({results = 'false2'}) end

        local impound = {
            officer = xPlayer.getName(),
            price   = data.price,
            reason  = data.reason,
            date    = os.date("%d/%m/%Y | %X"),
        }

        MySQL.Async.fetchAll('UPDATE vehicle_core SET status = 0 WHERE plate = ?', {plate}, function(results)
            MySQL.Async.fetchAll('UPDATE vehicle_core SET impound = ? WHERE plate = ?', {json.encode(impound), plate})
            local vehicle = GetAllVehicles()
            for i = 1, #vehicle do
                if GetVehicleNumberPlateText(vehicle[i]) == plate then
                    DeleteEntity(vehicle[i])
                end
            end
            callback(true)
        end)        
    end)
end)
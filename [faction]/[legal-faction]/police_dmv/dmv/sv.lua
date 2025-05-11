ESX.RegisterServerCallback('PoliceDMV:server:CheckVehicle', function(src, cb, playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)

    MySQL.Async.fetchAll('SELECT * FROM vehicle_core WHERE identifier = ?', {xPlayer.identifier}, function(results)
        cb(results)
    end)
end)


ESX.RegisterServerCallback('PoliceDMV:server:Payment', function(src, cb, data)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local playerMoney = exports.ox_inventory:GetItem(src, 'money', nil, true)
    print(playerMoney < data.price)
    if playerMoney < tonumber(data.price) then
        return cb({results = 'false-money', money = data.price - playerMoney})
    end

    local position = {
        posX = 405.486023,
        posY = -1652.922363,
        posZ = 29.292471,
        heading = 322.6965637207,
    }
    MySQL.Async.fetchAll('UPDATE vehicle_core SET coords = ?, impound = ? WHERE plate = ?', {json.encode(position), '[]', data.plate})
    exports.ox_inventory:RemoveItem(src, 'money', data.price)
    cb({results = true})
end)

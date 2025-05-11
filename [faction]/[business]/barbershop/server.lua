ESX.RegisterServerCallback('BarberShop:server:UpdatePlayerApperance', function(src, cb, data)
    local xPlayer = ESX.GetPlayerFromId(src)

    MySQL.Async.fetchAll('SELECT appearance FROM users WHERE identifier = ?', {xPlayer.identifier}, function(results)
        local appearance = json.decode(results[1].appearance)
        appearance.hair = data.hair
        appearance.headOverlays = data.headOverlays
        
        MySQL.Async.fetchAll('UPDATE users SET appearance = ? WHERE identifier = ?', {json.encode(appearance), xPlayer.identifier})
        cb(true)
    end)
end)

RegisterServerEvent('BarberShop:server:UpdateHairFade', function(playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    MySQL.Async.fetchAll('SELECT * FROM users WHERE identifier = @identifier', {
        ['@identifier'] = xPlayer.identifier
    }, function(results)
        if results[1].appearance then
            local data = json.decode(results[1].appearance)
            TriggerClientEvent('BarberShop:client:UpdateHairFade', playerId, data.hair.fade or -1)
        end
    end)
end)

ESX.RegisterServerCallback('BarberShop:server:GetPlayerHairFade', function(src, cb, playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local hairFade = 0
    local results = MySQL.query.await('SELECT * FROM users WHERE identifier = @identifier', {
        ['@identifier'] = xPlayer.identifier
    })

    if results[1].appearance then
        local data = json.decode(results[1].appearance)
        print(data.hair.fade)
        hairFade = data.hair.fade or 0
    end
    
    cb(hairFade)
end)


RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    MySQL.Async.fetchAll('SELECT * FROM users WHERE identifier = @identifier', {
        ['@identifier'] = xPlayer.identifier
    }, function(results)
        if results[1].appearance then
            local data = json.decode(results[1].appearance)
            TriggerClientEvent('BarberShop:client:UpdateHairFade', player, data.hair.fade or -1)
        end
    end)
end)

RegisterNetEvent('Barbershop:server:UpdateHairFade', function()
    local xPlayer = ESX.GetPlayerFromId(source)
    MySQL.Async.fetchAll('SELECT * FROM users WHERE identifier = @identifier', {
        ['@identifier'] = xPlayer.identifier
    }, function(results)
        if results[1].appearance then
            local data = json.decode(results[1].appearance)
            TriggerClientEvent('BarberShop:client:UpdateHairFade', source, data.hair.fade or -1)
        end
    end)
end)
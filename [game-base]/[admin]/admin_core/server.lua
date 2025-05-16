
RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    MySQL.Async.fetchAll('SELECT admin FROM users WHERE identifier = @identifier', {
        ['@identifier'] = xPlayer.identifier
    }, function(results)
        local data = json.decode(results[1].admin)
        TriggerClientEvent('AdminCore:client:UpdateState', player, player, data)
    end)
end)


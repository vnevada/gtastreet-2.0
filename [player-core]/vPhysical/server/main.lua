RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    local results = MySQL.query.await('SELECT physical FROM users WHERE identifier = ?', {xPlayer.identifier})
    if results then
        if type(results) == 'number' then
            results = results
        else
            results = 50
        end
        TriggerClientEvent('vPhysical:client:UpdatePhysical', player, results)
        Player(player).state:set('Physical', results, true)
    end
end)

AddEventHandler('esx:playerDropped', function(playerId, reason)
    local physical = Player(playerId).state.Physical
    local xPlayer = ESX.GetPlayerFromId(playerId)

    local results = MySQL.query.await('SELECT physical FROM users WHERE identifier = ?', {xPlayer.identifier})
    if results then
        if type(results) == 'number' then
            results = results + physical
        else
            results = 0 + physical
        end
    end
    MySQL.Async.fetchAll('UPDATE users SET physical = ? WHERE identifier = ?', {json.encode(results), xPlayer.identifier})
end)
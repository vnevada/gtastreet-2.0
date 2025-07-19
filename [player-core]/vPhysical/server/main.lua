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
            results = 50
        end
    end
    MySQL.Async.fetchAll('UPDATE users SET physical = ? WHERE identifier = ?', {json.encode(results), xPlayer.identifier})

end)


-- Citizen.CreateThread(function()
--     local results = MySQL.query.await('SELECT * FROM users')

--     for i, v in pairs(results) do
--         if v.accounts then
--             res = json.decode(v.accounts)
--             if v.firstname == 'Dasion' then
--                 res.bank = res.bank * 0.7
--                 print(('%s %s đã bị trừ $%s trong ngân hàng, Before: $%s - After: $%s'):format(v.firstname, v.lastname, math.floor(res.bank-(res.bank * 0.7)), math.floor(res.bank), math.floor(res.bank * 0.7)))
--                 -- MySQL.query.await('UPDATE users SET accounts = ? WHERE identifier = ?', {json.encode(res), v.identifier})
--             end
--         end
--     end
-- end)
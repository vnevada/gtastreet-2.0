RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    local response = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
    
    if response[1].tutorial > 0 and response[1].appearance then
        TriggerClientEvent('vTutorial:client:StartTutorial', player)
    end
end)

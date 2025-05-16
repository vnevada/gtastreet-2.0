RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    LoadPlayerModerator(player)
end)

function LoadPlayerModerator(playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local response = MySQL.query.await('SELECT moderator FROM users WHERE identifier = ?', {xPlayer.identifier})

    if response then
        if type(response[1].moderator) == 'number' then
            TriggerClientEvent('Supporter:server:LoadPlayerModerator', playerId, response[1].moderator)
        end
    end
end

lib.callback.register('Supporter:server:SetPlayerModerator', function(source, playerId, level)
    local player = GetPlayers()
    for i = 1, #player do
        if tonumber(player[i]) == playerId then
            local xPlayer = ESX.GetPlayerFromId(player[i])
            if xPlayer then
                Player(player[i]).state:set('Moderator', level, true)
                LoadPlayerModerator(player[i])
                MySQL.query.await('UPDATE users SET moderator = ? WHERE identifier = ?', {level, xPlayer.identifier})
                return xPlayer.getName()
            else return 'player-offline'
            end
        end
    end

end)
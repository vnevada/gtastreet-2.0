RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    local PlayerData = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})

    if PlayerData[1] then
        if PlayerData[1].crosshair then
            TriggerClientEvent('vCrosshair:client:SetPlayerStateBag', player, PlayerData[1].crosshair)
        end
    end
end)
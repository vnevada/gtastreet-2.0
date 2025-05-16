lib.callback.register('vCrosshair:callback:SetPlayerCrosshair', function(source, name)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        MySQL.query.await('UPDATE users SET crosshair = ? WHERE identifier = ?', {name, xPlayer.identifier})
        return true
    end
end)
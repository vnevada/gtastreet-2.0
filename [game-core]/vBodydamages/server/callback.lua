lib.callback.register('vBodydamages:callback:GetPlayerDamages', function(source, serverId)
    if Config.Framework == 'esx' then
        local xTarget = ESX.GetPlayerFromId(serverId or source)
        local response = MySQL.query.await('SELECT bodydamages FROM users WHERE identifier = ?', {xTarget.identifier})
        response = json.decode(response[1].bodydamages)
        return xTarget.getName(), os.time(os.date("!*t")), response
    end
end)

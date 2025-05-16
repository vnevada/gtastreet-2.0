lib.callback.register('vNewbieStatus:callback:PlayerIsNewbie', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)

    if xPlayer then
        local response = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
        local PlayerData = MySQL.query.await('SELECT * FROM users WHERE SteamId64 = ?', {response[1].SteamId64})

        local hours = 0
        for i, v in pairs(PlayerData) do
            local PlayHours = json.decode(v.playHours)
            if PlayHours.hours then
                hours += PlayHours.hours
            end
        end
        return hours < Config.NewbieHours
    end
end)
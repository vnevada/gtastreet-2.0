lib.callback.register('Injury:callback:GetPlayerDamages', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    local response = MySQL.query.await('SELECT bodydamages FROM users WHERE identifier = ?', {xPlayer.identifier})
    response = json.decode(response[1].bodydamages)
    if response then
        local damages = response
        for i, data in pairs(damages) do
            print(json.encode(data))
            if string.match(data.caused, 'Ammo') then
                print('true', json.encode(data))
            end
            break
        end
    end
    return xPlayer.getName(), os.time(os.date("!*t")), response
end)
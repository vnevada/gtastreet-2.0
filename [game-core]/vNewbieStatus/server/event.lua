RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    local response = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})

    local PlayerData = MySQL.query.await('SELECT * FROM users WHERE SteamId64 = ?', {response[1].SteamId64})

    local hours = 0
    for i, v in pairs(PlayerData) do
        local PlayHours = json.decode(v.playHours)
        if PlayHours.hours then
            hours += PlayHours.hours
        end
    end

    if hours < Config.NewbieHours then
        local newbie = json.decode(response[1].NewbieStatus)
        local cooldown = false
        if tonumber(newbie.status) == 1 then
            cooldown = newbie.cooldown < os.time()
        end
        TriggerClientEvent('vNewbieStatus:client:UpdateStateBag', player, hours < Config.NewbieHours, cooldown)
    end
end)

function IsNewbie(identifier)
    local response = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {identifier})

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

exports('IsNewbie', IsNewbie)
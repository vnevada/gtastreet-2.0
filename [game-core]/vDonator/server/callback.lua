lib.callback.register('vDonator:callback:SetPlayerNamechange', function(source, data)
    local res = MySQL.query.await('SELECT * FROM users WHERE firstname = ? AND lastname = ?', {data[1], data[2]})

    if json.encode(res) == '[]' then return 'invalid_player' end
    
    local namechange = res[1].namechanges
    namechange += data[3] or 0
    MySQL.query.await('UPDATE users SET namechanges = ? WHERE firstname = ? AND lastname = ?', {namechange, data[1], data[2]})

    TriggerEvent('vDonator:server:SendDiscordEmbed', 'green', ('%s %s đã nhận được %s thẻ đổi tên'):format(data[1], data[2], data[3]), ('Được set bởi: %s\nLý do: %s'):format(Player(source).state.playerName, data[4]))
end)

lib.callback.register('vDonator:callback:GetDonatorRewards', function(source, donator)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        print(donator)
        local PlayerData = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
        local res = MySQL.query.await('SELECT * FROM donatorrewards WHERE discord = ?', {PlayerData[1].DiscordID})

        if json.encode(res) ~= '[]' then
            if res[1].rank == donator then
                local time = os.date('*t', res[1].time)
                time = ('%s:%s:%s @ %s/%s/%s'):format(time.hour, time.min, time.sec, time.day, time.month, time.year)
                local data = MySQL.query.await('SELECT * FROM users WHERE id = ?', {res[1].charid})
                return {type = 'taked', donator = res[1].rank, time = time, character = data[1].firstname .. ' ' .. data[1].lastname}
            end
        end
        
        local namechange = 0
        for i, v in pairs(Config.Rewards) do
            if i == donator then
                if v['namechange'] > 0 then
                    namechange = v['namechange']
                end
            end
        end

        PlayerData[1].namechanges += namechange or 0
        MySQL.query.await('UPDATE users SET namechanges = ? WHERE identifier = ?', {PlayerData[1].namechanges, xPlayer.identifier})

        TriggerEvent('vDonator:server:SendDiscordEmbed', 'green', ('%s đã nhận được %s thẻ đổi tên'):format(xPlayer.getName(), namechange), ('Discord Users: <@%s>\nĐược set bởi: Hệ thống\nLý do: Quyền lợi của %s Donator'):format(PlayerData[1].DiscordID, donator))

        local id = MySQL.insert.await('INSERT INTO `donatorrewards` (charid, rank, datetime, discord) VALUES (?, ?, ?, ?)', {
            PlayerData[1].id, donator, os.time(), PlayerData[1].DiscordID
        })
         
        return {type = 'success', namechange = namechange}
    end
end)

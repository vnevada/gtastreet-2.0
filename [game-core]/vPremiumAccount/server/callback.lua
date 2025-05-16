lib.callback.register('PremiumAccount:callback:SetPlayerPremium', function(source, data)
    local res = MySQL.query.await('SELECT * FROM users WHERE firstname = ? AND lastname = ?', {data[1], data[2]})

    if json.encode(res) == '[]' then return 'invalid_player' end
    if res[1].DiscordID == 0 then return 'invalid_discord' end

    local ExpireTimestamp  = tonumber(tostring(data[3]):sub(0, 10))
    local CurrentTimestamp = os.time()

    MySQL.insert.await('INSERT INTO premiumaccount (cid, status, signup, expire, `by`, `reason`) VALUES (?, ?, ?, ?, ?, ?)', {res[1].id, 1, CurrentTimestamp, ExpireTimestamp, Player(source).state.playerName or 'Không có', data[4]})

    for i, v in pairs(GetPlayers()) do
        print(Player(v).state.playerName == ('%s %s'):format(data[1], data[2]))
        if Player(v).state.playerName == ('%s %s'):format(data[1], data[2]) then
            print(Player(v).state.playerName .. ' Online')
            TriggerClientEvent('PremiumAccount:client:SetPlayerStateBag', v)
        end
    end

    local time = os.date('*t', ExpireTimestamp)
    TriggerEvent('PremiumAccount:server:SendDiscordEmbed', 'green', ('%s %s đã nhận được Premium Account'):format(data[1], data[2]), ('Discord: <@%s>\nThời gian hết hạn vào ngày: %s/%s/%s\nNgười cung cấp: %s\nLý do: %s'):format(res[1].DiscordID, time.day, time.month, time.year, Player(source).state.playerName or 'Không có', data[4]))

    local role = exports.discord_core:hasRole(source, Config.RoleID)
    if not role then
        TriggerEvent('PremiumAccount:server:SendDiscordEmbed', 'red', 'Yêu cầu cập nhật vai trò', ('<@%s> (%s %s) chưa được nhận Role <@&%s>'):format(res[1].DiscordID, data[1], data[2], Config.RoleID))
    end
end)

lib.callback.register('PremiumAccount:callback:BonusPremiumAccount', function(source, data)
    local res = MySQL.query.await('SELECT * FROM users WHERE firstname = ? AND lastname = ?', {data[1], data[2]})
    
    if json.encode(res) == '[]' then return 'invalid_player' end
    if res[1].DiscordID == 0 then return 'invalid_discord' end

    local ExpireTimestamp  = os.time() + (data[3]*86400) -- day * 86400 giây (tất là 1 ngày)
    local CurrentTimestamp = os.time()

    local paData = MySQL.query.await('SELECT * FROM premiumaccount WHERE cid = ?', {res[1].id})

    print(paData[1])
    if paData[1] then
        
        ExpireTimestamp = paData[1].expire + (data[3]*86400) -- day * 86400 giây (tất là 1 ngày)
        MySQL.query.await('UPDATE premiumaccount SET expire = ? WHERE cid = ?', {ExpireTimestamp, res[1].id})
    
        TriggerEvent('PremiumAccount:server:SendDiscordEmbed', 'yellow', ('%s %s đã được cộng thêm Premium Account'):format(data[1], data[2]), ('Discord: <@%s>\nĐã được cộng thêm: %s ngày\nNgười cung cấp: %s\nLý do: %s'):format(res[1].DiscordID, data[3], Player(source).state.playerName or 'Không có', data[4]))
    
        local role = exports.discord_core:hasRole(source, Config.RoleID)
        if not role then
            TriggerEvent('PremiumAccount:server:SendDiscordEmbed', 'red', 'Yêu cầu cập nhật vai trò', ('<@%s> (%s %s) chưa được nhận Role <@&%s>'):format(res[1].DiscordID, data[1], data[2], Config.RoleID))
        end
    else
        MySQL.insert.await('INSERT INTO premiumaccount (cid, status, signup, expire, `by`, `reason`) VALUES (?, ?, ?, ?, ?, ?)', {res[1].id, 1, CurrentTimestamp, ExpireTimestamp, Player(source).state.playerName or 'Không có', data[4]})

        for i, v in pairs(GetPlayers()) do
            print(Player(v).state.playerName == ('%s %s'):format(data[1], data[2]))
            if Player(v).state.playerName == ('%s %s'):format(data[1], data[2]) then
                print(Player(v).state.playerName .. ' Online')
                TriggerClientEvent('PremiumAccount:client:SetPlayerStateBag', v)
            end
        end
    
        local time = os.date('*t', ExpireTimestamp)
        TriggerEvent('PremiumAccount:server:SendDiscordEmbed', 'yellow', ('%s %s đã được cộng thêm Premium Account'):format(data[1], data[2]), ('Discord: <@%s>\nĐã được cộng thêm: %s ngày\nNgười cung cấp: %s\nLý do: %s'):format(res[1].DiscordID, data[3], Player(source).state.playerName or 'Không có', data[4]))
    
        local role = exports.discord_core:hasRole(source, Config.RoleID)
        if not role then
            TriggerEvent('PremiumAccount:server:SendDiscordEmbed', 'red', 'Yêu cầu cập nhật vai trò', ('<@%s> (%s %s) chưa được nhận Role <@&%s>'):format(res[1].DiscordID, data[1], data[2], Config.RoleID))
        end
    end
end)
RegisterNetEvent('vBodydamages:server:SetPlayerDamages', function(attacker, hash, bone, damage)
    if Config.Framework == 'esx' then
        local xPlayer = ESX.GetPlayerFromId(source)
        local xAttacker = 'Không xác định đối tượng'
        if attacker then
            local xTarget = ESX.GetPlayerFromId(attacker)
            if xTarget then
                xAttacker = xTarget.getName() 
            end
        end

        if xPlayer then
            local response = MySQL.query.await('SELECT bodydamages FROM users WHERE identifier = ?', {xPlayer.identifier})
            local caused = hash or 'không xác định'
            local weaponData = Config.WeaponDamages[hash]

            if weaponData then
                caused = Until.Function.FirstToUpper(weaponData.name)
            end

            for i, v in pairs(Config.ExtendedBodypart) do
                if bone == v then bone = Until.Function.FirstToUpper(i) break end
            end
            
            local warning = false
            if string.match(bone, 'đầu') or string.match(bone, 'cổ') or string.match(bone, 'mặt') or string.match(bone, 'cột sống') then
                warning = true
            end

            local content = ('**%s** đã bị tấn công bằng **%s** vào vị trí **%s** bởi **%s**'):format(xPlayer.getName(), caused, bone, xAttacker)
            TriggerEvent('AdminLog:server:DamageLogs', 10889513, 'Damage Log', content)

            response = json.decode(response[1].bodydamages)
            if not response then response = {} end
            table.insert(response, { timestamp = os.time(os.date("!*t")), warning = warning, bone = bone, damage = damage, caused = caused})
            
            MySQL.update('UPDATE users SET bodydamages = ? WHERE identifier = ?', {json.encode(response), xPlayer.identifier})
        end
    else
        -- Your code ...
    end
end)

RegisterServerEvent('vBodydamages:server:RemoveData', function(victim)
    local xPlayer = ESX.GetPlayerFromId(victim)
    damageData = {}
    MySQL.Async.fetchAll('UPDATE users SET bodydamages = @damage WHERE identifier = @identifier', {
        ['@damage'] = json.encode(damageData),
        ['@identifier'] = xPlayer.identifier
    })
end)

RegisterServerEvent('vBodydamages:server:SetPlayerHelpUp', function(victim)
    TriggerClientEvent('vBodydamages:client:SetPlayerHelpUp', victim)
end)

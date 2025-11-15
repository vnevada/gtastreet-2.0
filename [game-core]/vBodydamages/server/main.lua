
RegisterNetEvent('vBodydamages:server:SetPlayerDamages', function(victimId, attackerId, hash, bone, damage, dist)
    local xPlayer = ESX.GetPlayerFromId(victimId)
    local xAttacker = 'Không xác định đối tượng'

    if attackerId then
        local xTarget = ESX.GetPlayerFromId(attackerId)
        if xTarget then xAttacker = xTarget.getName() end
    end

    if xPlayer then
        local response = MySQL.query.await('SELECT bodydamages FROM users WHERE identifier = ?', {xPlayer.identifier})
        local caused = hash or 'không xác định'
        local weaponData = Config.WeaponDamages[hash]
        if weaponData then caused = Until.Function.FirstToUpper(weaponData.name) end

        for i, v in pairs(Config.ExtendedBodypart) do
            if bone == v then bone = Until.Function.FirstToUpper(i) break end
        end

        local warning = false
        if string.match(bone, 'đầu') or string.match(bone, 'cổ') or string.match(bone, 'mặt') or string.match(bone, 'cột sống') then
            warning = true
        end

        local formattedDamage = string.format("%.2f", damage)
        local formattedDist = string.format("%.2f", dist)

        local content = ('**%s** đã bị tấn công bằng **%s** vào vị trí **%s** sát thương: **%s** ở khoảng cách **%sm** bởi **%s**'):format(xPlayer.getName(), caused, bone, formattedDamage, formattedDist, xAttacker)
        TriggerEvent('AdminLog:server:DamageLogs', 10889513, 'Damage Log', content)

        response = json.decode(response[1].bodydamages)
        if not response then response = {} end
        
        
        
        table.insert(response, { timestamp = os.time(os.date("!*t")), warning = warning, bone = bone, damage = formattedDamage, caused = caused})

        MySQL.update('UPDATE users SET bodydamages = ? WHERE identifier = ?', {json.encode(response), xPlayer.identifier})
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





RegisterNetEvent('vBodydamages:applyDamage')
AddEventHandler('vBodydamages:applyDamage', function(victimId, attackerId, weaponHash, bone, dist)
    local victimPlayer = ESX.GetPlayerFromId(victimId)
    if not victimPlayer then return end

    local weaponData = Config.WeaponDamages[weaponHash] or { head = 10, torso = 5, hand = 5, leg = 5 }

    local bodyPart
    for partName, bones in pairs(Config.Bodypart) do
        for _, boneId in pairs(bones) do
            if boneId == bone then
                bodyPart = partName
                break
            end
        end
        if bodyPart then break end
    end
    if not bodyPart then bodyPart = 'torso' end

    local damage = weaponData[bodyPart] or 10

    -- Distance scaling
    local minDis, maxDis, minDamage = Config.ReduceDamage.minRange, Config.ReduceDamage.maxRange, Config.ReduceDamage.minDamage

    if dist > minDis then
        if dist >= maxDis then
            damage = minDamage
        else
            damage = calculateDistanceDamage(weaponHash, dist, damage)
        end
    end

    -- Reduce damage if victim has reduceDamage
    local reduce = victimPlayer.get('reduceDamage') or 0
    if reduce > 0 then
        damage = damage * (1 - reduce / 100)
    end

    local formattedDamage = string.format("%.2f", damage)
    -- TriggerEvent('vBodydamages:server:SetPlayerDamages', victimId, attackerId, weaponHash, bone, damage)


    TriggerClientEvent('vBodydamages:receiveDamage', victimId, damage, bone, attackerId, weaponHash, dist)
end)



function calculateDistanceDamage(hash, distance, Damage)
    local decay = nil

    local weaponData = Config.WeaponDamages[hash]

    if weaponData then
        decay = Config.WeaponDamages[hash].decay or Config.Fallback[weaponData.name]
        
        if Config.Option.Debug then
            print('[vBodydamages] Using decay ' .. tostring(decay))
        end

    else

        if Config.Option.Debug then
            print('[vBodydamages] No weapon data found for hash: ' .. tostring(hash))
        end

    end


    if not decay then
        return Damage
    else
        return Damage * math.exp(-(decay * distance))
    end
end
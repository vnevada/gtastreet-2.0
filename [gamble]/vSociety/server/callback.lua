local ox   = exports.ox_inventory

lib.callback.register('vSociety:callback:CreateNewSociety', function(source, data)
    local asset = { ['money'] = 0 }
    MySQL.insert('INSERT INTO vSociety (name, tag, asset, webhook) VALUES (?, ?, ?, ?)', {data[1], data[2], json.encode(asset), data[3]})
    return true
end)

lib.callback.register('vSociety:callback:GetSociety', function(source)
    return MySQL.query.await('SELECT * FROM vSociety')
end)

lib.callback.register('vSociety:callback:EditSociety', function(source, data)
    local Society = MySQL.query.await('SELECT * FROM vSociety WHERE tag = ?', {data[1]})
    
    if Society[1] then
        local name, tag, webhook = Society[1].name, Society[1].tag, Society[1].webhook
        if data[2] ~= '' then name      = data[2] end
        if data[3] ~= '' then tag       = data[3] end
        if data[4] ~= '' then webhook   = data[4] end

        print(type(name), type(tag), type(webhook))

        MySQL.query.await('UPDATE vSociety SET name = ?, tag = ?, webhook = ? WHERE tag = ?', {name, tag, webhook, data[1]})
        return true
    end
end)

lib.callback.register('vSociety:callback:GetSocietyFromTag', function(source, tag)
    return MySQL.query.await('SELECT * FROM vSociety WHERE tag = ?', {tag})
end)

lib.callback.register('vSociety:callback:GetPlayerSociety', function(source, data)
    return MySQL.query.await('SELECT * FROM vSociety WHERE tag = ? OR tag = ?', {Player(source).state.factionTag, Player(source).state.Business.tag})
end)

lib.callback.register('vSociety:callback:DepositToSociety', function(source, data, tag)
    local slot, count = data[1], data[2]

    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        local Item = ox:GetSlot(source, data[1])
        if not Until.Function.CheckItem(Item.name) then
            return {type = 'error', title = 'Vật phẩm không hợp lệ', content = ('Vật phẩm ở Slot %s là %s. Không nằm trong loại vật phẩm được phép thêm vào Society.'):format(data[1], Item.name)}
        end

        if Item.count < count then
            return {type = 'error', title = 'Không có đủ số lượng', content = ('Vật phẩm %s (%s) bạn muốn cất vào chỉ có x%s, nhưng số lượng bạn nhập là x%s.'):format(Item.label, Item.name, Until.Function.FormatNumber(Item.count), Until.Function.FormatNumber(count))}
        end
        ox:RemoveItem(source, Item.name, count, nil, slot)

        local Society = MySQL.query.await('SELECT * FROM vSociety WHERE tag = ?', {tag})
        if Society[1] then
            local asset = json.decode(Society[1].asset)

            if asset[Item.name] then
                asset[Item.name] += count
            else
                asset[Item.name] = count
            end

            MySQL.query.await('UPDATE vSociety SET asset = ? WHERE tag = ?', {json.encode(asset), tag})
        end
    end
end)

lib.callback.register('vSociety:callback:WithdrawFromSociety', function(source, data, tag)
    local item, count = data[1], data[2]

    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        local Society = MySQL.query.await('SELECT * FROM vSociety WHERE tag = ?', {tag})

        if Society[1] then
            local SocietyAsset = json.decode(Society[1].asset)

            if not Until.Function.CheckItem(item) then
                return {type = 'error', title = 'Vật phẩm không hợp lệ', content = ('Vật phẩm ở trong %s không được phép lấy ra khỏi Society.'):format(item)}
            end

            if SocietyAsset[item] < count then
                return {type = 'error', title = 'Không có đủ số lượng', content = ('Vật phẩm %s bạn muốn lấy ra khỏi Society chỉ còn x%s, nhưng số lượng bạn nhập là x%s.'):format(item, Until.Function.FormatNumber(SocietyAsset[item]), Until.Function.FormatNumber(count))}
            end

            SocietyAsset[item] -= count
            MySQL.query.await('UPDATE vSociety SET asset = ? WHERE tag = ?', {json.encode(SocietyAsset), tag})
    
            ox:AddItem(source, item, count)
        end
    end
end)

lib.callback.register('vSociety:callback:GetPlayerFromCasino', function(source)
    Casino = exports["rcore_casino"]:GetCasinoControl()
    return Casino.GetCasinoPlayers()
end)

lib.callback.register('vSociety:callback:CasinoKickPlayer', function(source, targetId)
    Casino = exports["rcore_casino"]:GetCasinoControl()
    local xTarget = ESX.GetPlayerFromId(targetId)
    
    if xTarget then
        Casino.KickPlayer(targetId)
        return {type = 'success', title = ('Kick %s ra khỏi Casino'):format(xTarget.getName())}
    end
end)

lib.callback.register('vSociety:callback:SetVIPMemberToPlayer', function(source, targetId)
    local xTarget = ESX.GetPlayerFromId(targetId)

    if xTarget then
        TriggerClientEvent('vSociety:client:SetVIPMember', targetId)
        return {type = 'success', title = ('Đã gửi lời đề nghị nhận VIP Member đến %s'):format(xTarget.getName())}
    end
end)

lib.callback.register('vSociety:callback:ToggleAcitivy', function(source, data)
    Casino = exports["rcore_casino"]:GetCasinoControl()
    if data then
        Casino.ToggleCasinoActivity(data[1], data[2])
        local toggle = 'tắt'
        if data[2] then toggle = 'bật' end
        return {type = 'success', title = ('Bạn đã %s Activity: %s'):format(toggle, data[1])}
    end
end)


lib.callback.register('vSociety:callback:GetPlayerCasinoData', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        local res = MySQL.query.await('SELECT * FROM casino_players WHERE identifier = ?', {xPlayer.identifier})
        local properties = json.decode(res[1].properties)
        
        local VIP = os.date("*t", properties.vipUntil)
        VIP = ('%s:%s:%s %s/%s/%s'):format(VIP.hour, VIP.min, VIP.sec, VIP.day, VIP.month, VIP.year)
        local LuckyWheelTime = os.date("*t", properties.luckyWheelCooldownUntil)
        LuckyWheelTime = ('%s:%s:%s %s/%s/%s'):format(LuckyWheelTime.hour, LuckyWheelTime.min, LuckyWheelTime.sec, LuckyWheelTime.day, LuckyWheelTime.month, LuckyWheelTime.year)

        print(properties.vipUntil > os.time(), properties.vipUntil, os.time())
        local data = {
            VIP = properties.vipUntil or 0 > os.time(),
            VIPTime = VIP,
            LuckyWheel = properties.luckyWheelCooldownUntil or 0 < os.time(),
            LuckyWheelTime = LuckyWheelTime,
        }

        return data
    end
end)


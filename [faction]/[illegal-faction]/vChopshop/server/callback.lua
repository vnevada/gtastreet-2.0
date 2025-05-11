lib.callback.register('vChopshop:callback:GetMissionData', function(source)
    return GetMissionData()
end)

lib.callback.register('vChopshop:callback:SetPlayerMission', function(source, key)
    local Data = GetMissionData()

    if Data[key].Status then
        local data = SetMissionForPlayer(source, Data[key], key)
        return data
    else
        return false
    end
end)

lib.callback.register('Chopshop:callback:InvitePlayer', function(source, playerId, data)
    local xPlayer = ESX.GetPlayerFromId(tonumber(playerId))
    if xPlayer then
        TriggerClientEvent('Chopshop:client:SendInvite', tonumber(playerId), data, Player(source).state.playerName)
        return {type = 'success', title = 'Đã gửi lời mời tham gia', content = ('Lời mời đã được gửi đến %s (%s).'):format(Player(tonumber(playerId)).state.playerName, tonumber(playerId))}
    end
    return {type = 'error', title = 'Người chơi không tồn tại', content = 'Không thể tìm thấy người chơi này hoặc họ chưa tải xong nhân vật của mình.'}
end)

lib.callback.register('Chopshop:callback:SetPlayerRewards', function(source, data)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        local res = MySQL.query.await('SELECT * FROM lunar_contracts_profiles WHERE identifier = ?', {xPlayer.identifier})
        if res[1] then
            local gcoin, xp = data.Rewards.GCoin, data.Rewards.EXP
            MySQL.query.await('UPDATE lunar_contracts_profiles SET crypto = ?, xp = ? WHERE identifier = ?', {res[1].crypto+gcoin, res[1].xp+xp, xPlayer.identifier})
            return {type = 'success', title = 'Đã cập nhật Profile', content = ('Profile %s đã nhận được thêm %s GCoin và %s EXP.'):format(res[1].username, gcoin, xp)}
        else
            return {type = 'hint', title = 'Bạn không có Profile', content = 'Bạn không có Profile được tạo thông qua Heist Tablet để nhận phần thưởng.'}
        end
    end
end)

lib.callback.register('Chopshop:callback:KickPlayer', function(source, playerId)
    local xPlayer = ESX.GetPlayerFromId(tonumber(playerId))
    local xTarget = ESX.GetPlayerFromId(source)
    if xPlayer then
        TriggerClientEvent('Chopshop:client:KickPlayer', tonumber(playerId), xTarget.getName())
        return {type = 'success', title = ('Đã đuổi %s khỏi nhóm'):format(xPlayer.getName()), content = ('Bạn đã đuổi %s (%s) khỏi nhóm của bạn.'):format(xPlayer.getName(), tonumber(playerId))}
    end
    return {type = 'error', title = 'Người chơi không tồn tại', content = 'Không thể tìm thấy người chơi này.'}
end)

lib.callback.register('Chopshop:callback:CanInvite', function(source, Starter)
    local results = false 
    for i, v in pairs(GetPlayers()) do
        local pData = Player(v).state.Chopshop
        if pData then
            if pData.Starter == Starter then
                results = pData.Invite
            end
        end
    end
    return results
end)

lib.callback.register('Chopshop:callback:GetPlayerGroup', function(source, Starter)
    local results = {}
    for i, v in pairs(GetPlayers()) do
        local pData = Player(v).state.Chopshop
        if pData then
            if pData.Starter == Starter and tonumber(v) ~= tonumber(source) then
                table.insert(results, { id = v, name = Player(v).state.playerName})
            end
        end
    end
    return results
end)
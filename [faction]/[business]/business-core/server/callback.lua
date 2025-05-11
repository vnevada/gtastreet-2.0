lib.callback.register('BusinessCore:callback:GetPlayerFromId', function(source, targetid)
    local results
    for i, v in pairs(GetPlayers()) do
        if tonumber(v) == targetid then
            results = {name = Player(v).state.playerName, id = targetid}
        end
    end
    return results
end)

lib.callback.register('BusinessCore:callback:GetBusinessFromTag', function(source, tag)
    local response = MySQL.query.await('SELECT * FROM faction WHERE tag = ?', {tag})
    if json.encode(response) == '[]' then response = nil end
    return response
end)

lib.callback.register('BusinessCore:callback:InvtePlayer', function(source, targetId)
    local xTarget = ESX.GetPlayerFromId(targetId)

    if xTarget then
        -- if Player(targetId).state.Business then
        --     return {type = 'error', title = 'Người chơi này đang ở trong 1 doanh nghiệp khác.'}
        -- end
        TriggerClientEvent('BusinessCore:client:InvtePlayer', targetId, Player(source).state.playerName, Player(source).state.Business)
        return {type = 'success', title = 'Gửi lời mời thành công.', content = ('Bạn đã gửi lời để nghị tham gia vào doanh nghiệp của bạn đến %s'):format(xTarget.getName())}
    else
        return {type = 'error', title = 'Người chơi không tồn tại.'}
    end
end)

lib.callback.register('BusinessCore:callback:InviteReback', function(source, type, inviter, data)
    local xPlayer = ESX.GetPlayerFromId(source)

    if xPlayer then
        if type == 'accept' then
            local BusinessData = {
                name = data.name,
                rank = 1,
                division = 0,
            }

            for i, v in pairs(GetPlayers()) do
                if Player(v).state.playerName == inviter then
                    TriggerClientEvent('BusinessCore:client:Notify', v, 6000, 'hint', ('%s đã chấp nhận lời mời.'):format(xPlayer.getName()))
                end
            end
            MySQL.query.await('UPDATE users SET business = ? WHERE identifier = ?', {json.encode(BusinessData), xPlayer.identifier})
            return {type = 'success', title = 'Bạn đã chấp nhận lời mời', content = ('Bây giờ bạn đã là nhân viên của %s.'):format(data.name)}
        elseif type == 'denied' then
            for i, v in pairs(GetPlayers()) do
                if Player(v).state.playerName == inviter then
                    TriggerClientEvent('BusinessCore:client:Notify', 6000, 'hint', ('%s đã từ chối lời mời.'):format(xPlayer.getName()))
                end
            end
            return {type = 'success', title = 'Bạn đã từ chối lời mời tham gia.'}
        end
    end
end)
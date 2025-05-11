RegisterServerEvent('handcuff:server:debug', function(playerId, targetId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local xTarget = ESX.GetPlayerFromId(targetId)
    if xTarget then
        if Player(targetId).state.handCuff then
            TriggerClientEvent('handcuff:client:SetPlayerHandCuff', targetId, targetId, 'uncuff')
            TriggerClientEvent('3dme:shareDisplay', -1, '* ' .. xPlayer.getName() .. ' ' .. ('dang tien hanh thao cong tay %s.'):format(xTarget.getName()), playerId, 194, 163, 218, 0, 0, 0.05, 5000)
        -- TriggerClientEvent('3dme:shareDisplay', -1, '* ' .. xTarget.getName() .. ' ' .. ('dang duoc %s thao cong tay'):format(xPlayer.getName()), targetId, 194, 163, 218, 0, 0, 0.05, 5000)
        else
            TriggerClientEvent('handcuff:client:SetPlayerHandCuff', targetId, targetId, 'cuff')
            TriggerClientEvent('3dme:shareDisplay', -1, '* ' .. xPlayer.getName() .. ' ' .. ('dang tien hanh cong tay %s.'):format(xTarget.getName()), playerId, 194, 163, 218, 0, 0, 0.05, 5000)
            -- TriggerClientEvent('3dme:shareDisplay', -1, '* ' .. xTarget.getName() .. ' ' .. ('dang bi %s cong tay'):format(xPlayer.getName()), targetId, 194, 163, 218, 0, 0, 0.05, 5000)
        end
    else
        TriggerClientEvent('handcuff:client:SCM', -1, playerId, '~r~Warning~w~: Người chơi này không tồn tại.')
    end
end)
local OOCChannel = false

RegisterServerEvent('RoleplayCommands:server:TogChannel', function(type, boolen)
    if type == 'OOC' then
        OOCChannel = boolen
    end
    TriggerClientEvent('RoleplayCommands:client:TogChannel', -1, type, boolen)
end)

RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    TriggerClientEvent('RoleplayCommands:client:TogChannel', player, 'OOC', OOCChannel)
end)

RegisterNetEvent('RoleplayCommands:server:ProxMessage', function(playerId, id, type, message)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local playerName = xPlayer.getName()

    if type == 'b' then
        if Player(id).state.ToggleOOC == 1 then
            if Player(playerId).state.AdminOnDuty then
                message = ('~booc~(( [%s] ~o~%s~booc~: %s ))'):format(playerId, Player(playerId).state.AdminOnDuty, message) 
            else
                message = ('(( [%s] %s: %s ))'):format(playerId, playerName, message)
            end
        else return end
    elseif type == 'me' or type == 'melow' then
        playerName = 'Nick'
        ('TEST 123123 %s'):format(playerName)
        message = ('* %s %s'):format(playerName, message)
    elseif type == 'do' or type == 'dolow' then
        message = ('* %s (( %s ))'):format(message, playerName)
    elseif type == 'cw' then
        message = ('[CW] %s nói: %s'):format(playerName, message)
    end

    TriggerClientEvent('RoleplayCommands:client:ProxMessage', id, id, type, message)
end)

RegisterNetEvent('RoleplayCommands:server:ProxMessageMax', function(playerId, type, message)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local playerName = xPlayer.getName()

    if type == 'ooc' then
        if Player(playerId).state.AdminOnDuty then
            message = ('~ooc~(( [Global - %s] ~o~%s~ooc~: %s ))'):format(playerId, Player(playerId).state.AdminOnDuty, message) 
        else
            message = ('(( [Global - %s] %s: %s ))'):format(playerId, playerName, message)  
        end
    elseif type == 'news' then
        message = ('[BẢN TIN THỜI SỰ] %s: %s'):format(playerName, message)
    elseif type == 'gov' then
        TriggerClientEvent('RoleplayCommands:client:ProxMessageMax', -1, 'b', '[============ Government Announcement ============]')
        message = ('[%s] %s: ~s~%s'):format(Player(playerId).state.factionTag or 'GOV', playerName, message)
    elseif type == 'lw' then
        TriggerClientEvent('RoleplayCommands:client:ProxMessageMax', -1, 'b', '[============ Government Announcement ============]')
        message = ('[%s Warning]: ~s~%s'):format(Player(playerId).state.factionTag or 'GOV', message)
    end
    TriggerClientEvent('RoleplayCommands:client:ProxMessageMax', -1, type, message)
end)

RegisterServerEvent('RoleplayCommands:server:PrivateMessage', function(playerId, targetId, type, message)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local xTarget = ESX.GetPlayerFromId(targetId)

    if xTarget then
        local color = Config.Commands[type].color
        if type == 'pmto' then
            if Player(targetId).state.TogglePM == 1 then
                message = ('(( %s (%s) đã PM cho bạn: %s ))'):format(xPlayer.getName(), playerId, message)
                TriggerClientEvent('RoleplayCommands:client:SendClientMessage', targetId, targetId, color.r, color.g, color.b, message)
            else return end
        elseif type == 'pmby' then
            if Player(playerId).state.TogglePM == 1 then
                TriggerEvent('vRoleplayCommands:server:SendDiscordLogs', Config.Commands['pm'].hook, ('**[/pm]** %s (%s) PM đến %s (%s): %s'):format(Player(playerId).state.playerName, playerId, Player(targetId).state.playerName, targetId, message))
                message = ('(( PM gửi đến %s (%s): %s ))'):format(xTarget.getName(), targetId, message)
                TriggerClientEvent('RoleplayCommands:client:SendClientMessage', playerId, playerId, color.r, color.g, color.b, message)
            else return TriggerClientEvent('RoleplayCommands:client:SendErrorMessage', playerId, playerId, 'Người chơi này ~r~đã tắt kênh PM~w~.') end
        end
    else
        TriggerClientEvent('RoleplayCommands:client:SendErrorMessage', playerId, playerId, 'Người chơi này ~r~không tồn tại~w~.')
    end
end)


AddEventHandler('chatMessage', function(source, name, message)
    if string.sub(message, 1, string.len("/")) ~= "/" then
        TriggerClientEvent('RoleplayCommands:client:ProxMessage', source, source, 'none', '~s~Bạn cần phải thêm ~r~/~s~ trước câu lệnh để thực hiện một lệnh bất kỳ (ex: /help, /trogiup).')
    end
    CancelEvent()
end)


RegisterServerEvent('RoleplayCommands:server:Advertisement', function(playerId, type, message)
    local timestamp = os.date("%X");

    if type == 'bads' then
        local content = ('`[%s]` [Business Advertisement] %s'):format(timestamp, message)

        message = ('[Business Advertisement] %s'):format(message)

        PerformHttpRequest('https://discord.com/api/webhooks/1241771596352585860/0E_M3QzS7xwuBwua-i5xU7TBpsurPNA2G5xgg3RYBbLuXwUfqeGJ6w_ClMQPRwmV0HAq', function(err, text, headers)
        end, 'POST', json.encode({username = 'GTA:S @ Ingame.', content = content}), { ['Content-Type'] = 'application/json' })
    elseif type == 'ads' then
        local content = ('`[%s]` [Advertisement] %s'):format(timestamp, message)

        message = ('[Advertisement] %s'):format(message)

        PerformHttpRequest('https://discord.com/api/webhooks/1241771596352585860/0E_M3QzS7xwuBwua-i5xU7TBpsurPNA2G5xgg3RYBbLuXwUfqeGJ6w_ClMQPRwmV0HAq', function(err, text, headers)
        end, 'POST', json.encode({username = 'GTA:S @ Ingame.', content = content}), { ['Content-Type'] = 'application/json' })
    end
    TriggerClientEvent('RoleplayCommands:client:ProxMessageMax', -1, 'bads', message)
end)
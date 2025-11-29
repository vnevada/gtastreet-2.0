RegisterCommand('rcd', function(source, args)
    local pState = Player(source).state
    if (not pState.AdminRank or pState.AdminRank < 1) then
        return TriggerClientEvent('chat:addMessage', source, { args = {'^1SYSTEM', 'Bạn không có quyền sử dụng lệnh này.'} })
    end

    local radius = tonumber(args[1])
    local count = tonumber(args[2])
    local message = table.concat(args, " ", 3)

    if not radius or not count or not message then
        return TriggerClientEvent('chat:addMessage', source, { args = {'^1USAGE: ', '/rcd [bán kính] [giây] [nội dung]'} })
    end

    local srcPed = GetPlayerPed(source)
    local srcCoords = GetEntityCoords(srcPed)
    local players = GetPlayers()

    for _, targetId in pairs(players) do
        local targetPed = GetPlayerPed(targetId)
        local targetCoords = GetEntityCoords(targetPed)
        if #(srcCoords - targetCoords) <= radius then
            TriggerClientEvent('AdminCore:client:StartCountdown', targetId, count, message)
        end
    end
end)
local ESX = exports["es_extended"]:getSharedObject()

local vCore
CreateThread(function()
    while GetResourceState('vCore') ~= 'started' do
        Wait(100)
    end

    repeat
        vCore = exports['vCore']:getCore()
        Wait(100)
    until vCore ~= nil

    print('[v] vCore loaded successfully!')
end)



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

RegisterCommand('rooc', function(source, args)
    local xPlayer = ESX.GetPlayerFromId(source)
    local pState = Player(source).state
    
    if (not pState.AdminRank or pState.AdminRank < 1) and (not pState.Moderator or pState.Moderator < 1) then
        return TriggerClientEvent('chat:addMessage', source, { args = {'^1SYSTEM', 'Bạn không có quyền sử dụng lệnh này.'} })
    end

    local radius = tonumber(args[1])
    local message = table.concat(args, " ", 2)

    if not radius or not message or message == "" then
        return TriggerClientEvent('chat:addMessage', source, { args = {'^1USAGE: ', '/rooc [bán kính] [nội dung]'} })
    end

    local srcPed = GetPlayerPed(source)
    local srcCoords = GetEntityCoords(srcPed)
    local rankLabel = GetOOCRank(source)
    local playerName = pState.AdminOnDuty or xPlayer.getName() 

    local formattedMsg = ("(( [%s] %s: %s ))"):format(rankLabel, playerName, message)

    local players = GetPlayers()
    for _, targetId in pairs(players) do
        local targetPed = GetPlayerPed(targetId)
        local targetCoords = GetEntityCoords(targetPed)
        
        if #(srcCoords - targetCoords) <= radius then
            TriggerClientEvent('chat:addMessage', targetId, {
                color = {255, 165, 0},
                args = { formattedMsg }
            })
        end
    end
end)







function GetOOCRank(playerId)
    local pState = Player(playerId).state
    local OOCRank = 'STAFF'
    
    if pState.AdminRank and pState.AdminRank > 0 then OOCRank = 'Admin'
    elseif pState.AdminRank == 5 then OOCRank = 'High Admin'
    elseif pState.Moderator == 1 then OOCRank = 'Supporter'
    elseif pState.Moderator == 2 then OOCRank = 'Senior Supporter'
    elseif pState.Moderator == 3 then OOCRank = 'Quality Assurance' end
    
    if pState.playerName == 'Dasion Tran' then OOCRank = 'Lead Developer'
    elseif pState.playerName == 'Damien Chou' then OOCRank = 'Anh Cả' end
    
    return OOCRank
end




AddEventHandler('esx:removeAccountMoney', function(playerId, account, amount, reason)
    if account == 'bank' or account == 'money' then
        local xPlayer = ESX.GetPlayerFromId(playerId)
        if not xPlayer then return end
        
        local message = string.format(
            "**Player:** %s\nIdentifier:%s\n**Account:** %s\n**Added:** $%s\n**Reason:** %s", 
            xPlayer.getName(), xPlayer.identifier, account, ESX.Math.GroupDigits(amount), reason or "Unknown"
        )
        vCore.Discord.Log({
            webhook = 'https://discord.com/api/webhooks/1444633275636256888/cX7jtgwjZTuyCMNrLwGoTphla75rhIbfDdl-14RrFc3cL8xlVJNiEKE5qN0cfOrC-R-L',
            name = "Cloudy",
            color = "red",
            title = "Money Removed",
            content = message
        })
    end
end)

AddEventHandler('esx:addAccountMoney', function(playerId, account, amount, reason)
    if account == 'bank' or account == 'money' then
        local xPlayer = ESX.GetPlayerFromId(playerId)
        if not xPlayer then return end

        local message = string.format(
            "**Player:** %s\nIdentifier:%s\n**Account:** %s\n**Added:** $%s\n**Reason:** %s", 
            xPlayer.getName(), xPlayer.identifier, account, ESX.Math.GroupDigits(amount), reason or "Unknown"
        )
        vCore.Discord.Log({
            webhook = 'https://discord.com/api/webhooks/1444633275636256888/cX7jtgwjZTuyCMNrLwGoTphla75rhIbfDdl-14RrFc3cL8xlVJNiEKE5qN0cfOrC-R-L',
            name = "Cloudy",
            color = "green",
            title = "Money Added",
            content = message
        })
    end
end)
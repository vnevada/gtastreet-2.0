local v = exports.core_function

RegisterNetEvent('GangEvent:client:UpdateStateBag', function(data)
    if data ~= nil then
        LocalPlayer.state:set('playerName',    data.pName,  true)
        LocalPlayer.state:set('gangName',   data.name,   true)
        LocalPlayer.state:set('gangTag',    data.tag,    true)
        LocalPlayer.state:set('gangCategory',    data.category,    true)
        LocalPlayer.state:set('gangType',   data.type,   true)
        LocalPlayer.state:set('gangColour', data.colour, true)
        LocalPlayer.state:set('gangDiv',    data.div,    true)
        LocalPlayer.state:set('gangRank',   data.rank,   true)
    else
        LocalPlayer.state:set('gangName',   nil,   true)
        LocalPlayer.state:set('gangTag',    nil,    true)
        LocalPlayer.state:set('gangCategory',    nil,    true)
        LocalPlayer.state:set('gangType',   nil,   true)
        LocalPlayer.state:set('gangColour', nil, true)
        LocalPlayer.state:set('gangDiv',    nil,    true)
        LocalPlayer.state:set('gangRank',   nil,   true)
    end
end)

TriggerEvent('chat:addSuggestion', '/if', 'Radio OOC dành cho Illegal Faction.', {
    { name="Nội dung", help='Radio OOC dành cho Illegal Faction.'},
})

RegisterCommand('if', function(source, args)
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        local len = string.len(tostring(table.concat(args, " ")))
        if LocalPlayer.state.gangType ~= 'gang' then return v:SendClientMessage(cache.serverId, 255, 255, 255, '~r~Warning~w~: Bạn ~r~ cần ở trong 1 Illegal Faction~w~ để thực hiện lệnh này.') end
        if len == 0 then return v:ArgsNull('/if(action) [nội dung]', 'Radio OOC dành cho Illegal Faction.') end

        local playerRank = LocalPlayer.state.gangRank
        local division = LocalPlayer.state.gangDiv
        local colour  = LocalPlayer.state.gangColour
        local gangName = LocalPlayer.state.gangName
        local message     = ('** (( %s %s: %s ))'):format(playerRank, LocalPlayer.state.playerName, table.concat(args, " "))
        if division then
            message     = ('** (( %s (%s) %s: %s ))'):format(playerRank, division, LocalPlayer.state.playerName, table.concat(args, " "))
        end
        TriggerServerEvent('GangEvent:server:message', cache.serverId, gangName, colour, message)
    end
end)

RegisterNetEvent('GangEvent:client:message')
AddEventHandler('GangEvent:client:message', function(playerId, gangName, rgb, message)
    if LocalPlayer.state.gangName == gangName then
        local r, g, b = nil, nil, nil
        local count = 1
        for token in string.gmatch(rgb, "[^%s]+") do
            if r == nil and count == 1 then r = token:gsub(',', '') end
            if g == nil and count == 2 then g = token:gsub(',', '') end
            if b == nil and count == 3 then b = token:gsub(',', '') end
            count = count + 1  
        end
        v:SendClientMessage(cache.serverId, r, g, b, message)
    end
end)
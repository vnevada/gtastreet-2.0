ESX.RegisterServerCallback('tactical-voice:server:GetPlayerName', function(src, cb, playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    cb({name = xPlayer.getName()})
end)

local Tactical = {
    ['1'] = {},
    ['2'] = {},
    ['3'] = {},
    ['4'] = {},
    ['5'] = {},
    ['6'] = {},
    ['7'] = {},
    ['8'] = {},
    ['9'] = {},
    ['10'] = {},
    ['11'] = {},
    ['12'] = {},
    ['13'] = {},
    ['14'] = {},
}

RegisterServerEvent('TacticalRoom:server:PlayerJoined', function(playerId, tacticalRoom, switchRoom)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local tacNum = tostring(tacticalRoom)

    table.insert(Tactical[tacNum], {playerName = xPlayer.getName(), status = 0})

    local player = GetPlayers()
    -- if switchRoom then TriggerClientEvent('LIFE_CL:Sound:PlayOnOne', playerId, 'switch-tactical', 0.6)
    -- else TriggerClientEvent('LIFE_CL:Sound:PlayOnOne', playerId, 'connected', 0.6) end
    for i = 1, #player do
        if Player(player[i]).state.TacticalRoom == tacticalRoom then
            -- if tonumber(player[i]) ~= tonumber(playerId) then TriggerClientEvent('LIFE_CL:Sound:PlayOnOne', player[i], 'player-connected', 0.6) end
            TriggerClientEvent('TacticalRoom:client:SyncTactical', player[i], player[i], Tactical)
            TriggerClientEvent('TacticalRoom:client:ShowNotice', player[i], ('~w~%s, ~g~join tactical~w~...'):format(xPlayer.getName()))
        end
    end
end)

RegisterServerEvent('TacticalRoom:server:PlayerDisconnect', function(playerId, tacticalRoom)
    Wait(1000)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local tableId = nil
    local tacticaldata = Tactical[tostring(tacticalRoom)]
    for i = 1, #tacticaldata do
        if tacticaldata[i].playerName == xPlayer.getName() then
            tableId = i
            break
        end
    end

    if tableId ~= nil then
        table.remove(Tactical[tostring(tacticalRoom)], tableId)
    end
    -- TriggerClientEvent('LIFE_CL:Sound:PlayOnOne', playerId, 'disconnected', 0.6)
    local player = GetPlayers()
    for i = 1, #player do
        if Player(player[i]).state.TacticalRoom == tacticalRoom then
            -- if tonumber(player[i]) ~= tonumber(playerId) then TriggerClientEvent('LIFE_CL:Sound:PlayOnOne', player[i], 'player-disconnected', 0.6) end
            TriggerClientEvent('TacticalRoom:client:SyncTactical', player[i], player[i], Tactical)
            TriggerClientEvent('TacticalRoom:client:ShowNotice', player[i], ('~w~%s, ~r~leave tactical~w~...'):format(xPlayer.getName()))
        end
    end
end)

RegisterServerEvent('TacticalRoom:server:UpdateStatus', function(playerId, value)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    if Player(playerId).state.TacticalRoom then
        local tacNum = Player(playerId).state.TacticalRoom

        for i, v in pairs(Tactical[tostring(tacNum)]) do
            if v.playerName == xPlayer.getName() then
                v.status = value
            end
        end
        TriggerClientEvent('LIFE_CL:Sound:PlayOnOne', playerId, 'tactical-mic-on', 1.0)
        local player = GetPlayers()
        for i = 1, #player do
            if Player(player[i]).state.TacticalRoom == tacNum then
                if value == 1 then      TriggerClientEvent('LIFE_CL:Sound:PlayOnOne', player[i], 'tactical-mic-on', 0.6)
                else                    TriggerClientEvent('LIFE_CL:Sound:PlayOnOne', player[i], 'tactical-mic-off', 0.6)
                end
                TriggerClientEvent('TacticalRoom:client:SyncTactical', player[i], player[i], Tactical)
            end
        end
    end
end)


AddEventHandler('esx:playerDropped', function(playerId, reason)
    local tacticalRoom = Player(playerId).state.TacticalRoom
	local xPlayer = ESX.GetPlayerFromId(playerId)
    local tableId = nil
    local tacticaldata = Tactical[tostring(tacticalRoom)]

    if tacticalRoom then
        for i = 1, #tacticaldata do
            if tacticaldata[i].playerName == xPlayer.getName() then
                tableId = i
                break
            end
        end

        if tableId ~= nil then
            table.remove(Tactical[tostring(tacticalRoom)], tableId)
        end

        local player = GetPlayers()
        for i = 1, #player do
            if Player(player[i]).state.TacticalRoom == tacticalRoom then
                TriggerClientEvent('TacticalRoom:client:SyncTactical', player[i], player[i], Tactical)
                TriggerClientEvent('TacticalRoom:client:ShowNotice', player[i], ('~w~%s, ~r~leave tactical~w~...'):format(xPlayer.getName()))
            end
        end
    end
end)
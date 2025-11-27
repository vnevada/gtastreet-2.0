ESX.RegisterServerCallback('tactical-voice:server:GetPlayerName', function(src, cb, playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    cb({name = xPlayer.getName()})
end)

local Tactical = {
    ['1'] = {}, ['2'] = {}, ['3'] = {}, ['4'] = {}, ['5'] = {}, ['6'] = {}, ['7'] = {},
    ['8'] = {}, ['9'] = {}, ['10'] = {}, ['11'] = {}, ['12'] = {}, ['13'] = {}, ['14'] = {},
}

local function BroadcastRoomUpdate(roomNum)
    local sRoom = tostring(roomNum)
    local roomData = {}
    roomData[sRoom] = Tactical[sRoom] 

    local players = GetPlayers()
    for i = 1, #players do
        local plyId = players[i]
        if Player(plyId).state.TacticalRoom == roomNum then
            TriggerClientEvent('TacticalRoom:client:SyncTactical', plyId, roomData)
        end
    end
end

RegisterServerEvent('TacticalRoom:server:PlayerJoined', function(playerId, tacticalRoom, switchRoom)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local tacNum = tostring(tacticalRoom)

    table.insert(Tactical[tacNum], {playerName = xPlayer.getName(), status = 0})

    local player = GetPlayers()
    for i = 1, #player do
        if Player(player[i]).state.TacticalRoom == tacticalRoom then
            TriggerClientEvent('TacticalRoom:client:ShowNotice', player[i], ('~w~%s, ~g~join tactical~w~...'):format(xPlayer.getName()))
        end
    end
    BroadcastRoomUpdate(tacticalRoom)
end)

RegisterServerEvent('TacticalRoom:server:PlayerDisconnect', function(playerId, tacticalRoom)
    -- Removed Wait(1000) - unnecessary delay
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local tableId = nil
    local sRoom = tostring(tacticalRoom)
    local tacticaldata = Tactical[sRoom]

    if tacticaldata then
        for i = 1, #tacticaldata do
            if tacticaldata[i].playerName == xPlayer.getName() then
                tableId = i
                break
            end
        end

        if tableId ~= nil then
            table.remove(Tactical[sRoom], tableId)
        end
    end

    local player = GetPlayers()
    for i = 1, #player do
        if Player(player[i]).state.TacticalRoom == tacticalRoom then
             TriggerClientEvent('TacticalRoom:client:ShowNotice', player[i], ('~w~%s, ~r~leave tactical~w~...'):format(xPlayer.getName()))
        end
    end
    BroadcastRoomUpdate(tacticalRoom)
end)

RegisterServerEvent('TacticalRoom:server:UpdateStatus', function(playerId, value)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local tacNum = Player(playerId).state.TacticalRoom
    
    if tacNum then
        local sRoom = tostring(tacNum)
        local roomUpdated = false

        for i, v in pairs(Tactical[sRoom]) do
            if v.playerName == xPlayer.getName() then
                if v.status ~= value then -- Only update if status actually changes
                    v.status = value
                    roomUpdated = true
                end
                break -- Found player, stop loop
            end
        end

        if roomUpdated then
            TriggerClientEvent('LIFE_CL:Sound:PlayOnOne', playerId, 'tactical-mic-on', 1.0)
            local players = GetPlayers()
            for i = 1, #players do
                if Player(players[i]).state.TacticalRoom == tacNum then
                     if value == 1 then TriggerClientEvent('LIFE_CL:Sound:PlayOnOne', players[i], 'tactical-mic-on', 0.6)
                     else TriggerClientEvent('LIFE_CL:Sound:PlayOnOne', players[i], 'tactical-mic-off', 0.6)
                     end
                end
            end
            BroadcastRoomUpdate(tacNum)
        end
    end
end)

AddEventHandler('esx:playerDropped', function(playerId, reason)
    local tacticalRoom = Player(playerId).state.TacticalRoom
	local xPlayer = ESX.GetPlayerFromId(playerId)
    
    if tacticalRoom then
        local sRoom = tostring(tacticalRoom)
        local tacticaldata = Tactical[sRoom]
        local tableId = nil

        if tacticaldata then
            for i = 1, #tacticaldata do
                if tacticaldata[i].playerName == xPlayer.getName() then
                    tableId = i
                    break
                end
            end

            if tableId ~= nil then
                table.remove(Tactical[sRoom], tableId)
                
                local player = GetPlayers()
                for i = 1, #player do
                    if Player(player[i]).state.TacticalRoom == tacticalRoom then
                        TriggerClientEvent('TacticalRoom:client:ShowNotice', player[i], ('~w~%s, ~r~leave tactical~w~...'):format(xPlayer.getName()))
                    end
                end
                BroadcastRoomUpdate(tacticalRoom)
            end
        end
    end
end)
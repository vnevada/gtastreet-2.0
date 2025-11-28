ESX.RegisterServerCallback('tactical-voice:server:GetPlayerName', function(src, cb, playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    cb({name = xPlayer.getName()})
end)

local Tactical = {
    ['1'] = {}, ['2'] = {}, ['3'] = {}, ['4'] = {}, ['5'] = {}, ['6'] = {}, ['7'] = {},
    ['8'] = {}, ['9'] = {}, ['10'] = {}, ['11'] = {}, ['12'] = {}, ['13'] = {}, ['14'] = {},
}

local PlayerCallsigns = {}

RegisterCommand('callsign', function(source, args)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return end
    
    local callsign = table.concat(args, " ")
    if callsign and callsign ~= "" then
        PlayerCallsigns[source] = callsign
        TriggerClientEvent('ox_lib:notify', source, {type = 'success', description = 'Đã cập nhật callsign: ' .. callsign})
    else
        PlayerCallsigns[source] = nil
        TriggerClientEvent('ox_lib:notify', source, {type = 'inform', description = 'Đã xóa callsign'})
    end
    
    -- If player is in a room, update their name
    local tacNum = Player(source).state.TacticalRoom
    if tacNum then
        local sRoom = tostring(tacNum)
        local tacticaldata = Tactical[sRoom]
        if tacticaldata then
            for i = 1, #tacticaldata do
                if tacticaldata[i].src == source then
                    local name = xPlayer.getName()
                    if PlayerCallsigns[source] then
                        name = ("[%s] %s"):format(PlayerCallsigns[source], name)
                    end
                    tacticaldata[i].playerName = name
                    break
                end
            end
            -- Broadcast update
            local roomData = {}
            roomData[sRoom] = Tactical[sRoom]
            for _, pData in pairs(Tactical[sRoom]) do
                TriggerClientEvent('TacticalRoom:client:SyncTactical', pData.src, roomData)
            end
        end
    end
end)

local function BroadcastRoomUpdate(roomNum)
    local sRoom = tostring(roomNum)
    local roomData = {}
    roomData[sRoom] = Tactical[sRoom] 

    -- Optimization: Loop through players in the room list directly
    if Tactical[sRoom] then
        for _, pData in pairs(Tactical[sRoom]) do
            TriggerClientEvent('TacticalRoom:client:SyncTactical', pData.src, roomData)
        end
    end
end

RegisterServerEvent('TacticalRoom:server:PlayerJoined', function(playerId, tacticalRoom, switchRoom)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local tacNum = tostring(tacticalRoom)
    
    local name = xPlayer.getName()
    if PlayerCallsigns[playerId] then
        name = ("[%s] %s"):format(PlayerCallsigns[playerId], name)
    end

    table.insert(Tactical[tacNum], {src = playerId, playerName = name, status = 0})

    if Tactical[tacNum] then
        for _, pData in pairs(Tactical[tacNum]) do
             TriggerClientEvent('TacticalRoom:client:ShowNotice', pData.src, ('~w~%s, ~g~join tactical~w~...'):format(name))
        end
    end
    BroadcastRoomUpdate(tacticalRoom)
end)

RegisterServerEvent('TacticalRoom:server:PlayerDisconnect', function(playerId, tacticalRoom)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local tableId = nil
    local sRoom = tostring(tacticalRoom)
    local tacticaldata = Tactical[sRoom]

    if tacticaldata then
        for i = 1, #tacticaldata do
            if tacticaldata[i].src == playerId then
                tableId = i
                break
            end
        end

        if tableId ~= nil then
            table.remove(Tactical[sRoom], tableId)
        end
    end
    
    local name = xPlayer.getName()
    if PlayerCallsigns[playerId] then
        name = ("[%s] %s"):format(PlayerCallsigns[playerId], name)
    end

    -- Notify remaining players
    if Tactical[sRoom] then
        for _, pData in pairs(Tactical[sRoom]) do
             TriggerClientEvent('TacticalRoom:client:ShowNotice', pData.src, ('~w~%s, ~r~leave tactical~w~...'):format(name))
        end
    end
    BroadcastRoomUpdate(tacticalRoom)
end)

RegisterServerEvent('TacticalRoom:server:UpdateStatus', function(playerId, value)
    local tacNum = Player(playerId).state.TacticalRoom
    
    if tacNum then
        local sRoom = tostring(tacNum)
        local roomUpdated = false

        -- Optimization: Find by src
        for i, v in pairs(Tactical[sRoom]) do
            if v.src == playerId then
                if v.status ~= value then 
                    v.status = value
                    roomUpdated = true
                end
                break 
            end
        end

        if roomUpdated then
            TriggerClientEvent('LIFE_CL:Sound:PlayOnOne', playerId, 'tactical-mic-on', 1.0)
            
            -- Optimization: Only loop players in room
            if Tactical[sRoom] then
                for _, pData in pairs(Tactical[sRoom]) do
                    if value == 1 then 
                        TriggerClientEvent('LIFE_CL:Sound:PlayOnOne', pData.src, 'tactical-mic-on', 0.6)
                    else 
                        TriggerClientEvent('LIFE_CL:Sound:PlayOnOne', pData.src, 'tactical-mic-off', 0.6)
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
    
    -- Cleanup callsign
    if PlayerCallsigns[playerId] then
        PlayerCallsigns[playerId] = nil
    end

    if tacticalRoom then
        local sRoom = tostring(tacticalRoom)
        local tacticaldata = Tactical[sRoom]
        local tableId = nil

        if tacticaldata then
            for i = 1, #tacticaldata do
                if tacticaldata[i].src == playerId then
                    tableId = i
                    break
                end
            end

            if tableId ~= nil then
                table.remove(Tactical[sRoom], tableId)
                
                local name = xPlayer.getName()
                -- Notify remaining players
                if Tactical[sRoom] then
                    for _, pData in pairs(Tactical[sRoom]) do
                         TriggerClientEvent('TacticalRoom:client:ShowNotice', pData.src, ('~w~%s, ~r~leave tactical~w~...'):format(name))
                    end
                end
                BroadcastRoomUpdate(tacticalRoom)
            end
        end
    end
end)
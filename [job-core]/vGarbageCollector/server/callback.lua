lib.callback.register('GarbageCollector:callback:SetAnotherLeader', function(source, PartyTag)
    local results = nil
    for i, v in pairs(GetPlayers()) do
        if Player(v).state.GarbageCollector then
            local Data = Player(v).state.GarbageCollector
            if Data.Party.ID ~= '' then
                if Data.Party.ID == PartyTag and Player(v).state.playerName ~= Player(source).state.playerName then
                    results = Player(v).state.playerName
                    Data.Leader = true
                    TriggerClientEvent('GarbageCollector:client:SetPartyProperties', v, 'Leader', true)

                    Player(v).state:set(Config.Personal.StateBag.Name, Data, true)
                    break
                end
            end
        end
    end
    return results
end)

lib.callback.register('GarbageCollector:callback:SetPlayerLeader', function(source, PartyTag, playerId)
    local results = nil
    for i, v in pairs(GetPlayers()) do
        if Player(v).state.GarbageCollector then
            local Data = Player(v).state.GarbageCollector
            if Data.Party.ID ~= '' then
                if Data.Party.ID == PartyTag and playerId == source then
                    results = Player(v).state.playerName
                    Data.Leader = true
                    TriggerClientEvent('GarbageCollector:client:SetPartyProperties', v, 'Leader', true)

                    Player(v).state:set(Config.Personal.StateBag.Name, Data, true)
                    break
                end
            end
        end
    end
    return results
end)

lib.callback.register('GarbageCollector:callback:DeleteParty', function(source, PartyTag)
    local count = 0
    for i, v in pairs(GetPlayers()) do
        if Player(v).state.GarbageCollector then
            local Data = Player(v).state.GarbageCollector
            if Data.Party.ID ~= '' then
                if Data.Party.ID == PartyTag and Player(v).state.playerName ~= Player(source).state.playerName then
                    Data.Party = nil
                    TriggerClientEvent('GarbageCollector:client:SetPartyProperties', v, 'Party', {data = nil, leader = Player(source).state.playerName})
                    
                    Player(v).state:set(Config.Personal.StateBag.Name, Data, true)
                    count += 1
                end
            end
        end
    end
    return count
end)

lib.callback.register('GarbageCollector:callback:GetMemberFromParty', function(source, PartyTag)
    local results = {}
    for i, v in pairs(GetPlayers()) do
        if Player(v).state.GarbageCollector then
            local Data = Player(v).state.GarbageCollector 
            if Data.Party then
                if Data.Party.ID ~= '' then
                    if Data.Party.ID == PartyTag and Player(v).state.playerName ~= Player(source).state.playerName then
                        table.insert(results, {pName = Player(v).state.playerName, id = v})
                    end
                end
            end
        end
    end
    return results
end)

lib.callback.register('GarbageCollector:callback:InviteParty', function(source, PartyTag, playerId)
    local results = {}
    for i, v in pairs(GetPlayers()) do
        if tonumber(playerId) == tonumber(v) then
            if Player(v).state.GarbageCollector then
                local xPlayer = ESX.GetPlayerFromId(v)
                local Data = Player(v).state.GarbageCollector
                if Data.Party.ID == '' then
                    TriggerClientEvent('GarbageCollector:server:SendRequestInviteParty', v, PartyTag, source)
                    results = {results = 'success', title = 'Gửi lời mời tham gia', message =  ('Bạn đã gửi lời mời tham gia vào nhóm %s đến %s.'):format(PartyTag, xPlayer.getName())}
                else
                    results = {results = 'error', title = 'Gửi lời mời không thành công', message = ('%s đang trong một nhóm khác, bạn không thể gửi lời mời đến họ.'):format(xPlayer.getName())}
                end
            end
        end
    end
    return results
end)

lib.callback.register('GarbageCollector:callback:KickParty', function(source, PartyTag, targetId)
    local results
    for i, v in pairs(GetPlayers()) do
        if Player(v).state.GarbageCollector then
            local Data = Player(v).state.GarbageCollector
            if Data.Party.ID ~= '' then

                if Data.Party.ID == PartyTag and v == targetId then
                    TriggerClientEvent('GarbageCollector:client:KickParty', v, source)
                end
            end
        end
    end
    return results
end)

lib.callback.register('GarbageCollector:callback:RemoveVehicle', function(source, plate)
    local results
    for i, v in pairs(GetAllVehicles()) do
        if string.match(GetVehicleNumberPlateText(v), plate) then
            DeleteEntity(v)
            results = true
        end
    end
    return results
end)
lib.callback.register('AdvancedParty:callback:GetGarbageParty', function(source, PartyTag)
    local results = {
        PartyTag = PartyTag,
        Leader = '',
        Members = '',
    }

    for i, v in pairs(GetPlayers()) do
        if Player(v).state.GarbageCollector then
            local Data = Player(v).state.GarbageCollector

            if Data.Party.ID == PartyTag then
                if Data.Leader then
                    results.Leader = ('%s~b~%s~w~, '):format(results.Leader, Player(v).state.playerName)
                end
                results.Members = ('%s~b~%s~w~, '):format(results.Members, Player(v).state.playerName)
            end
        end
    end

    print(results.Members:sub(1, string.len(results.Members)-2))
    results.Members = results.Members:sub(1, string.len(results.Members)-2)
    results.Leader = results.Leader:sub(1, string.len(results.Leader)-2)
    return results
end)

lib.callback.register('AdvancedParty:callback:GetGoPostalParty', function(source, PartyTag)
    local results = {
        PartyTag = PartyTag,
        Leader = '',
        Members = '',
    }

    for i, v in pairs(GetPlayers()) do
        if Player(v).state.GoPostal then
            local Data = Player(v).state.GoPostal

            if Data.Party.ID == PartyTag then
                if Data.Leader then
                    results.Leader = ('%s~b~%s~w~, '):format(results.Leader, Player(v).state.playerName)
                    results.Leader = ('%s~b~%s~w~, '):format(results.Leader, Player(v).state.playerName)
                end

                results.Members = ('%s~b~%s~w~, '):format(results.Members, Player(v).state.playerName)
                results.Members = ('%s~b~%s~w~, '):format(results.Members, Player(v).state.playerName)
            end
        end
    end

    
    results.Members = results.Members:sub(1, string.len(results.Members)-2)
    results.Leader = results.Leader:sub(1, string.len(results.Leader)-2)
    return results
end)
lib.callback.register('PlayerCommand:callback:GetAdminOnline', function(source)
    local count = 0
    local results = {}
    for i, v in pairs(GetPlayers()) do
        if Player(v).state.AdminRank then
            if Player(v).state.AdminRank > 0 then
                count += 1
                if Player(v).state.AdminOnDuty then
                    results[Player(v).state.playerName] = { OnDuty = Player(v).state.AdminOnDuty }
                else
                    results[Player(v).state.playerName] = { Roleplaying = true }
                end
            end
        end
    end
    return results, count
end)
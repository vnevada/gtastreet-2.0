lib.Framework.RegisterCallback('peuren_deliveries:viewRank', function(source, cb)
    cb(Ranks.Get(source).Level)
end)

lib.Framework.RegisterCallback('peuren_deliveries:getProfile', function(source, cb)
    local name = lib.Framework.GetCharName(source)
    if not name then return end

    cb({ rank = Ranks.Get(source), name = name })
end)

exports('GetRank', function(source)
    return Ranks.Get(source)
end)

exports('AddRankXP', function(source, xp)
    Ranks.AddRankXP(source, xp)
end)

exports('RemoveRankXP', function(source, xp)
    Ranks.RemoveRankXP(source, xp)
end)

RegisterCommand('bbz', function(source, args)
    Ranks.Get(source)
end, false)
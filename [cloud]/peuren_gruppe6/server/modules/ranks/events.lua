lib.Framework.RegisterCallback('peuren_gruppe6:viewRank', function(source, cb)
    local id = Users.GetIdentifier(source)

    cb(Ranks.Get(id).Level)
end)

lib.Framework.RegisterCallback('peuren_gruppe6:getProfile', function(source, cb)
    local name = lib.Framework.GetCharName(source)
    if not name then return cb(false) end

    local id = Users.GetIdentifier(source)
    cb({ rank = Ranks.Get(id), name = name })
end)
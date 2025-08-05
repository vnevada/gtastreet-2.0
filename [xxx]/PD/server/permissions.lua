local allowedTags = { "LSPD", "BCSO", "SASP" }
function IsPolice(source)
    local state = Player(source).state
    if not state then return false end
    if state.factionType == "police" then return true end

    for _, tag in ipairs(allowedTags) do
        if state.factionTag == tag then return true end
    end

    return false
end
lib.callback.register('cuff:canUseCuffCommand', function(source)
    return IsPolice(source)
end)

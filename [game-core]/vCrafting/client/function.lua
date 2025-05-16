function GetItemName(item)
    local itemNames = {}
    for k, _ in pairs(exports.ox_inventory:Items()) do
        itemNames[k] = _.label
    end
    return itemNames[item]
end

function GetPlayerLevel()
    local level = 0
    local skill = GetPlayerSkill()
    -- print('Player Skill:', skill)
    for i, v in pairs(Config.Level) do
        -- print('Skill Level:', i, 'Player Skill:', skill, v.Crafted, skill >= v.Crafted)
        if skill >= v.Crafted then
            if level <= i then
                level = i
            end
        end
    end
    return level or 0
end

function GetPlayerSkill()
    local response = lib.callback.await('Crafting:callback:GetPlayerSkill', source)
    return response or 0
end

function CanAccessMats(mats)
    local results = false
    local Count = 0
    
    local level = GetPlayerLevel()
    for i, v in pairs(Config.Level) do
        for _, k in pairs(v.CanCraft) do
            if mats == k then
                -- print('Debug', mats, k, tonumber(level), tonumber(i), tonumber(level) >= tonumber(i))
                if tonumber(level) >= tonumber(i) then
                    results = true
                end
                Count = v.Crafted
            end
        end
    end
    return results, Count
end
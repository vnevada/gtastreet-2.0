local CraftData = {
    Weapon = {
        MinigameCount = 5,
        Durability    = 10,
    }
}

local MinigameData = {
    quickTime = 0,
    typingGame = 0,
}

function StartWeaponCraft(item)
    if Client.Function.HasResource(Config.Minigame) then
        if Config.Minigame == 'rm_minigames' then
            for i = 1, CraftData.Weapon.MinigameCount do
                local response = RandomMinigame()

                if (CraftData.Weapon.Durability + response) > 100 then
                    CraftData.Weapon.Durability = 100
                else
                    CraftData.Weapon.Durability += response or 0
                end
            end
            if CraftData.Weapon.Durability >= 100 then
                TriggerNetEvent('WeaponManu:server:UpdateSkill')
            end
            TriggerNetEvent('WeaponManu:server:AddItem', item, 1, CraftData.Weapon.Durability)
            if Config.Logs.Enable then
                TriggerServerEvent('WeaponManu:server:SendDiscordEmbed', 'crafts', 'green', ('%s đã lắp ráp súng %s (%s%%)'):format(LocalPlayer.state.playerName, item, CraftData.Weapon.Durability))
            end
            CraftData.Weapon.Durability = 10
            MinigameData.quickTime = 0
            MinigameData.typingGame = 0
        end
    end
end

function RandomMinigame()
    local results = 0

        local random = math.random(10)
        if random < 8 then
            -- if MinigameData.quickTime > 1 then
            --     local success = exports['rm_minigames']:quickTimeEvent("hard", 0.5)
            --     if success then
            --         results = 18
            --     end
            -- else
            --     -- local success = exports['rm_minigames']:quickTimeEvent("hard", 1) -- 1
            --     -- if success then
            --     --     results = 18
            --     --     MinigameData.quickTime += 1
            --     -- end
            -- end

            local nRandom = math.random(10)
            local hardNum = 0.75
            if nRandom >= 5 then hardNum = 1 end 
            local success = exports['rm_minigames']:quickTimeEvent("hard", hardNum) -- 1
            if success then
                results = 18
                -- MinigameData.quickTime += 1
            end
        else
            -- if MinigameData.typingGame > 1 then
            --     local success = exports['rm_minigames']:typingGame("hard", 4)
            --     if success then
            --         results = 23
            --     end
            -- else
            --     local success = exports['rm_minigames']:typingGame("hard", 6) -- 6
            --     if success then
            --         results = 23
            --         MinigameData.typingGame += 1
            --     end
            -- end
            local nRandom = math.random(10)
            local hardNum = 6
            if nRandom >= 5 then hardNum = 12 end 
            local success = exports['rm_minigames']:typingGame("hard", hardNum) -- 6
            if success then
                results = 23
                -- MinigameData.typingGame += 1
            end
        end
    return results
end
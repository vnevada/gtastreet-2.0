function ExtractIdentifiers(src)
    local identifiers = {
        steam = "",
        ip = "",
        discord = "",
        license = "",
        xbl = "",
        live = ""
    }

    for i = 0, GetNumPlayerIdentifiers(src) - 1 do
        local id = GetPlayerIdentifier(src, i)
        if string.find(id, "steam") then
            identifiers.steam = id
        elseif string.find(id, "ip") then
            identifiers.ip = id
        elseif string.find(id, "discord") then
            identifiers.discord = id
        elseif string.find(id, "license") then
            identifiers.license = id
        elseif string.find(id, "xbl") then
            identifiers.xbl = id
        elseif string.find(id, "live") then
            identifiers.live = id
        end
    end
    return identifiers
end


RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    local Identifier = ExtractIdentifiers(player)
    local DiscordID = Identifier.discord:gsub('discord:','')

    local PlayerData = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
    local PremiumData = MySQL.query.await('SELECT * FROM premiumaccount WHERE cid = ?', {PlayerData[1].id})

    if PremiumData[1] then
        if PremiumData[1].expire < os.time() then
            MySQL.query.await('DELETE FROM premiumaccount WHERE id = ?', {PremiumData[1].id})
        else
            TriggerClientEvent('PremiumAccount:client:SetPlayerStateBag', player)
            local role = exports.discord_core:hasRole(player, {Config.RoleID})
            if not role then
                if tonumber(PlayerData[1].DiscordID) ~= 0 then
                    TriggerEvent('PremiumAccount:server:SendDiscordEmbed', 'yellow', 'Yêu cầu cập nhật vai trò', ('<@%s> chưa được nhận Role <@&%s>'):format(PlayerData[1].DiscordID, Config.RoleID))
                else
                    TriggerEvent('PremiumAccount:server:SendDiscordEmbed', 'yellow', 'Yêu cầu cập nhật vai trò', ('**%s %s** (<@%s>) chưa được nhận Role <@&%s> vì chưa liên kết Discord.'):format(PlayerData[1].firstname, PlayerData[1].lastname, DiscordID, Config.RoleID))
                end
            end
        end
    else
        local role = exports.discord_core:hasRole(player, {Config.RoleID})
        print('Check Role', role)
        if role then
            print('Có role', role)
            local aData = MySQL.query.await('SELECT * FROM users WHERE SteamId64 = ?', {PlayerData[1].SteamId64})

            local results = false
            for i, v in pairs(aData) do
                local NewPremiumData = MySQL.query.await('SELECT * FROM premiumaccount WHERE cid = ?', {aData[1].id})
                if NewPremiumData[1] then
                    results = true
                end
            end

            print(results)
            if not results then

                if tonumber(PlayerData[1].DiscordID) == 0 then
                    PlayerData[1].DiscordID = DiscordID
                end

                TriggerEvent('PremiumAccount:server:SendDiscordEmbed', 'red', 'Yêu cầu cập nhật vai trò', ('<@%s> không có Premium nhưng vẫn có Role <@&%s>'):format(PlayerData[1].DiscordID, Config.RoleID))
            end
        end
    end
end)

local allEvents = {
    -- ["PremiumAccount:server:SetPlayerPremium"]  = false,
}

local fiveguard_resource = ""
AddEventHandler("fg:ExportsLoaded", function(fiveguard_res, res)
    if res == "*" or res == GetCurrentResourceName() then
        fiveguard_resource = fiveguard_res
        for event,cross_scripts in pairs(allEvents) do
            local retval, errorText = exports[fiveguard_res]:RegisterSafeEvent(event, {
                ban = true,
                log = true
            }, cross_scripts)
            if not retval then
                print("[fiveguard safe-events] "..errorText)
            end
        end
    end
end)


-- RegisterNetEvent('PremiumAccount:server:SetPlayerPremium', function(item, count, durability)
--     local source = source
--     if Until.Function.HasResource(Config.TriggerSecurity) then
--         if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
--             if not exports[fiveguard_resource]:VerifyToken(source) then return end
--         end
--     end

--     if Until.Function.HasResource(Config.Inventory) then
--         if Config.Inventory == 'ox_inventory' then
--             local metadata = {}
--             if durability > 0 then
--                 metadata.durability = durability
--             end
--             exports.ox_inventory:AddItem(source, item, count, metadata)
--         else
--             -- Your code...
--         end
--     end
-- end)


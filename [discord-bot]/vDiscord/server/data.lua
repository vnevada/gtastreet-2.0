function GetDiscordID(source)
    local discordId
    for _, id in ipairs(GetPlayerIdentifiers(source)) do
        if string.match(id, "discord:") then
            discordId = string.gsub(id, "discord:", "")
        end
    end
    return tonumber(discordId)
end


RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    local response = MySQL.query.await('SELECT DiscordID, position FROM users WHERE identifier = ?', {xPlayer.identifier})
    local pDiscord = tonumber(response[1].DiscordID)
    if pDiscord ~= 0 then
        print(GetDiscordID(player) == pDiscord, GetDiscordID(player), pDiscord, player)
        if GetDiscordID(player) ~= pDiscord then
            MySQL.query.await('UPDATE users SET position = ? WHERE identifier = ?', {json.encode(response[1].position), xPlayer.identifier})
            return DropPlayer(player, 'Discord của bạn đang sử dụng không phù hợp với Discord đã được liên kết với nhân vật.')
        end
        -- Get Roles from Discord User
        local array = {}
        
        array = exports.discord_core:getRoles(player)
        TriggerClientEvent('vDiscord:client:LoadStateBag', player, array)
    end
end)

local allEvents = {
    ["vDiscord:server:SetPlayerAdmin"]       = false,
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

RegisterServerEvent('vDiscord:server:SetPlayerAdmin', function()
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    local xPlayer = ESX.GetPlayerFromId(source)
    xPlayer.setGroup('admin')
end)
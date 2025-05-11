function GetDiscordID(source)
    for _, id in ipairs(GetPlayerIdentifiers(source)) do
        local discordId = id:match("discord:(%d+)")
        if discordId then
            return tonumber(discordId)
        end
    end
    return nil
end

RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    local result = MySQL.query.await('SELECT DiscordID, position FROM users WHERE identifier = ?', {xPlayer.identifier})
    if not result or not result[1] then return end

    local dbDiscord = tonumber(result[1].DiscordID)
    local playerDiscord = GetDiscordID(player)

    if dbDiscord and playerDiscord then
        print(playerDiscord == dbDiscord, playerDiscord, dbDiscord, player)

        if playerDiscord ~= dbDiscord then
            MySQL.query.await('UPDATE users SET position = ? WHERE identifier = ?', {
                json.encode(result[1].position),
                xPlayer.identifier
            })
            return DropPlayer(player, 'Discord của bạn không khớp với Discord đã liên kết với nhân vật.')
        end

        -- Lấy role từ Discord user
        local roles = exports.discord_core:getRoles(player)
        TriggerClientEvent('vDiscord:client:LoadStateBag', player, roles)
    end
end)

local allEvents = {
    ["vDiscord:server:SetPlayerAdmin"] = false
}

local fiveguard_resource = ""

AddEventHandler("fg:ExportsLoaded", function(fiveguard_res, res)
    if res == "*" or res == GetCurrentResourceName() then
        fiveguard_resource = fiveguard_res
        for event, cross_scripts in pairs(allEvents) do
            local success, errorText = exports[fiveguard_res]:RegisterSafeEvent(event, {
                ban = true,
                log = true
            }, cross_scripts)

            if not success then
                print("[fiveguard safe-events] " .. errorText)
            end
        end
    end
end)

RegisterServerEvent('vDiscord:server:SetPlayerAdmin', function()
    local src = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(src) then return end
    end

    local xPlayer = ESX.GetPlayerFromId(src)
    if xPlayer then
        xPlayer.setGroup('admin')
    end
end)
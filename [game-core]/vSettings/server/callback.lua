ESX.RegisterServerCallback('vSettings:server:GetPlayerData', function(source, cb, playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local response = MySQL.query.await('SELECT settings FROM users WHERE identifier = ?', {xPlayer.identifier})
    cb(response)
end)

ESX.RegisterServerCallback('vSettings:server:GetCharacterData', function(source, cb, playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local response = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})

    local data = {
        rockstar = '**********'..string.sub(response[1].identifier, 35, -1),
        firstname = response[1].firstname,
        lastname = response[1].lastname,
        steamId = response[1].SteamId64,
        discordId = response[1].DiscordID,
        group = response[1].group,
        vSecurity = response[1].vSecurity,
    }
    cb(data)
end)


function GetDiscordId(source)
    local discordId = nil
    for _, id in ipairs(GetPlayerIdentifiers(source)) do
        if string.match(id, "discord:") then
            discordId = string.gsub(id, "discord:", "")
        end
    end
    return discordId
end

lib.callback.register('vSettings:callback:GetPlayerDiscord', function(source)
    return GetDiscordId(source)
end)

lib.callback.register('vSettings:callback:LinkedDiscord', function(source)
    local xPlayer  = ESX.GetPlayerFromId(source)
    local pData    = MySQL.query.await('SELECT SteamId64 FROM users WHERE identifier = ?', {xPlayer.identifier})
    local response = MySQL.query.await('SELECT * FROM users WHERE SteamId64 = ?', {pData[1].SteamId64})

    local CheckDiscord = MySQL.query.await('SELECT SteamId64 FROM users WHERE DiscordID = ?', {GetDiscordId(source)})


    local username = exports.discord_core:getUsername(source)
    local findHashtag = string.find(username, '#')
    
    local Results = {
        Type      = '',
        Character = '',
        SteamID   = pData[1].SteamId64,
        DiscordID = GetDiscordId(source),
        Username  = string.sub(username, 0, findHashtag-1),
        Roles     = '',  
    }
    if json.encode(CheckDiscord) == '[]' then
        if response then
            for i, v in pairs(response) do
                if v.firstname and v.lastname then
                    Results.Character = ('%s%d. %s %s\n'):format(Results.Character, i, v.firstname, v.lastname)
                end
            end
            local pDiscord = exports.discord_core:getUser(source)
            for i, v in pairs(pDiscord.roles) do
                if exports.discord_core:MapRoleToName(v) ~= nil then
                    Results.Roles = ('%s- %s\n'):format(Results.Roles, exports.discord_core:MapRoleToName(v))
                end
            end
            Results.Type = 'Available'
        end
    else
        Results.Type = 'Unavailable'
    end
    return Results
end)

lib.callback.register('vSettings:callback:StartLinked', function(source)
    local xPlayer  = ESX.GetPlayerFromId(source)
    local pData    = MySQL.query.await('SELECT SteamId64 FROM users WHERE identifier = ?', {xPlayer.identifier})
    local response = MySQL.query.await('SELECT * FROM users WHERE SteamId64 = ?', {pData[1].SteamId64})

    for i, v in pairs(response) do
        MySQL.query.await('UPDATE users SET DiscordID = ? WHERE SteamId64 = ?', {GetDiscordId(source), response[i].SteamId64}) 
    end
    return true
end)

lib.callback.register('vSettings:callback:GetNameChanges', function(source)
    local pData = false
    local xPlayer  = ESX.GetPlayerFromId(source)
    pData    = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
    return pData[1] or false
end)

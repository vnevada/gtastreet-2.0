-- Get player by source
---@return number PlayerIdentifier
function server.getPlayer(source)
    return server.framework.Functions.GetPlayer(source)
end

-- Retrieves the player identifier
---@return number PlayerIdentifier
function server.getPlayerIdentifier(source)
    local xPlayer = server.framework.Functions.GetPlayer(source)
    if xPlayer then
        return xPlayer.PlayerData.citizenid
    end
    return nil
end

-- Retrieves the player name
---@return string|nil
function server.getPlayerCharacterName(source)
    local xPlayer = server.getPlayer(source)
    if xPlayer then
        return (xPlayer.PlayerData.charinfo.firstname or "")
            .. " " ..
            (xPlayer.PlayerData.charinfo.lastname or "")
    end
    return nil
end

-- Give money to player
---@return boolean
function server.playerAddMoney(source, account, amount)
    local xPlayer = server.getPlayer(source)
    if xPlayer then
        return xPlayer.Functions.AddMoney(account, tonumber(amount))
    end
    return false
end

function server.getPlayerJob(source)
    local xPlayer = server.getPlayer(source)
    return xPlayer.PlayerData.job
end

function server.createUseableItem(item, callback)
    server.framework.Functions.CreateUseableItem(item, callback)
end

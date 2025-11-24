-- Get player by source
---@return number PlayerIdentifier
function server.getPlayer(source)
    return exports.qbx_core:GetPlayer(source)
end

-- Retrieves the player"s identifier
---@return number PlayerIdentifier
function server.getPlayerIdentifier(source)
    local xPlayer = server.getPlayer(source)
    if xPlayer then
        return xPlayer.PlayerData.citizenid
    end
    return nil
end

-- Retrieves the player"s name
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
    exports.qbx_core:CreateUseableItem(item, callback)
end

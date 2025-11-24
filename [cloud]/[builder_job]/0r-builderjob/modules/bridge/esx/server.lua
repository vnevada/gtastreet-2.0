-- Get player by source
---@return number PlayerIdentifier
function server.getPlayer(source)
    return server.framework.GetPlayerFromId(source)
end

-- Retrieves the player"s identifier
---@return number PlayerIdentifier
function server.getPlayerIdentifier(source)
    local xPlayer = server.getPlayer(source)
    if xPlayer then
        return xPlayer.getIdentifier()
    end
    return nil
end

-- Retrieves the player"s name
---@return string|nil
function server.getPlayerCharacterName(source)
    local xPlayer = server.getPlayer(source)
    if xPlayer then
        return xPlayer.getName()
    end
    return nil
end

-- Give money to player
---@return boolean
function server.playerAddMoney(source, account, amount)
    local xPlayer = server.getPlayer(source)
    if xPlayer then
        account = (account == "cash") and "money" or account
        return xPlayer.addAccountMoney(account, tonumber(amount))
    end
    return false
end

function server.getPlayerJob(source)
    local xPlayer = server.getPlayer(source)
    return xPlayer.getJob()
end

function server.createUseableItem(item, callback)
    server.framework.RegisterUsableItem(item, callback)
end

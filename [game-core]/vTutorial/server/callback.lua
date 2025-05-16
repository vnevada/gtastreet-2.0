lib.callback.register('vTutorial:callback:GetPlayerTutorial', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        local response = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
        return response[1]
    end
end)

lib.callback.register('vTutorial:callback:UpdatePlayerTutorial', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        local res = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
        MySQL.query.await('UPDATE users SET tutorial = ? WHERE identifier = ?', {res[1].tutorial + 1, xPlayer.identifier})
        return true
    end
end)

lib.callback.register('vTutorial:callback:SetPlayerTutorial', function(source, tutorial)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        MySQL.query.await('UPDATE users SET tutorial = ? WHERE identifier = ?', {tutorial, xPlayer.identifier})
        return true
    end
end)

lib.callback.register('vTutorial:callback:ResetTutorial', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        MySQL.query.await('UPDATE users SET tutorial = 1 WHERE identifier = ?', {xPlayer.identifier})
        return true
    end
end)
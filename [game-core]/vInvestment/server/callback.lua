lib.callback.register('vInvestment:callbacK:GetPlayerHistory', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        local PlayerData = MySQL.query.await('SELECT id FROM users WHERE identifier = ?', {xPlayer.identifier})
        local response = MySQL.query.await('SELECT * FROM investment_history WHERE pID = ? ORDER BY `id` DESC', {PlayerData[1].id})
        return response
    else
        return {error = 1}
    end
    return {error = 2}
end)

lib.callback.register('vInvestment:callback:GetServerTime', function(source)
    local timestamp = os.time()
    local time = os.date('*t', timestamp)
    return time
end)
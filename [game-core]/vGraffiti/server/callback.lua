function MapTimestampFromDay(day)
    local SecondsOfDay = 86400
    local results = os.time() + (SecondsOfDay*day)
    return results
end

lib.callback.register('vGraffiti:callback:CreateGraffiti', function(source, model, coords, rotation)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        local PlayerData = MySQL.query.await('SELECT id FROM users WHERE identifier = ?', {xPlayer.identifier})
        
        local day1, day2, day3, day4, day5 = MapTimestampFromDay(1), MapTimestampFromDay(2), MapTimestampFromDay(3), MapTimestampFromDay(4), MapTimestampFromDay(5)
        MySQL.insert('INSERT INTO vGraffiti (charid, model, coords, rotation, alpha, day1, day2, day3, day4, day5) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)', {
            PlayerData[1].id, model, json.encode(coords), json.encode(rotation), 255, day1, day2, day3, day4, day5
        })
        UpdateGraffitiToAll()
        return true
    end
end)

lib.callback.register('vGraffiti:callback:GetGraffitiData', function(source)
    local response = MySQL.query.await('SELECT * FROM vGraffiti')
    for i, v in pairs(response) do
        if response[i].day1 < os.time() then response[i].alpha = 200 end
        if response[i].day2 < os.time() then response[i].alpha = 150 end
        if response[i].day3 < os.time() then response[i].alpha = 100 end
        if response[i].day4 < os.time() then response[i].alpha = 50 end
        if response[i].day5 < os.time() then
            MySQL.query.await('DELETE FROM vGraffiti WHERE id = ?', {response[i].id})
        end
    end
    return response
end)

lib.callback.register('vGraffiti:callback:GetGraffitiByPlayer', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    local count = 0
    if xPlayer then
        local PlayerData = MySQL.query.await('SELECT id FROM users WHERE identifier = ?', {xPlayer.identifier})

        local response = MySQL.query.await('SELECT * FROM vGraffiti WHERE charid = ?', {PlayerData[1].id})
        if response[1] then
            if #response > 0 then count = #response end
        end
    end
    return count
end)
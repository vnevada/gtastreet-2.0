function GetSQLId(xPlayer)
    local pData = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
    return pData[1].id
end

ESX.RegisterServerCallback('AdvancedOutfit:server:GetOutfitFromId', function(source, cb, playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local pData = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})

    local response = MySQL.query.await('SELECT * FROM advanced_outfit WHERE identifier = ?', {pData[1].id})
    cb(response)
end)

ESX.RegisterServerCallback('AdvancedOutfit:server:CreateOutfit', function(source, cb, playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)

    local response = MySQL.query.await('SELECT clothes FROM users WHERE identifier = ?', {xPlayer.identifier})

    local time = os.date("*t", os.time())
    time = ('%s:%s:%s - %s/%s/%s'):format(time.hour, time.min, time.sec, time.day, time.month, time.year)

    if response[1].clothes ~= '[]' then
        local count = MySQL.query.await('SELECT * FROM advanced_outfit WHERE identifier = ?', {GetSQLId(xPlayer)})
        MySQL.insert.await('INSERT INTO advanced_outfit (identifier, name, clothes, date) VALUES (?, ?, ?, ?)', {
            GetSQLId(xPlayer),
            'Outfit #'..#count+1,
            response[1].clothes,
            time
        })
    end
    cb(true)
end)

ESX.RegisterServerCallback('AdvancedOutfit:server:UseOutfit', function(source, cb, id, playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local response = MySQL.query.await('SELECT * FROM advanced_outfit WHERE id = ?', {id})

    MySQL.query.await('UPDATE users SET clothes = ? WHERE identifier = ?', {response[1].clothes, xPlayer.identifier})
    cb(true)
end)

ESX.RegisterServerCallback('AdvancedOutfit:server:RemoveOutfit', function(source, cb, id)
    local time = os.date("*t", os.time())
    time = ('%s:%s:%s - %s/%s/%s'):format(time.hour, time.min, time.sec, time.day, time.month, time.year)

    MySQL.query.await('UPDATE advanced_outfit SET status = 0, dateremove = ? WHERE id = ?', {tostring(time), id})
    cb(true)
end)

ESX.RegisterServerCallback('AdvancedOutfit:server:RestoreOutfit', function(source, cb, id, playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)

    local response = MySQL.query.await('SELECT * FROM advanced_outfit WHERE identifier = ?', {GetSQLId(xPlayer)})

    local count = 0
    for i, v in pairs(response) do
        if response[i].status == 1 then count = count + 1 end
    end

    local limit = 3
    if Player(source).state.AdminRank > 0 then limit += 100 end
    if Player(source).state.factionType == 'gov' then limit += 7 end
    if Player(source).state.Donator == 'Diamond' then limit += 20 end
    if Player(source).state.Donator == 'Platinum' then limit += 10 end
    if Player(source).state.Donator == 'Gold' then limit += 10 end
    if Player(source).state.Donator == 'Silver' then limit += 5 end
    if Player(source).state.Donator == 'Bronze' then limit += 4 end
    if Player(source).state.Premium then limit += 10 end

    if count >= limit then
        return cb(false)
    end

    MySQL.query.await('UPDATE advanced_outfit SET status = 1 WHERE id = ?', {id})
    cb(true)
end)

ESX.RegisterServerCallback('AdvancedOutfit:server:ClearOutfit', function(source, cb, id)
    MySQL.query.await('DELETE FROM advanced_outfit WHERE id = ?', {id})
    cb(true)
end)

ESX.RegisterServerCallback('AdvancedOutfit:server:ChangeName', function(source, cb, data)    
    MySQL.query.await('UPDATE advanced_outfit SET name = ? WHERE id = ?', {data.name, data.id})
    cb(true)
end)
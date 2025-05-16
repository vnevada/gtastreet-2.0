
function Split(data)
    local playerName = {}
    for token in string.gmatch(data, "[^%s]+") do
        table.insert(playerName, token)
    end
    return playerName
end

lib.callback.register('Whiteboard:server:AddPermission', function(source, input, playerName)
    local results = Split(playerName)
    local xPlayer  = ESX.GetPlayerFromId(source)
    local response = MySQL.query.await('SELECT * FROM users WHERE firstname = ? AND lastname = ?', {results[1], results[2]})
    if json.encode(response) ~= '[]' then

        data = MySQL.query.await('SELECT * FROM whiteboard_permission WHERE name = ?', {playerName})
        if json.encode(data) ~= '[]' then
            return {results = false, error = 2}
        end
        MySQL.insert('INSERT INTO whiteboard_permission (identifier, name, permission, added, note) VALUES (?, ?, ?, ?, ?)', {
            response[1].identifier, playerName, input[3], xPlayer.getName(), input[4]
        })
        UpdatePlayerPermission(playerName, 'add', input[3])
        return {results =  true}
    else
        return {results = false, error = 1}
    end
end)

lib.callback.register('Whiteboard:server:EditPermission', function(source, input)
    local response = MySQL.query.await('SELECT * FROM whiteboard_permission WHERE name = ?', {input[2]})
    if json.encode(response) ~= '[]' then
        MySQL.query.await('UPDATE whiteboard_permission SET permission = ? WHERE name = ?', {input[3], input[2]})

        UpdatePlayerPermission(input[2], 'edit', input[3])
        return {results = true}
    else
        return {results = false, error = 3}
    end
end)

lib.callback.register('Whiteboard:server:RemovePermission', function(source, input)
    local response = MySQL.query.await('SELECT * FROM whiteboard_permission WHERE name = ?', {input[2]})
    if json.encode(response) ~= '[]' then
        MySQL.Sync.execute('DELETE FROM whiteboard_permission WHERE name = ?', {input[2]})

        UpdatePlayerPermission(input[2], 'remove', nil)
        return {results = true}
    else
        return {results = false, error = 4}
    end
end)

lib.callback.register('Whiteboard:server:GetPlayers', function(source)
    local response = MySQL.query.await('SELECT * FROM whiteboard_permission')
    return response
end)

function UpdatePlayerPermission(playerName, type, value)
    local player = GetPlayers()
    for i = 1, #player do
        local xTarget = ESX.GetPlayerFromId(player[i])
        if xTarget then
            if xTarget.getName() == playerName then
                if type == 'add' then
                    Player(player[i]).state:set('Whiteboard', value, true)
                    TriggerClientEvent('Whiteboard:client:UpdateStateBag', player[i], 'add', value)
                elseif type == 'edit' then
                    Player(player[i]).state:set('Whiteboard', value, true)
                    TriggerClientEvent('Whiteboard:client:UpdateStateBag', player[i], 'edit', value)
                elseif type == 'remove' then
                    Player(player[i]).state:set('Whiteboard', value or nil, true)
                    TriggerClientEvent('Whiteboard:client:UpdateStateBag', player[i], 'remove', value or nil)
                end
                break
            end
        end
    end
end

RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    local response = MySQL.query.await('SELECT * FROM whiteboard_permission WHERE name = ?', {xPlayer.getName()})
    if json.encode(response) ~= '[]' then
        UpdatePlayerPermission(xPlayer.getName(), 'update', response[1].permission)
    end
end)

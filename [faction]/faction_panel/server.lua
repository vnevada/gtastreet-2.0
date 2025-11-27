ESX.RegisterServerCallback('FactionPanel:server:GetFactionType', function(src, cb, type)
    FactionData = MySQL.query.await('SELECT * FROM faction WHERE type = ?', {type})
    cb(FactionData)
end)

ESX.RegisterServerCallback('FactionPanel:server:GetFactionFromId', function(src, cb, id)
    FactionData = MySQL.query.await('SELECT * FROM faction WHERE id = ?', {id})
    cb(FactionData)
end)

ESX.RegisterServerCallback('FactionPanel:server:GetPlayerData', function(src, cb, id)
    data = MySQL.query.await('SELECT * FROM users')
    cb(data)
end)

ESX.RegisterServerCallback('FactionPanel:server:EditMembers', function(src, cb, data)
    -- playerData = MySQL.query.await('SELECT * FROM users')
    playerData = MySQL.query.await([[
        SELECT identifier, firstname, lastname, faction, gang, business 
        FROM users 
        WHERE 
            faction LIKE '%"name":"Không có"%' = 0 OR 
            gang LIKE '%"name":"Không có"%' = 0 OR 
            business LIKE '%"name":"Không có"%' = 0
    ]])

    for i = 1, #playerData do
        local playerName = ('%s %s'):format(playerData[i].firstname, playerData[i].lastname)
        if playerName == data.playerName then
            
            FactionData = MySQL.query.await('SELECT * FROM faction WHERE id = ?', {data.id})

            local groupData = {}
            if FactionData[1].type == 'gov' then            groupData = json.decode(playerData[i].faction)
            elseif FactionData[1].type == 'gang' then       groupData = json.decode(playerData[i].gang)
            elseif FactionData[1].type == 'business' then   groupData = json.decode(playerData[i].business) end

            if data.type == 'rank' then
                groupData.rank = data.value
            elseif data.type == 'division' then
                groupData.division = data.value
            elseif data.type == 'kick' then
                groupData.name = "Không có"
                groupData.rank = 0
                groupData.division = 0
            end

            if FactionData[1].type == 'gov' then
                MySQL.query.await('UPDATE users SET faction = ? WHERE identifier = ?', {json.encode(groupData), playerData[i].identifier})
            elseif FactionData[1].type == 'gang' then
                MySQL.query.await('UPDATE users SET gang = ? WHERE identifier = ?', {json.encode(groupData), playerData[i].identifier})
            elseif FactionData[1].type == 'business' then
                MySQL.query.await('UPDATE users SET business = ? WHERE identifier = ?', {json.encode(groupData), playerData[i].identifier})
            end

            for i, v in pairs(GetPlayers()) do
                local xPlayer = ESX.GetPlayerFromId(v)
                if xPlayer.getName() == playerName then
                    TriggerEvent('FactionEvent:server:UpdatePlayerStatebag', v)
                end
            end

            cb(true)
        end
    end
end)

function HexMaptoRGB(hex)
    hex = hex:gsub("#","")
    return tonumber("0x"..hex:sub(1,2)), tonumber("0x"..hex:sub(3,4)), tonumber("0x"..hex:sub(5,6))
end

ESX.RegisterServerCallback('FactionPanel:server:EditFaction', function(src, cb, data)
    local results = ''
    local value = data.value
    if data.type == 'name' then
        results = 'UPDATE faction SET name = ? WHERE id = ?'
    elseif data.type == 'tag' then
        results = 'UPDATE faction SET tag = ? WHERE id = ?'
    elseif data.type == 'type' then
        if data.value == 'gov' then
            results = 'UPDATE faction SET type = ?, category = "police" WHERE id = ?'
        elseif data.value == 'business' then
            results = 'UPDATE faction SET type = ?, category = "private" WHERE id = ?'
        elseif data.value == 'gang' then
            results = 'UPDATE faction SET type = ?, category = "" WHERE id = ?'
        end
    elseif data.type == 'logo' then
        results = 'UPDATE faction SET image = ? WHERE id = ?'
    elseif data.type == 'category' then
        results = 'UPDATE faction SET category = ? WHERE id = ?'
    elseif data.type == 'color' then
        results = 'UPDATE faction SET colour = ? WHERE id = ?'
        r, g, b = HexMaptoRGB(data.value)
        value = ('%s, %s, %s'):format(r, g, b)
    end

    MySQL.query.await(results, {value, data.id})
    cb(true)
end)

ESX.RegisterServerCallback('FactionPanel:server:EditRank', function(src, cb, type, data)
    if type == 'create' then
        FactionData = MySQL.query.await('SELECT * FROM faction WHERE id = ?', {data.id})

        local rank = {}
        if json.encode(FactionData[1].rank) == '[]' then
            rank = {
                { id = 1, name = data.value }
            }
        else
            rank = json.decode(FactionData[1].rank)
            table.insert(rank, { id = #rank + 1, name = data.rankName })
        end
        MySQL.Async.fetchAll('UPDATE faction SET rank = ? WHERE id = ?', {json.encode(rank), data.id})
        cb(true)
    elseif type == 'update' then
        FactionData = MySQL.query.await('SELECT * FROM faction WHERE id = ?', {data.id})
        local rank = json.decode(FactionData[1].rank)
        for i = 1, #rank do
            if tonumber(data.rankId) == tonumber(rank[i].id) then
                rank[i].name = data.value
            end
        end
        MySQL.Async.fetchAll('UPDATE faction SET rank = ? WHERE id = ?', {json.encode(rank), data.id})
        cb(true)
    elseif type == 'remove' then
        FactionData = MySQL.query.await('SELECT * FROM faction WHERE id = ?', {data.id})
        local rank = json.decode(FactionData[1].rank)
        for i = 1, #rank do
            if tonumber(data.rankId) == tonumber(rank[i].id) then
                table.remove(rank, i)
            end
        end
        MySQL.Async.fetchAll('UPDATE faction SET rank = ? WHERE id = ?', {json.encode(rank), data.id})
        cb(true)
    end
end)

ESX.RegisterServerCallback('FactionPanel:server:EditDivision', function(src, cb, type, data)
    if type == 'create' then
        FactionData = MySQL.query.await('SELECT * FROM faction WHERE id = ?', {data.id})

        local division = {}
        if json.encode(FactionData[1].division) == '[]' then
            division = {
                { id = 1, name = data.divisionName }
            }
        else
            division = json.decode(FactionData[1].division)
            table.insert(division, { id = #division + 1, name = data.divisionName })
        end
        MySQL.Async.fetchAll('UPDATE faction SET division = ? WHERE id = ?', {json.encode(division), data.id})
        cb(true)
    elseif type == 'update' then
        FactionData = MySQL.query.await('SELECT * FROM faction WHERE id = ?', {data.id})
        local division = json.decode(FactionData[1].division)
        for i = 1, #division do
            if tonumber(data.divisionId) == tonumber(division[i].id) then
                division[i].name = data.value
            end
        end

        MySQL.Async.fetchAll('UPDATE faction SET division = ? WHERE id = ?', {json.encode(division), data.id})
        cb(true)
    elseif type == 'remove' then
        FactionData = MySQL.query.await('SELECT * FROM faction WHERE id = ?', {data.id})
        local division = json.decode(FactionData[1].division)
        for i = 1, #division do
            if tonumber(data.divisionId) == tonumber(division[i].id) then
                table.remove(division, i)
            end
        end
        MySQL.Async.fetchAll('UPDATE faction SET division = ? WHERE id = ?', {json.encode(division), data.id})
        cb(true)
    end
end)

ESX.RegisterServerCallback('FactionPanel:server:EditPermission', function(src, cb, type, data)
    if type == 'create' then
        FactionData = MySQL.query.await('SELECT * FROM faction WHERE id = ?', {data.id})

        local permission = json.decode(FactionData[1].permission)
        table.insert(permission, {name = data.name, leader = false, members = false, role = false, radio = false, gun = false})

        MySQL.Async.fetchAll('UPDATE faction SET permission = ? WHERE id = ?', {json.encode(permission), data.id})
        cb(true)
    elseif type == 'update' then

        FactionData = MySQL.query.await('SELECT * FROM faction WHERE id = ?', {data.id})
        local permission = json.decode(FactionData[1].permission)
        for i = 1, #permission do
            if data.playerName == permission[i].name then
                permission[i].leader    = data.leader
                permission[i].members   = data.members
                permission[i].role      = data.role
                permission[i].radio     = data.radio
                permission[i].gun       = data.gun
            end
        end
        MySQL.Async.fetchAll('UPDATE faction SET permission = ? WHERE id = ?', {json.encode(permission), data.id})
        cb(true)
    elseif type == 'remove' then
        FactionData = MySQL.query.await('SELECT * FROM faction WHERE id = ?', {data.id})
        local permission = json.decode(FactionData[1].permission)
        for i = 1, #permission do
            if tostring(data.playerName) == tostring(permission[i].name) then
                table.remove(permission, i)
                break
            end
        end
        MySQL.Async.fetchAll('UPDATE faction SET permission = ? WHERE id = ?', {json.encode(permission), data.id})
        cb(true)
    end
end)

RegisterServerEvent('FactionPanel:server:UpdateStateBag', function(data)
    FactionData = MySQL.query.await('SELECT * FROM faction WHERE id = ?', {data.id})

    for i, v in pairs(GetPlayers()) do
        if Player(v).state.playerName == data.playerName then
            local xPlayer = ESX.GetPlayerFromId(v)
            if FactionData[1].type == 'business' then
                local PlayerData = MySQL.query.await('SELECT business FROM users WHERE identifier = ?', {xPlayer.identifier})
                PlayerData = json.decode(PlayerData[1].business)
                local BusinessData = {
                    name = PlayerData.name,
                    rank = tonumber(PlayerData.rank),
                    division = tonumber(PlayerData.division)
                }
                if data.type == 'rank' then BusinessData.rank = tonumber(data.value) end
                if data.type == 'division' then BusinessData.division = tonumber(data.value) end
                TriggerEvent('BusinessCore:server:SetPlayerStateBag', v, data.playerName, BusinessData)
            end
            
            if Player(v).state.factionName == FactionData[1].name then
                TriggerEvent('FactionEvent:server:UpdatePlayerStatebag', v)
            end
        end
    end
end)

ESX.RegisterServerCallback('FactionPanel:server:CreateFaction', function(src, cb, data)
    MySQL.Async.fetchAll('INSERT INTO faction (name, type) VALUES (@name, @type)', {
        ['@name'] = data.name,
        ['@type'] = data.type
    })
    cb(true)
end)
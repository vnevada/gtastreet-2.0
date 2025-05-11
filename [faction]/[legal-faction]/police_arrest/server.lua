local ArrestData = {}
local SERVER = {}

AddEventHandler('onResourceStart', function(resourceName)
    if resourceName == GetCurrentResourceName() then
        SERVER:UpdateArrestPoint()
    end
end)

RegisterServerEvent('PoliceArrest:server:UpdateArrestPoint', function(playerId)
    SERVER:UpdateArrestPoint(playerId)
end)

function SERVER:UpdateArrestPoint(playerId)
    local results = MySQL.query.await('SELECT * FROM arrest_point')
    ArrestData = results
    TriggerClientEvent('PoliceArrest:client:UpdateArrestPoint', playerId or -1, ArrestData)
end

RegisterServerEvent('PoliceArrest:server:CreateArrest', function(playerId, name, coords)
    local xPlayer = ESX.GetPlayerFromId(playerId)

    local position = {
        x = coords.x,
        y = coords.y,
        z = coords.z,
    }

    MySQL.Sync.fetchAll('INSERT INTO arrest_point (name, coords, createby) VALUES (@name, @coords, @createby)', {
        ['@name'] = name,
        ['@coords']  = json.encode(position),
        ['@createby'] = xPlayer.getName()
    })
    Wait(50)
    SERVER:UpdateArrestPoint()
end)

RegisterServerEvent('PoliceArrest:server:EditArrest', function(arrestId, data)
    MySQL.Async.fetchAll('SELECT * FROM arrest_point WHERE id = ?', {arrestId}, function(results)
        print(json.encode(results[1]))
        local name = data[1]
        local coords = data[2]
        if tostring(name) == 0 then  name = results[1].name end
        if not coords then coords = results[1].coords
        else
            coords = {
                x = coords.x,
                y = coords.y,
                z = coords.z,
            }
        end
        MySQL.Sync.fetchAll('UPDATE arrest_point SET name = ?, coords = ? WHERE id = ?', {name, json.encode(coords), arrestId})
        Wait(50)
    SERVER:UpdateArrestPoint()
    end)
end)

RegisterServerEvent('PoliceArrest:server:DeleteArrest', function(arrestId)
    MySQL.Sync.fetchAll('DELETE FROM arrest_point WHERE id = ?', {arrestId})
    Wait(50)
    SERVER:UpdateArrestPoint()
end)

function MapToMinutes(hours)
    return hours * 60
end

function MaptoSeconds(minutes)
    return minutes * 60
end

ESX.RegisterServerCallback('PoliceArrest:server:SetPlayerToPrison', function(src, cb, playerId, targetId, data)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local xTarget = ESX.GetPlayerFromId(targetId)

    if xTarget then
        xTarget.setCoords(vector3(1779.708252, 2573.919434, 48.579460))

        local arrest = {
            prisonBy = xPlayer.getName(),
            lastSeconds = MaptoSeconds(MapToMinutes(data[3]) + data[4]),
            reason = data[1]
        }
        
        MySQL.Sync.fetchAll('UPDATE users SET arrest = ? WHERE identifier = ?', {json.encode(arrest), xTarget.identifier})


        TriggerClientEvent('PoliceArrest:client:SetPlayerStateBag', targetId, arrest.lastSeconds)
        cb({results = 'done', officer = xPlayer.getName(), victim = xTarget.getName()})
    else
        cb({results = 'fail'})
    end
end)

RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    local response = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})

    if json.encode(response[1].arrest) ~= '[]' and response[1].arrest then
        local prison = json.decode(response[1].arrest)
        if prison.lastSeconds then
            if prison.lastSeconds > 0 then
                Player(player).state:set('InPrison', true, true)
                Player(player).state:set('PrisonTimeLeft', prison.lastSeconds, true)
                TriggerClientEvent('PoliceArrest:client:SetPlayerStateBag', player, prison.lastSeconds)
            end
        end
    end
end)

AddEventHandler('esx:playerDropped', function(playerId, reason)
    local JailTime = Player(playerId).state.PrisonTimeLeft
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local response = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})

    if json.encode(response[1].arrest) ~= '[]' and response[1].arrest then
        local prison = json.decode(response[1].arrest)
        prison.lastSeconds = JailTime
        MySQL.query.await('UPDATE users SET arrest = ? WHERE identifier = ?', {json.encode(prison), xPlayer.identifier})
    end
end)

function formatInt(amount)
	local formatted = amount
	while true do  
		formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1,%2')
		if (k==0) then
			break
		end
	end
	return formatted
end

RegisterServerEvent('PoliceArrest:server:GetPlayerInventory', function(playerId, price, time, officer)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local inventory = exports.ox_inventory:GetInventory(playerId, false)

    local money = false
    if exports.ox_inventory:GetItemCount(playerId, 'money') < tonumber(price) then
        xPlayer.removeAccountMoney('bank', price, 'Tiền phạt tù')
    else
        exports.ox_inventory:RemoveItem(playerId, 'money', price)
        money = true
    end

    local fine = ('$**%s** (Pocket)'):format(formatInt(price))
    if not money then fine = ('$**%s** (Bank)'):format(formatInt(price)) end
    local info = ('**[INFORMATION]**\nOfficer Prison: **%s** - Time: **%s**\nPhạt: %s\n\n\n**[INVENTORY]**\n'):format(officer, time, fine)

    local content = ''
    for i, v in pairs(inventory.items) do
        if money then
            if v.name == 'money' then v.count = v.count - price print('money', v.count) end
        end
        content = ('%s%s. Item: %s - Count: %s - Metadata: %s\n\n'):format(content, i, v.name, v.count, json.encode(v.metadata))
    end

    if content == '' then content = 'Không có vật phẩm trong túi đồ.' end
    TriggerEvent('AdminLog:server:ArrestLog', 8577116, ('%s - Arrest In'):format(xPlayer.getName()), ('%s%s'):format(info,content))
    MySQL.Sync.fetchAll('UPDATE users SET arrest_locker = ? WHERE identifier = ?', {json.encode(inventory.items), xPlayer.identifier})
    exports.ox_inventory:ClearInventory(playerId, false)
end)

RegisterServerEvent('PoliceArrest:server:GetPlayerArrestLocker', function(playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    MySQL.Async.fetchAll('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier}, function(results)
        local content = ''
        local lockerData = json.decode(results[1].arrest_locker)
        for i, v in pairs(lockerData) do
            content = ('%s%s. Item: %s - Count: %s - Metadata: %s\n\n'):format(content, i, v.name, v.count, json.encode(v.metadata))
        end
        if content == '' then content = 'Không có vật phẩm trước khi vào tù.' end
        TriggerEvent('AdminLog:server:ArrestLog', 10238258, ('%s - Arrest Out'):format(xPlayer.getName()), content)
    end)
end)

ESX.RegisterServerCallback('PoliceArrest:server:SetPlayerInventory', function(src, cb, playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    MySQL.Async.fetchAll('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier}, function(results)
        print(results[1].arrest_locker == "[]")
        if results[1].arrest_locker == '[]' then
            cb({fail = 'Bạn ~r~không có đồ dùng cá nhân~w~ trước khi vào tù.'})
            return
        end
        local lockerData = json.decode(results[1].arrest_locker)
        local content = ''
        for i, v in pairs(lockerData) do
            content = ('%s%s. Item: %s - Count: %s - Metadata: %s\n\n'):format(content, i, v.name, v.count, json.encode(v.metadata))
            exports.ox_inventory:AddItem(playerId, v.name, v.count, v.metadata)
        end
        if content ~= '' then TriggerEvent('AdminLog:server:ArrestLog', 13222225, ('%s - Arrest Take Items'):format(xPlayer.getName()), content) end
        local inv = {}
        MySQL.Sync.fetchAll('UPDATE users SET arrest_locker = ? WHERE identifier = ?', {json.encode(inv), xPlayer.identifier})
        cb({notfail = true})
    end)
end)
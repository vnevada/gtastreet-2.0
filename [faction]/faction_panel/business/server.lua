RegisterServerEvent('Business:server:UpdateData', function(id)
    local bizData = MySQL.query.await('SELECT * FROM faction', {})
    TriggerClientEvent('Business:client:UpdateData', id or -1, bizData)
end)


ESX.RegisterServerCallback('BusinessBlip:server:GetBusiness', function(src, cb)
    local bizData = MySQL.query.await('SELECT * FROM faction WHERE type = "business"', {})
    cb(bizData)
end)


RegisterServerEvent('BusinessPanel:server:AddItem', function(itemName, businessId)
    local bizData = MySQL.query.await('SELECT * FROM faction WHERE id = ?', {businessId})
    local items = json.decode(bizData[1].items)

    table.insert(items, {name = itemName, price = 0, stock = 0})
    MySQL.query.await('UPDATE faction SET items = ? WHERE id = ?', {json.encode(items), businessId})
end)

ESX.RegisterServerCallback('BusinessPanel:server:RemoveItem', function(src, cb, itemName, businessId)
    local bizData = MySQL.query.await('SELECT * FROM faction WHERE id = ?', {businessId})

    local items = json.decode(bizData[1].items)

    for i = 1, #items do
        if items[i].name == itemName then
            table.remove(items, i)
            break
        end
    end

    MySQL.query.await('UPDATE faction SET items = ? WHERE id = ?', {json.encode(items), businessId})
    cb(true)
end)


ESX.RegisterServerCallback('BusinessPanel:server:RestockItem', function(src, cb, itemName, stock, businessId)
    local bizData = MySQL.query.await('SELECT * FROM faction WHERE id = ?', {businessId})

    local items = json.decode(bizData[1].items)

    for i = 1, #items do
        if items[i].name == itemName then
            items[i].stock = items[i].stock + stock
            break
        end
    end

    MySQL.query.await('UPDATE faction SET items = ? WHERE id = ?', {json.encode(items), businessId})
    cb(true)
end)


ESX.RegisterServerCallback('BusinessPanel:server:EditItemPrice', function(src, cb, data, businessId)
    local bizData = MySQL.query.await('SELECT * FROM faction WHERE id = ?', {businessId})

    local items = json.decode(bizData[1].items)

    for i = 1, #items do
        if items[i].name == data.itemName then
            items[i].price = data.price
            break
        end
    end
    MySQL.query.await('UPDATE faction SET items = ? WHERE id = ?', {json.encode(items), businessId})
    cb(true)
end)


ESX.RegisterServerCallback('BusinessPanel:server:EditData', function(src, cb, type, data, businessId)
    local bizData = MySQL.query.await('SELECT * FROM faction WHERE id = ?', {businessId})

    local bData  = json.decode(bizData[1].data)
    
    if type == 'owner' then
        bData[1].owner = data.owner
        MySQL.query.await('UPDATE faction SET data = ? WHERE id = ?', {json.encode(bData), businessId})
        cb(true)
    elseif type == 'orderPoint' then
        bData[1].orderPoint = data.coords
        MySQL.query.await('UPDATE faction SET data = ? WHERE id = ?', {json.encode(bData), businessId})
        cb(true)
    elseif type == 'buyPoint' then
        bData[1].buyPoint = data.coords
        MySQL.query.await('UPDATE faction SET data = ? WHERE id = ?', {json.encode(bData), businessId})
        cb(true)
    elseif type == 'SafePoint' then
        bData[1].SafePoint = data
        MySQL.query.await('UPDATE faction SET data = ? WHERE id = ?', {json.encode(bData), businessId})
        cb(true)
    end
end)

lib.callback.register('vBlackMarket:callback:GetItems', function(source)
    local response = MySQL.query.await('SELECT * FROM bm_items')
    return response
end)

lib.callback.register('vBlackMarket:callback:GetItemFromType', function(source, type)
    local response = MySQL.query.await('SELECT * FROM bm_items WHERE type = ?', {type})
    return response
end)

lib.callback.register('vBlackMarket:callback:AddItem', function(source, data)
    local response = MySQL.query.await('SELECT * FROM bm_items')

    local ItemIsAvailable = false
    for i, v in pairs(response) do
        local type = false
        if v.type == 'trade' then type = true end
        if v.item == data[1] and data[6] == type then ItemIsAvailable = true end
    end

    if ItemIsAvailable then
        return { code = 1 }
    end 

    local required = { item = data[3], count = data[4] }

    local dType = 'buy'
    if data[5] then dType = 'trade' end


    MySQL.insert('INSERT INTO bm_items (item, label, required, stock, type) VALUES (?, ?, ?, ?, ?)', {
        data[1],
        data[2],
        json.encode(required),
        data[5],
        dType,
    })

    return { code = 0 }
end)

lib.callback.register('vBlackMarket:callback:RemoveItem', function(source, item)
    local response = MySQL.query.await('SELECT * FROM bm_items WHERE item = ?', {item})

    if json.encode(response) ~= '[]' then
        MySQL.query.await('DELETE FROM bm_items WHERE item = ?', {item})
        return { code = 0 }
    else
        return { code = 1 }
    end
end)


lib.callback.register('vBlackMarket:callback:EditItem', function(source, oItem, data)
    local response = MySQL.query.await('SELECT * FROM bm_items WHERE item = ?', {oItem})

    if json.encode(response) ~= '[]' then
        local required = json.decode(response[1].required)

        local item  = data[2] or response[1].item
        local label = data[3] or response[1].label

        local nRequired = {}
        nRequired.item = data[4] or required.item
        nRequired.count = data[5] or required.count

        local stock = data[6] or response[1].stock

        if label == response[1].label then label = response[1].label end
        if label == '' then label = response[1].label end
        if item  == response[1].item  then item  = response[1].item  end
        if item == '' then item = response[1].item end

        if nRequired.item == '' or not nRequired.item then nRequired.item = required.item end
        if nRequired.count == '' or not nRequired.count then nRequired.count = required.count end

        if stock == response[1].stock then stock = response[1].stock end
        if stock == '' then stock = response[1].stock end
        
        local type = 'buy'
        if data[7] then type = 'trade' end

        MySQL.query.await('UPDATE bm_items SET label = ?, item = ?, required = ?, stock = ?, type = ? WHERE item = ?', {label, item, json.encode(nRequired), stock, type, oItem})
        return { code = 0, label = label, item = item, required = nRequired, stock = stock }
    else
        return { code = 1 }
    end
end)
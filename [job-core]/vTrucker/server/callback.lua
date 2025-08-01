lib.callback.register('Trucker:callback:GetPlayerCrateCount', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        local res = MySQL.query.await('SELECT trucker FROM users WHERE identifier = ?', {xPlayer.identifier})
        res = json.decode(res[1].trucker)
        return res.crateCount
    end
end)

lib.callback.register('Trucker:callback:GetAvailableRoutes', function(source)
    local result = MySQL.query.await([[
        SELECT 
            ts.name AS supply_name, ts.posX AS supplyX, ts.posY AS supplyY, ts.posZ AS supplyZ,
            to2.name AS order_name, to2.posX AS orderX, to2.posY AS orderY, to2.posZ AS orderZ,
            to2.items, to2.price
        FROM truck_supply ts
        JOIN truck_order to2 ON ts.items = to2.items
        WHERE ts.stock > 0 AND to2.stock < 5000
    ]])

    if not result or #result == 0 then
        return {}
    end

    local routes = {}

    for _, row in ipairs(result) do
        local dx = row.orderX - row.supplyX
        local dy = row.orderY - row.supplyY
        local distance = math.sqrt(dx * dx + dy * dy) / 100.0

        -- 🛠 Chuẩn hóa order name (gỡ bỏ từ "Order" nếu có)
        local cleanOrderName = row.order_name:gsub("^Order%s+", ""):gsub("^%s+", "")

        table.insert(routes, {
            item = row.items,
            price = row.price,
            distance = math.floor(distance * 10) / 10,
            supply = {
                name = "Supply " .. row.items, -- ví dụ: Supply Drink
                x = row.supplyX,
                y = row.supplyY,
                z = row.supplyZ
            },
            order = {
                name = "Order " .. row.items .. " - " .. cleanOrderName, -- ví dụ: Order Drink - Elgin Ave
                x = row.orderX,
                y = row.orderY,
                z = row.orderZ
            }
        })
    end

    return routes
end)


lib.callback.register('vTrucker:getBlipPoints', function(source)
    local supply = MySQL.query.await('SELECT id, name, posX, posY FROM truck_supply')
    local order = MySQL.query.await('SELECT id, name, posX, posY FROM truck_order')
    return {
        supply = supply,
        order = order
    }
end)

lib.callback.register('Trucker:callback:GetSupplies', function(source)
    local response = MySQL.query.await('SELECT * FROM truck_supply')
    return response
end)

lib.callback.register('Trucker:callback:GetDataSupplyFromId', function(source, id)
    local response = MySQL.query.await('SELECT * FROM truck_supply WHERE id = ?', {id})
    return response
end)

lib.callback.register('Trucker:callback:GetOrders', function(source)
    local response = MySQL.query.await('SELECT * FROM truck_order')
    return response
end)

lib.callback.register('Trucker:callback:GetDataOrderFromId', function(source, id)
    local response = MySQL.query.await('SELECT * FROM truck_order WHERE id = ?', {id})
    return response
end)

lib.callback.register('Trucker:callback:BackCrate', function(source, data)
    local xPlayer = ESX.GetPlayerFromId(source)

    if xPlayer then
        local response = MySQL.query.await('SELECT * FROM truck_supply WHERE id = ?', {data.id})

        while not response[1] do
            response = MySQL.query.await('SELECT * FROM truck_supply WHERE id = ?', {data.id})
            Wait(100)
        end
        response = response[1]

        if response.stock then
            MySQL.query.await('UPDATE truck_supply SET stock = ? WHERE id = ?', {response.stock + 1, data.id})
            return {success = true}
        end
    end
end)

lib.callback.register('Trucker:callback:BuyCrate', function(source, data)
    local xPlayer = ESX.GetPlayerFromId(source)

    if xPlayer then
        local response = MySQL.query.await('SELECT * FROM truck_supply WHERE id = ?', {data.id})

        while not response[1] do
            response = MySQL.query.await('SELECT * FROM truck_supply WHERE id = ?', {data.id})
            Wait(100)
        end
        response = response[1]

        if response.stock then
            if response.stock < 1 then
                return {success = false, type = 'error', title = 'Không thể mua thùng hàng', content = 'Nơi này không còn thùng hàng nào để bán cho bạn.'}
            end
            MySQL.query.await('UPDATE truck_supply SET stock = ? WHERE id = ?', {response.stock - 1, data.id})
            return {success = true}
        end
    end
end)

lib.callback.register('Trucker:callback:SellCrate', function(source, data)
    local xPlayer = source

    if xPlayer then
        local response = MySQL.query.await('SELECT * FROM truck_order WHERE id = ?', {data.id})
        while not response[1] do
            response = MySQL.query.await('SELECT * FROM truck_order WHERE id = ?', {data.id})
            Wait(100)
        end
        response = response[1]
        if response then
            if response.stock < 1 then
                return {success = false, type = 'error', title = 'Không thể bán thùng hàng', content = ('Nơi này không có yêu cầu thêm mặt hàng %s.'):format(response.items)}
            end

            MySQL.query.await('UPDATE truck_order SET stock = ? WHERE id = ?', {response.stock - 1, data.id})
            return {success = true}
        end
    end
end)


lib.callback.register('Trucker:callback:SetOrderCoords', function(source, data)
    local xPlayer = ESX.GetPlayerFromId(source) 
    
    if xPlayer then
        MySQL.query.await('UPDATE truck_order SET posX = ?, posY = ?, posZ = ?, streetzone = ? WHERE id = ?', {data.coords.x, data.coords.y, data.coords.z, ('%s, %s'):format(data.street, data.zone), data.id})
        return {success = true}
    end
end)

lib.callback.register('Trucker:callback:UpdateOrderData', function(source, data)
    local xPlayer = ESX.GetPlayerFromId(source) 
    
    if xPlayer then
        local results = MySQL.query.await('SELECT * FROM truck_order WHERE id = ?', {data.id})

        local name, price, items, stock = nil, nil, nil, nil
    
        if data.name == '' then name = results[1].name
        else name = data.name end

        if data.items == '' then items = results[1].items
        else items = data.items end

        if data.stock == nil then stock = results[1].stock
        else stock = tonumber(data.stock) end

        if data.price == nil then price = results[1].price
        else price = data.price end

        MySQL.query.await('UPDATE truck_order SET name = ?, price = ?, items = ?, stock = ? WHERE id = ?', {name, price, items, stock, data.id})

        return { success = true, name = name, price = price, items = items, stock = stock }
    end
end)

lib.callback.register('Trucker:callback:RemoveOrderData', function(source, id)
    local xPlayer = ESX.GetPlayerFromId(source) 

    local response = MySQL.query.await('SELECT * FROM truck_order WHERE id = ?', {id})

    if xPlayer then
        if response[1] then
            MySQL.update('DELETE FROM truck_order WHERE id = ?', {id})
            return {success = true}
        end
    end
end)

lib.callback.register('Trucker:callback:CreateData', function(source, type, coords)
    local xPlayer = ESX.GetPlayerFromId(source) 

    if xPlayer then
        if type == 'order' then
            MySQL.Async.insert('INSERT INTO truck_order (name, items, stock, price, streetzone, posX, posY, posZ) VALUES (@name, @items, @stock, @price, @streetzone, @posX, @posY, @posZ)', {
                ['@name'] = tostring('Chưa thiết lập'),
                ['@items'] = tostring('Chưa thiết lập'),
                ['@stock'] = tostring(0),
                ['@price'] = tonumber(999),
                ['@streetzone'] = tostring('Chưa thiết lập'),
                ['@posX'] = coords.x,
                ['@posY'] = coords.y,
                ['@posZ'] = coords.z,
            },function(result)
                return {success = true}
            end)
        else
            MySQL.Async.insert('INSERT INTO truck_supply (name, items, stock, price, streetzone, posX, posY, posZ) VALUES (@name, @items, @stock, @price, @streetzone, @posX, @posY, @posZ)', {
                ['@name'] = tostring('Chưa thiết lập'),
                ['@items'] = tostring('Chưa thiết lập'),
                ['@stock'] = tostring(0),
                ['@price'] = tonumber(999),
                ['@streetzone'] = tostring('Chưa thiết lập'),
                ['@posX'] = coords.x,
                ['@posY'] = coords.x,
                ['@posZ'] = coords.x,
            },function(result)
                return {success = true}
            end)
        end
    end
end)

lib.callback.register('Trucker:callback:SetSupplyCoords', function(source, data)
    local xPlayer = ESX.GetPlayerFromId(source) 
    
    if xPlayer then
        MySQL.query.await('UPDATE truck_supply SET posX = ?, posY = ?, posZ = ?, streetzone = ? WHERE id = ?', {data.coords.x, data.coords.y, data.coords.z, ('%s, %s'):format(data.street, data.zone), data.id})
        return {success = true}
    end
end)

lib.callback.register('Trucker:callback:UpdateSupplyData', function(source, data)
    local xPlayer = ESX.GetPlayerFromId(source) 
    
    if xPlayer then
        local results = MySQL.query.await('SELECT * FROM truck_supply WHERE id = ?', {data.id})

        local name, price, items, stock = nil, nil, nil, nil
    
        if data.name == '' then name = results[1].name
        else name = data.name end

        if data.items == '' then items = results[1].items
        else items = data.items end

        if data.stock == nil then stock = results[1].stock
        else stock = tonumber(data.stock) end

        if data.price == nil then price = results[1].price
        else price = data.price end

        MySQL.query.await('UPDATE truck_supply SET name = ?, price = ?, items = ?, stock = ? WHERE id = ?', {name, price, items, stock, data.id})

        return { success = true, name = name, price = price, items = items, stock = stock }
    end
end)

lib.callback.register('Trucker:callback:RemoveSupplyData', function(source, id)
    local xPlayer = ESX.GetPlayerFromId(source)

    local response = MySQL.query.await('SELECT * FROM truck_supply WHERE id = ?', {id})

    if xPlayer then
        if response[1] then
            MySQL.update('DELETE FROM truck_supply WHERE id = ?', {id})
            return {success = true}
        end
    end
end)

lib.callback.register('Trucker:callback:SetEntityStateBag', function(source, entity, statebag, data)
    local xPlayer = ESX.GetPlayerFromId(source)

    if xPlayer then
        entity = NetworkGetEntityFromNetworkId(entity)
        if DoesEntityExist(entity) then
            Entity(entity).state:set(statebag, data, true)
            return {success = true}
        end
    end
    return {success = false}
end)

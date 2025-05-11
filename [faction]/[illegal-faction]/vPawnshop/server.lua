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

--------------------------------------------------------------------
----------------------------- EVENTS ----------------------------
--------------------------------------------------------------------

local allEvents = {
    ["PawnShop:server:AddItem"]          = false,
    ["PawnShop:server:EditItem"]          = false,
    ["PawnShop:server:SellItem"]          = false,
}

local fiveguard_resource = ""
AddEventHandler("fg:ExportsLoaded", function(fiveguard_res, res)
    if res == "*" or res == GetCurrentResourceName() then
        fiveguard_resource = fiveguard_res
        for event,cross_scripts in pairs(allEvents) do
            local retval, errorText = exports[fiveguard_res]:RegisterSafeEvent(event, {
                ban = true,
                log = true
            }, cross_scripts)
            if not retval then
                print("[fiveguard safe-events] "..errorText)
            end
        end
    end
end)

RegisterServerEvent('PawnShop:server:AddItem', function(id, data)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end
    local response = MySQL.query.await('SELECT * FROM pawnshop WHERE id = ?', {id})

    local check = true
    local item = json.decode(response[1].item)
    if item then
        for i, v in pairs(item) do
            if v.name == data[1] then
                v.buy.stock     = data[2] or v.buy.stock
                v.buy.price     = data[3] or v.buy.price
                v.sell.stock    = data[4] or v.sell.stock
                v.sell.price    = data[5] or v.sell.price
                check = false
            end
        end
    else item = {}
    end

    if check then
        table.insert(item, { 
            name = data[1],
            buy = {
                stock = data[2] or 0,
                price = data[3] or 0},
            sell = {
                stock = data[4] or 0,
                price = data[5] or 0}
        })
    end
    MySQL.query.await('UPDATE pawnshop SET item = ? WHERE id = ?', {json.encode(item), id})
end)

RegisterServerEvent('PawnShop:server:EditItem', function(id, data)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end
    local response = MySQL.query.await('SELECT * FROM pawnshop WHERE id = ?', {id})

    local item = json.decode(response[1].item)
    if item then
        for i, v in pairs(item) do
            if v.name == data[1] then
                v.buy.stock     = data[2] or v.buy.stock
                v.buy.price     = data[3] or v.buy.price
                v.sell.stock    = data[4] or v.sell.stock
                v.sell.price    = data[5] or v.sell.price
            end
        end
    end
    MySQL.query.await('UPDATE pawnshop SET item = ? WHERE id = ?', {json.encode(item), id})
end)

RegisterServerEvent('PawnShop:server:SellItem', function(data)
    for i, v in pairs(GetPlayers()) do
        if Player(v).state.Ransack == source then
            TriggerClientEvent('if-robbery:client:CancelRansack', v)
            Wait(1000)
        end
    end

    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    local xPlayer = ESX.GetPlayerFromId(data.playerId)

    MySQL.Async.fetchAll('SELECT * FROM pawnshop WHERE id = ?', {data.id}, function(callback)
        local item = json.decode(callback[1].item)
        for i, v in pairs(item) do
            if callback[1].id == data.id and v.name == data.item then
                v.sell.stock = v.sell.stock - data.amount
                if tonumber(exports.ox_inventory:GetItemCount(data.playerId, data.item)) >= tonumber(data.amount) then
        
                    -------------------------- LOGS CODE --------------------------
                    local playerInventory = exports.ox_inventory:GetInventory(source, true)
                    local before = '\n\n[**Before** Inventory]'
                    for _, inv in pairs(playerInventory.items) do
                        before = ('%s\nItem: %s (%s)\t\tCount:%s'):format(before, inv.label, inv.name, inv.count)
                    end

                    -------------------------- MAIN CODE --------------------------
                    exports.ox_inventory:RemoveItem(data.playerId, data.item, data.amount)
                    exports.ox_inventory:AddItem(data.playerId, 'money', math.floor(data.amount * data.price))
                    MySQL.query.await('UPDATE pawnshop SET item = ? WHERE id = ?', {json.encode(item), data.id})

                    -------------------------- LOGS CODE --------------------------

                    local playerInventory = exports.ox_inventory:GetInventory(source, true)
                    local after = '\n\n[**After** Inventory]'
                    for _, inv in pairs(playerInventory.items) do
                        after = ('%s\nItem: %s (%s)\t\tCount:%s'):format(after, inv.label, inv.name, inv.count)
                    end
                    local data = {
                        color = 'yellow',
                        title = ('%s đã bán cho Pawnshop'):format(xPlayer.getName()),
                        content = ('**%s** đã bán **%s %s** và nhận được **$%s**.\n%s%s'):format(xPlayer.getName(), data.amount, data.item, formatInt(data.amount * data.price), before, after)
                    }
                    TriggerEvent('AdminLog:server:AddLog', 'pawnshop', data.color, data.title, data.content)
                    break
                else
                    local data = {
                        color = 'red',
                        title = ('%s đang cố bán hàng'):format(xPlayer.getName()),
                        content = ('**%s** đang cố bán **%s %s** với giá **$%s** nhưng không thành công'):format(xPlayer.getName(), data.amount, data.item, formatInt(data.amount * data.price))
                    }
                    TriggerEvent('AdminLog:server:AddLog', 'pawnshop', data.color, data.title, data.content)
                    break
                end
            end
        end
        Wait(1000)
    end)
end)

RegisterServerEvent('PawnShop:server:BuyItem', function(data)
    for i, v in pairs(GetPlayers()) do
        if Player(v).state.Ransack == source then
            TriggerClientEvent('if-robbery:client:CancelRansack', v)
            Wait(1000)
        end
    end
    
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    local xPlayer = ESX.GetPlayerFromId(source)

    MySQL.Async.fetchAll('SELECT * FROM pawnshop WHERE id = ?', {data.id}, function(callback)
        local item = json.decode(callback[1].item)
        for i, v in pairs(item) do
            if callback[1].id == data.id and v.name == data.item then
                v.buy.stock = v.buy.stock - data.amount
                if tonumber(exports.ox_inventory:GetItemCount(data.playerId, 'money')) >= tonumber(data.amount * data.price) then

                    -------------------------- LOGS CODE --------------------------
                    local playerInventory = exports.ox_inventory:GetInventory(source, true)
                    local before = '\n\n[**Before** Inventory]'
                    for _, inv in pairs(playerInventory.items) do
                        before = ('%s\nItem: %s (%s)\t\tCount:%s'):format(before, inv.label, inv.name, inv.count)
                    end

                    -------------------------- MAIN CODE --------------------------
                    MySQL.query.await('UPDATE pawnshop SET item = ? WHERE id = ?', {json.encode(item), data.id})
                    exports.ox_inventory:RemoveItem(data.playerId, 'money', data.amount * data.price)
                    exports.ox_inventory:AddItem(data.playerId, data.item, data.amount)

                    -------------------------- LOGS CODE --------------------------

                    local playerInventory = exports.ox_inventory:GetInventory(source, true)
                    local after = '\n\n[**After** Inventory]'
                    for _, inv in pairs(playerInventory.items) do
                        after = ('%s\nItem: %s (%s)\t\tCount:%s'):format(after, inv.label, inv.name, inv.count)
                    end
                    local data = {
                        color = 'green',
                        title = ('%s đã mua từ Pawnshop'):format(xPlayer.getName()),
                        content = ('**%s** đã mua **%s %s** với giá **$%s**.\n%s%s'):format(xPlayer.getName(), data.amount, data.item, formatInt(data.amount * data.price), before, after)
                    }
                    TriggerEvent('AdminLog:server:AddLog', 'pawnshop', data.color, data.title, data.content)
                    break
                else
                    local xPlayer = ESX.GetPlayerFromId(data.playerId)
                    local data = {
                        color = 'red',
                        title = ('%s đang cố mua hàng'):format(xPlayer.getName()),
                        content = ('**%s** đang cố mua **%s %s** với giá **$%s** nhưng không thành công'):format(xPlayer.getName(), data.amount, data.item, formatInt(data.amount * data.price))
                    }
                    TriggerEvent('AdminLog:server:AddLog', 'pawnshop', data.color, data.title, data.content)
                    break
                end
            end
        end
        Wait(1000)
    end)
end)


--------------------------------------------------------------------
----------------------------- CALLBACKS ----------------------------
--------------------------------------------------------------------

lib.callback.register('PawnShop:server:Create', function(source, coords)
    MySQL.insert('INSERT INTO pawnshop (coords) VALUES (?)', {json.encode(coords)})
    return true
end)

lib.callback.register('PawnShop:server:GetDataFromId', function(source, id)
    local response = MySQL.query.await('SELECT * FROM pawnshop WHERE id = ?', {id})
    if response then return response
    else return false end
end)

lib.callback.register('PawnShop:server:GetData', function()
    local response = MySQL.query.await('SELECT * FROM pawnshop')
    if #response == 0 then return 1 end
    return response
end)
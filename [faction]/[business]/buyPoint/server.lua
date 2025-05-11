RegisterServerEvent('BuyPoint:server:PlayerBuyItem', function(data, amount)
    exports.ox_inventory:AddItem(data.playerId, data.item, amount)
    exports.ox_inventory:RemoveItem(data.playerId, 'money', data.price*amount)

    local bizData = MySQL.query.await('SELECT * FROM faction WHERE id = ?', {data.businessId})

    local items = json.decode(bizData[1].items)
    for i = 1, #items do
        if items[i].name == data.item then
            items[i].stock = items[i].stock - 1
            break
        end
    end
    MySQL.query.await('UPDATE faction SET items = ? WHERE id = ?', {json.encode(items), data.businessId})
end)
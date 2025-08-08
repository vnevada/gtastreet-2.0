ESX.RegisterServerCallback('FishSell:server:GetData', function(source, cb, data)
    local fishData = MySQL.query.await('SELECT * FROM fish_sellzone')
    cb(fishData)
end)

ESX.RegisterServerCallback('FishSell:server:GetDataFromId', function(source, cb, id)
    MySQL.Async.fetchAll('SELECT * FROM fish_sellzone WHERE id = ?', {tonumber(id)}, function(results)
        cb(results)
    end)
end)

RegisterServerEvent('FishSell:server:RemoveItem', function(playerId, item, count)
    exports.ox_inventory:RemoveItem(playerId, item, count)
end)

ESX.RegisterServerCallback('FishSell:server:GetBoatItems', function(source, cb, plate)
    local inventory = exports.ox_inventory:GetInventory('glove'..plate, false)
    cb(inventory)
end)

RegisterServerEvent('FishSell:server:RemoteItemFromBoat', function(plate, item, count)
    exports.ox_inventory:RemoveItem('glove'..plate, item, count)
end)


ESX.RegisterServerCallback('FishSell:server:GetSellZoneData', function(source, cb)
    MySQL.Async.fetchAll('SELECT * FROM fish_sellzone', {}, function(results)
        cb(results)
    end)
end)

lib.callback.register('vFishing:callback:GetPlayerFish', function(source)
    local results = true
    local item = exports.ox_inventory:GetInventory(source, true)
    for i, v in pairs(item.items) do
        if string.match(v.name, "^fish_") then
            if v.metadata.durability < 1 then
                results = false
                break
            end
        end
    end
    return results
end)

lib.callback.register('vFishing:callback:GetRealTime', function(source)
    return tonumber(os.date('%H'))
end)

RegisterNetEvent('FishSell:server:GiveCash', function(playerId, amount)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    if xPlayer then
        xPlayer.addMoney(amount)
    end
end)


Citizen.CreateThread(function()
    exports.ox_inventory:AddItem(2, 'fish_salmon', 10)
end)
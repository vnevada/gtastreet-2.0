RegisterServerEvent('fishing:server:SetPlayerFish', function(source, FishingName)
    exports.ox_inventory:AddItem(source, 'fish_'..FishingName, 1)
end)

RegisterServerEvent('fishing:server:SetRodDurability', function(playerId, FishingRod, data)
    if data.metadata.durability > 100 then
        exports.ox_inventory:SetDurability(playerId, data.slot, 99)
    else
        exports.ox_inventory:SetDurability(playerId, data.slot, data.metadata.durability-1) 
    end
end)

RegisterServerEvent('fishing:server:RemoveBait', function(source)
    exports.ox_inventory:RemoveItem(source, 'baitlura', 1)
end)

lib.callback.register('Fishing:callback:RemoveItem', function(source, item, slot, count)
    local xPlayer = ESX.GetPlayerFromId(source)

    if xPlayer then
        exports.ox_inventory:RemoveItem(source, item, count, nil, slot)
        return true
    end
end)
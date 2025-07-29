RegisterServerEvent('fishing:server:SetPlayerFish', function(source, FishingName)
    exports.ox_inventory:AddItem(source, FishingName, 1)
end)

RegisterServerEvent('fishing:server:SetRodDurability', function(playerId, FishingRod, data)
    if data.metadata.durability > 100 then
        exports.ox_inventory:SetDurability(playerId, data.slot, 99)
    else
        exports.ox_inventory:SetDurability(playerId, data.slot, data.metadata.durability-1) 
    end
end)

RegisterServerEvent('fishing:server:RemoveBait', function(source)
    local results = true
    local item = exports.ox_inventory:GetInventory(source, true)
    for i, v in pairs(item.items) do
        if string.match(v.name, "baitlura") then
            if v.metadata.durability >= 1 and v.metadata.durability <= 100 then
                exports.ox_inventory:SetDurability(source, v.slot, v.metadata.durability-1)
                break
            end

            if not v.metadata.durability or v.metadata.durability > 100 then
                exports.ox_inventory:SetDurability(source, v.slot, 99)
            end
        end
    end
end)

lib.callback.register('Fishing:callback:RemoveItem', function(source, item, slot, count)
    local xPlayer = ESX.GetPlayerFromId(source)

    if xPlayer then
        exports.ox_inventory:RemoveItem(source, item, count, nil, slot)
        return true
    end
end)

lib.callback.register('Fishing:callback:GetServerTime', function(source)
    return tonumber(os.date('%H'))
end)
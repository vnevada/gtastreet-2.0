AddEventHandler('ox_inventory:closedInventory', function(playerId, inventoryId)
    if string.match(inventoryId, 'glove') then
        local string, id = string.gsub(inventoryId, 'glove', '')
        TriggerClientEvent('VehicleCore:client:CloseTrunk', playerId, string)
    end
end)
AddEventHandler('ox_inventory:closedInventory', function(playerId, inventoryId)
    if string.match(inventoryId, 'glove') then
        local string, id = string.gsub(inventoryId, 'glove', '')
        TriggerClientEvent('VehicleCore:client:CloseTrunk', playerId, string)
    end
end)

lib.callback.register('VehicleCore:callback:IsPlayerOwnedVehicle', function(source, plate)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local cResults = MySQL.query.await('SELECT id FROM users WHERE identifier = ?', {xPlayer.identifier})


    local vResults = MySQL.query.await('SELECT identifier FROM vehicle_core WHERE plate = ?', {plate})

    if cResults[1].id == vResults[1].identifier then
        return true
    end

end)
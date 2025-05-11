RegisterServerEvent('tasergun:server:RemoveAmmo', function(playerId)
    exports.ox_inventory:RemoveItem(playerId, 'ammo-taser', 1)
end)

RegisterServerEvent('tasergun:server:SetPlayerBeanbagEffect', function(playerId)
    TriggerClientEvent('tasergun:client:SetPlayerBeanbagEffect', playerId)
end)

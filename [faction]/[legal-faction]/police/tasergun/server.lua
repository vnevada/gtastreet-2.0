RegisterServerEvent('tasergun:server:RemoveAmmo', function()
    local src = source
    exports.ox_inventory:RemoveItem(src, 'ammo-taser', 1)
end)

RegisterServerEvent('tasergun:server:SetPlayerBeanbagEffect', function(targetId)
    TriggerClientEvent('tasergun:client:SetPlayerBeanbagEffect', targetId)
end)
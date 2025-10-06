ESX.RegisterUsableItem('spraycan', function(source)
    TriggerClientEvent('SprayCan:client:UseItem', source, source)
end)





RegisterNetEvent("spray:server:syncColor", function(vehNet, primary, secondary)
    TriggerClientEvent("spray:client:applyColor", -1, vehNet, primary, secondary)
end)

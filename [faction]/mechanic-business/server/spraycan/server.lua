ESX.RegisterUsableItem('spraycan', function(source)
    TriggerClientEvent('SprayCan:client:UseItem', source, source)
end)
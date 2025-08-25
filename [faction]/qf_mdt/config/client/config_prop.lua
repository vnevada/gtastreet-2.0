local AddEventHandler, GetCurrentResourceName, PlayerPedId, ClearPedTasks, DeleteEntity = AddEventHandler, GetCurrentResourceName, PlayerPedId, ClearPedTasks, DeleteEntity

AddEventHandler('onResourceStop', function(resourceName)
    if resourceName ~= GetCurrentResourceName() then return end
    
    local playerPed = PlayerPedId()

    ClearPedTasks(playerPed)
    DeleteEntity(CLIENT.TabletEntity)
end)
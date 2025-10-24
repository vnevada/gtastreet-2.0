RegisterNetEvent('peuren_deliveries:client:removeObject', function(netId)
    if not netId then return end

    local object = NetworkGetEntityFromNetworkId(netId)
    DeleteObject(object)
end)

RegisterNetEvent('peuren_deliveries:client:removeVehicle', function(netId)
    if not netId then return end 

    local object = NetworkGetEntityFromNetworkId(netId)
    DeleteEntity(object)
end)
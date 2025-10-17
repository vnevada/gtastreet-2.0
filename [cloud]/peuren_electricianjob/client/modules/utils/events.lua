RegisterNetEvent('peuren_electricianjob:client:removeVehicle', function(netId)
    if not netId then return end

    local object = NetworkGetEntityFromNetworkId(netId)
    DeleteEntity(object)
end)

RegisterNetEvent('peuren_electricianjob:client:removePed', function(netId)
    if not netId then return end

    local object = NetworkGetEntityFromNetworkId(netId)
    DeleteEntity(object)
end)

RegisterNetEvent('peuren_electricianjob:client:removeObject', function(netId)
    if not netId then return end

    local object = NetworkGetEntityFromNetworkId(netId)
    SetEntityAsMissionEntity(object, false, false)
    DetachEntity(object, true, true)
    DeleteEntity(object)
end)
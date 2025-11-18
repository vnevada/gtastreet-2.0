RegisterNetEvent('peuren_gruppe6:client:ToggleContainerDoor', function(data)
    if not data then return end 
    Utils.ToggleContainerDoor(data.state)
end)

RegisterNetEvent('peuren_gruppe6:client:PickUpCrate', function(data)
    if not data then return end 

    if not Utils.Data then return end 
    if not Utils.Data.Crates then return end

    if Utils.Data.Crates[data.crate] then 
        DeleteEntity(Utils.Data.Crates[data.crate])
    end
end)

RegisterNetEvent('peuren_gruppe6:client:removeObject', function(netId)
    if not netId then return end

    local object = NetworkGetEntityFromNetworkId(netId)
    DeleteEntity(object)
end)

RegisterNetEvent('peuren_gruppe6:client:removeVehicle', function(netId)
    if not netId then return end

    local object = NetworkGetEntityFromNetworkId(netId)
    DeleteEntity(object)
end)
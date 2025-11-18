RegisterNetEvent('peuren_deliveries:removeObject', function(netId)
    if not netId then return end

    local src = source
    if not src then return end

    local object = NetworkGetEntityFromNetworkId(netId)
    while not DoesEntityExist(object) do Wait(100) end

    Citizen.CreateThread(function()
        while NetworkGetEntityOwner(object) == -1 do
            Citizen.Wait(100)
        end

        local owner = NetworkGetEntityOwner(object)
        DeleteEntity(object)
    end)
end)

RegisterNetEvent('peuren_deliveries:removeVehicle', function(netId)
    if not netId then return end

    local object = NetworkGetEntityFromNetworkId(netId)
    while not DoesEntityExist(object) do Wait(100) end

    Citizen.CreateThread(function()
        while NetworkGetEntityOwner(object) == -1 do
            Citizen.Wait(100)
        end

        local owner = NetworkGetEntityOwner(object)
        DeleteEntity(object)
    end)
end)

RegisterNetEvent('peuren_deliveries:setCarryingState', function(value)
    Player(source).state.isHoldingPackage = value
end)

RegisterNetEvent('peuren_deliveries:updateTrunkState', function(veh, cargo)
    if veh == 0 then return end

    local vehicle = NetworkGetEntityFromNetworkId(veh)
    if not DoesEntityExist(vehicle) then return end

    Entity(vehicle).state:set('deliveryJobTruck', cargo, true)
end)

RegisterNetEvent('peuren_deliveries:updatePalletState', function(pallet, packages, type)
    if pallet == 0 then return end

    local palletEntity = NetworkGetEntityFromNetworkId(pallet)
    if not DoesEntityExist(palletEntity) then return end

    Entity(palletEntity).state:set(type, packages, true)
end)
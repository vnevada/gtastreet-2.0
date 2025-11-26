local Config = Config

RegisterNetEvent('flatbed:server:attachRequest', function(truckNet, targetNet, offset)
    local src = source
    local truck = NetworkGetEntityFromNetworkId(truckNet)
    local vehicle = NetworkGetEntityFromNetworkId(targetNet)
    
    if not DoesEntityExist(truck) or not DoesEntityExist(vehicle) then return end
    
    Entity(truck).state.hasVehicleAttached = true
    Entity(truck).state.towedVehNetId = targetNet
    Entity(vehicle).state.isTowed = true
    
    TriggerClientEvent('flatbed:client:executeAttach', -1, truckNet, targetNet, offset)
end)

RegisterNetEvent('flatbed:server:detachRequest', function(truckNet)
    local src = source
    local truck = NetworkGetEntityFromNetworkId(truckNet)
    if not DoesEntityExist(truck) then return end
    
    local towedNet = Entity(truck).state.towedVehNetId
    
    Entity(truck).state.towedVehNetId = nil
    Entity(truck).state.hasVehicleAttached = false
    
    if towedNet then
        local vehicle = NetworkGetEntityFromNetworkId(towedNet)
        if DoesEntityExist(vehicle) then
            Entity(vehicle).state.isTowed = false
        end

        TriggerClientEvent('flatbed:client:executeDetach', -1, truckNet, towedNet)
    end
end)
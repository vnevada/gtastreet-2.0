exports('useItem', function(item, slot, data)
    local ped = PlayerPedId()
    local veh = GetVehiclePedIsIn(ped, false)
    if veh == 0 then
        lib.notify({
            title = 'Remove Livery',
            description = 'You must be in a vehicle.',
            type = 'error'
        })
        return
    end

    local netId = NetworkGetNetworkIdFromEntity(veh)
    local hasLivery = false

    
    local liveryCount = GetVehicleLiveryCount(veh)
    local currentLivery = GetVehicleLivery(veh)
    if liveryCount > 0 and currentLivery >= 0 then
        SetVehicleLivery(veh, 0) 
        hasLivery = true
    end

    
    if GetNumVehicleMods(veh, 48) > 0 then
        local modLivery = GetVehicleMod(veh, 48)
        if modLivery >= 0 then
            SetVehicleMod(veh, 48, -1, false)
            hasLivery = true
        end
    end

    
    if not hasLivery then
        lib.notify({
            title = 'Remove Livery',
            description = 'This vehicle has no livery.',
            type = 'error'
        })
        return
    end

    
    lib.notify({
        title = 'Remove Livery',
        description = 'Vehicle livery removed successfully!',
        type = 'success'
    })

    TriggerServerEvent('item-RegisterForUsed:updateLivery', netId, -1)
    TriggerServerEvent('ox_inventory:removeItem', item.name, 1)
end)



RegisterNetEvent('item-RegisterForUsed:sync', function(netId, livery)
    local veh = NetworkGetEntityFromNetworkId(netId)
    if DoesEntityExist(veh) then
        RemoveVehicleLivery(veh)
    end
end)



function RemoveVehicleLivery(veh)
    if GetVehicleLiveryCount(veh) > 0 then
        SetVehicleLivery(veh, 0)
    end

    if GetNumVehicleMods(veh, 48) > 0 then
        SetVehicleMod(veh, 48, -1, false)
    end
end

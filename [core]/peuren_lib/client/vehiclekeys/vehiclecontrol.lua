CarKeys = {
    Give = function(veh, plate)
        -- TriggerServerEvent('VehicleControl:server:SetPlayerKeys', src, plate)
        exports[Config.VehicleKeysResource].ClientAddKey(plate)
    end
}

return CarKeys

print('[peuren_lib] vehiclecontrol adapter loaded successfully!')



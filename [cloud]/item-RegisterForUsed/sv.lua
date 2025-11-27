RegisterNetEvent('item-RegisterForUsed:updateLivery', function(netId, livery)
    local entity = NetworkGetEntityFromNetworkId(netId)
    if not DoesEntityExist(entity) then return end

    local plate = GetVehicleNumberPlateText(entity)
    if not plate then return end
    plate = plate:match('^%s*(.-)%s*$')

    MySQL.update.await([[
        UPDATE vehicle_core
        SET mods = JSON_SET(mods, '$.modLivery', ?)
        WHERE plate = ?
    ]], { livery, plate })

    TriggerClientEvent('item-RegisterForUsed:sync', -1, netId, livery)
end)

-- Callback to get dirt level
lib.callback.register('vehicleDirt:getDirtLevel', function(source, plate)
    -- use scalar because only want one specific field
    local dirtLevel = MySQL.scalar.await('SELECT dirty_level FROM vehicle_core WHERE plate = ?', {plate})

    return dirtLevel
end)


RegisterNetEvent('vehicleDirt:saveDirtLevel', function(plate, level)
    if not plate or not level then return end

    MySQL.update('UPDATE vehicle_core SET dirty_level = ? WHERE plate = ?', {level, plate})
end)
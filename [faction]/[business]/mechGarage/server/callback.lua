local inv = exports.ox_inventory

lib.callback.register('MechGarage:callback:GetAllVehicleFromMechGarage', function(source, mechGarage, getOwned)
    local query = 'SELECT v.*, u.firstname, u.lastname FROM vehicle_core v LEFT JOIN users u ON v.identifier = u.id WHERE v.garage = ? AND v.status = 0'
    local response = MySQL.query.await(query, {mechGarage})

    -- if getOwned then
    --     for i, v in pairs(response) do
    --         local pData = MySQL.query.await('SELECT * FROM users WHERE id = ?', {v.identifier})
    --         if pData[1] then v.owner = {name = ('%s %s'):format(pData[1].firstname, pData[1].lastname), id = v.identifier}
    --         else v.owner = {name = 'Không xác định'}
    --         end
    --     end
    -- end
    return response
end)

lib.callback.register('MechGarage:callback:GetDataVehicle', function(source, plate)
    local response = MySQL.query.await('SELECT * FROM vehicle_core WHERE plate = ?', {plate})
    return response
end)
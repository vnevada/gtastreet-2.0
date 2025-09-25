-- Some extra functions you can use if needed

-- give keys after vehicle purchase/rental (this is a server side function)
function giveKeys(playerId,vehicle,plates,isVehicleTest)
    dbug('giveKeys(playerId, vehicle?, plates, isVehicleTest?)', playerId, vehicle and DoesEntityExist(vehicle) and "yes" or "no", plates, isVehicleTest and "yes" or "no")
    if GetResourceState('qbx_vehiclekeys') == "started" then
        return exports.qbx_vehiclekeys:GiveKeys(playerId, vehicle)
    end
    if GetResourceState('qb-vehiclekeys') == "started" then
        return exports['qb-vehiclekeys']:GiveKeys(playerId, plates)
    end
    -- Add your own export/event here:
    TriggerEvent('VehicleControl:server:SetPlayerKeys', playerId, plates)

end

-- triggered after hired a new employee:
function playerHired(playerId,dealer,job)
--    dbug("playerHired()", playerId, job)
    local identifier = getIdentifier(playerId)
    if identifier then

    end
end

-- triggered after firing an employee if online
function playerFired(playerId,dealer,job)
--    dbug("playerFired", playerId, job)
    local identifier = getIdentifier(playerId)
    if identifier then

    end
end

-- triggered after firing an employee if online
function playerFiredOffline(identifier,dealer,job)
--   dbug("playerFiredOffline", identifier, job)

end

function generatePlate()
    dbug('generatePlate()')
    -- No clue what "1AA11A." is? Read ox_lib docs here: https://overextended.dev/ox_lib/Modules/String/Shared
    local plate = lib.string.random("1AA11A.A", 8)
    -- local result = MySQL.scalar.await('SELECT '..Database.PlatesColumn..' FROM '..Database.VehiclesTable..' WHERE '..Database.PlatesColumn..' = ?', {plate})
    local result = MySQL.scalar.await("SELECT plate FROM vehicle_core WHERE plate = ?", {plate})
    if result then
        return generatePlate()
    else
        dbug("Plates", plate:upper())
        return plate:upper()
    end
end
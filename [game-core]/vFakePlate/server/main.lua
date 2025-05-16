local allEvents = {
    ["vFakePlate:server:PlacePlate"]       = false,
}

local fiveguard_resource = ""
AddEventHandler("fg:ExportsLoaded", function(fiveguard_res, res)
    if res == "*" or res == GetCurrentResourceName() then
        fiveguard_resource = fiveguard_res
        for event,cross_scripts in pairs(allEvents) do
            local retval, errorText = exports[fiveguard_res]:RegisterSafeEvent(event, {
                ban = true,
                log = true
            }, cross_scripts)
            if not retval then
                print("[fiveguard safe-events] "..errorText)
            end
        end
    end
end)

lib.callback.register('vFakePlate:server:CheckPlate', function(source, plate)
    local response = MySQL.query.await('SELECT * FROM vehicle_core WHERE plate = ? OR fakeplate = ?', {plate, plate})
    if json.encode(response) == '[]' then
        return true
    else
        return false
    end
end)

lib.callback.register('vFakePlate:server:CheckFakePlate', function(source, plate)
    local response = MySQL.query.await('SELECT * FROM vehicle_core WHERE fakeplate = ?', {plate})
    if json.encode(response) == '[]' then
        return false
    else
        return true
    end
end)

RegisterServerEvent('vFakePlate:server:PlacePlate', function(plate, newPlate)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    for i, v in pairs(GetAllVehicles()) do
        if string.match(GetVehicleNumberPlateText(v), plate) then
            
            entity = NetworkGetEntityFromNetworkId(entity)
            if DoesEntityExist(entity) then
                Entity(entity).state:set('RealPlate', plate, true)
            end
            
            SetVehicleNumberPlateText(v, newPlate)
            MySQL.query.await('UPDATE vehicle_core SET fakeplate = ? WHERE plate = ?', {newPlate, plate})
            break
        end
    end
end)

RegisterServerEvent('vFakePlate:server:RemovePlate', function(plate)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    MySQL.query.await('UPDATE vehicle_core SET fakeplate = ? WHERE fakeplate = ?', {nil, plate})
end)
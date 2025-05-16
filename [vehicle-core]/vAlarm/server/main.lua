function GeneratorKey(len)
    local length = len or 0

    local capital_letters = {"A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"}
    local numbers = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9}

    local pass = ""
    local choice = 0

    for _ = 1, length do
        choice = math.random(3)
        if choice == 1 then
            pass = pass .. capital_letters[math.random(#capital_letters)]
        else
            pass = pass .. numbers[math.random(#numbers)]
        end
    end
    return pass
end


local allEvents = {
    ["VehicleAlarm:server:RegisterOrder"]     = false,
    ["VehicleAlarm:server:RemoveBankAccount"] = false,
    ["VehicleAlarm:server:RemoveLockFromVehicle"] = false,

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

RegisterServerEvent('VehicleAlarm:server:RegisterOrder', function(data)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    local xPlayer = ESX.GetPlayerFromId(source)

    if xPlayer then
        MySQL.query.await("INSERT INTO mechanic_order (id, data, passkey, auth) VALUES (@id, @data, @passkey, @auth)",
        {
            ['@id']         = GeneratorKey(4),
            ['@data']       = json.encode({item = data.item, count = data.count}),
            ['@passkey']    = data.passkey,
            ['@auth']       = xPlayer.getName(),
        })
    end
end)

RegisterServerEvent('VehicleAlarm:server:RemoveBankAccount', function(data)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    local xPlayer = ESX.GetPlayerFromId(source)
    xPlayer.removeAccountMoney('bank', data.price, ('Order %s %s'):format(data.count, data.item))
end)

RegisterServerEvent('VehicleAlarm:server:RemoveLockFromVehicle', function(entity, plate)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    local vData = MySQL.query.await('SELECT * FROM vehicle_core WHERE plate = ? or fakeplate = ?', {plate, plate})
    if not vData[1] then return end

    print(entity, plate)
    
    local insurance = json.decode(vData[1].insurance)
    entity = NetworkGetEntityFromNetworkId(entity)
    if DoesEntityExist(entity) then
        Entity(entity).state:set('LockLevel', nil, true)
    end

    insurance.lock = 0

    return MySQL.query.await('UPDATE vehicle_core SET insurance = ? WHERE plate = ? or fakeplate = ?', {json.encode(insurance), plate, plate})
end)
Config.CustomBank = {
    -- Function to retrieve the amount of money a player has in the bank
    -- @param source: The player's server ID (usually numeric)
    -- @param type: Currently unused in this function, but can be used for future extensions
    getMoney = function(source, type)
        local xPlayer = Resmon.Lib.GetPlayerFromSource(source)
        local playerMoney = 0  -- Initialize player money to zero

        -- Fetch the player's bank number using their server source ID
        local bank_number = exports["sfbanking"]:getNumberBankFromSource(source)
        
        -- Retrieve the amount of money from the bank account using the bank number
        playerMoney = exports["sfbanking"]:getAmountBankFromNumber(bank_number)

        -- Return the total money from the player's bank account
        return playerMoney
    end,

    removeMoney = function(source, type, money)
        local xPlayer = Resmon.Lib.GetPlayerFromSource(source)
        return exports["testBanking"]:removeMoney(source, type, money)
    end,

    addMoney = function(source, type, money)
        local xPlayer = Resmon.Lib.GetPlayerFromSource(source)
        return exports["testBanking"]:addMoney(source, type, money)
    end
}

UpdateHouseVehicleStatus = function(plate, status, house, garage)
    local framework = Resmon.Lib.GetFramework()
    if GetResourceState('es_extended') ~= 'missing' then
        local myx = MySQL.query.await('SELECT * FROM owned_vehicles WHERE plate = ?', {plate})
        if myx[1] == nil then return end
        MySQL.update('UPDATE owned_vehicles SET stored = ? WHERE plate = ?', {status, plate})
    elseif GetResourceState('qb-core') ~= 'missing' then
        local myx = MySQL.query.await('SELECT * FROM player_vehicles WHERE plate = ?', {plate})
        if myx[1] == nil then return end
        MySQL.update('UPDATE player_vehicles SET state = ?, garage = ?, depotprice = ? WHERE plate = ?', {status, garage, 0, plate})
    end
end

function IsVehicleInHouseGarage(plate)
    local checked = false
    local TableName = 'owned_vehicles'
    local framework = Resmon.Lib.GetFramework()
    if framework == 'QBCore' then TableName = 'player_vehicles' end
    local getVehicle = MySQL.query.await('SELECT * FROM '..TableName..' WHERE plate = ?', {plate})
    if getVehicle == nil then return print('Vehicle Not Found') end
    if getVehicle[1].garage == nil then return end
    local checkString = string.find(getVehicle[1].garage, '^House')
    if checkString then
        return true
    end
    return checked
end

exports('IsVehicleInHouseGarage', IsVehicleInHouseGarage)

function deleteEmlakcilar()
    for k,v in pairs(Config.RealEstates) do
        MySQL.Async.execute('DELETE FROM `0r_realestate` WHERE id = ?', {v.id}, function(row)
            if row then
                print('Başarılı')
            end
        end)
        table.remove(Config.RealEstates, k)
    end
end
-- Reset All Houses
RegisterCommand('resetallhouses', function(source, args)
    if not CheckIdentification(source) then return end
    SaveResourceFile(GetCurrentResourceName(), "data/zones.json", json.encode(zoneNames), -1)
    ZoneAll = LoadResourceFile(GetCurrentResourceName(), "data/zones.json")
    ZoneAll = json.decode(ZoneAll)
    deleteEmlakcilar()
    for k,v in pairs(Config.Houses) do
        local vehicless = 'notGarage'
        v.owner = nil 
        v.oname = nil
        v.tenant = nil
        v.furnitures = {} 
        v.furnished = 0
        v.hkeys = {}
        v.blipcolor = 5

        if v.vehicles ~= 'notGarage' or v.vehicles ~= nil then
            local grg = GetGarageByName(v.garageth)
            v.vehicles = grg.GarageParkCoords
            vehicless = json.encode(v.vehicles)
        end

        for q,s in pairs(v.coords.doors) do
            s.Lock = true
        end

        MySQL.update('UPDATE 0r_houses SET owner = ?, oname = ?, tenant = ?, furnitures = ?, furnished = ?, hkeys = ?, blipcolor = ?, coords = ?, vehicles = ? WHERE hcode = ?', {
            nil,
            nil,
            nil,
            json.encode(v.furnitures),
            v.furnished,
            json.encode(v.hkeys),
            v.blipcolor,
            json.encode(v.coords),
            vehicless,
            v.hcode
        })
    end
    
    TriggerClientEvent('0R:Lib:Notify', source, {title = 'Successfull', text = 'You have reset the information of all houses.', type = 'success'})
end)

RegisterNetEvent('0R:House:OutVehicleFromHouse', function(plate)
    local Matched = false
    for key, value in pairs(Config.Houses) do
        if value.vehicles then
            for _, vehicleBox in pairs(value.vehicles) do
                if vehicleBox.Plate == plate then
                    Matched = true
                    local VehicleBox = FindVehicleInGarage(plate, key)
                    if VehicleBox then
                        Config.Houses[key].vehicles[VehicleBox].State = false
                        MySQL.update('UPDATE 0r_houses SET vehicles = ? WHERE hcode = ?', {json.encode(Config.Houses[key].vehicles), Config.Houses[key].hcode})
                        UpdateHouseVehicleStatus(plate, 0, key, nil)
                        TriggerClientEvent('0R:Houses:UpdateHouseGarageVehicles', -1, key, Config.Houses[key].vehicles)
                    end
                end
            end
        end
    end

    if not Matched then
        return print('Vehicle is not in Garage')
    end
end)

Resmon.Lib.RegisterUsableItem(Config.LockPickItem, function(source, item)
    local xPlayer = Resmon.Lib.GetPlayerFromSource(source)
    xPlayer.RemoveItem(Config.LockPickItem, 1)
    TriggerClientEvent('0R:NewHouse:Client:UseLockPickItem', source)
end)

Resmon.Lib.Callback.Register('0R:Housing:AnyActiveRealEstate', function(source, cb, data, house)
    local x = {}
    local getPlayers = Resmon.Lib.AllPlayers()
    
    for k,v in pairs(getPlayers) do
        local vPlayer = Resmon.Lib.GetPlayerFromSource(v) 
        if vPlayer then
            if vPlayer.job.name == data then
                TriggerClientEvent('0R:Housing:SendAlertRealEstateAgent', v, house)
                cb(true)
            else
                cb(false)
            end
        end
    end

end)


RegisterNetEvent('0R:NewHouse:AlarmEnable', function(house, policeNotify)
    local src = source 
    local CacheData = json.decode(LoadResourceFile(GetCurrentResourceName(), "data/caches.json"))
    TriggerClientEvent('0R:House:SetRobbery', -1, house, true)
    for k,v in pairs(CacheData) do
        if v.House == Config.Houses[house].hcode then
            local inHousePlayerSrc = Resmon.Lib.GetPlayerByIdentifier(v.Identifier)
            local doorData = Config.HouseThemes[Config.Houses[house].main].ExitCoord
            if inHousePlayerSrc ~= nil then
                if not Robbery[house] then
                    Robbery[house] = true
                    exports["xsound"]:PlayUrlPos(inHousePlayerSrc, "HouseAlarm"..house, Config.HouseAlarmSound, 1.0, vec3(doorData.x, doorData.y, doorData.z))
                    exports["xsound"]:Distance(inHousePlayerSrc, "HouseAlarm"..house, 100.0)
                end
            end
        end
    end

    if policeNotify then
        local AllPlayers = Resmon.Lib.AllPlayers()

        for k,v in pairs(AllPlayers) do
            local aPlayer = Resmon.Lib.GetPlayerFromSource(v)
            for q,s in pairs(Config.HouseRobberyPoliceNotificationJobs) do
                if aPlayer.job.name == s then
                    TriggerClientEvent('0R:House:PoliceNotification', v, house)
                end
            end
        end
    end
end)
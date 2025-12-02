RegisterNetEvent('0R:Houses:Server:GetScriptCache', function()
    local src = source 
    local xPlayer = Resmon.Lib.GetPlayerFromSource(src)
    while not xPlayer do
        Wait(10)
    end
    local rData = {identifier = xPlayer.identifier}
    local CacheData = json.decode(LoadResourceFile(GetCurrentResourceName(), "data/caches.json"))
    if xPlayer then
        if CacheData ~= nil then
            if CacheData[xPlayer.identifier] ~= nil then
                TriggerClientEvent('0R:Houses:SendPlayerCache', xPlayer.source, CacheData[xPlayer.identifier])
            end
        end
        if source ~= nil and source > 0 then 
            TriggerClientEvent('0R:Houses:ExportPlayerData', source, rData)
        end
    end
end)

RegisterNetEvent('0R:NewHouse:Server:OpenStash', function(CurrentHouse, HouseCode, StashNo)
    local src = source
    local houseData = Config.Houses[CurrentHouse]
    local stashSlots = 50
    local stashWeight = houseData.coords.stashes[StashNo].stashWeight
    if stashSlots and stashWeight then
        exports['qb-inventory']:OpenInventory(src, HouseCode, {
            maxweight = stashWeight*1000,
            slots = stashSlots,
            label = houseData.name
        })
    else
        exports['qb-inventory']:OpenInventory(src, HouseCode)
    end
end)

RegisterNetEvent('0r_houses:server:setVehLockState', function(vehNetId, state)
    SetVehicleDoorsLocked(NetworkGetEntityFromNetworkId(vehNetId), state)
end)

RegisterNetEvent('0R:NewHouse:UpdateHousePhoto', function(houseID, img)
    local src = source
    Config.Houses[houseID].img = img
    MySQL.update('UPDATE 0r_houses SET img = ? WHERE hcode = ?', {img, Config.Houses[houseID].hcode})
    TriggerClientEvent('0R:Houses:Client:UpdateData', src, houseID, 'img', img)
end)

RegisterNetEvent('0R:NewHouse:OpenReal', RealEstatesAdmin2)

function StartServer2()
    CheckJson()
    createTableIfNotExists()
    Wait(1000)
    Config.Houses = MySQL.query.await('SELECT * FROM 0r_houses')
    for k,v in pairs(Config.Houses) do
        v.coords = json.decode(v.coords)
        v.centercoord = json.decode(v.centercoord)
        v.furnitures = json.decode(v.furnitures)
        v.vehicles = json.decode(v.vehicles)

        if not Config.MetaDataSystem then
            v.hkeys = json.decode(v.hkeys)
        end

        v.interiorid = tonumber(v.interiorid)
        if v.tenant ~= Lang["noTenants"] then
            v.tenantName = Resmon.Lib.GetPlayerOfflineName(v.tenant)
        end
        v.price = tonumber(v.price)
    end

    Config.RealEstates = MySQL.query.await('SELECT * FROM 0r_realestate')
    for k,v in pairs(Config.RealEstates) do
        v.data = json.decode(v.data)
        if v.access ~= nil then
            v.access = json.decode(v.access)
        end

        v.moneylogs = json.decode(v.moneylogs)
        v.responsible = json.decode(v.responsible)
        v.recentsales = json.decode(v.recentsales)
    end

    if GetResourceState('ox_inventory') ~= 'missing' then
        OxInventoryStash()
    end

    if Config.DebugMode then
        print('^2[0R HOUSING]^7 Used Inventory: ^5'..Inventory.name)
    end

    if GetResourceState('hn_vinewood_houses') ~= 'missing' then
        local requiredDeleted = {
            25,
            37,
            12,
            13
        }
        
        for k,v in ipairs(requiredDeleted) do
            MySQL.query('DELETE FROM 0r_houses WHERE id = ?', { v }, function()
                -- print('Deleted Houses: 25, 37, 12, 13')
            end)
        end
    end
end

RegisterNetEvent('0R:Houses:RequestServerData', function()
    local source = source
    Started = true
    StartServer2()
    Wait(1000)

    TriggerClientEvent('0R:Houses:Client:SendServerData', source, Config.Houses, Config.RealEstates, ZoneAll, true, Config.Admins)
end)

RegisterNetEvent('0R:NewHouse:Server:UpdateSettings', function(data, state)
    local settings = json.decode(LoadResourceFile(GetCurrentResourceName(), "data/settings.json"))
    settings[data] = state
    SaveResourceFile(GetCurrentResourceName(), "data/settings.json", json.encode(settings), -1)
    Config.Settings[data] = settings[data]
    TriggerClientEvent('0R:NewHouse:Client:UpdateSettings', -1, data, state)
end)

RegisterNetEvent('0R:House:UpdateFurnitureItem', function(itemcode, house, coord, heading, rot)
    local idHouse = GetHouseIdFromHCode(house) 
    local model = Config.Houses[idHouse].furnitures[itemcode].item
    Config.Houses[idHouse].furnitures[itemcode] = {placed = true, item = model, coord = {x = coord.x, y = coord.y, z = coord.z, w  = heading}, rotation = {x = rot.x, y = rot.y, z = rot.z}}
    MySQL.update('UPDATE 0r_houses SET furnitures = ? WHERE hcode = ?', {json.encode(Config.Houses[idHouse].furnitures), house})
    TriggerClientEvent('0R:House:RegisterNewFurniture', -1, itemcode, idHouse, {placed = true, item = model, coord = {x = coord.x, y = coord.y, z = coord.z, w  = heading}, rotation = {x = rot.x, y = rot.y, z = rot.z}})
end)

RegisterNetEvent('0R:House:Update:DoorLock', function(house, door, state)
    Config.Houses[house].coords.doors[door].Lock = state
    MySQL.update('UPDATE 0r_houses SET coords = ? WHERE hcode = ?', {json.encode(Config.Houses[house].coords), Config.Houses[house].hcode})
    TriggerClientEvent('0R:House:Update:DoorLock', -1, house, door, state)
end)

RegisterNetEvent('0R:House:Update:FurnitureItemState', function(house, item, state)
    local idHouse = GetHouseIdFromHCode(house) 
    Config.Houses[idHouse].furnitures[item].placed = state
    MySQL.update('UPDATE 0r_houses SET furnitures = ? WHERE hcode = ?', {json.encode(Config.Houses[idHouse].furnitures), house})
    TriggerClientEvent('0R:House:UpdateStateFurn', -1, idHouse, item, state)
    TriggerClientEvent('0R:House:ObjectUpdate', source, Config.Houses[idHouse].furnitures)
end)

RegisterNetEvent('0R:House:RegisterNewFurniture', function(house, item, coord, heading, rot)
    local src = source
    local idHouse = GetHouseIdFromHCode(house) 
    local itemId = Resmon.Lib.A11566D()
    while Config.Houses[idHouse].furnitures[itemId] do
        Wait(10)
    end
    Config.Houses[idHouse].furnitures[itemId] = {placed = true,item = item, coord = {x = coord.x, y = coord.y, z = coord.z, w  = heading}, rotation = {x = rot.x, y = rot.y, z = rot.z}}
    MySQL.update('UPDATE 0r_houses SET furnitures = ? WHERE hcode = ?', {json.encode(Config.Houses[idHouse].furnitures), house})
    TriggerClientEvent('0R:House:RegisterNewFurniture', src, itemId, idHouse, {placed = true, item = item, coord = {x = coord.x, y = coord.y, z = coord.z, w  = heading}, rotation = {x = rot.x, y = rot.y, z = rot.z}})
end)

RegisterNetEvent('0R:Houses:Server:OutVehicleGarage', function(plate, house)
    if house == nil and house == 0 and plate == nil then return end
    local VehicleBox = FindVehicleInGarage(plate, house)
    if not VehicleBox then return end
    Config.Houses[house].vehicles[VehicleBox].State = false
    MySQL.update('UPDATE 0r_houses SET vehicles = ? WHERE hcode = ?', {json.encode(Config.Houses[house].vehicles), Config.Houses[house].hcode})
    UpdateHouseVehicleStatus(plate, 0, house, nil)
    TriggerClientEvent('0R:Houses:UpdateHouseGarageVehicles', -1, house, Config.Houses[house].vehicles)
end)

RegisterNetEvent('0R:Houses:EnterGarageVehicle', function(plate, vehProps, hcode, box, mname, modelhash, Type)
    local id = GetHouseIdFromHCode(hcode)
    Config.Houses[id].vehicles[box].Model = mname
    Config.Houses[id].vehicles[box].ModelHash = modelhash
    Config.Houses[id].vehicles[box].Props = vehProps
    Config.Houses[id].vehicles[box].Plate = plate
    Config.Houses[id].vehicles[box].State = true
    Config.Houses[id].vehicles[box].Type = Type
    UpdateHouseVehicleStatus(plate, 1, id, 'House'..id)
    MySQL.update('UPDATE 0r_houses SET vehicles = ? WHERE hcode = ?', {json.encode(Config.Houses[id].vehicles), hcode}, function()
        TriggerClientEvent('0R:Houses:UpdateHouseGarageVehicles', -1, id, Config.Houses[id].vehicles)
    end)
end)

RegisterNetEvent('0R:Houses:Server:Update:StashLockState', function(hcode, stashNo, state)
    local id = GetHouseIdFromHCode(hcode)
    Config.Houses[id].coords.stashes[stashNo].Lock = not Config.Houses[id].coords.stashes[stashNo].Lock
    MySQL.update('UPDATE 0r_houses SET coords = ? WHERE hcode = ?', {json.encode(Config.Houses[id].coords), hcode})
    TriggerClientEvent('0R:Houses:Client:Update:StashLockState', -1, hcode, stashNo, Config.Houses[id].coords.stashes[stashNo].Lock)
end)

RegisterNetEvent('0R:Houses:Server:SendRequest', function(hcode, type)
    local src = source
    local id = GetHouseIdFromHCode(hcode)
    local house = Config.Houses[id]
    local Requester = Resmon.Lib.GetPlayerFromSource(src)
    local receiver = house.owner

    if house.tenant ~= Lang.noTenants then
        receiver = house.tenant
    end

    local Player = Resmon.Lib.GetPlayerByIdentifier(receiver)
    if Player ~= nil then
        if not Requests[hcode] then
            Requests[hcode] = {id = source, type = type}
            TriggerClientEvent('0R:Lib:Notify', source, {title = Lang.successfull, text = string.format(Lang.sentRequested, Config.Houses[id].name), type = 'success'})
            TriggerClientEvent('0R:Houses:Client:SendAccessMenu', Player, hcode, type, Requester.name, Requester.source, Requester.identifier)
        end
    else
        exports["0r_lib"]:Notify(source, {title = Lang.error, text = Lang.notHome, type = 'error'})
    end
end)

RegisterNetEvent('0R:Houses:Server:AcceptPlayer', function(house, id, typex)
    local Requester = Resmon.Lib.GetPlayerFromSource(id)
    Requests[house] = false
    TriggerClientEvent('0R:Houses:Client:AcceptPlayer', id, house, typex)
end)

RegisterNetEvent('0R:Houses:Server:SetPlayerBucket', function(hcode, typex, save)
    if save == nil then save = true end
    if not onlyBucket then onlyBucket = false end
    local src = source
    local xPlayer = Resmon.Lib.GetPlayerFromSource(src)
    local houseid = GetHouseIdFromHCode(hcode)
    local HouseUniverse = (houseid * 12)
    if not onlyBucket then
        if typex ~= 'leave' and typex ~= 'leaveHouse' then
            SetPlayerRoutingBucket(src, HouseUniverse)
            if save then
                ServerCaches[xPlayer.identifier] = {Identifier = xPlayer.identifier, House = hcode, Type = typex}
                SaveResourceFile(GetCurrentResourceName(), "data/caches.json", json.encode(ServerCaches), -1)
            end        
        else
            SetPlayerRoutingBucket(src, 0)
            ServerCaches[xPlayer.identifier] = nil
            SaveResourceFile(GetCurrentResourceName(), "data/caches.json", json.encode(ServerCaches), -1)
        end
    else
        SetPlayerRoutingBucket(src, HouseUniverse)
        ServerCaches[xPlayer.identifier] = {Identifier = xPlayer.identifier, House = hcode, Type = typex}
    end

end)

RegisterNetEvent('0R:Houses:Server:RejectPlayer', function(house, id, typex)
    Requests[house] = false
    TriggerClientEvent('0R:Houses:Client:RejectPlayer', id, house, typex)
end)

RegisterNetEvent('0R:Houses:Server:ChangeHouseDoorStatus', function(Room, State, No)
    DoorStates[Room] = {State = State}
	TriggerClientEvent("0R:Houses:Client:ChangeDoorStatusEveryone", -1, Room, DoorStates[Room], No)
	if State == 1 then 
		DoorStates[Room] = nil
	end
end)

Lng = Config.Lang[Config.Locale]

RegisterNetEvent('0R:Houses:Client:ChangeDoorStatusEveryone', function(Room, State, No)
    DoorSystemSetDoorState(No, State.State, 0 ,1)
    local DoorCoord = vector3(Room.coord.x, Room.coord.y, Room.coord.z)
	SetStateOfClosestDoorOfType(No, DoorCoord, 1, 0.0, true)
end)

AddStateBagChangeHandler('isLoggedIn', nil, function(_, _, value) -- FiveM native method
    if value then
        isLoggedIn = true
        PlayerData = Resmon.Lib.GetPlayerData()
        TriggerServerEvent('0R:Houses:Server:GetScriptCache')
    else
        isLoggedIn = false
        PlayerData = {}
    end
end)

RegisterNetEvent('esx:playerLoaded', function(xPlayer)
    PlayerData = xPlayer
    isLoggedIn = true
    TriggerServerEvent('0R:Houses:Server:GetScriptCache')
end)

AddEventHandler("onResourceStop", function(resource)
    if resource == GetCurrentResourceName() then
        if next(SpawnedObjects) ~= nil then
            for _, entity in ipairs(SpawnedObjects) do
                DeleteEntity(entity)
            end
        end
    end
end)

RegisterNetEvent('Update:HouseData', function(houseid, data)
    Config.Houses[houseid] = data
    ClearBlips()
    CreateBlip()
end)

RegisterNetEvent('House:NewStashWeight', function(houseID, weight)
    for k,v in pairs(Config.Houses[houseID].coords.stashes) do
        v.stashWeight = weight
    end
end)
  
RegisterNetEvent('0R:Houses:SendPlayerCache', function(data)
    local id = GetHouseIdFromHCode(data.House)
    while not Started and isLoggedIn do
        Wait(1000)
    end
    if Started then
        if data.Type == 'garage' then
            if Config.GarageSystem then
                LoginedHouseGarage = id
                LoadGarageColor(id)
                LoadGarageVehicles(data.House)
                TriggerServerEvent('0R:Houses:Server:SetPlayerBucket', data.House, data.Type, false)
                PlayerInGarage = true
            end
        elseif data.Type == 'house' then
            LoginedHouse = id
            LoadHouseIPL(id)
            if Config.Houses[id].garageth ~= nil then
                LoadHouseFurnitures(id)
                if Config.AccessMenuAnywhereInHomesTeleport then
                    PlayerInHouseCheck = id
                    GetHouseManageInfo(id)
                end
                if Config.GarageSystem then
                    local houseGarage = GetGarageTypeFromLabel(Config.Houses[id].garageth)
                    if houseGarage.InHouse then
                        LoginedHouseGarage = id
                        PlayerInGarage = true
                        LoadGarageColor(id)
                        LoadGarageVehicles(data.House)
                    end
                end
            end
            TriggerServerEvent('0R:Houses:Server:SetPlayerBucket', data.House, data.Type, false)
            SetupManagePad()
        end
    end
end)

RegisterNetEvent('0R:House:Update:RealMoney', function(real, money)
    Config.RealEstates[real].money = Config.RealEstates[real].money + money 
end) 

RegisterNetEvent('0R:House:Delete:Real', function(id, zones)
    table.remove(Config.RealEstates, id)
    ZoneAll = zones
end)

RegisterNetEvent('0R:House:OpenCreateHouse', function(access, id)
    if not access then return end
    OpenHouseCreator()
end)

RegisterNetEvent('0R:House:Update:RealData', function(id, typex, result)
    Config.RealEstates[id][typex] = result
end)

RegisterNetEvent('0R:House:Client:AddMoneyLog', function(real, data, total)
    Config.RealEstates[real].moneylogs[#Config.RealEstates[real].moneylogs+1] = data
    Config.RealEstates[real].money = total

end)

RegisterNetEvent('0R:House:UpdateIPLColor', function(hid, ipl)
    Config.Houses[hid].ipl = ipl
end)

RegisterNetEvent('0R:House:UpdateIPLColorGarage', function(hid, ipl)
    Config.Houses[hid].garagecolor = ipl
end)

RegisterNetEvent('UpdateHouseTheme:House', function(id)
    LoadHouseIPL(id)
    Wait(1000)
    LoadHouseFurnitures(id)
end) 

RegisterNetEvent('0R:Houses:ExportPlayerData', function(pData)
    PlayerData = Resmon.Lib.GetPlayerData()
end)

RegisterNetEvent('0R:Houses:UpdateStashWeights', function(houseid, weights)
    for k,v in pairs(Config.Houses[houseid].coords.stashes) do
        v.stashWeight = tonumber(weights)
    end
end)

AddEventHandler('onResourceStart', function (resourceName)
    if resourceName ~= GetCurrentResourceName() then return end
    -- while not Started do
    --     Wait(1)
    -- end
    -- if Started then
    --     TriggerServerEvent('0R:Houses:Server:GetScriptCache')
    -- end
    SetEntityVisible(PlayerPedId(), true)
    PlayerData = Resmon.Lib.GetPlayerData()
    TriggerScreenblurFadeOut(100)
    SetNuiFocus(false, false)
    isLoggedIn = true
end)

RegisterNetEvent('0R:House:UpdateHouseKey', function(house, code)
    Config.Houses[house].hcode = code
end)


  
RegisterNetEvent('0R:Houses:Client:OpenAdminMenu', function(bool)
    if bool then 
        OpenedUI = true
        SetNuiFocus(true, true)
        local permissions = json.decode(LoadResourceFile(GetCurrentResourceName(), "data/zones.json"))
        local themesfake = {}

        for k,v in pairs(Config.HouseThemes) do
            table.insert(themesfake, v)
        end

        for k,v in pairs(Config.Houses) do
            v.id = k
        end

        for _, v in ipairs(Config.RealEstates) do
            local siraliString = ""
        
            for s, responsible in pairs(v.responsible) do
                if responsible then
                    siraliString = siraliString .. s
                    
                    local nextKey = next(v.responsible, s) 
                    if nextKey ~= nil then
                        siraliString = siraliString .. ", "
                    end
                end
            end
            
            v.desc = siraliString

            if #v.desc > 30 then
                v.desc = string.sub(v.desc, 1, 30) .. " ..."
            else
                v.desc = siraliString
            end
        end        

        local pedShot = GetMugShotBase64(PlayerPedId())
        TriggerServerEvent('0R:Houses:Server:SavePlayerMugShot', pedShot)

        SendNUIMessage({
            type = 'openAdminPanel',
            houses = Config.Houses,
            emlak = Config.RealEstates,
            framework = Resmon.Lib.GetFramework,
            langs = Config.Languages,
            garagethemes = Config.GarageThemes, 
            garageset = Config.GarageSystem,
            perms = Config.Admins,
            zoneNames = ZoneAll,
            themes = themesfake,
            Lang = Lng,
            realestates = Config.RealEstates
        })
    else
        Config.Notification({title = Lng.error, text = Lng.youDontHavePermission, type = 'error'})
    end
end)

RegisterNetEvent('0R:House:Notification', Config.Notification)

RegisterNetEvent('0R:House:SetRobbery', function(house, bool)
    Robbery[house] = bool
end)

RegisterNetEvent('0R:House:PlayKnockSound', function(HouseId)
    local doorData = Config.Houses[HouseId].coords.doors[1].coord
    local doorCoord = vec3(doorData.x, doorData.y, doorData.z)
end)

RegisterNetEvent('0R:House:SendKnockedInfo', function(houseId)
end)

RegisterNetEvent('0R:House:RegisterNewFurniture', function(item, house, data)
    Config.Houses[house].furnitures[item] = data
end)

RegisterNetEvent('0R:House:ObjectUpdate', function(data)
    local itemx = {}
    
    for k,v in pairs(data) do
        itemx = FindLabelItem(v.item)
        v.objname = itemx.label 
        v.objprice = itemx.price
    end

    SendNUIMessage({type = 'ObjectUpdate', objects = data})
end)

RegisterNetEvent('0R:Houses:Client:UpdateData', function(SelectedHouse, main, data)
    Config.Houses[SelectedHouse][main] = data
    ClearBlips()
    CreateBlip()
end)

RegisterNetEvent('0R:House:UpdateStateFurn', function(house, item, state)
    Config.Houses[house].furnitures[item].placed = state
end)

RegisterNetEvent('0R:Houses:Client:DeleteHouse', function(id)
    if #Config.Houses == 0 or not Config.Houses then return end
    table.remove(Config.Houses, id)
end)

RegisterNetEvent('0R:NewHouse:Client:UpdateSettings', function(data, state)
    Config.Settings[data] = state
end)

RegisterNetEvent('0R:Houses:Client:SendServerData', function(data, dafa, areas, g, admins)
    Config.Houses = data 
    Config.RealEstates = dafa
    ZoneAll = areas
    Started = g
    Config.Admins = admins
    DoorDataLoad()
    Loaded = true
    TriggerServerEvent('0R:Houses:Server:GetScriptCache')
    ClearBlips()
    if Config.HouseBlipsDefault then
        CreateBlip()
    end
end)

RegisterNetEvent('0R:Houses:Client:SetHouseNewTenant', function(identifier, houseid, rentDate, dueDate, rentable, name)
    Config.Houses[houseid].tenant = identifier 
    Config.Houses[houseid].date = rentDate
    Config.Houses[houseid].tenantName = name
    Config.Houses[houseid].duedate = dueDate
    Config.Houses[houseid].rentable = rentable
end)

RegisterNetEvent('0R:Houses:Client:UpdateHouseOwner', function(hid, id, name, furn, ipl, furndata)
    Config.Houses[hid].owner = id 
    Config.Houses[hid].oname = name
    Config.Houses[hid].ipl = ipl
    Config.Houses[hid].furnished = furn
    Config.Houses[hid].furnitures = furndata

    if furn == 0 then
        DisableDefaultFurnitures(hid)
    else
        EnableDefaultFurnitures(hid)
    end

end)

RegisterNetEvent('0R:Houses:Client:UpdateHouseKeys', function(house, identifier, typev, name)
    Config.Houses[house].hkeys[identifier] = {identifier = identifier, type = typev, name = name}
end)

RegisterNetEvent('0R:House:Update:DoorLock', function(house, door, state)
    Config.Houses[house].coords.doors[door].Lock = state
end)

RegisterNetEvent('0R:Houses:Client:UpdateRecentSale', function(real, recentsales) 
    Config.RealEstates[real].recentsales[#Config.RealEstates[real].recentsales+1] = recentsales
end)

RegisterNetEvent('0R:Houses:Client:OpenHouseDoor', function(data)
    if data == nil and next(data) == nil then return end
    local pedCoord = GetEntityCoords(PlayerPedId())
    local keyData = {}
    
    if Inventory.ox then
        keyData = data.metadata
    else
        keyData = data
    end

    for k,v in pairs(Config.Houses) do
        for doorno, door in pairs(v.coords.doors) do
            local dcoord = vec3(door.coord.x, door.coord.y, door.coord.z)
            if #(pedCoord - dcoord) <= Config.Distance then
                if keyData.hCode == v.hcode then
                    if v.main == 'noselected' then
                        OpenHouseMLOLock(k, doorno, door)
                    else
                        OpenTeleportHouseDoorLock(k, doorno)
                    end
                end
            end
        end

        if v.coords.stashes ~= nil and next(v.coords.stashes) ~= nil then
            for stashno, stash in pairs(v.coords.stashes) do
                local cstash = vec3(stash.coord.x, stash.coord.y, stash.coord.z)
                if #(cstash - pedCoord) <= Config.Distance then
                    if keyData.hCode == v.hcode then
                        if LoginedHouse > 0 then
                            ToggleHouseStashLock(Config.Houses[LoginedHouse].hcode, stashno)
                        else
                            ToggleHouseStashLock(Config.Houses[k].hcode, stashno)
                        end
                    end
                end
            end
        end

        if v.main ~= 'noselected' then
            local houseTheme = Config.HouseThemes[v.main]
            if houseTheme ~= nil then
                local exitCoord = vec3(houseTheme.ExitCoord.x, houseTheme.ExitCoord.y, houseTheme.ExitCoord.z)
                if #(exitCoord - pedCoord) <= Config.Distance then
                    if keyData.hCode == v.hcode then
                        OpenTeleportHouseDoorLock(k, 1)
                    end
                end
            end
        end
    end
end)

RegisterNetEvent('0R:Houses:Client:Update:StashLockState', function(hcode, stashNo, state)
    local id = GetHouseIdFromHCode(hcode)
    Config.Houses[id].coords.stashes[stashNo].Lock = state
end)

RegisterNetEvent('0R:Houses:Client:SendAccessMenu', function(hcode, typex, reqname, reqid, reqcid)
    RequesterSource = reqid
    SelectedHouse = hcode
    SelectedType = typex
    local theText = string.format(Lng.forHouseRequestText, reqname)

    if typex == 'garage' then
        theText = string.format(Lng.forGarageRequestText, reqname)
    end

    SendNUIMessage({
        type = 'sendRequest',
        tip = typex,
        reqcid = reqcid,
        Lang = Lng,
        framework = Resmon.Lib.GetFramework(),
        reqname = reqname,
        text = theText
    })  

    YSKBool = true
    YSK()   
end)

RegisterNetEvent('0R:Houses:Client:AcceptPlayer', function(house, typex)
    local id = GetHouseIdFromHCode(house)
    if typex == 'garage' then
        Requests[Config.Houses[id].hcode] = false
        HouseGarageMenu(Config.Houses[id].hcode)
        Config.Notification({title = Lng.successfull, type = 'success', text = string.format(Lng.accepted, Config.Houses[id].name)})   
    else
        EnterPlayerHouse(house)
        Config.Notification({title = Lng.successfull, type = 'success', text = string.format(Lng.accepted, Config.Houses[id].name)})   
    end
end)

RegisterNetEvent('0R:Houses:Client:RejectPlayer', function(house, typex)
    if typex == 'garage' then
        Requests[Config.Houses[house].hcode] = false
        Config.Notification({title = Lng.error, type = 'error', text = Lng.rejected})        
    end
end)

RegisterNetEvent('0R:Houses:Client:UpdateRealEstateData', function(id, data)
    if RealestateAccess == nil then
        RealestateAccess = data.access
    end
    Config.RealEstates[id].name = data.name 
    Config.RealEstates[id].job = data.job
    Config.RealEstates[id].money = tonumber(data.money)
    Config.RealEstates[id].access = RealestateAccess
end)

RegisterNetEvent('0R:Houses:Client:UpdateRealEstateData2', function(id, slot, result)
    Config.RealEstates[id][slot] = result
end)

RegisterNetEvent('0R:Houses:Client:UpdateZone', function(data, name)
    ZoneAll = data
end)

RegisterNetEvent('0R:Houses:Client:OpenRealEstatesMenu', function(perm, id, player, employeeData)
    if not perm then return end
    OpenRealEstate(id, player, employeeData)
end)

RegisterNetEvent('0R:Houses:Client:CreatedNewHouse', function(data)
    Config.Houses[#Config.Houses+1] = data
    ClearBlips()
    CreateBlip()
end)

RegisterNetEvent('0R:Houses:Client:CreatedNewRealEstate', function(data, area)
    table.insert(Config.RealEstates, data)
    ZoneAll = area
end)

RegisterNetEvent('0R:Houses:UpdateHouseGarageVehicles', function(id, data)
    Config.Houses[id].vehicles = data
end)
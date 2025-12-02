local furnitureChecked = {}
local nearDoor = nil
local nearStash = nil 
Lng = Config.Lang[Config.Locale]
local Check = false

Config.HideTextUI()

local function ThreadClosestHouse()
    local ped = PlayerPedId()
    local playerCoords = GetEntityCoords(ped)

    local shortestDistance = math.huge
    local closestHouseId = nil

    for houseId, houseData in pairs(Config.Houses) do
        if houseData and houseData.centercoord then
            local houseCoords = vector3(houseData.centercoord.x, houseData.centercoord.y, houseData.centercoord.z)
            local distance = #(playerCoords - houseCoords)
            
            if distance < shortestDistance then
                shortestDistance = distance
                closestHouseId = houseId
            end
        end
    end

    return closestHouseId
end

function IsVehicleInList(vehicle)
    for _, v in pairs(SpawnedGarageVehicles) do
        if DoesEntityExist(v) and v == vehicle then
            return true
        end
    end
    return false
end

function GetHouseArea()
    local Text = nil
    local NotZone = false
    local Icon = 'fa-solid fa-eye'
    while true do
        local Sleep = 2000
        local Options = {}
        local InZone = false
        local pedPlayer = PlayerPedId()
        local pedCoord = GetEntityCoords(pedPlayer)
        local actionExecuted = false
        for k,v in pairs(Config.Houses) do
            for door, data in pairs(v.coords.doors) do
                data.vec3 = vec3(data.coord.x, data.coord.y, data.coord.z)
                if #(pedCoord - data.vec3) <= 2.0 then
                    InZone = true
                    Sleep = 1
                    AreaS = k
                    if Config.Target then
                        nearDoor = data.hash
                        Text = Lng.useTarget

                        if door == 1 and v.tenant == nil then
                            if v.owner == nil or v.rentable == 1 then
                                if Config.TargetSystem == 'qb-target' then
                                    Options[#Options+1] = {
                                        icon = 'fa-solid fa-house',
                                        label = string.format(Lng.openBuyMenu, v.name), 
                                        action = function(entity)
                                            OpenBuyRentScreen(k)
                                        end,                                 
                                    }
                                else
                                    Options[#Options+1] = {
                                        name = '0r_house:'..k,
                                        parameter = "attachment_crafting",
                                        icon = 'fa-solid fa-house',
                                        label = string.format(Lng.openBuyMenu, v.name), 
                                        distance = 3.0,
                                        onSelect = function(entity)
                                            OpenBuyRentScreen(k)
                                        end,
                                    }
                                end
                            end
                        end 

                        if not Config.MetaDataSystem then
                            if v.main == 'noselected' then
                                if Config.TargetSystem == 'qb-target' then
                                    Options[#Options+1] = {
                                        icon = 'fa-solid fa-house',
                                        label = string.format(Lng.openHouseLockText, v.name, door),
                                        action = function(entity)
                                            if HasHouseKey(k) then
                                                OpenHouseMLOLock(k, door, data)
                                            end
                                        end,                                 
                                    }
                                else
                                    Options[#Options+1] = {
                                        name = '0r_houselock:'..k,
                                        parameter = "attachment_crafting",
                                        icon = 'fa-solid fa-house',
                                        label = string.format(Lng.openHouseLockText, v.name, door),
                                        distance = 3.0,
                                        onSelect = function(entity)
                                            if HasHouseKey(k) then
                                                OpenHouseMLOLock(k, door, data)
                                            end
                                        end,
                                    }
                                end
                            else
                                if Config.TargetSystem == 'qb-target' then
                                    Options[#Options+1] = {
                                        icon = 'fa-solid fa-house',
                                        label = string.format(Lng.openHouseLockText, v.name, door),
                                        action = function(entity)
                                            if HasHouseKey(k) then
                                                OpenTeleportHouseDoorLock(k, door)
                                            end
                                        end,                                 
                                    }
                                else
                                    Options[#Options+1] = {
                                        name = '0r_houselock1:'..k,
                                        parameter = "attachment_crafting",
                                        icon = 'fa-solid fa-house',
                                        label = string.format(Lng.openHouseLockText, v.name, door),
                                        distance = 3.0,
                                        onSelect = function(entity)
                                            if HasHouseKey(k) then
                                                OpenTeleportHouseDoorLock(k, door)
                                            end
                                        end,
                                    }
                                end
                            end
                        end

                        if v.main ~= 'noselected' then
                            if Config.TargetSystem == 'qb-target' then
                                Options[#Options+1] = {
                                    icon = 'fa-solid fa-door',
                                    label = string.format(Lng.enterHouse, v.name),
                                    action = function(entity)
                                        EnterPlayerHouse(v.hcode)
                                    end,                                 
                                }

                                Options[#Options+1] = {
                                    icon = 'fa-solid fa-door',
                                    label = Lng.knockDoor,
                                    action = function(entity)
                                        KnockDoor(v.hcode)
                                    end,                                 
                                }
                            else
                                Options[#Options+1] = {
                                    name = '0r_houselockenter:'..k,
                                    parameter = "attachment_crafting",
                                    icon = 'fa-solid fa-door',
                                    label = string.format(Lng.enterHouse, v.name),
                                    distance = 3.0,
                                    onSelect = function(entity)
                                        EnterPlayerHouse(v.hcode)
                                    end,
                                }

                                Options[#Options+1] = {
                                    name = '0r_houselock1door:'..k,
                                    parameter = "attachment_crafting",
                                    icon = 'fa-solid fa-door',
                                    label = Lng.knockDoor,
                                    distance = 3.0,
                                    onSelect = function(entity)
                                        KnockDoor(v.hcode)
                                    end,
                                }
                            end
                        end

                        if v.main == 'noselected' then
                            if not Targets.Doors[k..'_'..data.hash] then
                                if Config.TargetSystem == 'qb-target' then
                                    AddModelTarget(data.hash,  Options, Config.Distance)
                                else
                                    if data.hash ~= nil and next(Options) ~= nil then
                                        exports.ox_target:addModel(data.hash, Options)
                                    end
                                end
                                Targets.Doors[k..'_'..data.hash] = data.hash                              
                            end
                        else
                            if not Targets.NoTp[k] then
                                if Config.TargetSystem == 'qb-target' then
                                    AddBoxZone('TpHouse_'..k, data.vec3, Options, 2.0) 
                                else
                                    Targets.NoTp[k] = exports.ox_target:addBoxZone({
                                        coords = data.vec3,
                                        size = vector3(2.0, 2.0, 2.0),
                                        drawSprite = true,
                                        options = Options
                                    })
                                end
                            end                             
                        end
                    else
                        local DoorId = k..'_'..door
                        if v.main == 'noselected' then
                            DoorStateV = DoorSystemGetDoorState(DoorId) == 0 and 1 or 0
                        else
                            if Config.Houses[k].coords.doors[1].Lock then DoorStateV = 0 else DoorStateV = 1 end
                        end

                        if door == 1 then
                            if true then
                                if DoorStateV == 1 then
                                    if not Config.MetaDataSystem then
                                        Text = Config.Controls.BuyHouseMenu[1]..' - '..string.format(Lng.buyTheHouseUnLock, v.name, Config.Controls.OpenHouseLock[1], door)..' | '..string.format(Lng.enterHouseInfos, Config.Controls.EnterHouse[1])

                                        if IsControlJustReleased(0, Config.Controls.EnterHouse[2]) then
                                            EnterPlayerHouse(v.hcode)
                                        end
                                    else
                                        if v.main == 'noselected' then
                                            Text = Config.Controls.BuyHouseMenu[1]..' - '..string.format(Lng.buyTheHouseUnLock, v.name, Lng.useHouseKey, door)
                                        else
                                            Text = Config.Controls.BuyHouseMenu[1]..' - '..string.format(Lng.buyTheHouseUnLockTp, v.name, Config.Controls.EnterHouse[1])
                                            if IsControlJustReleased(0, Config.Controls.EnterHouse[2]) then
                                                EnterPlayerHouse(v.hcode)
                                            end
                                        end
                                    end
                                else
                                    if not Config.MetaDataSystem then
                                        Text = Config.Controls.BuyHouseMenu[1]..' - '..string.format(Lng.buyTheHouseLock, v.name, Config.Controls.OpenHouseLock[1], door)
                                    else
                                        Text = Config.Controls.BuyHouseMenu[1]..' - '..string.format(Lng.buyTheHouseLock, v.name, Lng.useHouseKey, door)
                                    end
                                end

                                if IsControlJustReleased(0, Config.Controls.BuyHouseMenu[2]) then 
                                    OpenBuyRentScreen(k)
                                end
                            end
                        else
                            if DoorStateV == 1 then
                                if not Config.MetaDataSystem then
                                    Text = string.format(Lng.unLockBro, Config.Controls.OpenHouseLock[1], door)
                                else
                                    Text = string.format(Lng.unLockBro, Lng.useHouseKey, door)
                                end
                            else
                                Text = string.format(Lng.LockBro, Config.Controls.OpenHouseLock[1], door)
                                if not Config.MetaDataSystem then
                                    Text = string.format(Lng.LockBro, Config.Controls.OpenHouseLock[1], door)
                                else
                                    Text = string.format(Lng.LockBro, Lng.useHouseKey, door)
                                end
                            end
                        end

                        if not Config.Target and not Config.MetaDataSystem then
                            if IsControlJustReleased(0, Config.Controls.OpenHouseLock[2]) and not actionExecuted then 
                                if HasHouseKey(k) then
                                    actionExecuted = true
                                    if v.main == 'noselected' then
                                        OpenHouseMLOLock(k, door, data)
                                    else
                                        OpenTeleportHouseDoorLock(k, door)
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end

        if InZone and not NotZone then
            NotZone = true 
            Config.ShowTextUI(Text, Icon)
        end

        if not InZone and NotZone then
            NotZone = false
            if Config.Target then
                if AreaS ~= nil and nearDoor ~= nil then
                    if Config.TargetSystem == 'qb-target' then
                        RemoveTargetModel(nearDoor)
                        Targets.Doors[AreaS..'_'..nearDoor] = false
                    else
                        RemoveTargetModel(Targets.Doors[AreaS..'_'..nearDoor])
                        Targets.Doors[AreaS..'_'..nearDoor] = false
                    end
                end
            end
            Config.HideTextUI()
        end
        Citizen.Wait(Sleep)
    end
end

local function CheckAreaX(type)
    local house = ThreadClosestHouse()
    local housex = Config.Houses[house]
    local pedCoord = GetEntityCoords(PlayerPedId())
    local check = false

    for k,v in pairs(housex.coords[type]) do
        if type == 'stashes' then
            v.vec3 = vec3(v.coord.x, v.coord.y, v.coord.z)
        else
            v.vec3 = vec3(v.x, v.y, v.z)
        end
        
        if #(pedCoord - v.vec3) <= 1.5 then
            return true
        end
    end

    return check
end

local function HouseAreaCheck()
    while true do
        local Sleep = 3000
        if PlayerInHouseCheck == 0 then
            Sleep = 1
            if HouseEditorOpenedX then 
                SendNUIMessage({type = 'closeHouseEditor'})
                SetNuiFocus(false, false)
                SetNuiFocusKeepInput(true)
                SetEntityVisible(PlayerPedId(), true)
                DeleteEntity()
                SendNUIMessage({
                    action = 'setHouseEntity',
                    data = {
                        handle = nil,
                    }
                })
                Config.Notification({title = Lng.error, text = Lng.movedToFar, type = 'error'})
                HouseEditorOpenedX = false
            end
        end

        Citizen.Wait(Sleep)
    end
end

Citizen.CreateThread(HouseAreaCheck)

local function IsPedAnyHouseArea()
    while true do
        local Sleep = 2000
        if Started then
            local ped = PlayerPedId()
            local pedCoord = GetEntityCoords(ped)
            local InZone = false
            local nearHouse = 0
            
            if LoginedHouse > 0 then 
                nearHouse = LoginedHouse 
            else 
                nearHouse = ThreadClosestHouse() 
            end
            
            local house = Config.Houses[nearHouse]
            
            if house ~= nil then
                local getPlayerInterior = GetInteriorFromEntity(ped)
                local interiorCoords, interiorInfo = GetInteriorLocationAndNamehash(getPlayerInterior)
                local checkArea = false
                local checkWard = false
                local Options = {}
                local points = {}
                
                if interiorInfo == house.interiorid and LoginedHouse == 0 and house.main == 'noselected' then
                    Sleep = 1 
                    InZone = true
                    PlayerInHouseCheck = nearHouse
                    checkArea, checkWard = CheckAreaX('stashes'), CheckAreaX('wardrobes')
                    
                    if house.main == 'noselected' then
                        if not furnitureChecked[nearHouse] then
                            if house.furnished == 0 then
                                DisableDefaultFurnitures(nearHouse)
                            else
                                EnableDefaultFurnitures(nearHouse)
                            end

                            LoadHouseFurnitures(nearHouse)
                            furnitureChecked[nearHouse] = true
                        end

                        if Config.Target then
                            if Config.TargetSystem == 'qb-target' then
                                Options[#Options+1] = {
                                    icon = 'fa-solid fa-house',
                                    label = string.format(Lng.openManagement, house.name), 
                                    action = function()
                                        OpenHouseManagementMenu(nearHouse)
                                    end,
                                }
                            else
                                Options[#Options+1] = {
                                    icon = 'fa-solid fa-house',
                                    label = string.format(Lng.openManagement, house.name), 
                                    onSelect = function()
                                        OpenHouseManagementMenu(nearHouse)
                                    end,
                                }
                            end

                            if house.main == 'noselected' then
                                if not Targets.Areas[nearHouse] and not checkArea and not checkWard then
                                    if Config.TargetSystem == 'qb-target' then
                                        AddCircleZone('MngArea_'..nearHouse, interiorCoords, 8.0, Options, false)
                                        Targets.Areas[nearHouse] = true
                                        GetHouseManageInfo(nearHouse)
                                    else
                                        lib.zones.sphere({
                                            coords = interiorCoords,
                                            radius = 40.0,
                                            debug = Config.Debug,
                                            onEnter = function()
                                                PlayerInHouseCheck = nearHouse
                                                GetHouseManageInfo(nearHouse)
                                            end,
                                            onExit = function()
                                                GetHouseManageInfo(nil)
                                                PlayerInHouseCheck = 0
                                                HouseEditorMode = false
                                                SetNuiFocus(true, true)
                                                SendNUIMessage({type = 'hideEditor'})
                                                ToggleEntityFreeView(true)
                                            end
                                        })
                                    end
                                end
                            end
                        end
                    end
                end

                if not InZone or checkArea or checkWard then
                    if Config.Target then
                        if Targets.Areas[nearHouse] then
                            GetHouseManageInfo(nil)
                            RemoveBoxZone('MngArea_'..nearHouse)
                            Targets.Areas[nearHouse] = false
                        end
                    end

                    if house.main == 'noselected' and LoginedHouse == 0 then
                        Sleep = 2000
                        GetHouseManageInfo(nil)
                        PlayerInHouseCheck = 0
                    end
                end
            else
                GetHouseManageInfo(nil)
            end
        end
        Citizen.Wait(Sleep)
    end
end

AddEventHandler('onResourceStop', function(resource)
	if resource ~= GetCurrentResourceName() then return end
    if Config.Target then
	    RemoveAllTargets()
        if LoginedHouse ~= 0 then
            RemoveTeleportTargets(LoginedHouse)
        end
    end
end)

function RemoveAllTargets(id)
    for no, data in pairs(Targets.Doors) do
        local str = no
        local delimiter = "_"
        local position = str:find(delimiter)
        local houseID = tonumber(str:sub(1, position - 1))
        local hashDoor = str:sub(position + 1)
        if houseID ~= nil then
            if Config.Houses[houseID].main == 'noselected' then
                RemoveTargetModel(tonumber(hashDoor))
            end
        end
    end 

    for k,v in pairs(Targets.Areas) do
        RemoveBoxZone('MngArea_'..k)
    end
end

local function HouseGarage()
    local NotZone = false 
    local Text = nil 
    local hCode = nil
    local Icon = 'fa-solid fa-car'
    while Config.GarageSystem do
        local Sleep = 2000
        local ped = PlayerPedId()
        local Options = {}
        local InZone = false
        local pedCoord = GetEntityCoords(ped)
        for k,v in pairs(Config.Houses) do
            if v.garageth ~= 'nogarage' then
                local garagec = nil
                if v.coords.garage or v.coords.garagecoord ~= nil then 
                    if next(v.coords.garage) == nil and v.coords.garagecoord ~= nil then
                        garagec = vec3(v.coords.garagecoord.x, v.coords.garagecoord.y, v.coords.garagecoord.z) 
                    else
                        if v.coords.garage.x then
                            garagec = vec3(v.coords.garage.x, v.coords.garage.y, v.coords.garage.z)
                        end
                    end

                    if garagec ~= nil then
                        if #(garagec - pedCoord) <= Config.GarageDistance then
                            Sleep = 1
                            InZone = true

                            if Config.Target then
                                Text = Lng.useTarget
                                Icon = 'target'
                                hCode = v.hcode
                                DrawMarker(20, v.coords.garage.x, v.coords.garage.y, v.coords.garage.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.3, 0.15, 255, 255, 255, 155, false, false, false, 1, false, false, false)
                                if Config.GarageInteractionType == 'target' then
                                    if Config.TargetSystem == 'qb-target' then
                                        Options[#Options+1] = {
                                            icon = "fa-solid fa-garage",
                                            label = Lng.garageEnter,
                                            action = function()
                                                if Started then
                                                    HouseGarageCheck(v.hcode)
                                                end
                                            end
                                        }
                                    else
                                        Options[#Options+1] = {
                                            name = 'secpad_vltopen2',
                                            icon = "fa-solid fa-garage",
                                            label = Lng.garageEnter,
                                            onSelect = function()
                                                if Started then
                                                    HouseGarageCheck(v.hcode)
                                                end                                
                                            end
                                        }
                                    end
 
                                    if not AddedGarageTargets['Garage'..v.hcode] then
                                        if Config.TargetSystem == 'qb-target' then
                                            AddBoxZone('Garage'..'Garage'..v.hcode, garagec, Options, Config.GarageDistance)
                                        else
                                            AddedGarageTargets['Garage'..v.hcode] = exports.ox_target:addBoxZone({
                                                coords = garagec,
                                                size = vector3(2.0, 2.0, 2.0),
                                                drawSprite = true,
                                                options = Options
                                            })
                                        end
                                    end
                                else
                                    Text = string.format(Lng.openGarage, Config.Controls.OpenGarage[1])
                                    DrawMarker(20, garagec.x, garagec.y, garagec.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.3, 0.15, 255, 255, 255, 155, false, false, false, 1, false, false, false)

                                    if IsControlJustReleased(0, Config.Controls.OpenGarage[2]) then
                                        HouseGarageCheck(v.hcode)
                                    end
                                end
                            else
                                Text = string.format(Lng.openGarage, Config.Controls.OpenGarage[1])
                                DrawMarker(20, garagec.x, garagec.y, garagec.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.3, 0.15, 255, 255, 255, 155, false, false, false, 1, false, false, false)

                                if IsControlJustReleased(0, Config.Controls.OpenGarage[2]) then
                                    HouseGarageCheck(v.hcode)
                                end
                            end
                        elseif #(garagec - pedCoord) <= 7.0 then
                            Sleep = 1
                            DrawMarker(20, v.coords.garage.x, v.coords.garage.y, v.coords.garage.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.3, 0.15, 255, 255, 255, 155, false, false, false, 1, false, false, false)
                        end
                    end
                end
            end
        end

        if InZone and not NotZone then
            NotZone = true
            Config.ShowTextUI(Text, Icon)
        end

        if not InZone and NotZone then
            NotZone = false
            Config.HideTextUI()

            if Config.Target then
                if AddedGarageTargets['Garage'..hCode] then
                    if Config.TargetSystem == 'qb-target' then
                        RemoveBoxZone('Garage'..hCode)
                    else
                        RemoveBoxZone(AddedGarageTargets['Garage'..hCode])
                        AddedGarageTargets['Garage'..hCode] = false
                    end
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end

Location = function()
    while true do
        if Started then
            local x, y, z = table.unpack(GetEntityCoords(PlayerPedId(), true))
            local zone = tostring(GetNameOfZone(x, y, z))
            if next(zoneNames) ~= nil then
                if not zone then
                    zone = "UNKNOWN"
                    zoneNames['UNKNOWN'].Name = zone
                elseif not zoneNames[zone] then
                    if zone ~= nil and zoneNames[zone] ~= nil then
                        zoneNames[zone].Name = "Unkown"
                    end
                end
                if zone ~= nil and zoneNames[zone] ~= nil then
                    if zoneNames[zone].Name ~= nil then
                        Street = zoneNames[zone].Name
                    end
                end
            end
        end
		Citizen.Wait(6000)
	end
end

function exitDone()
    if Check then
        local playerPed = PlayerPedId()
        local vehicle = GetVehiclePedIsIn(playerPed, false)
        SpecialVehicle = Resmon.Lib.PropertiesVehicle.Get(vehicle)
        local alert = lib.alertDialog({
            header = GetVehicleNumberPlateText(vehicle),
            content = 'Get Your Car Out Of The Garage',
            centered = true,
            cancel = true
        }) 

        if alert == 'cancel' then
            TaskLeaveVehicle(playerPed, vehicle, 64)
            Check = false
        elseif alert == 'confirm' then
            LoadExitGarageWithVehicle(SpecialVehicle)
            Check = false
        end
    end
end

function ExitThreads()
    while true do
        local Sleep = 2000
        local playerPed = PlayerPedId()
        if LoginedHouseGarage > 0 and PlayerInGarage then
            if IsPedInAnyVehicle(playerPed, false) then
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                if Check == false then
                    if DoesEntityExist(vehicle) and IsVehicleInList(vehicle) then
                        Sleep = 1000
                        Check = true
                        exitDone()
                    end
                end
            end
        end

        Citizen.Wait(Sleep)
    end
end


function OutOfGarage()
    local NotZone = false 
    local Text = nil 
    while true do
        local Sleep = 2000
        local ped = PlayerPedId()
        local houseid = 0
        local pedCoord = GetEntityCoords(ped)
        if Config.GarageSystem then
            if LoginedHouseGarage > 0 or LoginedHouse > 0 then
                local house = Config.Houses[LoginedHouse]
                houseid = LoginedHouse
                if LoginedHouse ~= nil then
                    if LoginedHouse == 0 then
                        house = Config.Houses[LoginedHouseGarage]
                    end
                else
                     house = Config.Houses[LoginedHouseGarage]
                end
                if house.garageth ~= 'GarageHouse' then
                    house = Config.Houses[LoginedHouseGarage]
                    if not Config.Houses[LoginedHouseGarage] then
                        houseid = LoginedHouse
                    end
                    houseid = LoginedHouseGarage
                end
                local InZone = false
                local Options = {}
                if house ~= nil then
                    if house.garageth ~= nil then
                        local HouseGarage = GetGarageTypeFromLabel(house.garageth)
                        local garageOut = vec3(HouseGarage.GarageEnterCoord.x, HouseGarage.GarageEnterCoord.y, HouseGarage.GarageEnterCoord.z)
                        if #(pedCoord - garageOut) <= Config.Distance then
                            Sleep = 1
                            InZone = true
                            DrawMarker(20, garageOut.x, garageOut.y, garageOut.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.3, 0.15, 255, 255, 255, 155, false, false, false, 1, false, false, false)
                            if Config.Target then
                                Text = Lng.useTargetForGarage
                                Icon = 'target'

                                if Config.TargetSystem == 'qb-target' then
                                    Options[#Options+1] = {
                                        icon = "fa-solid fa-garage",
                                        label = Lng.leaveHouseGarage,
                                        action = function()
                                            if Started then
                                                LeaveHouseGarage(houseid)
                                            end
                                        end
                                    }
                                else
                                    Options[#Options+1] = {
                                        icon = "fa-solid fa-garage",
                                        label = Lng.leaveHouseGarage,
                                        onSelect = function()
                                            if Started then
                                                LeaveHouseGarage(houseid)
                                            end
                                        end
                                    }
                                end

                                if not AddedGarageTargets[houseid..'Garage'] then
                                    if Config.TargetSystem == 'qb-target' then
                                        AddBoxZone(houseid..'Garage', garageOut, Options, Config.GarageDistance)
                                    else
                                        Text = string.format(Lng.leaveHouseGarage2, Config.Controls.LeaveGarage[1])
                                        DrawMarker(20, garageOut.x, garageOut.y, garageOut.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.3, 0.15, 255, 255, 255, 155, false, false, false, 1, false, false, false)
                                        if IsControlJustReleased(0, Config.Controls.LeaveGarage[2]) then
                                            LeaveHouseGarage(houseid)
                                        end
                                    end
                                end
                            else
                                Text = string.format(Lng.leaveHouseGarage2, Config.Controls.LeaveGarage[1])
                                DrawMarker(20, garageOut.x, garageOut.y, garageOut.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.3, 0.15, 255, 255, 255, 155, false, false, false, 1, false, false, false)
                                if IsControlJustReleased(0, Config.Controls.LeaveGarage[2]) then
                                    LeaveHouseGarage(houseid)
                                end
                            end
                        end

                        if InZone and not NotZone then
                            NotZone = true
                            Config.ShowTextUI(Text, Icon)
                        end
                
                        if not InZone and NotZone then
                            NotZone = false
                            Config.HideTextUI()

                            if Config.Target then
                                if AddedGarageTargets[houseid..'Garage'] then
                                    if Config.TargetSystem == 'qb-target' then
                                        RemoveBoxZone(houseid..'Garage')
                                        AddedGarageTargets[houseid..'Garage'] = false
                                    else
                                        RemoveBoxZone(AddedGarageTargets[houseid..'Garage'])
                                        AddedGarageTargets[houseid..'Garage'] = false
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end


Citizen.CreateThread(OutOfGarage)
Citizen.CreateThread(ExitThreads)

local function WardrobeArea()
    local NotZone = false 
    local Text = nil 
    local Icon = 'fa-solid fa-shirt'
    while true do
        local Sleep = 2000 
        local pedPlayer = PlayerPedId()
        local Options = {}
        local pedCoord = GetEntityCoords(pedPlayer)
        local InZone = false
        for k,v in pairs(Config.Houses) do
            if v.coords.wardrobes ~= nil and next(v.coords.wardrobes) ~= nil then
                for wno, wardrobe in pairs(v.coords.wardrobes) do
                    local wardrobec = vec3(wardrobe.x, wardrobe.y, wardrobe.z)
                    if #(wardrobec - pedCoord) <= 2.0 then
                        InZone = true
                        Sleep = 1
                        if Config.Target then
                            Icon = 'fa-solid fa-shirt'
                            Text = Lng.targetClothing
                            nearWardrobe = wno
                            
                            if Config.TargetSystem == 'qb-target' then
                                Options[#Options+1] = {
                                    icon = "fa-solid fa-shirt",
                                    label = Lng.openward,
                                    action = function()
                                        OpenHouseWardrobe()
                                    end
                                }
                            else
                                Options[#Options+1] = {
                                    icon = "fa-solid fa-shirt",
                                    label = Lng.openward,
                                    onSelect = function()
                                        OpenHouseWardrobe()
                                    end 
                                }
                            end

                            if Targets.Ward[LoginedHouse] == nil then
                                if Config.TargetSystem == 'qb-target' then
                                    AddBoxZone('Wardrobe'..wno, wardrobec, Options, Config.Distance)
                                    Targets.Ward[LoginedHouse] = true
                                else
                                    Targets.Ward[LoginedHouse] = exports.ox_target:addBoxZone({
                                        coords = vec3(wardrobec.x, wardrobec.y, wardrobec.z),
                                        size = vector3(2.0, 2.0, 2.0),
                                        drawSprite = true,
                                        options = Options
                                    })
                                end
                            end

                        else
                            DrawMarker(20, wardrobec.x, wardrobec.y, wardrobec.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.3, 0.15, 255, 255, 255, 155, false, false, false, 1, false, false, false)
                            Text = string.format(Lng.openwardV2, Config.Controls.OpenWardrobe[1])
                            if IsControlJustReleased(0, Config.Controls.OpenWardrobe[2]) then
                                OpenHouseWardrobe()
                            end
                        end
                    end
                end
            end
        end

        if InZone and not NotZone then
            NotZone = true
            -- InZone durumuna girdiğimizde Text değişkeni atanmış olacak
            Config.ShowTextUI(Text, Icon)
        end

        if not InZone and NotZone then
            NotZone = false
            if Config.Target then
                if Targets.Ward[LoginedHouse] then
                    if Config.TargetSystem == 'qb-target' then
                        RemoveBoxZone('Wardrobe'..nearWardrobe)
                        Targets.Ward[LoginedHouse] = nil
                    else
                        RemoveBoxZone(Targets.Ward[LoginedHouse])
                        Targets.Ward[LoginedHouse] = nil
                    end
                end
            end
            -- InZone durumundan çıktığımızda Text değişkeni nil olarak atanmış olacak
            Config.HideTextUI()
        end
        Citizen.Wait(Sleep)
    end
end

function StashArea()
    local NotZone = false 
    local Text = nil 
    local Icon = 'fa-solid fa-hand'
    while true do
        local Sleep = 2000
        if Started and LoginedHouse == 0 then
            local ped = PlayerPedId()
            local pedCoord = GetEntityCoords(ped)
            local Options = {}
            local InZone = false 
            local nearHouse = ThreadClosestHouse()
            local houseData = Config.Houses[nearHouse]
            if houseData ~= nil then
                if houseData.coords.stashes ~= nil and next(houseData.coords.stashes) ~= nil then
                    for stashNo, stashData in pairs(houseData.coords.stashes) do
                        local stashCoord = vec3(stashData.coord.x, stashData.coord.y, stashData.coord.z)
                        if houseData.main == 'noselected' then
                            if #(stashCoord - pedCoord) <= 1.5 then
                                Sleep = 1
                                InZone = true 
                                nearStash = stashNo
                                if Config.Target then
                                    Text = string.format(Lng.useTargetStash, stashData.name)

                                    if not Config.MetaDataSystem then
                                        if Config.TargetSystem == 'qb-target' then
                                            Options[#Options+1] = {
                                                icon = "fa-solid fa-lock",
                                                label = string.format(Lng.toggleHouseStashLock, stashData.name),
                                                action = function()
                                                    if Started then
                                                        ToggleHouseStashLock(houseData.hcode, stashNo)
                                                    end
                                                end
                                            }
                                        else
                                            Options[#Options+1] = {
                                                icon = "fa-solid fa-lock",
                                                label = string.format(Lng.toggleHouseStashLock, stashData.name),
                                                onSelect = function()
                                                    if Started then
                                                        ToggleHouseStashLock(houseData.hcode, stashNo)
                                                    end
                                                end
                                            }
                                        end
                                    end

                                    if stashData.Lock == false then
                                        if Config.TargetSystem == 'qb-target' then
                                            Options[#Options+1] = {
                                                icon = "fa-solid fa-box",
                                                label = string.format(Lng.openStashString, stashNo),
                                                action = function()
                                                    if Started then
                                                        OpenHouseStash(houseData.hcode, stashNo)
                                                    end
                                                end
                                            }
                                        else
                                            Options[#Options+1] = {
                                                icon = "fa-solid fa-box",
                                                label = string.format(Lng.openStashString, stashNo),
                                                onSelect = function()
                                                    if Started then
                                                        OpenHouseStash(houseData.hcode, stashNo)
                                                    end
                                                end
                                            }
                                        end
                                    end

                                    if not Targets.Stash[nearHouse..'_'..stashNo] then
                                        if Config.TargetSystem == 'qb-target' then
                                            AddBoxZone(nearHouse..'_'..stashNo, stashCoord, Options, Config.Distance)
                                        else
                                            if stashCoord ~= nil and next(Options) ~= nil then
                                                Targets.Stash[nearHouse..'_'..stashNo] = exports.ox_target:addBoxZone({
                                                    coords = stashCoord,
                                                    size = vector3(2.0, 2.0, 2.0),
                                                    drawSprite = true,
                                                    options = Options
                                                })
                                            end
                                        end
                                    end
                                else
                                    if not Config.MetaDataSystem then
                                        if IsControlJustReleased(0, Config.Controls.OpenStashLock[2]) then
                                            ToggleHouseStashLock(houseData.hcode, stashNo)
                                        end

                                        if stashData.Lock then
                                            Text = string.format(Lng.stashLockedInfo, Config.Controls.OpenStashLock[1], stashData.name)
                                        else
                                            Text = string.format(Lng.stashunLockedInfo, Config.Controls.OpenStashLock[1], stashData.name, Config.Controls.OpenStash[1])
                                            if IsControlJustReleased(0, Config.Controls.OpenStash[2]) then
                                                OpenHouseStash(houseData.hcode, stashNo)
                                            end
                                        end
                                        
                                    else
                                        if stashData.Lock then
                                            Text = string.format(Lng.stashLockedInfo, Lng.useHouseKey, stashData.name)
                                        else
                                            Text = string.format(Lng.stashunLockedInfo, Lng.useHouseKey, stashData.name, Config.Controls.OpenStash[1])
                                            if IsControlJustReleased(0, Config.Controls.OpenStash[2]) then
                                                OpenHouseStash(houseData.hcode, stashNo)
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end

            if InZone and not NotZone then
                NotZone = true
                Config.ShowTextUI(Text, Icon)
            end
    
            if not InZone and NotZone then
                NotZone = false
                if Config.Target then
                    if Config.TargetSystem == 'qb-target' then
                        RemoveBoxZone(nearHouse..'_'..nearStash)
                    else
                        if Targets.Stash[nearHouse..'_'..nearStash] ~= false then
                            RemoveBoxZone(Targets.Stash[nearHouse..'_'..nearStash])
                        end
                    end
                end
                Config.HideTextUI()
            end
        end
        Citizen.Wait(Sleep)
    end
end

SetupHouseTargets = function()
    local Text = nil
    local Icon = 'fa-solid fa-lock'
    local NotZone = false
    while true do
        local Sleep = 2000
        if LoginedHouse > 0 then
            local houseData = Config.Houses[LoginedHouse] 
            local InZone = false
            local ped = PlayerPedId()
            local Options = {}
            local pedCoord = GetEntityCoords(ped)
            for stashNo, stashData in pairs(houseData.coords.stashes) do
                local stashArea = vec3(stashData.coord.x, stashData.coord.y, stashData.coord.z)
                if #(pedCoord - stashArea) <= 2.0 then
                    Sleep = 1
                    InZone = true 
                    nearStash = stashNo
                    Text = string.format(Lng.useTargetForStash, stashData.name)
                    if Config.Target then
                        if not Config.MetaDataSystem then
                            if Config.TargetSystem == 'qb-target' then
                                Options[#Options+1] = {
                                    icon = "fa-solid fa-home",
                                    label = string.format(Lng.toggleHouseStashLock, stashData.name),
                                    action = function()
                                        if Started then
                                            ToggleHouseStashLock(houseData.hcode, stashNo)
                                        end
                                    end
                                }
                            else
                                Options[#Options+1] = {
                                    icon = "fa-solid fa-home",
                                    label = string.format(Lng.toggleHouseStashLock, stashData.name),
                                    onSelect = function()
                                        if Started then
                                            ToggleHouseStashLock(houseData.hcode, stashNo)
                                        end
                                    end
                                }
                            end
                        end

                        if Config.TargetSystem == 'qb-target' then
                            Options[#Options+1] = {
                                icon = "fa-solid fa-box",
                                label = string.format(Lng.openStashString, stashNo),
                                action = function()
                                    if Started then
                                        if stashData.Lock then
                                            return Config.Notification({title = Lng.error, text = Lng.stashIsLocked, type = 'error'})
                                        end
                                        
                                        OpenHouseStash(houseData.hcode, stashNo)
                                    end
                                end
                            }
                        else
                            Options[#Options+1] = {
                                icon = "fa-solid fa-box",
                                label = string.format(Lng.openStashString, stashNo),
                                onSelect = function()
                                    if Started then
                                        if stashData.Lock then
                                            return Config.Notification({title = Lng.error, text = Lng.stashIsLocked, type = 'error'})
                                        end
                                        
                                        OpenHouseStash(houseData.hcode, stashNo)
                                    end
                                end
                            }
                        end

                        if not Targets.TpStashes[LoginedHouse] then
                            Targets.TpStashes[LoginedHouse] = true
                            if Config.TargetSystem == 'qb-target' then
                                AddBoxZone('Stash_'..LoginedHouse..'_'..stashNo, stashData.coord, Options, 2.0)
                            else
                                Targets.TpStashes[LoginedHouse] = exports.ox_target:addBoxZone({
                                    coords = stashData.coord,
                                    size = vector3(2.0, 2.0, 2.0),
                                    drawSprite = true,
                                    options = Options
                                })
                            end
                        end
                    else
                        if not Config.MetaDataSystem then
                            if IsControlJustReleased(0, Config.Controls.OpenStashLock[2]) then
                                ToggleHouseStashLock(houseData.hcode, stashNo)
                            end

                            if stashData.Lock then
                                Text = string.format(Lng.stashLockedInfo, Config.Controls.OpenStashLock[1], stashData.name)
                            else
                                Text = string.format(Lng.stashunLockedInfo, Config.Controls.OpenStashLock[1], stashData.name, Config.Controls.OpenStash[1])
                                if IsControlJustReleased(0, Config.Controls.OpenStash[2]) then
                                    OpenHouseStash(houseData.hcode, stashNo)
                                end
                            end
                            
                        else
                            if stashData.Lock then
                                Text = string.format(Lng.stashLockedInfo, Lng.useHouseKey, stashData.name)
                            else
                                if not Config.Target then
                                    Text = string.format(Lng.stashunLockedInfo, Lng.useHouseKey, stashData.name, Config.Controls.OpenStash[1])
                                else
                                    Text = string.format(Lng.stashunLockedInfo, Lng.useHouseKey, stashData.name, Lng.useTargetForStash)
                                end
                                if IsControlJustReleased(0, Config.Controls.OpenStash[2]) then
                                    OpenHouseStash(houseData.hcode, stashNo)
                                end
                            end
                        end
                    end
                end
            end

            if InZone and not NotZone then
                NotZone = true
                Config.ShowTextUI(Text, Icon)
            end

            if not InZone and NotZone then
                NotZone = false
                if Config.Target then
                    if Targets.TpStashes[LoginedHouse] then
                        if Config.TargetSystem == 'qb-target' then
                            RemoveBoxZone('Stash_'..LoginedHouse..'_'..nearStash)
                        else
                            RemoveBoxZone(Targets.TpStashes[LoginedHouse])
                        end
                    end
                end
                Config.HideTextUI()
            end
        end

        Citizen.Wait(Sleep)
    end
end

SetupManagePad = function()
    if not Config.Target then return end
    if LoginedHouse > 0 then
        local houseData = Config.Houses[LoginedHouse]
        local houseTheme = Config.HouseThemes[houseData.main]
        local Options = {}
        if Config.TargetSystem == 'qb-target' then
            Options[#Options+1] = {
                icon = 'fa-solid fa-house',
                label = string.format(Lng.openManagement, houseData.name), 
                action = function()
                    OpenHouseManagementMenu(LoginedHouse)
                end,                                 
            }
        else
            Options[#Options+1] = {
                name = 'openmanage'..LoginedHouse,
                icon = 'fa-solid fa-house',
                label = string.format(Lng.openManagement, houseData.name), 
                onSelect = function()
                    OpenHouseManagementMenu(LoginedHouse)
                end
            }
        end

        if not Targets.Manage[LoginedHouse] then
            AddModelTarget(houseTheme.ManageMenuItem, Options, 2.0)
            Targets.Manage[LoginedHouse] = true
        end
    end
end

SetupHouseOutThread = function()
    local NotZone = false 
    local Text = nil 
    local Icon = 'fa-solid fa-eye'
    while true do
        local Sleep = 2000
        if LoginedHouse > 0 then
            local ped = PlayerPedId()
            local InZone = false
            local pedCoord = GetEntityCoords(ped) 
            local Options = {}
            local house = Config.Houses[LoginedHouse]
            local houseTheme = Config.HouseThemes[house.main]
            if houseTheme ~= nil then
                houseTheme.vec3 = vec3(houseTheme.ExitCoord.x, houseTheme.ExitCoord.y, houseTheme.ExitCoord.z)
                if #(pedCoord - houseTheme.vec3) <= 2.0 then
                    Sleep = 1
                    InZone = true
                    if Config.Target then
                        if not Config.MetaDataSystem then
                            Text = Lng.useTarget
                        else
                            Text = Lng.useTargetAndKey
                        end

                        if Config.TargetSystem == 'qb-target' then
                            Options[#Options+1] = {
                                icon = 'fa-solid fa-house',
                                label = string.format(Lng.leaveHouse, house.name), 
                                action = function()
                                    LeaveHouse(LoginedHouse)
                                end     
                            }
                        else
                            Options[#Options+1] = {
                                name = 'secpad_vltopen2',
                                icon = 'fa-solid fa-house',
                                label = string.format(Lng.leaveHouse, house.name), 
                                onSelect = function()
                                    LeaveHouse(LoginedHouse)
                                end
                            }
                        end

                        if not Config.MetaDataSystem then
                            if Config.TargetSystem == 'qb-target' then
                                Options[#Options+1] = {
                                    icon = 'fa-solid fa-house',
                                    label = string.format(Lng.openHouseLockText, house.name, 1),
                                    action = function(entity)
                                        OpenTeleportHouseDoorLock(LoginedHouse, 1)
                                    end,                                 
                                }
                            else
                                Options[#Options+1] = {
                                    name = 'secpad_vltopen2',
                                    icon = 'fa-solid fa-house',
                                    label = string.format(Lng.openHouseLockText, house.name, 1),
                                    onSelect = function()
                                        OpenTeleportHouseDoorLock(LoginedHouse, 1)
                                    end
                                }
                            end
                        end

                        if not Targets.OutPart[LoginedHouse] then
                            if Config.TargetSystem == 'qb-target' then
                                AddBoxZone('OutHouse_'..LoginedHouse, houseTheme.vec3, Options, 2.0)
                            else
                                Targets.OutPart[LoginedHouse] = exports.ox_target:addBoxZone({
                                    coords = houseTheme.vec3,
                                    size = vector3(2.0, 2.0, 2.0),
                                    drawSprite = true,
                                    options = Options
                                })
                            end
                        end
                    else
                        if Config.MetaDataSystem == false then
                            DrawMarker(20, houseTheme.vec3.x, houseTheme.vec3.y, houseTheme.vec3.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.3, 0.15, 255, 255, 255, 155, false, false, false, 1, false, false, false)
                            Text = string.format(Lng.leaveHouseHelper, Config.Controls.LeaveHouse[1], Config.Controls.OpenHouseLock[1])

                            if IsControlJustReleased(0, Config.Controls.LeaveHouse[2]) then
                                if not house.coords.doors[1].Lock then
                                    LeaveHouse(LoginedHouse)
                                else
                                    Config.Notification({title = Lng.error, text = Lng.doorLockedBro, type = 'error'})
                                end
                            end

                            if IsControlJustReleased(0, Config.Controls.OpenHouseLock[2]) then
                                OpenTeleportHouseDoorLock(LoginedHouse, 1)
                            end
                        else
                            DrawMarker(20, houseTheme.vec3.x, houseTheme.vec3.y, houseTheme.vec3.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.3, 0.15, 255, 255, 255, 155, false, false, false, 1, false, false, false)
                            Text = string.format(Lng.leaveHouseHelpv2, Config.Controls.LeaveHouse[1])
                            if IsControlJustReleased(0, Config.Controls.LeaveHouse[2]) then
                                if not house.coords.doors[1].Lock then
                                    LeaveHouse(LoginedHouse)
                                else
                                    Config.Notification({title = Lng.error, text = Lng.doorLockedBro, type = 'error'})
                                end
                            end
                        end
                    end
                end

                if InZone and not NotZone then
                    NotZone = true
                    Config.ShowTextUI(Text, Icon)
                end
        
                if not InZone and NotZone then
                    NotZone = false
                    if Config.Target then
                        if Targets.OutPart[LoginedHouse] then
                            if Config.TargetSystem == 'qb-target' then
                                RemoveBoxZone('OutHouse_'..LoginedHouse)
                            else
                                RemoveBoxZone(Targets.OutPart[LoginedHouse])
                                Targets.OutPart[LoginedHouse] = nil
                            end
                        end
                    end
                    
                    Config.HideTextUI()
                end
            end
        end

        Citizen.Wait(Sleep)
    end
end

local function CheckKeyMakerArea()
    local NotZone = false 
    local Text = nil 
    local Icon = 'fa-solid fa-key'
    local showed = false 
    while true do
        local Sleep = 3000
        local InZone = false
        if Config.KeyMakerState and Config.MetaDataSystem then
            local Options = {}
            local pedCoord = GetEntityCoords(PlayerPedId()) 
            for k,v in pairs(Config.KeyMakerInfos) do
                local diff = #(pedCoord - vec3(v.Coords.x, v.Coords.y, v.Coords.z))
                if diff <= 2.0 then
                    Sleep = 1
                    InZone = true
                    if Config.Target then
                        Text = Lng.useTarget
                        if Config.TargetSystem == 'qb-target' then
                            Options[#Options+1] = {
                                name = 'keymaker',
                                icon = 'fa-solid fa-key',
                                label = Lng.copyKeyHouse,
                                action = function()
                                    OpenLockSmith()
                                end
                            }
                        else
                            Options[#Options+1] = {
                                name = 'keymaker',
                                icon = 'fa-solid fa-key',
                                label = Lng.copyKeyHouse,
                                onSelect = function()
                                    OpenLockSmith()
                                end
                            }
                        end

                        if Targets.Locksmith == nil then
                            if Config.TargetSystem == 'qb-target' then
                                AddBoxZone('LockSmith', vec3(v.Coords.x, v.Coords.y, v.Coords.z), Options, 2.0)
                            else
                                Targets.Locksmith = exports.ox_target:addBoxZone({
                                    coords = vec3(v.Coords.x, v.Coords.y, v.Coords.z),
                                    size = vector3(2.0, 2.0, 2.0),
                                    drawSprite = true,
                                    options = Options
                                })
                            end
                        end
                    else
                        DrawMarker(20, v.Coords.x, v.Coords.y, v.Coords.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.3, 0.15, 255, 255, 255, 155, false, false, false, 1, false, false, false)
                        Text = string.format(Lng.openLockSmith, Config.Controls.LockSmith[1])
                        if IsControlJustReleased(0, Config.Controls.LockSmith[2]) then
                            OpenLockSmith()
                        end
                    end
                end
            end
        end

        if InZone and not NotZone then
            NotZone = true
            if not showed then
                showed = true
                Config.ShowTextUI(Text, Icon)
            end
        end

        if not InZone and NotZone then
            NotZone = false
            showed = false
            Config.HideTextUI()
            if Config.Target then
                if Config.TargetSystem == 'qb-target' then
                    RemoveBoxZone('LockSmith')
                    Targets.Locksmith = nil
                else
                    RemoveBoxZone(Targets.Locksmith)
                    Targets.Locksmith = nil
                end
            end
        end

        Citizen.Wait(Sleep)
    end
end

Citizen.CreateThread(IsPedAnyHouseArea)
Citizen.CreateThread(GetHouseArea)
Citizen.CreateThread(Location)
Citizen.CreateThread(HouseGarage)
Citizen.CreateThread(SetupHouseOutThread)
Citizen.CreateThread(OutOfGarage)
Citizen.CreateThread(StashArea)
Citizen.CreateThread(WardrobeArea)
Citizen.CreateThread(SetupHouseTargets)
Citizen.CreateThread(CheckKeyMakerArea)
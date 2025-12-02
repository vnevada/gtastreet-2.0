Resmon = exports["0r_lib"]:GetCoreObject()
Inventory = {}
Locksmith = nil
OpenedUI = false 
NewPed = nil 
Fevri = true
OpenedManagement = false
inputType = nil
EditorCoord = nil
SpecialVehicle = nil
CoorEditor = false 
Blips = {}
openedReal = false
peds = {}
PlayerInHouseCheck = 0
cameraAccess = false
Robbery = {}
DoorStateV = nil
ILockPickedHouse = false
Knocked = false
tempBlips = {}
blipState = Config.HouseBlipsDefault
LoadedVehicles = false
islemYapilacakKapi = 0
LoginedHouse = 0
LoginedHouseGarage = 0
ObjectList = {}
HouseFurnitures = {}
pDataV = {}
Targets = {Doors = {}, Areas = {}, Stash = {}, NoTp = {}, TpStashes = {}, TpWardrobes = {}, Manage = {}, OutPart = {}, Ward = {}}
furnitureChecked = {}
vehicleOuted = false
LoadedFurnitures = {}
ManagedHouse = 0
entityCountDoor = 1
nearWardrobe = 0
AddedDoors = {}
FurnitureData = {}
Requests = {}
AddedGarageTargets = {}
AreaS = 0
EditedHouseCode = nil
isLoggedIn = false
HouseEditorMode = false
MyDreamObject = nil
SpawnedObjects = {}
MyDreamModel = nil
SelectedHouse = nil
LoginedHouseGarage = 0
PlayerInGarage = false
nearStash = 0
RequesterSource = 0
local cam = nil
RealestateAccess = nil
SpawnedGarageVehicles = {}
SelectedType = nil
createdObject = false
HaneMapsProps = {`hn_mrp_h1_office_desk`}
AddedTarget = {}
AddedClothingTarget = {}
CoordEditorPhoto = false
Loaded = false
YSKBool = false
AddedTargetManagement = {}
ZonesBro = {}
Coords = {}
Clothing = {}
Clothing.custom = true
AddedStashTarget = {}
Coords.doors = {}
Coords.stashes = {}
New = {doors = {}, stash = {}, wardrobe = {}}
local CoordType = 'stassh'
localStreet = nil 
Inventory.custom = true
Started = false
PlayerData = {}
Lng = Config.Lang[Config.Locale]
ZoneAll = {}
closestHouseId = nil
shortestDistance = nil

local function StartClient()
    Wait(1000)
    TriggerScreenblurFadeOut(1)
    DoScreenFadeIn(200)
    while true  do
    Citizen.Wait(1)	 
        if NetworkIsPlayerActive(PlayerId()) then
            TriggerServerEvent('0R:Houses:RequestServerData')
        end
        break
    end
end

if GetResourceState('ox_inventory') ~= 'missing' then
	Inventory.ox = true
    Inventory.name = 'Ox Inventory'
    Inventory.custom = false
end

if GetResourceState('bp_inventory') ~= 'missing' then
    Inventory.bp = true
    Inventory.name = 'BP Inventory'
    Inventory.custom = false
end

if GetResourceState('qb-inventory') ~= 'missing' then
	Inventory.qb = true
    Inventory.name = 'QBCore Inventory'
    Inventory.custom = false
end

if GetResourceState('inventory') ~= 'missing' then
	Inventory.chezza = true
    Inventory.name = 'Chezza Inventory'
    Inventory.custom = false
end

if GetResourceState('tgiann-inventory') ~= 'missing' then
	Inventory.tgiann = true
    Inventory.name = 'TGIANN Inventory'
    Inventory.custom = false
end

if GetResourceState('core_inventory') ~= 'missing' then
	Inventory.core = true
    Inventory.name = 'Core Inventory'
    Inventory.custom = false
end

if GetResourceState('qs-inventory') ~= 'missing' then
	Inventory.qs = true
    Inventory.name = 'Quasar Inventory'
    Inventory.custom = false
end

if GetResourceState('lj-inventory') ~= 'missing' then
	Inventory.lj = true
    Inventory.name = 'LJ Inventory'
    Inventory.custom = false
end

if GetResourceState('pa-inventory') ~= 'missing' then
	Inventory.pa = true
    Inventory.name = 'PA Inventory'
    Inventory.custom = false
end

if GetResourceState('origen_inventory') ~= 'missing' then
	Inventory.origen = true
    Inventory.name = 'Origen Inventory'
    Inventory.custom = false
end

if GetResourceState('origen_inventory') ~= 'missing' then
	Inventory.origen = true
    Inventory.name = 'Origen Inventory'
    Inventory.custom = false
end

if GetResourceState('ps-inventory') ~= 'missing' then
	Inventory.ps  = true
    Inventory.name = 'PS Inventory'
    Inventory.custom = false
end

if GetResourceState('codem-inventory') ~= 'missing' then
	Inventory.codem  = true
    Inventory.name = 'Codem Inventory'
    Inventory.custom = false
end

if GetResourceState('ls-inventory') ~= 'missing' then
	Inventory.LSInventory = true
    Inventory.name = 'LS Inventory'
    Inventory.custom = false
end

if GetResourceState('qb-clothing') ~= 'missing' then
	Clothing.qb = true
    Clothing.custom = false
end

ChangeDoorStatus = function(x, room, conclusion, no, id)
    Animation_2()
    if x == 1 then
        Config.Notification({title = Lng.error, text = string.format(Lng.lockedDoor, no, Config.Houses[id].name), type = 'error'})
        Text = string.format(Lng.unLockBro, Config.Controls.OpenHouseLock[1], no)
        Text2 = string.format(Lng.unLockBro, Lng.useHouseKey, no)
    else
        Config.Notification({title = Lng.successfull, text = string.format(Lng.unlockedDoor, no, Config.Houses[id].name), type = 'success'})
        Text = string.format(Lng.LockBro, Config.Controls.OpenHouseLock[1], no)
        Text2 = string.format(Lng.LockBro, Lng.useHouseKey, no)
    end

    if not Config.MetaDataSystem and not Config.Target then
        Config.ShowTextUI(Text, 'fa-solid fa-lock')
    end

    if Config.MetaDataSystem and not Config.Target then
        Config.ShowTextUI(Text2, 'fa-solid fa-lock')
    end

    TriggerServerEvent('0R:Houses:Server:ChangeHouseDoorStatus', room, x, conclusion)
end

OpenTeleportHouseDoorLock = function(house, door)
    Config.Houses[house].coords.doors[door].Lock = not Config.Houses[house].coords.doors[door].Lock 
    Animation_2()
    if Config.Houses[house].coords.doors[door].Lock then
        Config.Notification({title = Lng.error, text = string.format(Lng.lockedDoor, door, Config.Houses[house].name), type = 'error'})
        Text = string.format(Lng.unLockBro, Config.Controls.OpenHouseLock[1], door)
        Text2 = string.format(Lng.unLockBro, Lng.useHouseKey, door)
    else
        Config.Notification({title = Lng.successfull, text = string.format(Lng.unlockedDoor, door, Config.Houses[house].name), type = 'success'})
        Text = string.format(Lng.LockBro, Config.Controls.OpenHouseLock[1], door)
        Text2 = string.format(Lng.LockBro, Lng.useHouseKey, door)
    end

    if LoginedHouse > 0 or LoginedHouseGarage > 0 then
        Text = string.format(Lng.leaveHouseHelper, Config.Controls.LeaveHouse[1], Config.Controls.OpenHouseLock[1])
    end

    if not Config.MetaDataSystem and not Config.Target then
        Config.ShowTextUI(Text, 'fa-solid fa-lock')
    end

    if Config.MetaDataSystem and not Config.Target then
        Config.ShowTextUI(Text2, 'fa-solid fa-lock')
    end

    TriggerServerEvent('0R:House:Update:DoorLock', house, door, Config.Houses[house].coords.doors[door].Lock)
    if Config.Target or Config.MetaDataSystem then
        GetHouseArea()
    end
end

if GetResourceState('qb-inventory') ~= 'missing' then
    Inventory.qb = true 
    Inventory.custom = false
end

GetRealEstateFromRCode = function(rcode)
    local rcodeV = nil 

    for k,v in pairs(Config.RealEstates) do
        if v.rcode == rcode then
            rcodeV = k
        end
    end

    return rcodeV
end

RegisterNUICallback('EditRealEstate', function(data, cb)
    local id = GetRealEstateFromRCode(data.rcode) 
    local real = Config.RealEstates[id]
    if real.access ~= 'none' and real.access ~= nil then
        real.text = 'vector3('..real.access.x..', '..real.access.y..', '..real.access.z..')'
    else
        real.text = 'None'
    end
    cb(Config.RealEstates[id])
end)

RegisterNUICallback('UpdatedThemeHouse', function(data)
    Resmon.Lib.Callback.Client('0R:Houses:Server:UpdateHouseTheme', function(cb)
        if cb then
            Config.Notification({title = Lng.successfull, text = string.format(Lng.updatedHouseTheme, data.newtheme), type = 'success'})
        end
    end, data)
end)

RegisterNUICallback('DeleteHouse', function(data, cb)
    local id = GetHouseIdFromHCode(data.hcode)
    local name = Config.Houses[id].name
    Resmon.Lib.Callback.Client('0R:Houses:Server:DeleteHouse', function(callback)
        if callback then
            Config.Notification({title = Lng.successfull, text = string.format(Lng["deletedHouse"], name), type = 'error'})
            cb(Config.Houses)
        end
    end, data)
end)

RegisterNUICallback('ResetHouseFurniture', function(data)
    Resmon.Lib.Callback.Client('0R:Houses:Client:ResetFurnitures', function(cb)
        if cb then
            Config.Notification({title = Lng.successfull, text = Lng["removedFurnitures"], type = 'success'})
        else
            Config.Notification({title = Lng.error, text = Lng["noFurniture"], type = 'error'})
        end
    end, data)
end)

RegisterNUICallback('GetActivePlayers', function(data, cb)
    local id = GetHouseIdFromHCode(data.hcode)
    local datafex = {}
    Resmon.Lib.Callback.Client('0R:Houses:Client:GetActivePlayers', function(cba)
        datafex.cba = cba
        datafex.name = Config.Houses[id].name
        cb(datafex)
    end, id)
end)

RegisterNUICallback('SaveEditHouse', function(data)
    if data.price ~= '' and data.name ~= '' and data.discount ~= '' then
        if tonumber(data.discount) <= 100 and tonumber(data.discount) >= 0 then
            Resmon.Lib.Callback.Client('0R:Houses:Client:HouseSettings', function(cb)
                if cb then
                    DoorDataLoad()
                    New = {doors = {}, stash = {}, wardrobe = {}}
                    Config.Notification({title = Lng.successfull, text = Lng["houseUpdated"], type = 'success'})
                end
            end, data, New)
        else
            Config.Notification({title = Lng.error, text = Lng["discountError"], type = 'error'})
        end
    else
        Config.Notification({title = Lng.error, text = Lng.emptyInput, type = 'error'})
    end
end)

RegisterNUICallback('SetHouseOwner', function(data, cb)
    local House = GetHouseIdFromHCode(data.hcode)
    Resmon.Lib.Callback.Client('0R:Houses:Server:UpdateHouseOwner', function(cbx)
        if cbx then
            if data.type == 'houseHost' or data.type == 'transfer' then
                Config.Notification({title = Lng.successfull, text = string.format(Lng["youTransferedOwnership"], data.source, cbx), type = 'success'})
            else
                Config.Notification({title = Lng.successfull, text = string.format(Lng["updatedTenant"], data.source, cbx), type = 'success'})
            end
            if data.type == 'transfer' then
                TriggerScreenblurFadeOut(100)
                SetNuiFocus(0, 0)

            end
            cb(Config.Houses[House])
        else 
            Config.Notification({title = Lng.error, text = Lng["notSame"], type = 'error'})
            cb('olmaz')
        end
    end, data)
end)

RegisterNUICallback('SetBlur', function()
    TriggerScreenblurFadeOut(100)
end)

function activateCamera()
    local playerPed = PlayerPedId()
    local px, py, pz = table.unpack(GetEntityCoords(playerPed, false))
    local camX, camY, camZ = px, py - 5, pz + 2

    cam = CreateCamWithParams("DEFAULT_SCRIPTED_CAMERA", camX, camY, camZ, 0.0, 0.0, 0.0, 90.00, false, 0)
    PointCamAtCoord(cam, px, py, pz + 0.5) -- Oyuncunun ortasına odaklanır
    SetCamActive(cam, true)
    RenderScriptCams(true, false, 0, true, true)
end


function disableCamera()
    RenderScriptCams(false, false, 0, true, true)
    SetCamActive(cam, false)
    DestroyCam(cam, false)
    cam = nil
end

RegisterNUICallback('CreateUnrealObject', function(data)
    if MyDreamObject ~= nil then
        if DoesEntityExist(MyDreamObject) then
            DeleteEntity(MyDreamObject)
        end
    end

    local theModel = joaat(data.hash)
    local ped = PlayerPedId()
    local pedCoord = GetEntityCoords(ped)
    RequestModel(theModel)
    while not HasModelLoaded(theModel) do
        Wait(0)
    end

    local offset = GetOffsetFromEntityInWorldCoords(ped, 0, 1.0, 0)

    MyDreamModel = data.hash
    MyDreamObject = CreateObject(theModel, offset.x, offset.y, offset.z, false, false, true)
    -- SetEntityAlpha(MyDreamObject, 90, false)
    SetEntityHeading(MyDreamObject, GetEntityHeading(ped))
    table.insert(SpawnedObjects, MyDreamObject)
end)

RegisterNUICallback('SetEditCoord', function(data)
    SetNuiFocus(false, false)
    local Fevri = false
    if data.type == 'obje' then
        local id = tonumber(data.door)
        ToggleEntityFreeView(false)

        Fevri = true
        while Fevri do
            if IsControlJustReleased(0, Config.Controls.SetCoord) then
                SendNUIMessage({
                    type = 'SetEditValue',
                    data = entityHash,
                    door = entityCountDoor     
                })

                New.doors[id] = {coord = entityCoord, hash = entityHash}    
                ToggleEntityFreeView()
                SetNuiFocus(true, true)
                MLOEditor = false
                Fevri = false
            end
            Citizen.Wait(1)
        end
    elseif data.type == 'access' then
        Fevri = true
        while Fevri do
            local ped = PlayerPedId()
            local pedCoord = GetEntityCoords(ped) 
    
            local lineStart = vector3(pedCoord.x, pedCoord.y, pedCoord.z - 1.0)
            local lineEnd = vector3(pedCoord.x, pedCoord.y, pedCoord.z + 10.0)
            
            DrawLine(lineStart.x, lineStart.y, lineStart.z, lineEnd.x, lineEnd.y, lineEnd.z, 255, 255, 255, 255)
    
            if IsControlJustReleased(0, Config.Controls.SetCoord) then 
                RealestateAccess = pedCoord
                SendNUIMessage({
                    type = 'SetEditValue2',
                    data = 'vector3('..pedCoord.x..','..pedCoord.y..','..pedCoord.z..')',
                    door = entityCountDoor
                })
                SetNuiFocus(true, true)
                Fevri = false
            end
    
            Citizen.Wait(1)
        end
    else  
        Fevri = true
        while Fevri do
            local ped = PlayerPedId()
            local pedCoord = GetEntityCoords(ped) 
    
            local lineStart = vector3(pedCoord.x, pedCoord.y, pedCoord.z - 1.0)
            local lineEnd = vector3(pedCoord.x, pedCoord.y, pedCoord.z + 10.0)
            
            DrawLine(lineStart.x, lineStart.y, lineStart.z, lineEnd.x, lineEnd.y, lineEnd.z, 255, 255, 255, 255)
    
            if IsControlJustReleased(0, Config.Controls.SetCoord) then 
                New[data.type][tonumber(data.door)] = pedCoord
                SendNUIMessage({
                    type = 'SetEditValue',
                    data = 'vector3('..pedCoord.x..','..pedCoord.y..','..pedCoord.z..')',
                    door = entityCountDoor
                })
                SetNuiFocus(true, true)
                Fevri = false
            end
    
            Citizen.Wait(1)
        end
    end
end)

RegisterNUICallback('RemoveEdit', function(data)
    New[data.type][tonumber(data.door)] = false
end)

GetThemeByName = function(theme)
    return Config.HouseThemes[theme]
end

GetHouseIdFromHCode = function(hcode)
    local id = 0 

    for k,v in pairs(Config.Houses) do
        if v.hcode == hcode then
            id = k
        end
    end

    return id
end

RegisterNUICallback('GetHouseData', function(data, cb)
    local id = GetHouseIdFromHCode(data.hcode)
    local house = Config.Houses[id]
    cb(house)
end)

function DoorDataLoad()
    Resmon.Lib.Callback.Client('0R:Houses:Server:DoorDataLoad', function(DoorState)
        for k, v in pairs(Config.Houses) do
            if v.main == 'noselected' then
                for DoorNo, Door in pairs(v.coords.doors) do
                    local DoorHash = Door.hash
                    Door.IDHash = k..'_'..DoorNo
                    while IsDoorRegisteredWithSystem(Door.IDHash) do
                        Wait(1)
                        RemoveDoorFromSystem(Door.IDHash)
                    end

                    if not IsDoorRegisteredWithSystem(Door.IDHash) then
                        local doorCoord = vector3(Door.coord.x, Door.coord.y, Door.coord.z)
                        AddDoorToSystem(Door.IDHash, DoorHash, doorCoord.x, doorCoord.y, doorCoord.z, false, false, false)
                        DoorSystemSetDoorState(Door.IDHash, 4, false, false)
                        DoorSystemSetDoorState(Door.IDHash, 1, false, false)
                        if not Config.AutoLock then
                            DoorSystemSetAutomaticRate(Door.IDHash, 10.0, false, false)
                        end
                    else
                        RemoveDoorFromSystem(Door.IDHash)
                    end
                end
            end
        end
    end)
end

RegisterNUICallback('CloseUI', function()
    SetNuiFocus(false, false)
    OpenedUI = false    
    AddedDoors = {}
    Coords.doors = {}
    openedReal = false
    SetEntityVisible(PlayerPedId(), true)
    TriggerScreenblurFadeOut(100)
    disableCamera()
    if MyDreamObject ~= nil then
        DeleteEntity(MyDreamObject)
    end
end)

RegisterNUICallback('SetDoorCoord', function(data)
    SetNuiFocus(false, false)
    islemYapilacakKapi = tonumber(data.door)
    Resmon.Lib.ShowNotify(Lng.setEnterCoord, 'success')
    ToggleCoordEditor()
end)

TheEditor = function()
    while TheEditorV do
        local myPed = PlayerPedId()
        local myPedCoord = GetEntityCoords(myPed)

        if IsControlJustReleased(0, Config.Controls.SetCoord) then
            SendCoordInput(myPedCoord)
            TheEditorV = false 
        end

        Citizen.Wait(1)
    end
end

SendCoordInput = function(EditorCoordV)
    TheEditorV = false 
    SetNuiFocus(true, true)
    if not Coords.doors then 
        Coords.doors = {}
    end
    Coords.doors[#Coords.doors+1] = {coord = {x = EditorCoordV.x, y = EditorCoordV.y, z = EditorCoordV.z}, Lock = true}
    SendNUIMessage({
        type = 'SetCoord',
        door = islemYapilacakKapi,
        coord = 'vector3('..EditorCoordV.x..', '..EditorCoordV.y..','..EditorCoordV.z..')'
    })
end

ToggleCoordEditor = function()
    TheEditorV = true
    TheEditor()
end

RegisterNUICallback('DeleteAddedDoors', function(data)
    if #data > 0 then
        AddedDoors[data.door] = false
    end
end)

RegisterNUICallback('SetDoorHash', function(data)
    SetNuiFocus(false, false)
    ToggleEntityFreeView()

    Fevri = true
    while Fevri == true do
        if IsControlJustReleased(0, 18) then
            entityCountDoor = tonumber(data.door)
            SendNUIMessage({
                type = 'SetValue',
                data = entityHash,
                door = entityCountDoor
            })

            if not Coords.doors then
                Coords.doors = {}
            end
            
            Coords.doors[entityCountDoor] = {coord = entityCoord, hash = entityHash}  
            ToggleEntityFreeView()
            SetNuiFocus(true, true)
            MLOEditor = false
            Fevri = false
        end

        Citizen.Wait(1)
    end
end)


RegisterNUICallback('SetCoordEditor', function(data)
    CoorEditor = true
    SetNuiFocus(false, false)
    CoordType = data.type
    Resmon.Lib.ShowNotify(Lng.stashCoordSetInfo, 'success')
    ForCoorEditor()
end)

FindHouseArea = function(houseid)
    local area = {}
    local real = 0

    for k,v in pairs(Config.RealEstates) do
        for q,s in pairs(v.responsible) do
            if ZoneAll[q].Name == Config.Houses[houseid].address then
                area = v
                real = k
            end
        end
    end

    return area, real
end

-- RegisterCommand('buyscren', function()
--     OpenBuyRentScreen(42)
-- end)

OpenBuyRentScreen = function(HouseId)
    local House = Config.Houses[HouseId]
    if House.owner ~= nil and not House.rentable then return end
    local Theme = 'noselected';
    local pData = Resmon.Lib.GetPlayerData()
    local area, realid = FindHouseArea(HouseId)
    local houseData = Config.Houses[HouseId]
    local interior = GetInteriorAtCoords(houseData.coords.stashes[1].coord.x, houseData.coords.stashes[1].coord.y, houseData.coords.stashes[1].coord.z)
    local intCoord, intHash = GetInteriorLocationAndNamehash(interior)
    local furn = false 

    if Config.HousesFurnitureAssets[intHash] then 
        furn = true
    end

    House.id = HouseId

    if houseData.main ~= 'noselected' then
        local themeData = Config.HouseThemes[houseData.main]
        furn = themeData.EmptyIpl            
    end

    if House.main ~= 'noselected' then
        if Config.HouseThemes[House.main].IPLS ~= nil then
            Theme = Config.HouseThemes[House.main]
        end
    end

    local noEmlak = 'No RealEstate'

    if realid ~= 0 then
       noEmlak = Config.RealEstates[realid].job
    end
    
    TriggerScreenblurFadeIn(200)

    SendNUIMessage({
        type = 'BuyOrRent',
        houseData = House,
        features = Config.Features,
        metadata = Config.MetaDataSystem,
        emlak = Config.RealEstate,
        evsatin = Config.PlayersHouseAvailablePurchase,
        furn = furn,
        realid = realid,
        realjob = noEmlak,
        playerCash = pData.cash,
        playerBank = pData.bank,
        lang = Lng,
        area = area.name,
        Theme = Theme
    })

    SetNuiFocus(1, 1)
end

RegisterNUICallback('BuyOrRentHouse', function(data, cb)
    local HouseId = GetHouseIdFromHCode(data.hcode)

    if not data.sozlesme then
        return Config.Notification({title = Lng.error, text = Lng.kabulEtmedin, type = 'error'})
    end

    if Config.Houses[HouseId].main ~= 'noselected' then
        if Config.HouseThemes[Config.Houses[HouseId].main].IPLS ~= nil then
            if data.kiraorbuy == 'buyAll' then
                if data.evIPL == nil then
                    return Config.Notification({title = Lng.error, text = Lng.requirea, type = 'error'})
                end
            end
        end
    end

    local pedShot = GetMugShotBase64(PlayerPedId())
    TriggerServerEvent('0R:Houses:Server:SavePlayerMugShot', pedShot)

    local area = FindHouseArea(HouseId)
    Resmon.Lib.Callback.Client('0R:Houses:BuyOrRentHouse', function(export)
        if export == 'full' then
            Config.Notification({title = Lng.error, text = Lng.baska, type = 'error'})
        elseif export == 'notEnoughMoney' then
            Config.Notification({title = Lng.error, text = Lng.notEnough, type = 'error'})
        elseif export == 'notSame' then
            Config.Notification({title = Lng.error, text = Lng.notSame, type = 'error'})
        elseif export == 'canNotRent' then
            Config.Notification({title = Lng.error, text = Lng.canNotRent, type = 'error'})
        elseif export == 'limitDolu' then
            Config.Notification({title = Lng.error, text = Lng.limitFull, type = 'error'})
        elseif export == 'successRented' then
            Config.Notification({title = Lng.successfull, text = string.format(Lng.rentedBro, Config.Houses[HouseId].name, data.day), type = 'success'})
            cb("success")
            SetNuiFocus(0, 0)
            TriggerScreenblurFadeOut(200)
        elseif export == 'evSahibiYok' then
            Config.Notification({title = Lng.successfull, text = Config.LandLordIsNotHere, type = 'error'})
        elseif export == 'success' then
            cb("success")
            SetNuiFocus(0, 0)
            TriggerScreenblurFadeOut(200)
            Config.Notification({title = Lng.successfull, text = string.format(Lng.buyedHouse, Config.Houses[HouseId].name), type = 'success'})
        end
    end, data)
end)

DisableDefaultFurnitures = function(hid)
    local houseCenterCoord = vec3(Config.Houses[hid].centercoord.x, Config.Houses[hid].centercoord.y, Config.Houses[hid].centercoord.z)
    local interior = GetInteriorAtCoords(houseCenterCoord)
    local interiorName = GetInteriorRoomName(interior)
    local intCoord, intHash = GetInteriorLocationAndNamehash(interior)
    if Config.HousesFurnitureAssets[intHash] then
        if IsValidInterior(interior) then
            for k,v in pairs(Config.HousesFurnitureAssets[intHash]) do
                DisableInteriorProp(interior, v)
            end
            RefreshInterior(interior)
        end
    end
end

EnableDefaultFurnitures = function(hid)
    local houseCenterCoord = vec3(Config.Houses[hid].centercoord.x, Config.Houses[hid].centercoord.y, Config.Houses[hid].centercoord.z)
    local interior = GetInteriorAtCoords(houseCenterCoord)
    local interiorName = GetInteriorRoomName(interior)
    local intCoord, intHash = GetInteriorLocationAndNamehash(interior)
    if Config.HousesFurnitureAssets[intHash] then
        if IsValidInterior(interior) then
            for k,v in pairs(Config.HousesFurnitureAssets[intHash]) do
                EnableInteriorProp(interior, v)
            end
            RefreshInterior(interior)
        end
    end
end

ForCoorEditor = function()
    while CoorEditor do
        local ped = PlayerPedId()
        local pedCoord = GetEntityCoords(ped) 

        local lineStart = vector3(pedCoord.x, pedCoord.y, pedCoord.z - 1.0)
        local lineEnd = vector3(pedCoord.x, pedCoord.y, pedCoord.z + 10.0)
        
        -- Çizgiyi çiz
        DrawLine(lineStart.x, lineStart.y, lineStart.z, lineEnd.x, lineEnd.y, lineEnd.z, 255, 255, 255, 255)

        if IsControlJustReleased(0, Config.Controls.SetCoord) then 
            if CoordType == 'stash' then
                Coords.stashes[1] = {coord = pedCoord, Lock = Config.DefaultStashLock, name = Lng.stashMain, stashWeight = Config.DefaultStashWeight}
            else
                Coords[CoordType] = pedCoord 
            end

            SendNUIMessage({
                type = 'SetCoordNUI',
                coord = 'vector3('..pedCoord.x..','..pedCoord.y..','..pedCoord.z..')'
            })
            SetNuiFocus(true, true)
            CoorEditor = false

        end

        Citizen.Wait(1)
    end
end

RegisterNUICallback('HouseImgTake', function(data)
    inputType = data.input
    SetNuiFocus(false, false)
    SendNUIMessage({
        type = 'OpenPhotoMenu', 
        ready = Lng.readyText,
        text = Lng.readyString
    })
    cameraAccess = true 
    CheckCamera()
end)

CheckCamera = function()
    while cameraAccess do
        if IsControlJustReleased(0, Config.Controls.SetCoord) then
            cameraAccess = false
            ToggleCamera()
        end
        Citizen.Wait(1)
    end
end

HasHouseKey = function(house)
    local has = false
    local PlayerData = Resmon.Lib.GetPlayerData()
    
    if Config.Houses[house].hkeys[PlayerData.identifier] then
        has = true 
    end

    return has
end

LoadAnimDict = function(dict)
    if not DoesAnimDictExist(dict) then
        return
    end

    if not HasAnimDictLoaded(dict) then
        RequestAnimDict(dict)

        while not HasAnimDictLoaded(dict) do
            Wait(10)
        end
    end
end

Animation_2 = function()
    LoadAnimDict("anim@heists@keycard@")
    TaskPlayAnim(PlayerPedId(), "anim@heists@keycard@", "exit", 5.0, 1.0, -1, 16, 0, 0, 0, 0 )
    Wait(400)
    ClearPedTasks(PlayerPedId())
end

LoadAnimDict = function(dict)
    while (not HasAnimDictLoaded(dict)) do
        RequestAnimDict(dict)
        Wait(5)
    end
end

KnockDoor = function(hcode)
    local id = GetHouseIdFromHCode(hcode)
    local pedShot = GetMugShotBase64(PlayerPedId())
    TriggerServerEvent('0R:Houses:Server:SavePlayerMugShot', pedShot)
    if not Knocked then
        Resmon.Lib.Callback.Client('0R:House:KnockDoor', function(export)
            if export then
                Config.Notification({title = Lng.successfull, text = Lng.knocknock, type = 'success'})
            else
                Config.Notification({title = Lng.error, text = Lng.nobodyInHouse, type = 'error'})
            end
        end, id)
    else
        Config.Notification({title = Lng.error, text = Lng.knockedDoor, type = 'error'})
    end
end

Animation = function()
    RequestAnimDict('amb@prop_human_atm@male@enter')
    while not HasAnimDictLoaded('amb@prop_human_atm@male@enter') do
        Wait(0)
    end

    local playerPed = PlayerPedId()

    TaskPlayAnim(playerPed, 'amb@prop_human_atm@male@enter', "enter", 1.0, -1.0, 3000, 1, 1, true, true, true)

    local cardProp = CreateObject(GetHashKey('prop_cs_credit_card'), 0.0, 0.0, 0.0, true, true, true)
    AttachEntityToEntity(cardProp, playerPed, GetPedBoneIndex(playerPed, 57005), 0.11, -0.05, 0.0, -90.0, 0.0, 0.0, true, true, false, true, 1, true)

    Citizen.Wait(3000) -- Animasyon süresi kadar bekle

    DeleteEntity(cardProp)
end

OpenHouseMLOLock = function(HouseIdd, DoorIdd, HouseX, LockPick)
    if LockPick == nil then LockPick = false end
    if not Config.MetaDataSystem and not LockPick then
        local check = HasHouseKey(HouseIdd)
        if not check then return Config.Notification({title = Lng.error, type  = 'error', text = Lng.youDontHaveKey}) end
    end

    local DoorId = HouseIdd..'_'..DoorIdd

    DoorStateV = DoorSystemGetDoorState(DoorId) == 0 and 1 or 0
    ChangeDoorStatus(DoorStateV, HouseX, DoorId, DoorIdd, HouseIdd)
end

RegisterNUICallback('UpdateHouseDataX', function(data, cb)
    local house = GetHouseIdFromHCode(data.hcode)
    cb(Config.Houses[house])
end)

ToggleCamera = function()
    CoordEditorPhoto = true
    TriggerScreenblurFadeOut(1)
    SetNuiFocus(0, 0)
    Citizen.Wait(0)
    CreateMobilePhone(0)
    CellCamActivate(true, true)
    while CoordEditorPhoto do
        Citizen.Wait(0)
        if IsControlJustPressed(1, 177) then -- CANCEL
            DestroyMobilePhone()
            CellCamActivate(false, false)
            LoadImageResource(json.encode({ url = nil }))
            CoordEditorPhoto = false
            break
        elseif IsControlJustPressed(1, 176) then -- TAKE.. PIC
            if Config.FiveManageApiKey and Config.FiveManageApiKey ~= "" then
                TakePhoto()
                CoordEditorPhoto = false   
            else
                print("PLEASE REPLACE TOKEN")
            end
            CoordEditorPhoto = false
        end
    end
end

RegisterCommand('testkibra', function()
    -- First Parameter: Alert Label
    -- Second Parameter: Alert Code Type
    -- Third Parameter: Alert Container Icon // You can search on: https://fontawesome.com/icons
    -- Receivers Parameter: {"police", ambulance"}
    -- Blip Id: https://docs.fivem.net/docs/game-references/blips/
    exports["kibra-dispatch"]:SendAlert("Vehicle Theft", "10-60", "fa-vehicle", {"police"}, blipId)
end)

-- RegisterCommand('housePhoto', function(source, args)
--     local houseID = tonumber(args[1])
--     exports['screenshot-basic']:requestScreenshotUpload('https://0resmon.org/uploads/upload.php', 'files[]', function(data)
--         local resp = json.decode(data)
--         DestroyMobilePhone()
--         CellCamActivate(false, false)
--         TriggerServerEvent('0R:NewHouse:UpdateHousePhoto', houseID, resp[1].attachments[1].proxy_url)
--     end)
-- end)

exports('GetHouses', function()
    return Config.Houses
end)

ToggleHouseStashLock = function(hcode, stashNo)
    local id = GetHouseIdFromHCode(hcode)
    if Config.Houses[id].coords.stashes[stashNo].Lock then Config.Houses[id].coords.stashes[stashNo].Lock = false else Config.Houses[id].coords.stashes[stashNo].Lock = true end

    if Config.Houses[id].coords.stashes[stashNo].Lock then
        Config.Notification({title = Lng.successfull, text = string.format(Lng.lockedStash, stashNo), type = 'error'})
        if Config.MetadataSystem then
            Text = string.format(Lng.stashLockedInfo, Lng.useHouseKey, Config.Houses[id].coords.stashes[stashNo].name)
        else
            Text = string.format(Lng.stashLockedInfo, Lng.useHouseKey, Config.Houses[id].coords.stashes[stashNo].name)
        end
    else
        Config.Notification({title = Lng.successfull, text = string.format(Lng.unlockedStash, stashNo), type = 'success'})
        if not Config.Target then
            Text = string.format(Lng.stashunLockedInfo, Lng.useHouseKey, Config.Houses[id].coords.stashes[stashNo].name, Config.Controls.OpenStash[1])
        else
            Text = string.format(Lng.stashunLockedInfo, Lng.useHouseKey, Config.Houses[id].coords.stashes[stashNo].name, '', Lng.useTargetForStash)
        end
    end

    TriggerServerEvent('0R:Houses:Server:Update:StashLockState', hcode, stashNo, Config.Houses[id].coords.stashes[stashNo].Lock)

    Config.ShowTextUI(Text, 'fa-solid fa-box')
    if Config.Target then
        if Config.TargetSystem == 'qb-target' then
            RemoveBoxZone(id..'_'..stashNo)
        else
            if Config.Houses[id].main ~= 'noselected' then
                RemoveBoxZone(Targets.TpStashes[LoginedHouse])
                Targets.TpStashes[LoginedHouse] = false
            else
                if Targets.Stash[id..'_'..stashNo] then
                    RemoveBoxZone(Targets.Stash[id..'_'..stashNo])
                    Targets.Stash[id..'_'..stashNo] = false
                end
            end
        end
    end
end

function OpenHouseStash(hcode, stashNo)
    local id = GetHouseIdFromHCode(hcode)
    local stashData = Config.Houses[id].coords.stashes[stashNo]
    local StashCode = hcode..'_'..stashNo
    if Config.StashesNeverClear then
        StashCode = id..'_'..stashNo
    end
    local stashWeight = stashData.stashWeight
    if Inventory.ox then
        TriggerServerEvent("InteractSound_SV:PlayOnSource", "StashOpen", 0.4)
        local ox_inventory = exports.ox_inventory
        if ox_inventory:openInventory('stash', StashCode) == false then
            TriggerServerEvent('0R:HouseOxStashLoad')
            ox_inventory:openInventory('stash', StashCode)
        end
    elseif Inventory.chezza then
        TriggerEvent('inventory:openStorage', StashCode, stashWeight, 1000, nil)
    elseif Inventory.pa or Inventory.bp then
        TriggerServerEvent("inventory:server:OpenInventory", "stash", StashCode, {
            maxweight = stashWeight*1000,
            slots = 25,
        })
        TriggerEvent("inventory:client:SetCurrentStash", StashCode)
        TriggerServerEvent("InteractSound_SV:PlayOnSource", "StashOpen", 0.4)      
    elseif Inventory.qb then
        if GetResourceMetadata('qb-inventory', 'version') ~= '2.0.0' then
            TriggerServerEvent("inventory:server:OpenInventory", "stash", StashCode, {
                maxweight = stashWeight*1000,
                slots = 25,
            })
            TriggerEvent("inventory:client:SetCurrentStash", StashCode)
        else
            TriggerServerEvent('0R:NewHouse:Server:OpenStash', id, Config.Houses[id].hcode, stashNo)
        end
        TriggerServerEvent("InteractSound_SV:PlayOnSource", "StashOpen", 0.4)      
    elseif Inventory.qs or Inventory.codem or Inventory.tgiann then
        local other = {}
        other.maxweight = stashWeight*1000 -- Custom weight statsh
        other.slots = 50 -- Custom slots spaces 
        TriggerServerEvent("inventory:server:OpenInventory", "stash", StashCode, other)
        TriggerEvent("inventory:client:SetCurrentStash", StashCode)
    elseif Inventory.ps then
        local other = {}
        other.maxweight = stashWeight*1000 -- Custom weight statsh
        other.slots = 50 -- Custom slots spaces 
        TriggerServerEvent("ps-inventory:server:OpenInventory", "stash", StashCode, other)
        TriggerEvent("ps-inventory:client:SetCurrentStash", StashCode)
    elseif Inventory.core then
        TriggerServerEvent('core_inventory:server:openInventory', StashCode, 'stash', stashWeight, stashWeight)
    elseif Inventory.custom then
        Config.CustomStash(StashCode)
    end
end


function OpenHouseWardrobe()
    Config.CustomWardrobe()
end

LoadImageResource = function(link)
    SendNUIMessage({
        type = 'LoadImageResource',
        link = link,
        input = 'HouseImgMlo'
    })
    SetNuiFocus(1, 1)
end

RegisterNUICallback('ResetData', function()
    Coords.doors = {}
    Coords.stashes = {}
    Coords.wardrobes = {}
    entityCountDoor = 1
end)

RegisterNUICallback('NewHouseCreateHousing', function(data, cb)
    local getInteriorId = nil 
    local int = nil 

    if next(Coords.doors) == nil then
        return Config.Notification({text = Lng.emptyInput, type = 'error', title = Lng.error})
    end

    if data.type == 'teleport' then
        if data.theme == 'noselected' then
            return Config.Notification({text = Lng.emptyInput, type = 'error', title = Lng.error})
        end
    end

    if data.type == 'teleport' then
        local theCoordX = Config.HouseThemes[data.theme].stashes[1].coord
        getInteriorId = GetInteriorAtCoords(theCoordX)
        Coords.stashes = Config.HouseThemes[data.theme].stashes
        Coords.wardrobes = Config.HouseThemes[data.theme].wardrobes
    else
        getInteriorId = GetInteriorAtCoords(Coords.stashes[1].coord.x, Coords.stashes[1].coord.y, Coords.stashes[1].coord.z)
        Coords.wardrobes = {[1] = {x = Coords.wardrobe.x, y = Coords.wardrobe.y, z = Coords.wardrobe.z}}
    end

    local interiorCoords, interiorInfo = GetInteriorLocationAndNamehash(getInteriorId)
    
    if data.type == 'teleport' then
        if Config.HouseThemes[data.theme].IPL[2] ~= nil then
            int = Config.HouseThemes[data.theme].IPL[2]
        else
            int = 'noipl'
        end
    end
    entityCountDoor = 1
    if data.name ~= '' and data.price ~= '' and tonumber(data.price) >= 0 and data.discount ~= '' and tonumber(data.discount) >= 0 and data.img ~= '' then
        Resmon.Lib.Callback.Client('0R:NewHouse:CreateHousing', function(export)
            if export then
                SetNuiFocus(false, false)
                DoorDataLoad()
                cb(true)
                Config.Notification({title = Lng.successfull, text = Lng.createdHome, type = 'success'})
                Coords = {}
                Coords.doors = {}
                Coords.stashes = {}
                Coords.wardrobes = {}
            end
        end, data, Coords, Street, int, getInteriorId, interiorInfo)
    else
        Config.Notification({text = Lng.emptyInput, type = 'error', title = Lng.error})
    end
end) 

OpenHouseEditor = function(data, cb)
    local house = GetHouseIdFromHCode(data.hcode)
    local houseData = Config.Houses[house]
    local objects = Config.Objects
    
    for k,v in pairs(objects.Categories) do
       v.count = #objects.parts[v.category]
    end

    SetEntityVisible(PlayerPedId(), false, 0)

    if not cb then
        SendNUIMessage({
            type = 'OpenHouseEditor',
            Lang = Lng,
            Props = objects
        })
    else
        cb(objects)
    end
end

RegisterNUICallback('OpenHouseEditor', OpenHouseEditor)

RegisterNUICallback('CreateRealEstate', function(data, cb)
    if data.rname ~= '' and data.rjob ~= '' and data.rmoney ~= '' and data.area ~= true then
        if tonumber(data.rmoney) >= 0 then
            Resmon.Lib.Callback.Client('0R:Houses:Server:CreateNewRealEstate', function(export)
                if export == 'createdNewRealEstate' then
                    cb(Config.RealEstates)
                    OpenedUI = false
                    SetNuiFocus(false, false)
                    ZonesBro = {}
                    Config.Notification({title = Lng.successfull, text = Lng.createdRealEstate, type = 'success'})
                end
            end, data, ZonesBro, RealestateAccess)
        else
            Config.Notification({title = Lng.error, text = Lng.notLessValue, type = 'error'})
        end
    else
        Config.Notification({title = Lng.error, text = Lng.emptyInput, type = 'error'})
    end
end)

GetPlayerHouses = function()
    local pData = Resmon.Lib.GetPlayerData()
    local playerHouses = {}
    for k,v in pairs(Config.Houses) do
        if v.owner == pData.identifier then
            playerHouses[#playerHouses+1] = {HouseAddress = v.address, HouseCode = v.hcode, HouseName = v.name, HousePrice = v.price, DiscountValue = v.discount, Tenant = v.tenant}
        end
    end

    return playerHouses
end

exports('GetPlayerHouses', GetPlayerHouses)

function ClearBlips()
    for k,v in pairs(Blips) do
        RemoveBlip(v)
    end
end

if Config.PlayerHouseBlipsCanBeActivated then
    RegisterCommand(Config.PlayerHouseBlipsCanBeActivateCommand, function()
        if blipState == false then
            blipState = true
            Config.Notification({title = Lng.successfull, text = Lng.openedHouseBlips, type = 'success'})
            ClearBlips()
            CreateBlip(true)
        else 
            blipState = false
            Config.Notification({title = Lng.successfull, text = Lng.closedHouseBlips, type = 'success'})
            ClearBlips()
            CreateBlip()
        end

    end)
end

if Config.HouseBlipsCanBeActivated then
    RegisterCommand(Config.HouseBlipsCanBeActivateCommand, function()
        if Config.HouseBlipsDefault == false then
            Config.Notification({title = Lng.successfull, text = Lng.openedHouseBlips, type = 'success'})
            ClearBlips()
            Wait(500)
            CreateBlip()
        else 
            Config.Notification({title = Lng.successfull, text = Lng.closedHouseBlips, type = 'success'})
            ClearBlips()
        end

        Config.HouseBlipsDefault = not Config.HouseBlipsDefault
    end)
end

HouseGarageCheck = function(hcode)
    local id = GetHouseIdFromHCode(hcode)
    local pData = Resmon.Lib.GetPlayerData()
    print(hcode)
    if pData.identifier ~= Config.Houses[id].owner and pData.identifier ~= Config.Houses[id].tenant then
        if Requests[hcode] then
            return Config.Notification({text = Lng.alreadySent, type = 'error', title = Lng.error})
        end

        Requests[hcode] = true
        local pedShot = GetMugShotBase64(PlayerPedId())
        TriggerServerEvent('0R:Houses:Server:SavePlayerMugShot', pedShot)
        TriggerServerEvent('0R:Houses:Server:SendRequest', hcode, 'garage')
    else
        HouseGarageMenu(hcode)
    end
end

LoadHouseFurnitures = function(house)
    if LoadedFurnitures[house] and next(Config.Houses[house].furnitures) ~= nil then return end
    HouseFurnitures[house] = {}
    if house ~= nil and house ~= 0 then
        for k, _ in pairs(Config.Houses[house].furnitures) do
            if next(Config.Houses[house].furnitures[k]) ~= nil then
                if Config.Houses[house].furnitures[k].item ~= nil then
                    if type(Config.Houses[house].furnitures[k].item) == "number" and DoesEntityExist(Config.Houses[house].furnitures[k].item) then
                        DeleteObject(Config.Houses[house].furnitures[k].item)
                    end
                end

                if Config.Houses[house].furnitures[k].placed then
                    local modelHash = joaat(Config.Houses[house].furnitures[k].item)
                    RequestModel(modelHash)
                    while not HasModelLoaded(modelHash) do
                        Wait(10)
                    end
                    local decorateObject = CreateObject(modelHash, Config.Houses[house].furnitures[k].coord.x, Config.Houses[house].furnitures[k].coord.y, Config.Houses[house].furnitures[k].coord.z, false, false,  true)
                    PlaceObjectOnGroundProperly(decorateObject)
                    FreezeEntityPosition(decorateObject, true)
                    SetEntityCompletelyDisableCollision(decorateObject, true) -- Prevents crazy physics when colliding with other entities
                    SetEntityCoordsNoOffset(decorateObject, Config.Houses[house].furnitures[k].coord.x, Config.Houses[house].furnitures[k].coord.y, Config.Houses[house].furnitures[k].coord.z)
                    Config.Houses[house].furnitures[k].object = decorateObject
                    SetEntityRotation(decorateObject, Config.Houses[house].furnitures[k].rotation.rotx, Config.Houses[house].furnitures[k].rotation.roty, Config.Houses[house].furnitures[k].rotation.rotz)
                    SetEntityHeading(decorateObject, Config.Houses[house].furnitures[k].coord.w)
                end
            end
        end
    end
end


OpenHouseEditorInfo = function(objName, closeMenu, remove, mode)
    if objName == nil then objName = Lng["NotSelected"] end
    if mode == nil then mode = Lng["TransportMode"] end
    SendNUIMessage({
        type = 'ShowEditorInfo',
        closeMenu = closeMenu, 
        mode = mode,
        objName = objName,
        removeMenu = remove,
        Lang = Lng,
    })
end

RegisterNUICallback('BuyFurniture', function(data, cb)
    ManagedHouse = data.hcode
    SendNUIMessage({type = 'CloseEditor'})
    FurnitureData = data
    Resmon.Lib.Callback.Client('0R:Houses:CheckPlayerMoney', function(export) 
        if export then
            HouseEditorMode = true
            DeleteEntity(MyDreamObject)
            SetEntityVisible(PlayerPedId(), true, 0)
            ObjectLoader(data.model)
            -- TriggerServerEvent('0R:House:RegisterNewFurniture', data.hcode, data.model, GetEntityCoords(editedHandle), GetEntityHeading(editedHandle), GetEntityRotation(editedHandle))
            Config.Notification({title = Lng.successfull, text = string.format(Lng.buyedFurn, data.price), type = 'success'})
            cb(true)
        else
            Config.Notification({title = Lng.error, text = Lng.notJ, type = 'error'})
            cb(false)
        end
    end, tonumber(data.price))
end)

RegisterNUICallback('ActivateItemEdit', function(data, cb)
    SetNuiFocus(0, 0)
    cb(string.format(Lng["closeEditorH"], Config.Controls.CloseHouseEditor[1]))
    HouseEditorMode = true
    ToggleEntityFreeView(true)
end)

RegisterCommand('closeHouseEditor', function()
    if not HouseEditorMode then return end
    HouseEditorMode = false
    SetNuiFocus(true, true)
    SendNUIMessage({type = 'hideEditor'})
    ToggleEntityFreeView(true)
end)

RegisterKeyMapping('closeHouseEditor', 'Close House Editor', 'keyboard', Config.Controls.CloseHouseEditor[2])

HouseGarageMenu = function(hcode)
    local accessType = Lng.guest
    local id = GetHouseIdFromHCode(hcode)
    local pData = Resmon.Lib.GetPlayerData()
    local isVehicle = IsPedInAnyVehicle(PlayerPedId(), false)
    local garage = Config.Houses[id].vehicles
    local veh = 'undefined'
    local ped = PlayerPedId()

    if isVehicle then
        veh = Resmon.Lib.GetPlate(GetVehiclePedIsIn(ped, false))
    end

    if pData.identifier == Config.Houses[id].owner or pData.identifier == Config.Houses[id].tenant then
        accessType = Lng.host
    end

    for k,v in pairs(garage) do
        v.id = k
    end

    TriggerScreenblurFadeIn(100)
    SetNuiFocus(1, 1)
    SendNUIMessage({
        type = 'openHouseGarage',
        accesstyp = accessType,
        hcode = Config.Houses[id].hcode,
        garageType = Config.Houses[id].garageth,
        vehicles = garage,
        plate = veh,
        name = Config.Houses[id].name,
        Lang = Lng,
        isVehicle = isVehicle
    })
end

YSK = function()
    while YSKBool do 
        if IsControlJustReleased(0, Config.Controls.Accept) then
            YSKBool = false 
            TriggerServerEvent('0R:Houses:Server:AcceptPlayer', SelectedHouse, RequesterSource, SelectedType)
            SendNUIMessage({
                type = 'hideAccess'
            })
        end

        if IsControlJustReleased(0, Config.Controls.Reject) then
            TriggerServerEvent('0R:Houses:Server:RejectPlayer', SelectedHouse, RequesterSource, SelectedType)
            YSKBool = false 
            SendNUIMessage({
                type = 'hideAccess'
            })
        end
        Citizen.Wait(1)
    end
end

GetGarageTypeFromLabel = function(label)
    local typ = {}

    for k,v in pairs(Config.GarageThemes) do
        if v.GarageLabel == label then
            typ = v
        end
    end

    return typ
end

function LoadGarageColor(id)
    local house = Config.Houses[id]
    if not house then return end
    local garage = GetGarageByName(house.garageth)
    RequestIpl(garage.Ipl)
    local int = GetInteriorFromEntity(PlayerPedId())
    local interiorID = GetInteriorAtCoords(garage.GarageEnterCoord.x, garage.GarageEnterCoord.y, garage.GarageEnterCoord.z)
    if IsValidInterior(interiorID) then      
        if house.garageth == 'Premium Garage' then
            SetInteriorEntitySetColor(interiorID, "tint", tonumber(house.garagecolor))
        end
        RefreshInterior(interiorID)
        RefreshInterior(int)
    end
end

RegisterNUICallback('SetHouseNewIpl', function(data)
    local id = GetHouseIdFromHCode(data.hcode)
    Resmon.Lib.Callback.Client('0R:House:UpdateIPLColor', function(cb)
        if cb then
            Config.Notification({title = Lng.successfull, text = string.format(Lng.updatedColor, data.ipl), type = 'success'})
            LoadHouseIPL(id)
            Wait(1000)
            LoadHouseFurnitures(id)
        end
    end, data)
end)

RegisterNUICallback('SetHouseNewIplGarage', function(data, cbx)
    local id = GetHouseIdFromHCode(data.hcode)
    Resmon.Lib.Callback.Client('0R:House:UpdateIPLColorGarage', function(cb)
        if cb then
            LoadGarageColor(id)
            Wait(1000)    
            LoadHouseFurnitures(id)
            cbx('ok')
        end
    end, data)
end)

RegisterCommand('housemenu', function()
    if PlayerInHouseCheck ~= 0 then
        OpenHouseManagementMenu(PlayerInHouseCheck)
    end
end)

RegisterKeyMapping('housemenu', 'Open House Menu', 'keyboard', Config.Controls.OpenManagement[2])

function ActivateIPL(ipl, int)
    if not IsIplActive(ipl) then
        RequestIpl(ipl)
        RefreshInterior(int)
    else
        RemoveIpl(ipl)
    end
end

function RemoveTeleportTargets(id)
    local house = Config.Houses[id]
    
    if house ~= nil then
        local houseTheme = Config.HouseThemes[house.main]
        if Config.TargetSystem == 'qb-target' then
            RemoveBoxZone('OutHouse_'..id)
            Targets.OutPart[id] = false
        else
            RemoveBoxZone(Targets.OutPart[id])
            Targets.OutPart[id] = false
        end

        RemoveTargetModel(houseTheme.ManageMenuItem)
        Targets.Manage[id] = false

        for k,v in pairs(Config.Houses[id].coords.stashes) do
            if Config.TargetSystem == 'qb-target' then
                RemoveBoxZone('Stash_'..id..'_'..k)
            else
                RemoveBoxZone(Targets.TpStashes[id])
            end
            Targets.TpStashes[k] = false
        end
    end

    for k,v in pairs(Targets.NoTp) do
        RemoveBoxZone(Targets.NoTp[k])
        Targets.NoTp[k] = false
    end
end

LeaveHouse = function(houseid)
    local houseData = Config.Houses[houseid]
    local houseTheme = Config.HouseThemes[houseData.main]
    PlayerInHouseCheck = 0
    local ped = PlayerPedId()
    DoScreenFadeOut(1500)
    Wait(1500)
    local getInterior = GetInteriorFromEntity(PlayerPedId())
    SetEntityCoords(ped, houseData.coords.doors[1].coord.x, houseData.coords.doors[1].coord.y, houseData.coords.doors[1].coord.z, true)
    TriggerServerEvent('0R:Houses:Server:SetPlayerBucket', houseData.hcode, 'leaveHouse', true)
    if houseTheme.IPL[1] ~= nil then
        RemoveIpl(houseTheme.IPL[1])
        PinInteriorInMemory(getInterior)
        RefreshInterior(getInterior)
    end
    if Config.Target then
        RemoveTeleportTargets(houseid)
    end
    if Config.AccessMenuAnywhereInHomesTeleport then
        GetHouseManageInfo(nil)
    end
    PlayerInGarage = false
    LoginedHouse = 0
    Wait(1500)
    DoScreenFadeIn(1500)
    LoadedVehicles = false
end


EnterPlayerHouse = function(HouseCode, typex)
    local id = GetHouseIdFromHCode(HouseCode)
    local houseData = Config.Houses[id] 
    if typex ~= 'admin' then
        if houseData.coords.doors[1].Lock then
            return Config.Notification({title = Lng.error, text = string.format(Lng.houseDoorLocked, houseData.name), type = 'error'})
        end
    end
    local houseTheme = Config.HouseThemes[houseData.main]
    local houseThemeData = Config.HouseThemes[houseData.main]
    local houseThemeCoord = vec3(houseThemeData.ExitCoord.x, houseThemeData.ExitCoord.y, houseThemeData.ExitCoord.z)
    local ped = PlayerPedId()
    DoScreenFadeOut(1000)
    Wait(1000)
    LoginedHouse = id
    SetEntityCoords(ped, houseThemeData.ExitCoord.x, houseThemeData.ExitCoord.y, houseThemeData.ExitCoord.z, true, true, true)
    TriggerServerEvent('0R:Houses:Server:SetPlayerBucket', houseData.hcode, 'house', true)

    if ILockPickedHouse ~= false then
        if Config.Houses[ILockPickedHouse].alarmsystem == 1 then
            TriggerServerEvent('0R:NewHouse:AlarmEnable', ILockPickedHouse, Config.PoliceNotify)
        end
    end
    Wait(1000)
    DoScreenFadeIn(1000)
    LoadHouseIPL(id)
    if Config.GarageSystem then
        if houseTheme.Garage then
            PlayerInGarage = true
            LoginedHouseGarage = id
            LoadGarageVehicles(houseData.hcode)
        end
    end
    LoadHouseFurnitures(id)
    PlayerInHouseCheck = id
    if Config.AccessMenuAnywhereInHomesTeleport then
        GetHouseManageInfo(id)
    end
    SetupManagePad()
end

RegisterNetEvent('0R:House:EnterHouse', function(auth, houseId)
    if auth == false then return end
    EnterPlayerHouse(Config.Houses[houseId].hcode, 'admin')
end)

FindIplData = function(housetype, ipl)
    local founded = {}

    if Config.HouseThemes[housetype].IPLS ~= nil then
        for k,v in pairs(Config.HouseThemes[housetype].IPLS) do
            if v.ipl == ipl then
                founded = v
            end
        end
    end

    return founded
end

LoadHouseIPL = function(id)
    local houseData = Config.Houses[id]
    if houseData == nil then return end
    local houseTheme = Config.HouseThemes[houseData.main]
    if houseTheme == nil then return end

    if houseTheme.IPL[1] ~= nil then
        RequestIpl(houseTheme.IPL[1])
    end

    local getHouseInterior = GetInteriorFromEntity(PlayerPedId())
    while getHouseInterior == 0 do
        getHouseInterior = GetInteriorFromEntity(PlayerPedId())
        Citizen.Wait(0)
    end
    local getHouseInterior2 = GetInteriorAtCoords(houseTheme.ExitCoord.x, houseTheme.ExitCoord.y, houseTheme.ExitCoord.z)

    if not houseTheme.OnlyIPL then
        if IsValidInterior(getHouseInterior) or IsValidInterior(getHouseInterior2) then
            if houseTheme.IPLS ~= nil then   
                if not houseTheme.MapHasTintColor then
                    if houseData.ipl == 'noipl' then houseData.ipl = 'red' houseData.furnished = 1 end
                    for k,v in pairs(houseTheme.IPLS) do
                        DisableInteriorProp(getHouseInterior2, v.ipl)
                        DisableInteriorProp(getHouseInterior, v.ipl)
                        EnableInteriorProp(getHouseInterior, houseData.ipl)
                        EnableInteriorProp(getHouseInterior2, houseData.ipl)
                    end
                else
                    houseData.ipl = tonumber(houseData.ipl)
                    SetInteriorEntitySetColor(getHouseInterior, "tint", houseData.ipl)
                    SetInteriorEntitySetColor(getHouseInterior2, "tint", houseData.ipl)
                end
            end

            if houseData.furnished == 1 then
                EnableInteriorProp(getHouseInterior, "props")
                EnableInteriorProp(getHouseInterior2, "props")
            else
                DisableInteriorProp(getHouseInterior, "props")
                DisableInteriorProp(getHouseInterior2, "props")
            end
        end

        RefreshInterior(getHouseInterior)
        RefreshInterior(getHouseInterior2)
    else
        local iplData = FindIplData(houseData.main, houseData.ipl)
        if next(iplData) ~= nil then
            DisableAllIPLS(houseData.main)
            RequestIpl(iplData.ipl)
            RefreshInterior(iplData.ID)
        end
    end
end

DisableAllIPLS = function(theme)
    if Config.HouseThemes[theme].IPLS == nil then return end
    for k,v in pairs(Config.HouseThemes[theme].IPLS) do
        RemoveIpl(v.ipl)
        RefreshInterior(v.id)
        PinInteriorInMemory(v.id)
        SetEntityCoordsNoOffset(PlayerPedId(), GetEntityCoords(PlayerPedId()))
        SetEntityHeading(PlayerPedId(), GetEntityHeading(PlayerPedId()))
    end
end

function enableInterior(ipl, coords)
	RequestIpl(ipl)
	local interiorID = GetInteriorAtCoords(coords.x, coords.y, coords.z)
	RefreshInterior(interiorID)
end

function disableInterior(ipl, coords)

	RemoveIpl(ipl)

	local interiorID = GetInteriorAtCoords(coords.x, coords.y, coords.z)
    RefreshInterior(interiorID)
end

bulBro = function(data)
    local f = nil 

    for k,v in pairs(Config.HouseThemes) do
        for q,s in pairs(v.IPLS) do
            if s.ipl == data then
                f = s.ID
            end
        end
    end

    return f
end

RegisterCommand('lipl', function(source, args)
    DisableAllIPLS('ApartmentLoft')
    local fax = bulBro(args[1])
    RequestIpl(args[1])
    RefreshInterior(fax)
end)

GetGarageByName = function(label)
    local garage = {}
    
    for k,v in pairs(Config.GarageThemes) do
        if v.GarageLabel == label then
            return v
        end
    end    

    return 'Not Found'
end

HouseOwnerTenant = function(houseid)
    if not isLoggedIn then return end 

    local check = false
    local house = Config.Houses[houseid]
    local pData = Resmon.Lib.GetPlayerData()

    if pData.identifier == house.owner or pData.identifier == house.tenant then
        check = true 
    end

    return check
end

FindLabelItem = function(model)
    local itemLabel = {}

    for k,v in pairs(Config.Objects.parts) do
        for q,s in pairs(Config.Objects.parts[k]) do
            if s.model == model then
                return s
            end
        end
    end

    return itemLabel
end

OpenHouseManagementMenu = function(houseId)
    local house = Config.Houses[houseId]
    local pData = Resmon.Lib.GetPlayerData(houseId)
    if pData.identifier ~= house.owner then return end
    OpenedManagement = true
    TriggerScreenblurFadeIn(100)
    SetNuiFocus(true, true)
    local colors = Resmon.Lib.BlipColors
    local themes = Config.HouseThemes[house.main] 
    local kalanMusic = 0
    local themesV = {}
    local objHouses = house.furnitures 
    local itemx = {}
    EditedHouseCode = house.hcode 

    for k,v in pairs(objHouses) do
        itemx = FindLabelItem(v.item)
        v.objname = itemx.label 
        v.objprice = itemx.price
    end

    if themes then
        themesV = themes
    end

    local houseWeight = 0

    for k,v in pairs(house.coords.stashes) do
        if v.stashWeight ~= nil then
            houseWeight = v.stashWeight
        end
    end

    if house.tenant ~= nil then
        Resmon.Lib.Callback.Client('0R:Core:Server:CalculatorDay', function(export)
            SendNUIMessage({
                type = 'openManagement',
                house = house,
                lang = Lng,
                Framework = Resmon.Lib.GetFramework(),
                gun = export,
                objHouses = objHouses,
                copyPrice = Config.HouseKeyCopyPrice,
                changePrice = Config.HouseKeyChangePrice,
                stashPriceInfo = string.format(Lng.currentWeight, houseWeight),
                dayInfo = string.format(Lng.kalanMusic, export),
                agreement = Config.TerminateAgreementPrice,
                metadata = Config.MetaDataSystem,
                alarminfo = string.format(Lng.alarmInfo, Config.AlarmSystemPrice),
                stashprice = Config.DefaultStashWeight,
                features = Config.Features,
                colors = colors,
                themes = themesV.IPLS
            })
        end, house.duedate)
    else
        SendNUIMessage({
            type = 'openManagement',
            house = house,
            features = Config.Features,
            stashPriceInfo = string.format(Lng.currentWeight, houseWeight),
            lang = Lng,
            copyPrice = Config.HouseKeyCopyPrice,
            changePrice = Config.HouseKeyChangePrice,
            objHouses = objHouses, 
            metadata = Config.MetaDataSystem,
            alarminfo = string.format(Lng.alarmInfo, Config.AlarmSystemPrice),
            stashprice = Config.DefaultStashWeight,
            colors = colors,
            themes = themesV.IPLS
        })
    end
end

Citizen.CreateThread(function()
    for k,v in pairs(Config.KeyMakerInfos) do
        if v.NPC then
            local model = joaat(v.NPCHash)
            RequestModel(model)
            while not HasModelLoaded(model) do
                Wait(1)
            end
            npc = CreatePed(1, model, v.Coords.x, v.Coords.y, v.Coords.z - 1, v.Coords.w, false, true)
            SetPedCombatAttributes(npc, 46, true)               
            SetPedFleeAttributes(npc, 0, 0)               
            SetBlockingOfNonTemporaryEvents(npc, true)
            SetEntityAsMissionEntity(npc, true, true)
            SetEntityInvincible(npc, true)
            FreezeEntityPosition(npc, true)
            peds[#peds+1] = npc 
        end

        if v.Blip.Show then
            local blip = AddBlipForCoord(v.Coords.x, v.Coords.y, v.Coords.z)
            SetBlipSprite(blip, v.Blip.Id)
            SetBlipDisplay(blip, 4)
            SetBlipScale(blip, v.Blip.Scale)
            SetBlipColour(blip, v.Blip.Color)
            SetBlipAsShortRange(blip, true)
            BeginTextCommandSetBlipName("STRING")
            AddTextComponentString(v.Text)
            EndTextCommandSetBlipName(blip)
        end
    end
end)

CheckNearHouse = function()
    local foundHouse = nil
    local houses = Config.Houses 
    local pedPlayer = PlayerPedId()
    local pedCoord = GetEntityCoords(pedPlayer)

    if next(houses) ~= nil then
        for k,v in pairs(houses) do 
            local houseCoord = vec3(v.coords.doors[1].coord.x, v.coords.doors[1].coord.y, v.coords.doors[1].coord.z)
            if #(pedCoord - houseCoord) <= 2.0 then
                return k
            end
        end
    end

    return foundHouse
end


CheckNearHouseStash = function()
    local foundHouse = nil
    local houses = Config.Houses 
    local pedPlayer = PlayerPedId()
    local pedCoord = GetEntityCoords(pedPlayer)

    if next(houses) ~= nil then
        for k,v in pairs(houses) do 
            for q,s in pairs(v.coords.stashes) do
                local houseCoord = vec3(s.coord.x, s.coord.y, s.coord.z)
                if #(pedCoord - houseCoord) <= 2.0 then
                    return k, q
                end
            end
        end
    end

    return foundHouse
end


OpenLockSmith = function()
    local playerData = GetPlayerHouses()
    local Options = {}
    for k,v in pairs(playerData) do
        Options[#Options+1] = {
            title = v.HouseName,
            description = v.HouseAddress,
            icon = 'circle',
            onSelect = function()
                Resmon.Lib.Callback.Client('0R:House:NewHouseKey', function(export)
                    if export == 'changed' then
                        Config.Notification({title = Lng.successfull, text = Lng.changedKey, type = 'success'})
                    elseif export == 'copied' then
                        Config.Notification({title = Lng.successfull, text = Lng.copiedKey, type = 'success'})
                    else
                        Config.Notification({title = Lng.error, text = Lng.notEnoughMoney, type = 'error'})
                    end
                end, {hcode = v.HouseCode})
            end,
        }
    end

    lib.registerContext({
        id = 'houseLockSmith',
        title = Lng.houses,
        options = Options
    })

    lib.showContext('houseLockSmith')
end

RegisterNUICallback('StateChangeAndSpawnObject', function(data)
    ObjectLoader(data.model, false, data.itemcode)
    -- TriggerServerEvent('0R:House:Update:FurnitureItemState', data.hcode, data.itemcode, true)
end)

RegisterNUICallback('NewHouseKey', function(data)
    Resmon.Lib.Callback.Client('0R:House:NewHouseKey', function(export)
        if export == 'changed' then
            Config.Notification({title = Lng.successfull, text = Lng.changedKey, type = 'success'})
        elseif export == 'copied' then
            Config.Notification({title = Lng.successfull, text = Lng.copiedKey, type = 'success'})
        else
            Config.Notification({title = Lng.error, text = Lng.notEnoughMoney, type = 'error'})
        end
    end, data)
end)

RegisterNUICallback('BuyAlarmHouse', function(data)
    Resmon.Lib.Callback.Client('0R:House:BuyAlarm', function(export)
        if export then
            local houseId = GetHouseIdFromHCode(data.hcode)
            Config.Notification({title = Lng.successfull, type = 'success', text = Lng.buyedalarm})
            OpenHouseManagementMenu(houseId)
        else
            Config.Notification({title = Lng.error, type = 'error', text = Lng.notbuyedalarm})
        end
    end, data.hcode)
end)

RegisterNUICallback('UpdateHouseData', function(data)
    if data.value ~= '' and data.value ~= nil then
        Resmon.Lib.Callback.Client('0R:Houses:UpdateHouseData', function(export)
            if export then
                local houseId = GetHouseIdFromHCode(data.hcode)
                OpenHouseManagementMenu(houseId)
                Config.Notification({title = Lng.successfull, text = Lng.updatedHouseData, type = 'success'})
            else
                Config.Notification({title = Lng.error, text = Lng.youdonthavebro, type = 'error'})
            end
        end, data)
    else
        Config.Notification({title = Lng.error, text = Lng.emptyInput, type = 'error'})
    end
end)

RegisterNUICallback('TransferHouse', function(data, cb)
    local id = GetHouseIdFromHCode(data.hcode)
    local datafex = {}
    Resmon.Lib.Callback.Client('0R:Houses:Client:GetActivePlayers', function(cba)
        datafex.cba = cba
        datafex.name = Config.Houses[id].name
        cb(datafex)
    end, id)
end)

LoadExitGarageWithVehicle = function(vehicle)
    vehicleOuted = true
    local plate = vehicle.plate
    local garageId = LoginedHouseGarage
    LeaveHouseGarage(garageId)
    GetHouseManageInfo(nil)
    TriggerServerEvent('0R:Houses:Server:OutVehicleGarage', plate, LoginedHouseGarage)
    DoScreenFadeOut(100) -- Ekranı karart
    Wait(500) -- İhtiyaca göre bu süreyi ayarlayabilirsiniz

    local vehP = vehicle
    local garageX, garageY, garageZ = Config.Houses[garageId].coords.garage.x, Config.Houses[garageId].coords.garage.y, Config.Houses[garageId].coords.garage.z
    local bilgecan = vec3(Config.Houses[garageId].coords.garage.x, Config.Houses[garageId].coords.garage.y, Config.Houses[garageId].coords.garage.z)
    local spawnX, spawnY, spawnZ = garageX, garageY, garageZ
    if IsAnyVehicleNearPoint(garageX, garageY, garageZ, 5.0) then
        local foundClearSpot, clearX, clearY, clearZ = GetClosestVehicleNode(garageX, garageY, garageZ, 2.0, 0, 3.0)
        if foundClearSpot then
            spawnX, spawnY, spawnZ = clearX, clearY, clearZ
        end
    end

    Resmon.Lib.Callback.Client('CemKaraca', function(netId)
        local Vecihi = NetToVeh(netId)
        SetVehicleNumberPlateText(Vecihi, vehP.plate)
        SetEntityHeading(Vecihi, Config.Houses[garageId].coords.garage.w)
        TaskWarpPedIntoVehicle(PlayerPedId(), Vecihi, -1)
        lib.setVehicleProperties(Vecihi, vehP)
        Config.VehicleSpawnAddEvent(Vecihi, Resmon.Lib.GetPlate(Vecihi))
        SetVehicleEngineOn(Vecihi, true, true)
        LoginedHouseGarage = 0
        DoScreenFadeIn(100) -- Ekranı tekrar aç
        Wait(500)
        vehicleOuted = false
    end, vehP.model, bilgecan, true)
end

AddEventHandler('onClientResourceStart', function (resourceName)
    if(GetCurrentResourceName() ~= resourceName) then
        return
    end

    for q,s in pairs(SpawnedGarageVehicles) do
        if DoesEntityExist(s) then
            DeleteVehicle(s)
        end
    end

    for q,s in pairs(peds) do
        if DoesEntityExist(s) then
            DeleteVehicle(s)
        end
    end

    for q,s in pairs(HouseFurnitures) do
        DeleteEntity(s)
    end

    SpawnedGarageVehicles = {}

    DoScreenFadeIn(1000)
    TriggerScreenblurFadeOut(150)

end)

LoadGarageVehicles = function(hcode)
    if LoadedVehicles then return end
    LoadedVehicles = true
    local id = GetHouseIdFromHCode(hcode)

    for q,s in pairs(SpawnedGarageVehicles) do
        if DoesEntityExist(s) then
            DeleteVehicle(s)
        end
    end

    SpawnedGarageVehicles = {}

    for k,v in pairs(Config.Houses[id].vehicles) do
        if v.State then
            local model = tonumber(v.ModelHash)
            RequestModel(model)
            while not HasModelLoaded(model) do
                Wait(1000)
            end
            local garageVehicle = CreateVehicle(model, v.Coord.x, v.Coord.y, v.Coord.z, v.Coord.w, false, false)
            SetVehicleNumberPlateText(garageVehicle, v.Props.plate)
            SetEntityAsMissionEntity(garageVehicle, true, true)
            lib.setVehicleProperties(garageVehicle, v.Props)
            if Config.LockGarageVehicles then 
                SetVehicleDoorsLocked(garageVehicle, 2)
            end
            Config.VehicleSpawnAddEvent(garageVehicle, Resmon.Lib.GetPlate(garageVehicle))
            table.insert(SpawnedGarageVehicles, garageVehicle)
            Wait(1000)
            FreezeEntityPosition(garageVehicle, true)
        end
    end
end

RegisterNUICallback('EnterPlayerOnlyGarage', EnterHouseGarage)
RegisterNUICallback('EnterPlayerWithVehicleGarage', EnterHouseGarage)
-- EnterHouseGarage = function(hcode)
--     local ped = PlayerPedId()
--     local playerVehicle = GetVehiclePedIsIn(ped, false)
--     if playerVehicle ~= nil then
--         local getPlayerVehiclePlate = Resmon.Lib.GetPlate(playerVehicle)
--         Resmon.Lib.Callback.Client('0R:Lib:CheckVehicleOwner', function(export)
--             if export then
--                 HouseGarageMenu(hcode)
--             else
--                 Config.Notification({title = Lng.error, text = string.format(Lng.notBelongVehicle, getPlayerVehiclePlate), type = 'error'})
--             end
--         end, getPlayerVehiclePlate)
--     end
-- end

RegisterNUICallback('ResponsibleAreas', function(data)
    ZonesBro[data.area] = not ZonesBro[data.area]
end)

RegisterNUICallback('AddPerm', function(data, call)
    if data.license ~= '' then
        Resmon.Lib.Callback.Client('0R:NewHouse:Server:AddPerm', function(cb)
            if cb then
                Config.Admins = cb
                call(Config.Admins)
            end
        end, data)
    else
        Config.Notification({title = Lng.error, text = Lng.emptyInput, type = 'error'})
    end
end)

RegisterNUICallback('SetSettingsValue', function(data, cb)
    TriggerServerEvent('0R:NewHouse:Server:UpdateSettings', data.type, data.bool)
end)

RegisterNUICallback('EditRealEstateA', function(data, cb)
    if data.name ~= '' and data.job ~= '' and data.money ~= '' then
        if tonumber(data.money) >= 0 then
            Resmon.Lib.Callback.Client('0R:Houses:Server:EditNewRealEstate', function(export)
                local id = GetRealEstateFromRCode(data.rcode)
                if export then
                    local daf = {a = Config.Houses, b = Config.RealEstates}
                    ZonesBro = {}
                    SendNUIMessage({type = 'ReloadZones', zones = ZoneAll, real = Config.RealEstates[id]})
                    cb(daf)
                    Config.Notification({title = Lng.successfull, text = Lng.updatedReal, type = 'success'})
                end
            end, data, RealestateAccess)
        else
            Config.Notification({title = Lng.error, text = Lng.notLessValue, type = 'error'})
        end
    else
        Config.Notification({title = Lng.error, text = Lng.emptyInput, type = 'error'})
    end
end)

RegisterNUICallback('RemoveAreas', function(data)
    local id = GetRealEstateFromRCode(data.rcode)
    local real = Config.RealEstates[id]
    Resmon.Lib.Callback.Client('0R:Houses:Server:RemoveArea', function(cb)
        if cb == 'added' then
            Config.Notification({title = Lng.successfull, text = string.format(Lng.responsibleUpdate, real.name), type = 'success'})
        elseif cb == 'removed' then
            Config.Notification({title = Lng.successfull, text = string.format(Lng.removedArea, real.name), type = 'success'})
        elseif cb == 'notFound' then
            Config.Notification({title = Lng.error, text = Lng.anotherEmlak, type = 'error'})
        end
    end, data)
end)

RegisterNUICallback('SetHouseCoord', function(data, cb)
    local house = GetHouseIdFromHCode(data.hcode)
    local houseEnter = vec3(Config.Houses[house].coords.doors[1].coord.x, Config.Houses[house].coords.doors[1].coord.y, Config.Houses[house].coords.doors[1].coord.z)
    DoScreenFadeOut(1000)
    Wait(1000)
    SetEntityCoordsNoOffset(PlayerPedId(), houseEnter, false, false, false)
    DoScreenFadeIn(1000)
end) 

RegisterNUICallback('CreateNewHouse', function(data, cb)
    local getInteriorId = nil 
    if data.evType == 'teleport' then
        local theCoordX = Config.HouseThemes[data.evTheme].stashes[1].coord
        getInteriorId = GetInteriorAtCoords(theCoordX)
    else
        getInteriorId = GetInteriorAtCoords(Coords.stash.coord.x, Coords.stash.coord.y, Coords.stash.coord.z)
    end
    
    local getIntX = GetInteriorPosition(getInteriorId)
    local coords, int = GetInteriorLocationAndNamehash(getInteriorId)
    if data.evType == 'teleport' then
        if Config.HouseThemes[data.evTheme].IPL[2] ~= nil then
            int = Config.HouseThemes[data.evTheme].IPL[2]
        else
            int = 'noipl'
        end
    end
    
    if data.evPrice ~= '' and data.evImg ~= '' and data.evDoors ~= true and data.evWardrobe ~= false and data.evStash ~= false  and data.evDoors ~= true and data.evName ~= '' and data.evDiscount ~= '' and data.evStash ~= '' then
        Resmon.Lib.Callback.Client('0R:Houses:CreateNewHouse', function(export)
            if export == 'noAuth' then
                Config.Notification({title = Lng.error, text = Lng.youDontHavePermission, type = 'error'})
            elseif export == 'createdNewHouse' then
                SetNuiFocus(false, false)
                DoorDataLoad()
                cb(true)
                Config.Notification({title = Lng.successfull, text = Lng.createdHome, type = 'success'})
                Coords = {}
            elseif export == 'uniqueName' then
                Config.Notification({title = Lng.error, text = Lng.belongsOtherHouse, type = 'error'})
            end
        end, data, Coords, Street, int)
    else
        Config.Notification({title = Lng.error, text = Lng.emptyInput, type = 'error'})
    end
end)

GetHouseManageInfo = function(house)
    if house ~= nil and house ~= 0 then
        -- if Config.Houses[house].owner == nil then LeaveHouse(house) end
        if PlayerData.identifier == Config.Houses[house].owner then
            local Text = nil
            if Config.Target then
                if Config.Houses[house].main == 'noselected' then
                    Text = string.format(Lng.accessHouseManage, Config.Controls.OpenManagement[1])
                else
                    Text = string.format(Lng.accessHouseManage, Config.Controls.OpenManagement[1])
                end
            else
                Text = string.format(Lng.accessHouseManage, Config.Controls.OpenManagement[1])
            end

            SendNUIMessage({
                type = 'showHouseInfo',
                text = Text,
                hide = true
            })
        end
    else
        SendNUIMessage({
            type = 'showHouseInfo',
            text = nil,
            hide = false
        })
    end
end


function OpenHouseCreator()
    OpenedUI = true
    SetNuiFocus(true, true)
    local themesfake = {}

    for k,v in pairs(Config.HouseThemes) do
        table.insert(themesfake, v)
    end

    SendNUIMessage({
        type = 'openHouseCreator',
        garagethemes = Config.GarageThemes, 
        zoneNames = ZoneAll,
        themes = themesfake,
        Lang = Lng,
    })
end

function GetHouseCount(id)
    local count = 0 
    local houses = {}

    for k,v in pairs(Config.Houses) do
        for q,s in pairs(Config.RealEstates[id].responsible) do
            if v.address == ZoneAll[q].Name then
                count = count + 1
                table.insert(houses, v)
            end
        end
    end

    return count, houses
end

RegisterNUICallback('SetRealJob', function(data, cb)
    Resmon.Lib.Callback.Client('0R:House:Server:SetPlayerReal', function(export, name)
        if export == 'ok' then
            Config.Notification({title = Lng.successfull, type = 'success', text = string.format(Lng.hired, name)})
            cb(true)
            SetNuiFocus(false, false)
        elseif export == 'dont' then
            Config.Notification({title = Lng.error, type = 'error', text = Lng.youCant})
            cb(false)
        elseif export == 'already' then
            Config.Notification({title = Lng.error, type = 'error', text = Lng.alreadyNot})
            cb(false)
        else
            Config.Notification({title = Lng.error, type = 'error', text = Lng.yok})
            cb(false)
        end
    end, data)
end)

RegisterNUICallback('DepositOrWith', function(data, cb)
    local real = GetRealEstateFromRCode(data.rcode)
    local realData = Config.RealEstates[real]
    if data.money ~= '' and tonumber(data.money) > 0 then
        data.money = tonumber(data.money)
        Resmon.Lib.Callback.Client('0R:House:UpdateRealMoney', function(export)
            if export == 'depositsuccess' then
                Config.Notification({title = Lng.successfull, type = 'success', text = string.format(Lng.deposited, data.money)})
                cb({moneylog = Config.RealEstates[real].moneylogs, total = Config.RealEstates[real].money})
            elseif export == 'depositerror' then
                Config.Notification({title = Lng.error, type = 'error', text = Lng.depositederror})
            elseif export == 'withdrawsucc' then
                Config.Notification({title = Lng.successfull, type = 'success', text = string.format(Lng.withdrawsucc, data.money)})
                cb({moneylog = Config.RealEstates[real].moneylogs, total = Config.RealEstates[real].money})
            else
                Config.Notification({title = Lng.error, type = 'error', text = Lng.noteno})
            end
        end, data.type, tonumber(data.money), real)
    else
        Config.Notification({title = Lng.error, type = 'error', text = Lng.emptyInput})
    end
end)

RegisterNUICallback('SetRealNewOwner', function(data, cb)
    local datafex = {}
    local real = GetRealEstateFromRCode(data.rcode)
    local realData = Config.RealEstates[real]
    Resmon.Lib.Callback.Client('0R:Houses:Client:GetActivePlayers', function(cba)
        datafex.cba = cba
        datafex.name = realData.name
        cb(datafex)
    end, real)
end)

RegisterNUICallback('NewRealAdmin', function(data, cb)
    Resmon.Lib.Callback.Client('0R:House:Update:RealData', function(export)
        if export then
            SetNuiFocus(false, false)
            Config.Notification({title = Lng.successfull, type = 'success', text = Lng.transferedReal})
        end
    end, data, 'owner')
end)

RegisterNUICallback('SetRealName', function(data, cb)
    if data.name ~= '' then
        Resmon.Lib.Callback.Client('0R:House:Update:RealData', function(export)
            if export then
                Config.Notification({title = Lng.successfull, type = 'success', text = Lng.updatedrealname})
                cb(data.name)
            end
        end, data, 'name')
    else
        Config.Notification({title = Lng.error, type = 'error', text = Lng.emptyInput})
    end
end)

RegisterNUICallback('DeleteReal', function(data, cb)
    OpenedUI = false
    SetNuiFocus(false, false)
    Resmon.Lib.Callback.Client('0R:House:Server:DeleteReal', function(export)
        if export then
            SendNUIMessage({type = 'houseAdmin'})
            Config.Notification({title = Lng.successfull, type = 'success', text = Lng.domine})
            cb('ok')
        end
    end, data.rcode)
end)

RegisterNUICallback('DeleteJob', function(data, cb)
    Resmon.Lib.Callback.Client('0R:House:Server:SetPlayerReal', function(export)
        if export then
            SetNuiFocus(false, false)
            Config.Notification({title = Lng.successfull, text = Lng.fired, type = 'success'})
            cb(true)
        end
    end, data)
end)

function OpenRealEstate(id, player, emp)
    local realData = Config.RealEstates[id]
    local count, houses = GetHouseCount(id)
    openedReal = true
    SetNuiFocus(true, true)
        
    Resmon.Lib.Callback.Client('0R:Houses:Client:GetActivePlayers', function(cba)
        SendNUIMessage({
            type = 'openRealEstate',
            Lang = Lng,
            player = player,
            houses = houses,
            allPlayers = cba,
            framework = Resmon.Lib.GetFramework(),
            employees = emp,
            houseCount = count,
            data = realData
        })
    end, id)

    OpenedUI = true
end

local function KeyMaker()
    if not Config.KeyMakerState then return end 

    
end

RegisterCommand('openkeyci', function()
end)

Citizen.CreateThread(KeyMaker)
Citizen.CreateThread(StartClient)

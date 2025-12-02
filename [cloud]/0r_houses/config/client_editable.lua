Config.CustomStash = function(HouseCode, StashNo)
   -- If you are not using one of the supported inventories, you can make a special adaptation for the inventory you use within this function.
end

Config.CustomWardrobe = function()
    TriggerEvent('illenium-appearance:client:openOutfitMenu')
end

Config.Notification = function(data)
    if Config.Notify == '0r_lib' then
        Resmon.Lib.Notify({title = data.title, type = data.type, text = data.text, time = data.time or 3})
    elseif Config.Notify == 'qb' then
        QBCore = exports["qb-core"]:GetCoreObject()
        QBCore.Functions.Notify(data.text, data.type, data.time or 3000)
    elseif Config.Notify == 'esx' then
        ESX = exports["es_extended"]:getSharedObject()
        ESX.ShowNotification(data.text, data.type, data.time or 3000)
    elseif Config.Notify == 'okok' then
        exports['okokNotify']:Alert(data.title, data.text, data.time or 3000, data.type, false)
    elseif Config.Notify == 'codem-notify' then
        TriggerEvent('codem-notification:Create', data.text, data.type, nil, data.time or 3000)
    elseif Config.Notify == 'ox_lib' then
        lib.notify({
            title = data.title,
            description = data.text,
            type = data.type,
            time = data.time or 3000
        })
    elseif Config.Notify == 'custom' then
        -- Put Your Code
    end
end

TakePhoto = function()
    if Config.FiveManageApiKey then
        exports['screenshot-basic']:requestScreenshotUpload('https://api.fivemanage.com/api/image?apiKey='..Config.FiveManageApiKey..'', 'file', function(data)
            local resp = json.decode(data)
            if resp then
                DestroyMobilePhone()
                CellCamActivate(false, false)
                LoadImageResource(resp.url)
                SetNuiFocus(1, 1)
            end
        end)
    else
        print('PLEASE ENTER THE API KEY TO TAKE A PHOTO.')
        print('PLEASE ENTER THE API KEY TO TAKE A PHOTO.')
        print('PLEASE ENTER THE API KEY TO TAKE A PHOTO.')
    end
end

Config.ShowTextUI = function(text, icon, position)
    if not icon then icon = 'fa-solid fa-eye' end
    if Config.TextUI == '0r_lib' then
        Resmon.Lib.ShowTextUI(text, 'fa-solid fa-eye')
    elseif Config.TextUI == 'qb' then
        exports['qb-core']:DrawText(text, position)
    elseif Config.TextUI == 'esx' then
        ESX = exports["es_extended"]:getSharedObject()
        ESX.TextUI(text, "info")
    elseif Config.TextUI == 'okok' then
        exports['okokTextUI']:Open(text, 'lightgreen', position, false)
    elseif Config.TextUI == 'ox_lib' then
        lib.showTextUI(text, {
            position = position,
            icon = 'hand',
            style = {
                borderRadius = 0,
                backgroundColor = '#48BB78',
                color = 'white'
            }
        })
    elseif Config.TextUI == 'custom' then
        -- Put Your Code
    end
end

Config.HideTextUI = function()
    if Config.TextUI == '0r_lib' then
        Resmon.Lib.HideTextUI()
    elseif Config.TextUI == 'qb' then
        exports['qb-core']:HideText()
    elseif Config.TextUI == 'esx' then
        ESX = exports["es_extended"]:getSharedObject()
        ESX.HideUI()
    elseif Config.TextUI == 'okok' then
        exports['okokTextUI']:Close()
    elseif Config.TextUI == 'ox_lib' then
        lib.hideTextUI()
    elseif Config.TextUI == 'custom' then
        -- Put Your Code
    end
end

Config.VehicleSpawnAddEvent = function(vehicle, plate)
    -- print(vehicle, plate)
    -- vehicle: vehicle
    -- plate: Vehicle Plate
    -- Usage for plate: plate
    TriggerEvent('vehiclekeys:client:SetOwner', plate)
end

Config.EnterGarageEvents = function(vehicle)
    -- vehicle: vehicle
    local vehProps = Resmon.Lib.PropertiesVehicle.Get(vehicle)
end

function CreateBlip(tesx)
    if not tesx then tesx = false end

    if Config.Houses ~= nil then
        if tesx == false then
            for k,v in pairs(Config.Houses) do
                if v.coords.doors[1].coord ~= nil then
                    local blip = AddBlipForCoord(v.coords.doors[1].coord.x, v.coords.doors[1].coord.y, v.coords.doors[1].coord.z)
                    SetBlipSprite(blip, Config.HouseBlipSettings.Id)
                    SetBlipDisplay(blip, 4)
                    SetBlipScale(blip, Config.HouseBlipSettings.Scale)
                    if not Config.HouseBlipSettings.DefaultColor then
                        SetBlipColour(blip, v.blipcolor)
                    else
                        SetBlipColour(blip, Config.HouseBlipSettings.DefaultColor)
                    end
                    SetBlipAsShortRange(blip, true)
                    BeginTextCommandSetBlipName("STRING")
                    AddTextComponentString(v.name)
                    EndTextCommandSetBlipName(blip)
                    SetBlipCategory(blip, 10)
                    table.insert(Blips, blip)
                end
            end
        else
            local pData = Resmon.Lib.GetPlayerData()
            for k,v in pairs(Config.Houses) do
                if v.owner == pData.identifier then
                    local blip = AddBlipForCoord(v.coords.doors[1].coord.x, v.coords.doors[1].coord.y, v.coords.doors[1].coord.z)
                    SetBlipSprite(blip, Config.HouseBlipSettings.Id)
                    SetBlipDisplay(blip, 4)
                    SetBlipScale(blip, Config.HouseBlipSettings.Scale)
                    if not Config.HouseBlipSettings.DefaultColor then
                        SetBlipColour(blip, v.blipcolor)
                    else
                        SetBlipColour(blip, Config.HouseBlipSettings.DefaultColor)
                    end
                    SetBlipAsShortRange(blip, true)
                    BeginTextCommandSetBlipName("STRING")
                    AddTextComponentString(v.name)
                    SetBlipCategory(blip, 11)
                    EndTextCommandSetBlipName(blip)
                    table.insert(Blips, blip)
                end
            end
        end
    end
end

checkJob = function(k)
    local check = false
    local pData = Resmon.Lib.GetPlayerData()
    local JobReal = Config.RealEstates[k].job
    if JobReal == pData.job.name then
        return true 
    end

    return check
end

Citizen.CreateThread(function()
    local uiText = nil
    local NotZone = false
    local showed = false
    while true do
        local Sleep = 2000
        local ped = PlayerPedId()
        local InZone = false
        local pedCoord = GetEntityCoords(ped)
        for k,v in pairs(Config.RealEstates) do
            if v.access ~= nil and v.access ~= 'none' then
                local coord = vec3(v.access.x, v.access.y, v.access.z)
                if #(coord - pedCoord) <= 2.0 then
                    Sleep = 1
                    if checkJob(k) then
                        InZone = true
                        uiText = '[E] Open Real Estate Menu'
                        DrawMarker(20, coord.x, coord.y, coord.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.3, 0.15, 255, 255, 255, 155, false, false, false, 1, false, false, false)
                        if IsControlJustReleased(0, 38) then
                            TriggerServerEvent('0R:NewHouse:OpenReal')
                        end
                    end
                end
            end
        end

        if InZone and not NotZone then
            NotZone = true
            if not showed then
                showed = true
                Config.ShowTextUI(uiText, Icon)
            end
        end

        if not InZone and NotZone then
            NotZone = false
            showed = false
            Config.HideTextUI()
        end

        Citizen.Wait(Sleep)
    end
end)

EnterHouseGarage = function(hcode)
    local hostType = Lng.host
    local pData = Resmon.Lib.GetPlayerData()
    local id = GetHouseIdFromHCode(hcode.hcode)

    LoadGarageColor(id)
    if pData.identifier == Config.Houses[id].owner or pData.identifier == Config.Houses[id].tenant then
        hostType = Lng.guest
    end

    local ped = PlayerPedId()
    local house = Config.Houses[id]
    local housegarage = GetGarageByName(house.garageth)

    TriggerScreenblurFadeOut(100)
    SetNuiFocus(false, false)
    PlayerInHouseCheck = id
    if hcode.with then
        local pveh = GetVehiclePedIsIn(ped, false)
        local plate = Resmon.Lib.GetPlate(pveh)
        local vehProps = lib.getVehicleProperties(pveh)
        local model = GetEntityModel(pveh)
        local modelname = GetDisplayNameFromVehicleModel(model)
        if not Config.UnkownVehicleAllowGarage then
            Resmon.Lib.Callback.Client('0R:Lib:CheckVehicleOwner', function(export)
                if export then
                    Config.EnterGarageEvents(pveh)
                    LoginedHouseGarage = id
                    DoScreenFadeOut(1000)
                    DeleteEntity(pveh)
                    Wait(1000)
                    TriggerServerEvent('0R:Houses:EnterGarageVehicle', plate, vehProps, hcode.hcode, tonumber(hcode.box), modelname, model, hostType)
                    if not housegarage.InHouse then
                        LoadGarageColor(id)
                        TriggerServerEvent('0R:Houses:Server:SetPlayerBucket', hcode.hcode, 'garage', true)
                    else
                        TriggerServerEvent('0R:Houses:Server:SetPlayerBucket', hcode.hcode, 'house', true)
                        LoginedHouse = id
                        SetupManagePad()
                        if Config.AccessMenuAnywhereInHomesTeleport then
                            GetHouseManageInfo(id)
                        end
                    end
                    SetEntityCoordsNoOffset(ped, housegarage.GarageEnterCoord.x, housegarage.GarageEnterCoord.y, housegarage.GarageEnterCoord.z, false, false, true)
                    Wait(1000)
                    PlayerInGarage = true
                    DoScreenFadeIn(1000)
                    LoadGarageVehicles(hcode.hcode)
                    LoadHouseIPL(id)
                    ExitThreads()
                else
                    Config.Notification({title = Lng.error, type = 'error', text = string.format(Lng.notBelongVehicle, plate)})
                end
            end, plate)
        else
            LoginedHouseGarage = id
            PlayerInGarage = true
            Config.EnterGarageEvents(pveh)
            DeleteVehicle(pveh)
            DoScreenFadeOut(1000)
            Wait(1000)
            SetEntityCoordsNoOffset(ped, housegarage.GarageEnterCoord.x, housegarage.GarageEnterCoord.y, housegarage.GarageEnterCoord.z, false, false, true)
            TriggerServerEvent('0R:Houses:EnterGarageVehicle', plate, vehProps, hcode.hcode, tonumber(hcode.box), modelname, model, hostType)
            LoadGarageColor(id)
            if not housegarage.InHouse then
                TriggerServerEvent('0R:Houses:Server:SetPlayerBucket', hcode.hcode, 'garage', true)
            else
                TriggerServerEvent('0R:Houses:Server:SetPlayerBucket', hcode.hcode, 'house', true)
                LoadHouseIPL(id)
                LoginedHouse = id
                if Config.AccessMenuAnywhereInHomesTeleport then
                    GetHouseManageInfo(id)
                end
            end   

            Wait(1000)
            DoScreenFadeIn(1000)
            LoadGarageVehicles(hcode.hcode)
            ExitThreads()
        end
    else
        LoginedHouseGarage = id
        PlayerInGarage = true
        DoScreenFadeOut(200)
        Wait(1000)
        SetEntityCoordsNoOffset(ped, housegarage.GarageEnterCoord.x, housegarage.GarageEnterCoord.y, housegarage.GarageEnterCoord.z, false, false, true)
        LoadHouseIPL(id)
        LoadGarageColor(id)
        if housegarage.InHouse == false then
            TriggerServerEvent('0R:Houses:Server:SetPlayerBucket', hcode.hcode, 'garage', true)
        else
            TriggerServerEvent('0R:Houses:Server:SetPlayerBucket', hcode.hcode, 'house', true)
            LoginedHouse = id
        end
        Wait(1000)
        DoScreenFadeIn(200)
        LoadGarageVehicles(hcode.hcode)
    end
end

LeaveHouseGarage = function(id)
    local house = Config.Houses[id]
    local ped = PlayerPedId()
    local garageOut = vec3(house.coords.garage.x, house.coords.garage.y, house.coords.garage.z)
    DoScreenFadeOut(500)
    Wait(1000)
    SetEntityCoordsNoOffset(ped, garageOut, false, false, true)

    TriggerServerEvent('0R:Houses:Server:SetPlayerBucket', Config.Houses[id].hcode, 'leave', true)
    Wait(1000)
    DoScreenFadeIn(500)
    GetHouseManageInfo(nil)
    for q,s in pairs(SpawnedGarageVehicles) do
        if DoesEntityExist(s) then
            DeleteVehicle(s)
        end
    end
    LoadedVehicles = false
    PlayerInGarage = false
    if Config.Target then
        if AddedGarageTargets[LoginedHouseGarage..'Garage'] then
            RemoveBoxZone(AddedGarageTargets[LoginedHouseGarage..'Garage'])
            AddedGarageTargets[LoginedHouseGarage..'Garage'] = false 
        end
    end
end


RegisterNetEvent('0R:NewHouse:Client:UseLockPickItem', function()
    local checkNearHouse = CheckNearHouse()
    local houseId, stashNo = CheckNearHouseStash()

    if PlayerInHouseCheck ~= 0 then
        if houseId ~= false then
            local success = lib.skillCheck({'easy', 'easy', {areaSize = 60, speedMultiplier = 2}, 'hard'}, {'w'})
            if success then
                if PlayerInHouseCheck == 0 then
                    OpenHouseStash(Config.Houses[houseId].hcode, stashNo)
                else
                    OpenHouseStash(Config.Houses[LoginedHouse].hcode, stashNo)
                end
            else
                Config.Notification({title = Lng.error, text = 'You are failed', type = 'error'})
            end
        end
    end
    
    if checkNearHouse then
        if Config.Houses[checkNearHouse].owner ~= nil then
            local success = lib.skillCheck({'easy', 'easy', {areaSize = 60, speedMultiplier = 2}, 'hard'}, {'w'})
            if success then
                LockPickSuccess(checkNearHouse)
            else
                Config.Notification({title = Lng.error, text = 'You are failed', type = 'error'})
            end
        else
            Config.Notification({title = Lng.error, type = 'error', text = Config.RobberyErrorText})
        end
    end
end)

RegisterNUICallback('ActiveRealEstates', function(data, cb)
    Resmon.Lib.Callback.Client('0R:Housing:AnyActiveRealEstate', function(export)
        if export then
            Config.Notification({
                title = Lng.successfull,
                text = "The estate agent has been notified. He'll be with you as soon as he can.",
                type = 'success',
                time = 7
            }) 
            cb(true)
        else
            Config.Notification({
                title = Lng.error,
                text = "The estate agent's not in town right now.",
                type = 'error',
                time = 7
            }) 
            cb(true)
        end
    end, data.re, tonumber(data.house))
end)

RegisterNetEvent('0R:Housing:SendAlertRealEstateAgent', function(house)
    Config.Notification({
        title = Config.Houses[house].name.. ' - '..house,
        text = "There's someone who wants to buy the house called "..Config.Houses[house].name..". The house address is marked on your map.",
        type = 'success',
        time = 6
    })
    local coords
    if Config.Houses[house].coords.doors[1].x then
        coords = vec3(Config.Houses[house].coords.doors[1].x, Config.Houses[house].coords.doors[1].y, Config.Houses[house].coords.doors[1].z) 
    else
        coords = vec3(Config.Houses[house].coords.doors[1].coord.x, Config.Houses[house].coords.doors[1].coord.y, Config.Houses[house].coords.doors[1].coord.z) 
    end
    local  blip = AddBlipForCoord(coords.x, coords.y, coords.z) 
    SetBlipRoute(blip, true) 
    SetBlipRouteColour(blip, 3)
    SetBlipRouteColour(blip, Config.Houses[house].blipcolor)
    Wait(10000)
    RemoveBlip(blip)
end)

LockPickSuccess = function(house)
    local playerPed = PlayerPedId()
    TaskStartScenarioInPlace(playerPed, "PROP_HUMAN_BUM_BIN", 0, true)
    Citizen.Wait(Config.LockPickAnimTime*1000) -- 10 seconds animation
    ClearPedTasks(playerPed)

    if not Robbery[house] then
        if Config.Houses[house].main == 'noselected' then
            local DoorId = house..'_'..1
            DoorStateV = DoorSystemGetDoorState(DoorId) == 0 and 1 or 0
            if DoorStateV == 1 then
                ILockPickedHouse = house
                OpenHouseMLOLock(house, 1, Config.Houses[house].coords.doors[1])
                Config.Notification({title = Lng.successfull, type = 'success', text = 'You have successfully unlocked the door of the house.'})
            else
                Config.Notification({text = 'The door of this house is already open.', type = 'error', title = Lng.error})
            end
        else
            if Config.Houses[house].coords.doors[1].Lock == true then
                ILockPickedHouse = house
                OpenTeleportHouseDoorLock(house, 1)
                Config.Notification({title = Lng.successfull, type = 'success', text = 'You have successfully unlocked the door of the house.'})
            else
                Config.Notification({text = 'The door of this house is already open.', type = 'error', title = Lng.error})
            end
        end
    else
        Config.Notification({text = 'This house is currently being robbed by someone else.', type = 'error', title = Lng.error})
    end
end

RegisterNetEvent('0R:House:PoliceNotification', function(house)
    local houseData = Config.Houses[house]
    local houseCoord = vec3(houseData.coords.doors[1].coord.x, houseData.coords.doors[1].coord.y, houseData.coords.doors[1].coord.z)
    local houseName = houseData.name 

    -- Notification Part
    local blip = AddBlipForCoord(houseCoord.x, houseCoord.y, houseCoord.z)
    SetBlipSprite(blip, 3)
    SetBlipDisplay(blip, 4) 
    SetBlipScale(blip, 1.0) 
    SetBlipColour(blip, 3) 
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString(houseName.. ' ROBBERY')
    EndTextCommandSetBlipName(blip)

    Config.Notification({title = Lng.successfull, type = 'success', text = 'The house called '..houseName..' is being robbed right now! Look at the map!'})

    Citizen.Wait(Config.DeleteBlipTime*1000)
    RemoveBlip(blip)
end)
local PlayerData = {}
local PlayerJob
local CurrentShopBlips = {}
lib.locale()

AddEventHandler('onResourceStart', function(resourceName)
    if GetCurrentResourceName() == resourceName then
        SpawnObjects()
        TriggerEvent('wn_upnatom:sync')
    end
end)

AddEventHandler('onResourceStop', function(resourceName)
    if GetCurrentResourceName() == resourceName then
        DeleteObjects()
    end
end)

if Config.Framework == "ESX" then
    ESX = exports["es_extended"]:getSharedObject()

    RegisterNetEvent('esx:playerLoaded')
    AddEventHandler('esx:playerLoaded', function(xPlayer)
        PlayerData = xPlayer
        PlayerJob = PlayerData.job
        Wait(2000)
        CreateBlip()
        TriggerEvent('wn_upnatom:sync')
        TriggerServerEvent('wn_upnatom:getcashregisters')
    end)

    RegisterNetEvent('esx:setJob')
    AddEventHandler('esx:setJob', function(job)
        PlayerData.job = job
        PlayerJob = job
        Wait(500)
        DeleteBlip()
        CreateBlip()
    end)

elseif Config.Framework == "qbcore" then
    QBCore = exports['qb-core']:GetCoreObject()

    AddEventHandler('QBCore:Client:OnPlayerLoaded', function()
        PlayerData = QBCore.Functions.GetPlayerData()
        CreateBlip()
        TriggerEvent('wn_upnatom:sync')
        TriggerServerEvent('wn_upnatom:getcashregisters')
    end)
    
    RegisterNetEvent('QBCore:Client:OnJobUpdate', function(JobInfo)
        PlayerData.job = JobInfo
        DeleteBlip()
        CreateBlip()
    end)
    
    RegisterNetEvent('QBCore:Client:OnPlayerUnload', function()
        PlayerData = {}
        DeleteBlip()
    end)
    
end

RegisterNetEvent("wn_upnatom:joboutfit")
AddEventHandler("wn_upnatom:joboutfit", function(data)
    local position = data.position

    if Config.SkinMenu == "qb-clothing" then
        local model = GetEntityModel(cache.ped)
        if model == `mp_m_freemode_01` then
			local Male = {
				outfitData = {
					["pants"]       = { item = Config.Outfits[model][position].outfitData.pants_1, texture = Config.Outfits[GetEntityModel(cache.ped)][position].pants_2},
					["arms"]        = { item = Config.Outfits[model][position].outfitData.arms, texture = 0},  
					["t-shirt"]     = { item = Config.Outfits[model][position].outfitData.tshirt_1, texture = Config.Outfits[GetEntityModel(cache.ped)][position].tshirt_2},  
					["torso2"]      = { item = Config.Outfits[model][position].outfitData.torso_1, texture = Config.Outfits[GetEntityModel(cache.ped)][position].torso_2}, 
					["shoes"]       = { item = Config.Outfits[model][position].outfitData.shoes_1, texture = Config.Outfits[GetEntityModel(cache.ped)][position].shoes_2}
				},
			}
			TriggerEvent('qb-clothing:client:loadOutfit', Male)
		else
			local Female = {
				outfitData = {
					["pants"]       = { item = Config.Outfits[model][position].outfitData.pants_1, texture = Config.Outfits[GetEntityModel(cache.ped)][position].pants_2},
					["arms"]        = { item = Config.Outfits[model][position].outfitData.arms, texture = 0},  
					["t-shirt"]     = { item = Config.Outfits[model][position].outfitData.tshirt_1, texture = Config.Outfits[GetEntityModel(cache.ped)][position].tshirt_2},  
					["torso2"]      = { item = Config.Outfits[model][position].outfitData.torso_1, texture = Config.Outfits[GetEntityModel(cache.ped)][position].torso_2}, 
					["shoes"]       = { item = Config.Outfits[model][position].outfitData.shoes_1, texture = Config.Outfits[GetEntityModel(cache.ped)][position].shoes_2}
				},
			}
			TriggerEvent('qb-clothing:client:loadOutfit', Female)
		end
    end

    if Config.SkinMenu == "fivem-appearance" then
        if not appearance then
            appearance = exports['fivem-appearance']:getPedAppearance(PlayerPedId())
        end
        local model = GetEntityModel(cache.ped)
        if model == `mp_m_freemode_01` then
            undershirt = {component_id = 8, texture = Config.Outfits[model][position].outfitData.tshirt_2, drawable = Config.Outfits[model][position].outfitData.tshirt_1}
            arms = {component_id = 3, texture = 0, drawable = Config.Outfits[model][position].outfitData.arms}
            torso = {component_id = 11, texture = Config.Outfits[model][position].outfitData.torso_2, drawable = Config.Outfits[model][position].outfitData.torso_1}
            pants = {component_id = 4, texture = Config.Outfits[model][position].outfitData.pants_2, drawable = Config.Outfits[model][position].outfitData.pants_1}
            shoes = {component_id = 6, texture = Config.Outfits[model][position].outfitData.shoes_2, drawable = Config.Outfits[model][position].outfitData.shoes_1}
            accesories = {component_id = 7, texture = Config.Outfits[model][position].outfitData.chain_2, drawable = Config.Outfits[model][position].outfitData.chain_1}

            exports['fivem-appearance']:setPedComponents(cache.ped, {torso, undershirt, pants, shoes, accesories, arms})
        else
            undershirt = {component_id = 8, texture = Config.Outfits[model][position].outfitData.tshirt_2, drawable = Config.Outfits[model][position].outfitData.tshirt_1}
            arms = {component_id = 3, texture = 0, drawable = Config.Outfits[model][position].outfitData.arms}
            torso = {component_id = 11, texture = Config.Outfits[model][position].outfitData.torso_2, drawable = Config.Outfits[model][position].outfitData.torso_1}
            pants = {component_id = 4, texture = Config.Outfits[model][position].outfitData.pants_2, drawable = Config.Outfits[model][position].outfitData.pants_1}
            shoes = {component_id = 6, texture = Config.Outfits[model][position].outfitData.shoes_2, drawable = Config.Outfits[model][position].outfitData.shoes_1}
            accesories = {component_id = 7, texture = Config.Outfits[model][position].outfitData.chain_2, drawable = Config.Outfits[model][position].outfitData.chain_1}
            
            exports['fivem-appearance']:setPedComponents(cache.ped, {torso, undershirt, pants, shoes, accesories, arms})
        end
    end
    if Config.SkinMenu == "illenium-appearance" then
        if not appearance then
            appearance = exports['illenium-appearance']:getPedAppearance(PlayerPedId())
        end
        local model = GetEntityModel(cache.ped)
        if model == `mp_m_freemode_01` then
            undershirt = {component_id = 8, texture = Config.Outfits[model][position].outfitData.tshirt_2, drawable = Config.Outfits[model][position].outfitData.tshirt_1}
            arms = {component_id = 3, texture = 0, drawable = Config.Outfits[model][position].outfitData.arms}
            torso = {component_id = 11, texture = Config.Outfits[model][position].outfitData.torso_2, drawable = Config.Outfits[model][position].outfitData.torso_1}
            pants = {component_id = 4, texture = Config.Outfits[model][position].outfitData.pants_2, drawable = Config.Outfits[model][position].outfitData.pants_1}
            shoes = {component_id = 6, texture = Config.Outfits[model][position].outfitData.shoes_2, drawable = Config.Outfits[model][position].outfitData.shoes_1}
            accesories = {component_id = 7, texture = Config.Outfits[model][position].outfitData.chain_2, drawable = Config.Outfits[model][position].outfitData.chain_1}
            
            exports['illenium-appearance']:setPedComponents(cache.ped, {torso, undershirt, pants, shoes, accesories, arms})
        else
            undershirt = {component_id = 8, texture = Config.Outfits[model][position].outfitData.tshirt_2, drawable = Config.Outfits[model][position].outfitData.tshirt_1}
            arms = {component_id = 3, texture = 0, drawable = Config.Outfits[model][position].outfitData.arms}
            torso = {component_id = 11, texture = Config.Outfits[model][position].outfitData.torso_2, drawable = Config.Outfits[model][position].outfitData.torso_1}
            pants = {component_id = 4, texture = Config.Outfits[model][position].outfitData.pants_2, drawable = Config.Outfits[model][position].outfitData.pants_1}
            shoes = {component_id = 6, texture = Config.Outfits[model][position].outfitData.shoes_2, drawable = Config.Outfits[model][position].outfitData.shoes_1}
            accesories = {component_id = 7, texture = Config.Outfits[model][position].outfitData.chain_2, drawable = Config.Outfits[model][position].outfitData.chain_1}

            exports['illenium-appearance']:setPedComponents(cache.ped, {torso, undershirt, pants, shoes, accesories, arms,})
        end
    end
    if Config.SkinMenu == "esx_skin" then
        TriggerEvent('skinchanger:getSkin', function(skin)
            TriggerEvent('skinchanger:loadSkin', Config.Outfits[GetEntityModel(cache.ped)][position].outfitData)
        end)
    end
end)

RegisterNetEvent("wn_upnatom:civiloutfit")
AddEventHandler("wn_upnatom:civiloutfit", function()
    if Config.SkinMenu == "esx_skin" then
        ESX.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin)
            TriggerEvent('skinchanger:loadSkin', skin)
        end)
    elseif Config.SkinMenu == "fivem-appearance" then
        if appearance then
            exports['fivem-appearance']:setPedAppearance(PlayerPedId(), appearance)
            appearance = nil
        end
    elseif Config.SkinMenu == "illenium-appearance" then
        if appearance then
            exports['illenium-appearance']:setPedAppearance(PlayerPedId(), appearance)
            appearance = nil
        end
    elseif Config.SkinMenu == "qb-clothing" then
        TriggerServerEvent('qb-clothes:loadPlayerSkin')
    end
end)

local selectedItems = {}

function buySupply(shopOption)
    local selectedItems = shopOption

    local input = lib.inputDialog(locale('shopname'), {   
        {type = 'slider', label = locale('count'), description = locale('descriptiondialog'), icon = 'weed', min = 1, max = 5}
    })

    local howmuch = input[1]

    if not howmuch or howmuch == "" or  howmuch == 0 or  howmuch == "0" then 
        lib.notify({
            title = locale('shop'),
            description = locale('invalidamount'),
            type = 'error'
        }) 
    else 
        local count = tonumber(howmuch)

        TriggerServerEvent("wn_upnatom:buyitems", selectedItems, count)
    end
end

CreateThread(function()
    for _, v in pairs(Config.Blips) do
        local blip = AddBlipForCoord(v.BlipCoords)
        SetBlipSprite(blip, v.Sprite)
        SetBlipDisplay(blip, v.Display)
        SetBlipScale(blip, v.Scale)
        SetBlipColour(blip, v.Color)
        SetBlipAsShortRange(blip, true)

        BeginTextCommandSetBlipName('STRING')
        AddTextComponentSubstringPlayerName(v.Name)
        EndTextCommandSetBlipName(blip)
    end
end)

function CreateBlip()
    if GetJob() == Config.JobName then 
        for _, v in pairs(Config.JobBlips) do
            local ShopBlips = AddBlipForCoord(v.BlipCoords)
            SetBlipSprite(ShopBlips, v.Sprite)
            SetBlipDisplay(ShopBlips, v.Display)
            SetBlipScale(ShopBlips, v.Scale)
            SetBlipColour(ShopBlips, v.Color)
            SetBlipAsShortRange(ShopBlips, true)

            BeginTextCommandSetBlipName('STRING')
            AddTextComponentSubstringPlayerName(v.Name)
            EndTextCommandSetBlipName(ShopBlips)

            table.insert(CurrentShopBlips, ShopBlips)
        end
    end
end

function Notify(type, title, text, icon, time)
    if Config.Notify == "ESX" then
        ESX.ShowNotification(text)
    elseif Config.Notify == "ox_lib" then
        if type == "success" then
            lib.notify({
                title = title,
                duration = time,
                description = text,
                type = "success"
            })
        elseif type == "inform" then
            lib.notify({
                title = title,
                duration = time,
                description = text,
                type = "inform"
            })
        elseif type == "error" then
            lib.notify({
                title = title,
                duration = time,
                description = text,
                type = "error"
            })
        end
    elseif Config.Notify == "qbcore" then
        if type == "success" then
            QBCore.Functions.Notify(text, "success")
        elseif type == "info" then
            QBCore.Functions.Notify(text, "primary")
        elseif type == "error" then
            QBCore.Functions.Notify(text, "error")
        end
    end
end

function GetJob()
    if Config.Framework == "ESX" then
        if ESX.GetPlayerData().job then
            return ESX.GetPlayerData().job.name
        else
            return false
        end
    elseif Config.Framework == "qbcore" then
        if QBCore.Functions.GetPlayerData().job then
            return QBCore.Functions.GetPlayerData().job.name
        else
            return false
        end
    end
end

function DeleteBlip()
	if CurrentShopBlips[1] ~= nil then
		for i=1, #CurrentShopBlips, 1 do
		RemoveBlip(CurrentShopBlips[i])
		CurrentShopBlips[i] = nil
		end
	end
end

function GetRandomForSale()
    -- Get a list of all available ice creams
    local sellStuff = {}
    for _, stufftosell in pairs(Config.SellStuff) do
        table.insert(sellStuff, stufftosell)
    end

    -- Select a random ice cream from the list
    local randomIndex = math.random(1, #sellStuff)
    local randomsellStuff = sellStuff[randomIndex]

    -- Return the selected ice cream and its item price
    return randomsellStuff, randomsellStuff.ItemPrice
end

function AddStats(type, amount)
    if Config.Framework == "ESX" then
        TriggerEvent('esx_status:add', type, amount)
    elseif Config.Framework == "qbcore" then
        TriggerServerEvent('QBCore:Server:SetMetaData', type, amount)
    end
end
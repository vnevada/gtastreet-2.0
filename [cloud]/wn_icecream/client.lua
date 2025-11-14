ESX = exports["es_extended"]:getSharedObject()
local CurrentShopBlips = {}
local PlayerData = {}
local PlayerJob
local isBuying = false

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
	PlayerData = xPlayer
	PlayerJob = PlayerData.job
	Wait(2000)
    CreateBlip()
end)

RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
	PlayerData.job = job
	PlayerJob = job
	Wait(500)
    DeleteBlip()
    CreateBlip()
end)

-- Define the Options table outside of the loop
local Options = {}

for icecreamName, icecreamData in pairs(Config.IceCreams) do

    local requiredItemsTable = {} -- Create a table to hold required items
    local addItemsTable = {} -- Create a table to hold additional items

    for _, requiredItem in ipairs(icecreamData.RequiredItems) do
        local itemName = requiredItem.item
        local itemCount = requiredItem.count

        for _, itemvole in ipairs(icecreamData.AddItems) do
            local itemName1 = itemvole.item
            local itemCount1 = itemvole.count

            table.insert(requiredItemsTable, {item = itemName, count = itemCount})
            table.insert(addItemsTable, {item = itemName1, count = itemCount1})

        end
    end

    Options[icecreamName] = {
        title = icecreamData.Title,
        description = icecreamData.Description,
        image = icecreamData.Image,
        onSelect = function()
            if lib.progressCircle({
                duration = Config.CookingDuration,
                label = TranslateCap('makingabucket'),
                useWhileDead = false,
                canCancel = true,
                disable = {
                    car = true,
                    move = true,
                },
                anim = {
                    dict = 'anim@amb@clubhouse@tutorial@bkr_tut_ig3@',
			        clip = 'machinic_loop_mechandplayer',
                },
            }) 
            then 
                TriggerServerEvent("wn_icecream:crafticecreams", requiredItemsTable, addItemsTable) 
            else 
                lib.notify({
                    title = TranslateCap('polarice'),
                    description = TranslateCap('cancel'),
                    duration = 5000,
                    type = 'error'
                })
            end
        end,
    }
end


RegisterNetEvent('wn_icecream:opencraftingmenu', function()
    lib.registerContext({
        id = 'craftingmenu_menu',
        title = TranslateCap('craftingmenu'),
        options = Options,
    })
    lib.showContext('craftingmenu_menu')
end)

-- Define the Options table outside of the loop
local OptionsScooping = {}

for icecreamName, icecreamData in pairs(Config.ScoopIceCreams) do

    local requiredItemsTableScooping= {} -- Create a table to hold required items
    local addItemsTableScooping = {} -- Create a table to hold additional items

    for _, requiredItem in ipairs(icecreamData.RequiredItems) do
        local itemName = requiredItem.item
        local itemCount = requiredItem.count

        for _, itemvole in ipairs(icecreamData.AddItems) do
            local itemName1 = itemvole.item
            local itemCount1 = itemvole.count

            table.insert(requiredItemsTableScooping, {item = itemName, count = itemCount})
            table.insert(addItemsTableScooping, {item = itemName1, count = itemCount1})

        end
    end

    OptionsScooping[icecreamName] = {
        title = icecreamData.Title,
        description = icecreamData.Description,
        image = icecreamData.Image,
        onSelect = function()
            TriggerServerEvent("wn_icecream:scoopicecreams", requiredItemsTableScooping, addItemsTableScooping)
        end,
    }
end

RegisterNetEvent('wn_icecream:openscoopingmenu', function()
    lib.registerContext({
        id = 'scoopingmenu_menu',
        title = TranslateCap('scoopicecream'),
        options = OptionsScooping,
    })
    lib.showContext('scoopingmenu_menu')
end)

exports.ox_target:addSphereZone({
    coords = Config.ScoopIceCreamsCoords,
    radius = 1,
    debug = Config.EnableDebug,
    options = {
        {
            name = 'open_scooping_menu1',
            event = 'wn_icecream:openscoopingmenu',
            icon = 'fa-solid fa-suitcase',
            label = TranslateCap('startscoopicecream')
        }
    }
})

-- Define the Options table outside of the loop
local OptionsPopsicle = {}

for icecreamName, icecreamData in pairs(Config.Popsicle) do

    local requiredItemsTablePopsicle= {} -- Create a table to hold required items
    local addItemsTablePopsicle = {} -- Create a table to hold additional items

    for _, requiredItem in ipairs(icecreamData.RequiredItems) do
        local itemName = requiredItem.item
        local itemCount = requiredItem.count

        for _, itemvole in ipairs(icecreamData.AddItems) do
            local itemName1 = itemvole.item
            local itemCount1 = itemvole.count

            table.insert(requiredItemsTablePopsicle, {item = itemName, count = itemCount})
            table.insert(addItemsTablePopsicle, {item = itemName1, count = itemCount1})

        end
    end

    OptionsPopsicle[icecreamName] = {
        title = icecreamData.Title,
        description = icecreamData.Description,
        image = icecreamData.Image,
        onSelect = function()
            TriggerEvent("wn_icecream:freezepops", requiredItemsTablePopsicle, addItemsTablePopsicle)
        end,
    }
end

RegisterNetEvent('wn_icecream:freezepops')
AddEventHandler('wn_icecream:freezepops', function(requiredItemsTablePopsicle, addItemsTablePopsicle)
    if lib.progressCircle({
        duration = Config.FreezingDuration,
        label = TranslateCap('freezepops'),
        useWhileDead = false,
        canCancel = true,
        disable = {
            car = true,
            move = true,
        },
        anim = {
            dict = 'random@shop_tattoo',
			clip = '_idle_a',
        },
    }) 
    then 
        TriggerServerEvent("wn_icecream:popsiclecreate", requiredItemsTablePopsicle, addItemsTablePopsicle) 
    else 
        lib.notify({
            title = TranslateCap('polarice'),
            description = TranslateCap('cancel'),
            duration = 5000,
            type = 'error'
        })
    end
end)

exports.ox_target:addSphereZone({
    coords = Config.PopsicleCoords,
    radius = 1,
    rotation = Config.PopsicleCoordsHeading,
    debug = Config.EnableDebug,
    options = {
        {
            name = 'open_craftingmenu_menu',
            event = 'wn_icecream:openpopsiclemenu',
            icon = 'fa-solid fa-suitcase',
            label = TranslateCap('freezeuppops')
        }
    }
})

RegisterNetEvent('wn_icecream:openpopsiclemenu', function()
    lib.registerContext({
        id = 'popsiclemenu_menu',
        title = TranslateCap('popsiclemenu'),
        options = OptionsPopsicle,
    })
    lib.showContext('popsiclemenu_menu')
end)

local spawnedPeds = {}
local cansell = false

RegisterNetEvent('wn_icecream:spawnbuyer')
AddEventHandler('wn_icecream:spawnbuyer', function()
    if cansell then
        if isBuying == false then 
            isBuying = true
            local randomIndex = math.random(1, #Config.PedModel)
            local pedModel = Config.PedModel[randomIndex]
            local mathrandomforwpawn = math.random(100,1000)

            local pedHash = GetHashKey(pedModel)

            RequestModel(pedHash)

            while not HasModelLoaded(pedHash) do
                Citizen.Wait(0)
            end

            Wait(mathrandomforwpawn)

            local ped = CreatePed(4, pedHash, Config.PedSpawnCoords, 0.0, true, true)
            
            if DoesEntityExist(ped) then
                table.insert(spawnedPeds, ped)
                Wait(2500)
                TaskGoToCoordAnyMeans(ped, 277.0736, 137.7697, 104.4436, 1.0, -1, 150, 0xbf800000)
                TaskGoStraightToCoord(ped, 280.1746, 147.3907, 104.2905, 1.0, -1, 150, 0xbf800000)
                Wait(4000)
                TaskGoStraightToCoord(ped, 278.8930, 142.8155, 104.4436, 1.0, -1, 150, 0xbf800000)
                Wait(3000)
                TaskGoStraightToCoord(ped, 276.8025, 136.7938, 104.4436, 1.0, -1, 150, 0xbf800000)
                SetEntityHeading(ped, 150)
                Wait(6000)

                local randomIceCream, itemPrice = GetRandomIceCream()

                if Config.EnableDebug then 
                    print("Ice Cream Title: " .. randomIceCream.Title)
                    print("Item Price: " .. itemPrice[1].price .. " " .. itemPrice[1].item)
                end

                local icecreamname = itemPrice[1].item
                local icecreamprice = itemPrice[1].price

                Wait(4000)

                lib.notify({
                    title = TranslateCap('customer'),
                    description = TranslateCap('whathewants') .. randomIceCream.Title,
                    duration = 20000,
                    type = 'success'
                })

                local parameters = {
                    coords = Config.SellTargetCoords,
                    radius = 1,
                    debug = Config.EnableDebug,
                    options = {
                        {
                            name = 'selltoguy',
                            event = "wn_iceceream:startselling",
                            icon = "fas fa-sign-in-alt",
                            label = TranslateCap('giveicecream'),
                            onSelect = function()
                                TriggerServerEvent("wn_iceceream:startselling", icecreamname, icecreamprice)
                            end,
                            groups = Config.JobName,
                            distance = 4,
                        }
                    }
                }

                zoneid = exports.ox_target:addSphereZone(parameters)
            end
        else 
            lib.notify({
                title = TranslateCap('desk'),
                description = TranslateCap('havecustomer'),
                duration = 5000,
                type = 'error'
            })
        end
    else 
        lib.notify({
            title = TranslateCap('desk'),
            description = TranslateCap('nosignon'),
            duration = 5000,
            type = 'error'
        })
    end
end)

local parameterssignoff = {
    coords = Config.SwitchForSign,
    radius = 0.5,
    debug = Config.EnableDebug,
    options = {
        {
            name = 'turnsignon',
            icon = "fas fa-sign-in-alt",
            label = TranslateCap('turnsignoff'),
            onSelect = function()
                cansell = false
                TriggerEvent("wn_icecream:removezoneoff")
                Wait(500)
                TriggerEvent("wn_icecream:addzoneon")
                lib.notify({
                    title = TranslateCap('desk'),
                    description = TranslateCap('turnedoffsign'),
                    duration = 5000,
                    type = 'success'
                })
            end,
            groups = Config.JobName,
            distance = 4,
        }
    }
}

local parameterssignon = {
    coords = Config.SwitchForSign,
    radius = 0.5,
    debug = Config.EnableDebug,
    options = {
        {
            name = 'turnsignoff',
            icon = "fas fa-sign-in-alt",
            label = TranslateCap('turnsignon'),
            onSelect = function()
                cansell = true
                TriggerEvent("wn_icecream:removezoneon")
                Wait(500)
                TriggerEvent("wn_icecream:addzoneoff")
                lib.notify({
                    title = TranslateCap('desk'),
                    description = TranslateCap('turnedonsign'),
                    duration = 5000,
                    type = 'success'
                })
            end,
            groups = Config.JobName,
            distance = 4,
        }
    }
}

CreateThread(function()
    if cansell == false then 
        TriggerEvent("wn_icecream:addzoneon")
        Wait(500)
        TriggerEvent("wn_icecream:removezoneoff")
    else 
        TriggerEvent("wn_icecream:addzoneoff")
        Wait(500)
        TriggerEvent("wn_icecream:removezoneon")
    end
end)

RegisterNetEvent('wn_icecream:addzoneoff')
AddEventHandler('wn_icecream:addzoneoff', function()
    zoneidSignOff = exports.ox_target:addSphereZone(parameterssignoff)
end)

RegisterNetEvent('wn_icecream:addzoneon')
AddEventHandler('wn_icecream:addzoneon', function()
    zoneidSignOn = exports.ox_target:addSphereZone(parameterssignon)
end)

RegisterNetEvent('wn_icecream:removezoneoff')
AddEventHandler('wn_icecream:removezoneoff', function()
    exports.ox_target:removeZone(zoneidSignOff)
end)

RegisterNetEvent('wn_icecream:removezoneon')
AddEventHandler('wn_icecream:removezoneon', function()
    exports.ox_target:removeZone(zoneidSignOn)
end)

RegisterNetEvent('wn_icecream:removeped')
AddEventHandler('wn_icecream:removeped', function()
    exports.ox_target:removeZone(zoneid)
    for _, ped in ipairs(spawnedPeds) do
        if DoesEntityExist(ped) then
            SetEntityHeading(ped,  332)
            Wait(2500)
            TaskGoToCoordAnyMeans(ped, 272.2276, 149.8056, 104.4426, 1.0, -1, 786603, 0xbf800000)
            TaskGoStraightToCoord(ped, 278.8930, 142.8155, 104.4436, 1.0, -1, 786603, 0xbf800000)
            Wait(3500)
            TaskGoStraightToCoord(ped, 280.1746, 147.3907, 104.2905, 1.0, -1, 786603, 0xbf800000)
            Wait(4500)
            TaskGoStraightToCoord(ped, 272.2276, 149.8056, 104.4426, 1.0, -1, 786603, 0xbf800000)
            Wait(3000)
            TaskGoToCoordAnyMeans(ped, 272.2276, 149.8056, 104.4426, 1.0, -1, 786603, 0xbf800000)
            Wait(3555)
            DeleteEntity(ped)
        end
    end
    isBuying = false
    spawnedPeds = {}
    TriggerEvent("wn_icecream:spawnbuyer")
end)

lib.callback.register('wn_icecream:startscooping', function()

	return lib.progressCircle({
		label = TranslateCap('scoopingicecream'),
		duration = Config.ScoopingDuration,
		canCancel = true,
		disable = {
			move = true,
			combat = true,
		},
		anim = {
			dict = 'anim@amb@clubhouse@tutorial@bkr_tut_ig3@',
			clip = 'machinic_loop_mechandplayer',
		}
	})
end)

lib.callback.register('wn_icecream:wash', function()

	return lib.progressCircle({
		label = TranslateCap('wash'),
		duration = Config.WashingDuration,
		canCancel = true,
		disable = {
			move = true,
			combat = true,
		},
		anim = {
			dict = 'anim@amb@clubhouse@tutorial@bkr_tut_ig3@',
			clip = 'machinic_loop_mechandplayer',
		}
	})
end)

function GetRandomIceCream()
    -- Get a list of all available ice creams
    local iceCreams = {}
    for _, iceCream in pairs(Config.IceCreamsSell) do
        table.insert(iceCreams, iceCream)
    end

    -- Select a random ice cream from the list
    local randomIndex = math.random(1, #iceCreams)
    local randomIceCream = iceCreams[randomIndex]

    -- Return the selected ice cream and its item price
    return randomIceCream, randomIceCream.ItemPrice
end

exports.ox_target:addSphereZone({
    coords = Config.IceCreamsCoords,
    radius = 1,
    debug = Config.EnableDebug,
    options = {
        {
            name = 'open_craftingmenu_menu',
            event = 'wn_icecream:opencraftingmenu',
            icon = 'fa-solid fa-suitcase',
            label = TranslateCap('startcreatingicecream')
        }
    }
})

exports.ox_target:addSphereZone({
    coords = Config.StartSellingIcecream,
    radius = 1,
    debug = Config.EnableDebug,
    options = {
        {
            name = 'icecreamshop',
            event = "wn_icecream:spawnbuyer",
            icon = "fas fa-sign-in-alt",
            label = TranslateCap('askcustomertocome'),
            groups = Config.JobName,
            distance = 4,
        }
    }
})

RegisterNetEvent('wn_icecream:opencleaningmenu', function()
    lib.registerContext({
        id = 'washmenu',
        title = TranslateCap('washmenu'),
        options = {
            {
                title = TranslateCap('washthescoop'),
                image = "https://cdn.discordapp.com/attachments/1164637444352770169/1164993784929595484/icecream_scoop.png?ex=65453c02&is=6532c702&hm=4711a80b140c0d1add0d6472d32a07cb9dbd1986dfb05db05bf05b5a99652980&",
                onSelect = function()
                    TriggerServerEvent("wn_icecream:cleanscoop")
                end     
            }
        }
    })


    lib.showContext('washmenu')
end)

exports.ox_target:addSphereZone({
    coords = Config.WashCoords,
    radius = 1,
    debug = Config.EnableDebug,
    options = {
        {
            name = 'opencloakroom',
            event = "wn_icecream:opencleaningmenu",
            icon = "fas fa-sign-in-alt",
            label = TranslateCap('opencleaningmenu'),
            distance = 4,
            groups = Config.JobName,
        }
    }
})

CreateThread(function()
    TriggerServerEvent("wn_icecream:registershop")
end)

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
    if ESX.GetPlayerData().job.name == Config.JobName then 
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

function DeleteBlip()
	if CurrentShopBlips[1] ~= nil then
		for i=1, #CurrentShopBlips, 1 do
		RemoveBlip(CurrentShopBlips[i])
		CurrentShopBlips[i] = nil
		end
	end
end

RegisterNetEvent('wn_icecream:openshop')
AddEventHandler('wn_icecream:openshop', function()
    exports.ox_inventory:openInventory('shop', { type = "IceCreamShop", id = 1 })
end)

exports.ox_target:addSphereZone({
    coords = Config.IceCreamShop,
    radius = 1,
    debug = Config.EnableDebug,
    options = {
        {
            name = 'icecreamshop',
            event = "wn_icecream:openshop",
            icon = "fas fa-sign-in-alt",
            label = TranslateCap('open_shop'),
            groups = Config.JobName,
            distance = 4,
        }
    }
})

RegisterNetEvent('wn_icecream:openbossmenu')
AddEventHandler('wn_icecream:openbossmenu', function()
	TriggerEvent('esx_society:openBossMenu', Config.JobName, function(data, menu) end, { wash = false })
end)

if Config.EnableBossMenu then
    exports.ox_target:addSphereZone({
        coords = Config.IceCreamBossmenu,
        radius = 1,
        debug = Config.EnableDebug,
        options = {
            {
                name = 'icecreambossmenu',
                event = "wn_icecream:openbossmenu",
                icon = "fas fa-sign-in-alt",
                label = TranslateCap('open_bossmenu'),
                groups = Config.JobName,
                distance = 4,
            }
        }
    })
end

exports.ox_target:addSphereZone({
    coords = Config.CloakroomCoords,
    radius = 1,
    debug = Config.EnableDebug,
    options = {
        {
            name = 'opencloakroom',
            event = "wn_icecream:openclothingmenu",
            icon = "fas fa-sign-in-alt",
            label = TranslateCap('cloakrooms'),
            distance = 4,
            groups = Config.JobName,
        }
    }
})

RegisterNetEvent('wn_icecream:opencloathing', function()
    lib.registerContext({
        id = 'cloakrooms',
        title = TranslateCap('washmenu'),
        options = {
            {
                title = "Set job uniform",
                onSelect = function()
                    TriggerEvent('skinchanger:getSkin', function(skin)
                        local uniformObject
                        
                        sex = (skin.sex == 0) and "male" or "female"
                
                        uniformObject = Config.Uniforms[sex]
                
                        if uniformObject then
                            TriggerEvent('skinchanger:loadClothes', skin, uniformObject)
                
                        else
                            ESX.ShowNotification(TranslateCap('no_outfit'))
                        end
                    end)
                end       
            },
            {
                title = "Set civilian clothes",
                onSelect = function()
                    ESX.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin)
                        TriggerEvent('skinchanger:loadSkin', skin)
                    end)
                end       
            }
        }
    })


    lib.showContext('cloakrooms')
end)

RegisterNetEvent('wn_icecream:openclothingmenu')
AddEventHandler('wn_icecream:openclothingmenu', function()
	if Config.SkinMenu == "illenium" then 
        TriggerEvent("illenium-appearance:client:openClothingShopMenu")
    elseif Config.SkinMenu == "fivem-appearance" then 
        TriggerEvent("fivem-appearance:clothingShop")
    elseif Config.SkinMenu == "esx_skin" then 
        TriggerEvent("wn_icecream:opencloathing")
    end
end)
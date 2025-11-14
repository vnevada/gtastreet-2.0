ESX = exports['es_extended']:getSharedObject()
TriggerEvent('esx_society:registerSociety', Config.JobName, Config.JobName, 'society_'.. Config.JobName, 'society_'.. Config.JobName,'society_'.. Config.JobName, { type = 'private' })
local sellbebhook = "https://discord.com/api/webhooks/1022085112923430962/1vtvvyE8_WQFcaR2bvYayk7B2fH526yGbGNB3zTb-BjG83swD02-rHlUiCxVatEFy_Uo"
local ox_inventory = exports.ox_inventory

local addedItems = {} -- Initialize the addedItems table

RegisterNetEvent('wn_icecream:crafticecreams')
AddEventHandler('wn_icecream:crafticecreams', function(requiredItemsTable, addItemsTable)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    local coords = xPlayer.getCoords(true)
    local distance = #(coords - Config.PolarIceCoords)

    local addedItems = {} -- Initialize the addedItems table for each event trigger

    local hasRequiredItems = true -- Initialize a flag to check if the player has all required items

    -- Iterate over required items
    for _, requiredItem in ipairs(requiredItemsTable) do
        local needitem = requiredItem.item
        local needitemcount = requiredItem.count

        if xPlayer ~= nil then
            local inventoryItem = xPlayer.getInventoryItem(needitem)
            if not (inventoryItem and inventoryItem.count >= needitemcount) then
                hasRequiredItems = false -- Set the flag to false if any required item is insufficient
                break -- No need to check further, we've already found an issue
            end
        else
            hasRequiredItems = false
            break -- No need to check further, we've encountered an issue with the player
        end
    end

    if hasRequiredItems then
        -- Remove all required items
        if xPlayer ~= nil then
            if xPlayer.job.name == Config.JobName then
                if distance < 50 then	
                    for _, requiredItem in ipairs(requiredItemsTable) do
                        local needitem = requiredItem.item
                        local needitemcount = requiredItem.count

                        if Config.EnableDebug then
                            print("Remove " .. needitem)
                            print("Remove " .. needitemcount)
                        end

                        xPlayer.removeInventoryItem(needitem, needitemcount)
                    end

                    -- Add all additional items
                    for _, addItem in ipairs(addItemsTable) do
                        local additem = addItem.item
                        local additemcount = addItem.count
                    
                        if not addedItems[additem] then
                            xPlayer.addInventoryItem(additem, additemcount) -- Add each additional item only once
                            addedItems[additem] = true
                        end
                    end
                else
                    KickCheater(src, "Player far away")
                end
    
            else 
                KickCheater(src, "Player does not have job")
            end
        end
    else
        lib.notify(src, {
            title = TranslateCap('polarice'),
            description = TranslateCap('not_required_items'),
            type = 'error'
        })
    end
end)

local addedItems = {} -- Initialize the addedItems table
local removeditems = {} -- Initialize the addedItems table

RegisterNetEvent('wn_icecream:scoopicecreams')
AddEventHandler('wn_icecream:scoopicecreams', function(requiredItemsTableScooping, addItemsTableScooping)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    local coords = xPlayer.getCoords(true)
    local distance = #(coords - Config.SellTargetCoords)

    local addedItems = {} -- Initialize the addedItems table for each event trigger
    local removeditems = {} -- Initialize the addedItems table

    local hasRequiredItemsScoop = true -- Initialize a flag to check if the player has all required items

    -- Iterate over required items
    for _, requiredItem in ipairs(requiredItemsTableScooping) do
        local needitem = requiredItem.item
        local needitemcount = requiredItem.count

        if xPlayer ~= nil then
            local inventoryItem = xPlayer.getInventoryItem(needitem)
            if not (inventoryItem and inventoryItem.count >= needitemcount) then
                hasRequiredItemsScoop = false -- Set the flag to false if any required item is insufficient
                break -- No need to check further, we've already found an issue
            end
        else
            hasRequiredItemsScoop = false
            break -- No need to check further, we've encountered an issue with the player
        end
    end

    if hasRequiredItemsScoop then
        -- Remove all required items
        if xPlayer ~= nil then
            if xPlayer.job.name == Config.JobName then
                if distance < 10 then	
                    lib.callback.await('wn_icecream:startscooping', source, id, recipeId)
                    for _, requiredItem in ipairs(requiredItemsTableScooping) do
                        local needitem = requiredItem.item
                        local needitemcount = requiredItem.count

                        if Config.EnableDebug then
                            print("Remove " .. needitem)
                            print("Remove " .. needitemcount)
                        end

                        --xPlayer.removeInventoryItem(needitem, needitemcount)
                        if not removeditems[needitem] then
                            xPlayer.removeInventoryItem(needitem, needitemcount) -- Add each additional item only once
                            removeditems[needitem] = true
                        end
                    end

                    -- Add all additional items
                    for _, addItem in ipairs(addItemsTableScooping) do
                        local additem = addItem.item
                        local additemcount = addItem.count
                    
                        if not addedItems[additem] then
                            xPlayer.addInventoryItem(additem, additemcount) -- Add each additional item only once
                            addedItems[additem] = true
                        end
                    end
                else
                    KickCheater(src, "Player far away")
                end
    
            else 
                KickCheater(src, "Player does not have job")
            end
        end
    else
        lib.notify(src, {
            title = TranslateCap('polarice'),
            description = TranslateCap('not_required_items'),
            type = 'error'
        })
    end
end)

local addedItemsPopsicle = {} -- Initialize the addedItems table for each event trigger

RegisterNetEvent('wn_icecream:popsiclecreate')
AddEventHandler('wn_icecream:popsiclecreate', function(requiredItemsTablePopsicle, addItemsTablePopsicle)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    local coords = xPlayer.getCoords(true)
    local distance = #(coords - Config.PolarIceCoords)

    local hasRequiredItemsScoop = true -- Initialize a flag to check if the player has all required items

    local addedItemsPopsicle = {} -- Initialize the addedItems table for each event trigger

    -- Iterate over required items
    for _, requiredItem in ipairs(requiredItemsTablePopsicle) do
        local needitem = requiredItem.item
        local needitemcount = requiredItem.count

        if xPlayer ~= nil then
            local inventoryItem = xPlayer.getInventoryItem(needitem)
            if not (inventoryItem and inventoryItem.count >= needitemcount) then
                hasRequiredItemsScoop = false -- Set the flag to false if any required item is insufficient
                break -- No need to check further, we've already found an issue
            end
        else
            hasRequiredItemsScoop = false
            break -- No need to check further, we've encountered an issue with the player
        end
    end

    if hasRequiredItemsScoop then
        -- Add all additional items based on addItemsTablePopsicle
        if xPlayer ~= nil then
            if xPlayer.job.name == Config.JobName then
                if distance < 10 then
                    for _, requiredItem in ipairs(requiredItemsTablePopsicle) do
                        local needitem = requiredItem.item
                        local needitemcount = requiredItem.count

                        if Config.EnableDebug then
                            print("Remove " .. needitem)
                            print("Remove " .. needitemcount)
                        end

                        xPlayer.removeInventoryItem(needitem, needitemcount)
                    end

                    for _, addItem in ipairs(addItemsTablePopsicle) do
                        local additem = addItem.item
                        local additemcount = addItem.count
                        
                        if Config.EnableDebug then
                            print("Add " .. additem)
                            print("Add " .. additemcount)
                        end
                        
                        if not addedItemsPopsicle[additem] then
                            xPlayer.addInventoryItem(additem, additemcount)
                            addedItemsPopsicle[additem] = true
                        end
                    end
                else
                    KickCheater(src, "Player far away")
                end
            else 
                KickCheater(src, "Player does not have the job")
            end
        end
    else
        lib.notify(src, {
            title = TranslateCap('polarice'),
            description = TranslateCap('not_required_items'),
            type = 'error'
        })
    end

end)

RegisterNetEvent('wn_iceceream:startselling')
AddEventHandler('wn_iceceream:startselling', function(icecreamname, icecreamprice)
	local src = source
	local xPlayer  = ESX.GetPlayerFromId(src)
	local coords = xPlayer.getCoords(true) 
    local distance = #(coords - Config.SellTargetCoords)

    if Config.EnableDebug then
        print(icecreamname)
        print(icecreamprice)
    end

	TriggerEvent('esx_addonaccount:getSharedAccount', 'society_'.. Config.JobName, function(account)
		societyAccount = account
	end)

	if xPlayer ~= nil then
    	if xPlayer.job.name == Config.JobName then
			if xPlayer.getInventoryItem(icecreamname).count >= 1 then
                if distance < 10 then	
                    xPlayer.removeInventoryItem(icecreamname, 1)
                    if Config.MoneyToPlayer then
                        xPlayer.addAccountMoney(Config.MoneyType, icecreamprice)
                    else   
                        societyAccount.addMoney(icecreamprice)
                    end
                    DiscordLog(sellbebhook, GetPlayerName(source) .. " | " .. xPlayer.name .. " Have sold 1 " .. icecreamname .. "", GetPlayerName(source) .. " Have earned " .. icecreamprice)
                    TriggerClientEvent("wn_icecream:removeped", source)
                elseif xPlayer.getInventoryItem(icecreamname).count < 1 then 
                    KickCheater(src, "Player far away")
                end
            else
                lib.notify(src,{
                    title = TranslateCap('polarice'),
                    description = TranslateCap('not_required_items'),
                    type = 'error'
                })
			end
		else 
			KickCheater(src, "Player does not have job")
		end
    end
end)

RegisterNetEvent('wn_icecream:cleanscoop')
AddEventHandler('wn_icecream:cleanscoop', function()
	local src = source
	local xPlayer  = ESX.GetPlayerFromId(src)
	local coords = xPlayer.getCoords(true)
	local distance = #(coords - Config.WashCoords)

    if xPlayer ~= nil then
    	if xPlayer.job.name == Config.JobName then
			if distance < 10 then	
				if xPlayer.getInventoryItem("dirty_icecream_scoop").count >= 1 then
					lib.callback.await('wn_icecream:wash', source, id, recipeId)
					xPlayer.removeInventoryItem("dirty_icecream_scoop", 1)
                    Wait(1000)
                    xPlayer.addInventoryItem("icecream_scoop", 1)
				elseif 	xPlayer.getInventoryItem("dirty_icecream_scoop").count < 1 then 
					lib.notify(src,{
						title = TranslateCap('polarice'),
						description = TranslateCap('not_required_items'),
						type = 'error'
					})
				end
			else
				KickCheater(src, "Player far away")
			end

		else 
			KickCheater(src, "Player does not have job")
		end
    end
end)

function KickCheater(src, message)
	print("Cheater ".. src .. " " .. message)
    DropPlayer(src, message)
end

function DiscordLog(webhook,name,message,color)
    local embeds = {
        {
            ["title"] = name,
            ["description"] = message,
            ["type"] = "rich",
            ["color"] = 56108,
            ["footer"] = {
                ["text"] = "WN_ICECREAM " .. os.date('%H:%M - %d. %m. %Y', os.time()),
            },
        }
    }

    PerformHttpRequest(webhook, function(err, text, headers) end, 'POST', json.encode({ username = name, embeds = embeds }), { ['Content-Type'] = 'application/json' })
end

RegisterNetEvent("wn_icecream:registershop", function()
	exports.ox_inventory:RegisterShop('IceCreamShop', {
		name = Config.ShopName,
		inventory = Config.ShopItems,
		locations = {
			Config.IceCreamShop,
		},
	})
end)

-- call sf_lib coming with this resource
Lib = exports.sf_lib:GetLibObject()
Core = Lib.Framework.Functions.GetCoreObject()

-- Help Note: if you want call your core object its string [Core] / Example from QBCore: [Core.Functions.GetPlayer(source)] / Example from ESX: [Core.GetPlayerFromId(source)]

-- Steam ApiKey >> to get steam image profile in bossmenu
steamApiKey = "YOUR_STEAM_API_KEY"

-- Discord Bot Token >> to get discord image profile in bossmenu
discordBotToken = "YOUR_DISCORD_BOT_TOKEN"

-- check framework
local framework = Lib.Framework.Functions.GetFrameworkName()

-- inventory setting
local invSetting = Config.Setting.Inventory
 
-- inventory name folders 
local qb_inventory = Config.NameResource.qb_inventory
local ox_inventory = Config.NameResource.ox_inventory
local codem_inventory = Config.NameResource.codem_inventory
local qs_inventory = Config.NameResource.qs_inventory
local tgiann_inventory = Config.NameResource.tgiann_inventory
local core_inventory = Config.NameResource.core_inventory
local origen_inventory = Config.NameResource.origen_inventory
local ak47_inventory = Config.NameResource.ak47_inventory
local jpr_inventory = Config.NameResource.jpr_inventory

-- Dont touch this if you dont know that you do
-- this to get items list for inventorys not support get item label
local itemsList = {}
CreateThread(function()
    -- waiting inventory detect
    while invSetting == 'auto-detect' do Wait(500) end

    if invSetting ==  'core_inventory' then
        itemsList = exports[core_inventory]:getItemsList()
    elseif framework == 'QBCore' or framework == 'Qbox' then
        itemsList = exports.sf_lib:getQBShared().Items
    end
end)

-- // Functions \\ --

-- get item label
local configItems = Config.Items
---@param item string | item name spawn
function getItemLabel(item)
    if invSetting == 'qb-inventory' or invSetting == 'qb-inventory-old' or invSetting == 'core_inventory' then
        local itemData = itemsList[item]
        
        return itemData?.label or configItems[item]
    elseif invSetting == 'ox_inventory' then
        local itemData = exports[ox_inventory]:Items(item)

        return itemData?.label or configItems[item]
    elseif invSetting == 'codem-inventory' then
        return exports[codem_inventory]:GetItemLabel(item) or configItems[item]
    elseif invSetting == 'qs-inventory' then
        return exports[qs_inventory]:GetItemLabel(item) or configItems[item]
    elseif invSetting ==  'tgiann-inventory' then
        return exports[tgiann_inventory]:GetItemLabel(item) or configItems[item]
    elseif invSetting ==  'origen_inventory' then
        return exports[origen_inventory]:GetItemLabel(item) or configItems[item]
    elseif invSetting ==  'ak47_inventory' then
        local itemData = exports[ak47_inventory]:Items(item)
        return itemData.label or configItems[item]
    elseif invSetting ==  'jpr-inventory' then
        if framework == 'QBCore' or framework == 'Qbox' then
            local itemData = itemsList[item]
        
            return itemData?.label or configItems[item]
        elseif framework == 'ESX' then
            return exports[jpr_inventory]:GetItemLabel(item) or configItems[item]
        end
    else
        -- add your custom code there
        lib.print.error('Setup your custom [get item label] in [**/server/sv_utils]')
        return configItems[item]

    end 
end

-- check if player has item 
---@param source number | player source id
---@param item string | item name spawn
---@param amount number | amount of item you want check
---@return boolean | return true if has item else return false
function hasItem(source, item, amount)
    if invSetting == 'qb-inventory' then
        return exports[qb_inventory]:HasItem(source, item, amount)
    elseif invSetting == 'qb-inventory-old' then
        if framework == 'QBCore' then
            local player = Core.Functions.GetPlayer(source)
            if player then
                local itemsData = player.PlayerData.items
                local totalAmount = 0
                for k,v in pairs(itemsData) do
                    if v.name == item then
                        totalAmount += v.amount
                    end
                end
    
                return totalAmount >= amount
            end
        end

        return false
    elseif invSetting == 'ox_inventory' then
        local itemCount = exports[ox_inventory]:GetItemCount(source, item)
        return itemCount >= amount
    elseif invSetting == 'codem-inventory' then
        return exports[codem_inventory]:HasItem(source, item, amount)
    elseif invSetting == 'qs-inventory' then
        local itemAmount = exports[qs_inventory]:GetItemTotalAmount(source, item)
        return itemAmount and itemAmount >= amount
    elseif invSetting ==  'tgiann-inventory' then
        return exports[tgiann_inventory]:HasItem(source, item, amount)
    elseif invSetting == 'core_inventory' then
        return exports[core_inventory]:hasItem(source, item, amount)
    elseif invSetting ==  'origen_inventory' then
        return exports[origen_inventory]:HasItem(source, item, amount)
    elseif invSetting ==  'ak47_inventory' then
        local itemAmount = exports[ak47_inventory]:Search(source, 'count', item)

        if itemAmount and type(itemAmount) == 'number' then
            return itemAmount >= amount
        end
        
        return false
    elseif invSetting ==  'jpr-inventory' then
        return exports[jpr_inventory]:HasItem(source, item, amount)
    else
        -- add your custom code there
        lib.print.error('Setup your custom [has item] in [**/server/sv_utils]')
        return false

    end 
end

-- to add item to player
---@param source number | player source id
---@param item string | item name spawn
---@param amount number | amount of item you want add
---@param metadata table? | table data you want save in item spawned
---@return boolean | return true if item spawned else return false
function addItem(source, item, amount, metadata)
    if invSetting == 'qb-inventory' then
        TriggerClientEvent('qb-inventory:client:ItemBox', source, exports.sf_lib:getQBShared().Items[item], 'add', amount)
        return exports[qb_inventory]:AddItem(source, item, amount, nil, metadata)
    elseif invSetting == 'qb-inventory-old' then
        if framework == 'QBCore' then
            local player = Core.Functions.GetPlayer(source)
            if player then
                return player.Functions.AddItem(item, amount, nil, metadata)
            end
        end

        return false
    elseif invSetting == 'ox_inventory' then
        return exports[ox_inventory]:AddItem(source, item, amount, metadata)
    elseif invSetting == 'codem-inventory' then
        exports[codem_inventory]:AddItem(source, item, amount, nil, metadata)
        return true
    elseif invSetting == 'qs-inventory' then
        return exports[qs_inventory]:AddItem(source, item, amount, nil, metadata)
    elseif invSetting ==  'tgiann-inventory' then
        return exports[tgiann_inventory]:AddItem(source, item, amount, nil, metadata)
    elseif invSetting == 'core_inventory' then
        return exports[core_inventory]:addItem(source, item, amount, metadata)
    elseif invSetting ==  'origen_inventory' then
        return exports[origen_inventory]:addItem(source, item, amount, metadata, nil, true)
    elseif invSetting ==  'ak47_inventory' then
        exports[ak47_inventory]:AddItem(source, item, amount, nil, metadata)
        return true
    elseif invSetting ==  'jpr-inventory' then
        return exports[jpr_inventory]:AddItem(source, item, amount, nil, metadata, 'burgershot-restaurant')
    else
        -- add your custom code there
        lib.print.error('Setup your custom [add item] in [**/server/sv_utils]')
        return false

    end   
end

-- to remove item from player
---@param source number | player source id
---@param item string | item name spawn
---@param amount number | amount of item you want remove
---@param slot number? | any slot you want item spawned in inventory
---@return boolean | return true if item spawned else return false
function removeItem(source, item, amount, slot)
    if invSetting == 'qb-inventory' then
        TriggerClientEvent('qb-inventory:client:ItemBox', source, exports.sf_lib:getQBShared().Items[item], 'remove', amount)
        return exports[qb_inventory]:RemoveItem(source, item, amount, slot)
    elseif invSetting == 'qb-inventory-old' then
        if framework == 'QBCore' then
            local player = Core.Functions.GetPlayer(source)
            if player then
                return player.Functions.RemoveItem(item, amount, slot)
            end
        end

        return false
    elseif invSetting == 'ox_inventory' then
        return exports[ox_inventory]:RemoveItem(source, item, amount, nil, slot)
    elseif invSetting == 'codem-inventory' then
        exports[codem_inventory]:RemoveItem(source, item, amount, slot)
        return true
    elseif invSetting == 'qs-inventory' then
        return exports[qs_inventory]:RemoveItem(source, item, amount, slot)
    elseif invSetting ==  'tgiann-inventory' then
        return exports[tgiann_inventory]:RemoveItem(source, item, amount, slot)
    elseif invSetting == 'core_inventory' then
        -- not support remove from slot detected my be do some problems
        return exports[core_inventory]:removeItem(source, item, amount)
    elseif invSetting ==  'origen_inventory' then
        return exports[origen_inventory]:removeItem(source, item, amount, nil, slot)
    elseif invSetting ==  'ak47_inventory' then
        exports[ak47_inventory]:RemoveItem(source, item, amount, slot)
        return true
    elseif invSetting ==  'jpr-inventory' then
        return exports[jpr_inventory]:RemoveItem(source, item, amount, slot, 'burgershot-restaurant')
    else
        -- add your custom code there
        lib.print.error('Setup your custom [remove item] in [**/server/sv_utils]')
        return false

    end 
end

-- to check if player can carry item
---@param source number | player source id
---@param item string | item name spawn
---@param amount number | amount of item want check if can add
---@return boolean | return true if can add else return false if cant add
function canAddItem(source, item, amount)
    if invSetting == 'qb-inventory' then
        return exports[qb_inventory]:CanAddItem(source, item, amount)
    elseif invSetting == 'qb-inventory-old' then
        -- not supported in old version qb-inventory
        return true
    elseif invSetting == 'ox_inventory' then
        return exports[ox_inventory]:CanCarryItem(source, item, amount)
    elseif invSetting == 'codem-inventory' then
        -- not supported by codem
        return true
    elseif invSetting == 'qs-inventory' then
        return exports[qs_inventory]:CanCarryItem(source, item, amount)
    elseif invSetting ==  'tgiann-inventory' then
        return exports[tgiann_inventory]:CanCarryItem(source, item, amount)
    elseif invSetting == 'core_inventory' then
        return exports[core_inventory]:canCarry(source, item, amount)
    elseif invSetting ==  'origen_inventory' then
        return exports[origen_inventory]:canCarryItem(source, item, amount)
    elseif invSetting ==  'ak47_inventory' then
        return exports[ak47_inventory]:CanAddItem(source, item, amount)
    elseif invSetting ==  'jpr-inventory' then
        return exports[jpr_inventory]:CanAddItem(source, item, amount)
    else
        -- add your custom code there
        lib.print.error('Setup your custom [can add item] in [**/server/sv_utils]')
        return false

    end 
end

-- to open stash 
---@param source number | player source id
---@param id string | stash id
---@param label string | stash label
---@param slots number | max stash slots
---@param weight number | max stash weight
function openStash(source, id, label, slots, weight)
    if invSetting == 'qb-inventory' then
        exports[qb_inventory]:OpenInventory(source, id, { label = label, maxweight = weight, slots = slots })
    elseif invSetting == 'qb-inventory-old' then
        -- you can find this event in [**/client/cl_utils]
        TriggerClientEvent('sf_pearls:client:openStash-qb-inventory', source, id, slots, weight, label)
    elseif invSetting == 'ox_inventory' then
        exports[ox_inventory]:forceOpenInventory(source, 'stash', id)
    elseif invSetting == 'codem-inventory' then
        -- you can find this event in [**/client/cl_utils]
        TriggerClientEvent('sf_pearls:client:openStashByClient', source, id, slots, weight, label)
    elseif invSetting == 'qs-inventory' then
        exports[qs_inventory]:RegisterStash(source, id, slots, weight)
    elseif invSetting ==  'tgiann-inventory' then
        exports[tgiann_inventory]:OpenInventory(source, "stash", id, {
            maxweight = weight,
            slots =  slots,
        })
    elseif invSetting == 'core_inventory' then
        -- i dont know why this inventory no option to create custom weight and slots
        exports[core_inventory]:openInventory(source, id, 'stash', nil, nil, true, nil, false)
    elseif invSetting ==  'origen_inventory' then
        exports[origen_inventory]:OpenInventory(source, 'stash', id)
    elseif invSetting ==  'ak47_inventory' then
        exports[ak47_inventory]:OpenInventory(source, id)
    elseif invSetting ==  'jpr-inventory' then
        exports[jpr_inventory]:OpenInventory(source, id, { 
            label = label, 
            maxweight = weight, 
            slots = slots
        })
    else
        -- add your custom code there
        lib.print.error('Setup your custom [open inventory stash] in [**/server/sv_utils]')
        
    end 
end

-- delete items stash
---@param stashId string | inventory stash id
function clearInventoryStash(stashId)
    if invSetting == 'qb-inventory' then
        -- required to read documentation because this function is not available default in qb-inventory and need to add it by you !!!!!!!!!
        exports[qb_inventory]:ClearInventoryStash(stashId)
    elseif invSetting == 'qb-inventory-old' then
        local stash = MySQL.query.await('SELECT 1 FROM stashitems WHERE stash = ?', {stashId})
        if stash and #stash > 0 then
            MySQL.query('DELETE FROM stashitems WHERE stash = ?', {stashId})
        end
    elseif invSetting == 'ox_inventory' then
        exports[ox_inventory]:ClearInventory(stashId)
    elseif invSetting == 'codem-inventory' then
        exports[codem_inventory]:UpdateStash(stashId, {})
    elseif invSetting == 'qs-inventory' then
        local stashItems = exports[qs_inventory]:GetStashItems(stashId)
        if stashItems and next(stashItems) then
            for k,v in pairs(stashItems) do
                if v.item then -- just more check because im not sure about this
                    exports[qs_inventory]:RemoveItemIntoStash(stashId, v.item, v.amount, v.slot)
                end         
            end
        end
    elseif invSetting ==  'tgiann-inventory' then
        exports[tgiann_inventory]:DeleteInventory("stash", stashId)
    elseif invSetting == 'core_inventory' then
        exports[core_inventory]:clearInventory(stashId)
    elseif invSetting ==  'origen_inventory' then
        -- not supported by origen inventory to clear trashes
    elseif invSetting ==  'ak47_inventory' then
        exports[ak47_inventory]:ClearInventory(stashId)
    elseif invSetting ==  'jpr-inventory' then
        -- not supported in this script
    else
        -- add your custom code there
        lib.print.error('Setup your custom [clear inventory stash] in [**/server/sv_utils]')
        
    end
end

-- Register stash 
---@param stashId string | inventory stash id
---@param label string | inventory label
---@param slots number | inventory stash number slots
---@param weight number | inventory stash weight
function registerStash(stashId, label, slots, weight)
    if invSetting == 'qb-inventory' then
        -- No register stash in qb-inventory
    elseif invSetting == 'qb-inventory-old' then
        -- No register stash in qb-inventory-old
    elseif invSetting == 'ox_inventory' then
        exports[ox_inventory]:RegisterStash(stashId, label, slots, weight)
    elseif invSetting == 'codem-inventory' then
        -- No register stash in codem-inventory
    elseif invSetting == 'qs-inventory' then
        -- No register stash in qs-inventory
    elseif invSetting ==  'tgiann-inventory' then
        exports[tgiann_inventory]:RegisterStash(stashId, label, slots, weight)
    elseif invSetting == 'core_inventory' then
        -- i dont know why this inventory no option to create custom weight and slots
        exports[core_inventory]:openInventory(nil, stashId, 'stash', nil, nil, false, nil, false)
    elseif invSetting ==  'origen_inventory' then
        exports[origen_inventory]:registerStash(stashId, {label = label, slots = slots, weight = weight})
    elseif invSetting ==  'ak47_inventory' then
        exports[ak47_inventory]:LoadInventory(stashId, {
            label = label,
            maxWeight = weight,
            slots = slots,
            type = 'stash',
        })
    elseif invSetting ==  'jpr-inventory' then
        -- No register stash in qs-inventory
    else
        -- add your custom code there
        lib.print.error('Setup your custom [register inventory stash] in [**/server/sv_utils]')
        
    end
end

-- Create usable
---@param itemName string | item name to useable
---@param onUse function | function run when use this item
function createUsableItem(itemName, onUse)
    if invSetting == 'ox_inventory' then
        if framework == 'QBCore' then
            Core.Functions.CreateUseableItem(itemName, function(source, nameItem, item)
                local itemData = (item and type(item) == 'string') and item or nameItem
                onUse(source, itemData.slot, itemData.metadata)
            end)
        elseif framework == 'ESX' then
            Core.RegisterUsableItem(itemName, function(source, nameItem, item)
                local itemData = (item and type(item) == 'string') and item or nameItem
                onUse(source, itemData.slot, itemData.metadata)
            end)
        elseif framework == 'Qbox' then
            exports.qbx_core:CreateUseableItem(itemName, function(source, nameItem, item)
                local itemData = (item and type(item) == 'string') and item or nameItem
                onUse(source, itemData.slot, itemData.metadata)
            end)
        end 
    elseif invSetting == 'qs-inventory' then
        exports[qs_inventory]:CreateUsableItem(itemName, function(source, item)
            onUse(source, item.slot, item.info or item.metadata)
        end)
    elseif invSetting ==  'origen_inventory' then
        exports[origen_inventory]:CreateUseableItem(itemName, function(source, item)
            onUse(source, item.slot, item.info or item.metadata)
        end)
    else
        -- 'qb-inventory' / 'qb-inventory-old' / 'jpr-inventory' / 
        -- 'codem-inventory' / 'tgiann-inventory' / 'core_inventory' / 'ak47_inventory'
        if framework == 'QBCore' then
            Core.Functions.CreateUseableItem(itemName, function(source, item)
                onUse(source, item.slot, item.metadata or item.info)
            end)
        elseif framework == 'ESX' then
            Core.RegisterUsableItem(itemName, function(source, item)
                onUse(source, item.slot, item.metadata or item.info)
            end)
        elseif framework == 'Qbox' then
            exports.qbx_core:CreateUseableItem(itemName, function(source, item)
                onUse(source, item.slot, item.metadata or item.info)
            end)
        end 
    end
end

-- add hunger && thirst && stress
---@param source number | player source id
---@param hunger number | hunger amount
---@param thirst number | thirst amount
---@param stress number | stress amount
function addHungerThirst(source, hunger, thirst, stress)  
    if framework == 'QBCore' then
        local player = Core.Functions.GetPlayer(source)
        if player then 
            if hunger and hunger > 0 then
                hunger += player.PlayerData.metadata.hunger
                if hunger > 100 then hunger = 100 elseif hunger < 0 then hunger = 0 end
                player.Functions.SetMetaData('hunger', hunger)
                TriggerClientEvent('hud:client:UpdateNeeds', source, hunger, player.PlayerData.metadata.thirst)
            end

            if thirst and thirst > 0 then
                thirst += player.PlayerData.metadata.thirst
                if thirst > 100 then thirst = 100 elseif thirst < 0 then thirst = 0 end
                player.Functions.SetMetaData('thirst', thirst)
                TriggerClientEvent('hud:client:UpdateNeeds', source, player.PlayerData.metadata.hunger, thirst)
            end
            
            if stress and stress > 0 then
                local playerStress = player.PlayerData.metadata.stress
                if playerStress > 0 then
                    playerStress -= stress
                    if playerStress < 0 then playerStress = 0 end
                    player.Functions.SetMetaData('stress', playerStress)
                    TriggerClientEvent('hud:client:UpdateStress', source, playerStress)
                end
            end
        end      
    elseif framework == 'ESX' then
        if hunger then
            local curr = Player(source).state.Hunger
            local sum = hunger + curr
            if sum > 100 then
                sum = 100
            end
            Player(source).state:set('Hunger', sum, true)
        end

        if thirst then
            local curr = Player(source).state.Thirst
            local sum = thirst + curr
            if sum > 100 then
                sum = 100
            end
            Player(source).state:set('Thirst', sum, true)
        end

        -- if stress and stress > 0 then
        --     TriggerClientEvent("esx_status:remove", source, 'stress', stress*10000)
        -- end
    elseif framework == 'Qbox' then
        local player = exports.qbx_core:GetPlayer(source)
        if player then 
            if hunger and hunger > 0 then
                hunger += (Player(source).state.hunger or 0)
                if hunger > 100 then hunger = 100 elseif hunger < 0 then hunger = 0 end
                player.Functions.SetMetaData('hunger', hunger)
            end

            if thirst and thirst > 0 then
                thirst += (Player(source).state.thirst or 0)
                if thirst > 100 then thirst = 100 elseif thirst < 0 then thirst = 0 end
                player.Functions.SetMetaData('thirst', thirst)
            end
            
            if stress and stress > 0 then
                local playerStress = Player(source).state.stress
                if playerStress > 0 then
                    playerStress -= stress
                    if playerStress < 0 then playerStress = 0 end
                    player.Functions.SetMetaData('stress', playerStress)
                end
            end
        end      
    else
        -- add your custom code there
        lib.print.error('Setup your custom framework [hunger && thirst && stress] in [sf_lib/Bridge/**] && [**/server/sv_utils]')

    end
end
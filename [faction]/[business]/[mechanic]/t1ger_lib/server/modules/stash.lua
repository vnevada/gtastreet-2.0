Core.CreateStash = function(id, label, slots, weight, owner)
    if Config.Inventory == 'ox-inventory' then
        Core.RegisterStash(id, label, slots, weight, owner)
    elseif Config.Inventory == 'mf-inventory' then
        exports["mf-inventory"]:createInventory(id, 'inventory', "housing", "house_storage", (weight/1.0), slots, {})
    elseif Config.Inventory == 'custom' then 
        -- add export/function to create a stash first time
    end
end

Core.RegisterStash = function(id, label, slots, weight, owner)
    if Config.Inventory == 'ox-inventory' then
        exports['ox_inventory']:RegisterStash(id, label, slots, weight, owner)
    elseif Config.Inventory == 'core-inventory' then
        exports["core_inventory"]:openInventory(0, 'stash-'..id:gsub('/',''):gsub(':',''):gsub('#',''), 'stash', nil, nil, false)
    elseif Config.Inventory == 'custom' then
        -- add export/function to register stash (if needed) on server startup/restarts 
    end
end

Core.StashAddItem = function(storageId, item, amount)
    local success, response = true, nil
    if Config.Inventory == 'ox-inventory' then
        success, response = exports.ox_inventory:AddItem(storageId, item, amount)
    elseif Config.Inventory == 'qb-inventory' then
        exports['qb-inventory']:AddItem(storageId, item, amount)
    elseif Config.Inventory == 'mf-inventory' then
        exports["mf-inventory"]:addInventoryItem(storageId, item, amount)
    elseif Config.Inventory == 'qs-inventory' then
        exports['qs-inventory']:AddItemIntoStash('Stash_'..storageId, item, amount)
    elseif Config.Inventory == 'core-inventory' then
        success = exports["core_inventory"]:addItem('stash-'..storageId:gsub('/',''):gsub(':',''):gsub('#',''), item, tonumber(amount), {}, 'stash')
    elseif Config.Inventory == 'codem-inventory' then
        error('codem-inventory does not have have export/event to add item directly into a stash...')
    elseif Config.Inventory == 'custom' then 
        -- add export/function to add item to stash
    end
    return success, response
end

RegisterServerEvent('t1ger_lib:server:openInventory')
AddEventHandler('t1ger_lib:server:openInventory', function(id, label, slots, weight, owner)
    if Config.Inventory == 'qb-inventory' then
        local inventoryName = id
        local data = { label = label, maxweight = weight, slots = slots }
        exports['qb-inventory']:OpenInventory(source, inventoryName, data)
    end
end)
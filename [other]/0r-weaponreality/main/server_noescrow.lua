if Config.Framework == "oldesx" then
    ESX = nil
    TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
elseif Config.Framework == "qb" then
    QBCore = exports['qb-core']:GetCoreObject()
elseif Config.Framework == "oldqb" then
    QBCore = nil
    TriggerEvent('QBCore:GetObject', function(obj) QBCore = obj end)
elseif Config.Framework == "esx" then
    ESX = exports['es_extended']:getSharedObject()
end    


DroppedWeapons = {}
    
RegisterServerEvent('0r-weaponReality:takeWeaponFromGround')
AddEventHandler('0r-weaponReality:takeWeaponFromGround', function(pickup, weaponName, weaponRandomID)
    -- print("takeWeaponFromGround server")
    local src = source

    if not DroppedWeapons[weaponRandomID] then
        TriggerClientEvent('0r-weaponReality:Notification', src, "It's Too Late.")
        return
    end

    TriggerClientEvent('0r-weaponReality:Notification', src, "You picked up a weapon: "..weaponName)
    TriggerClientEvent('0r-weaponReality:DeleteOnClient', -1, pickup)
    
    if not Config then
        print("Config is not defined!")
        return
    end

    if not Config.Framework or not Config.Inventory then
        print("Framework or Inventory is not defined in Config!")
        return
    end

    local xPlayer
    if Config.Framework == "qb" or Config.Framework == "oldqb" then
        xPlayer = QBCore.Functions.GetPlayer(source)
    elseif Config.Framework == "oldesx" or Config.Framework == "esx" then
        xPlayer = ESX.GetPlayerFromId(source)
    else
        print("Unsupported framework in Config!")
        return
    end

    if not xPlayer then
        print("xPlayer is not defined!")
        return
    end

    if Config.NewQBInventory then
    local data = {
        ["serie"] = tostring(QBCore.Shared.RandomInt(2) .. QBCore.Shared.RandomStr(3) .. QBCore.Shared.RandomInt(1) .. QBCore.Shared.RandomStr(2) .. QBCore.Shared.RandomInt(3) .. QBCore.Shared.RandomStr(4)),
        ["quality"] = 100
    }
    xPlayer.Functions.AddItem(weaponName, 1, false, data)
    else
    if Config.Inventory == "qb-inventory" or Config.Inventory == "lj-inventory" then
        xPlayer.Functions.AddItem(weaponName, 1)
    elseif Config.Inventory == "ox-inventory" then
        exports['ox_inventory']:AddItem(src, weaponName, 1)
    elseif Config.Inventory == "qs-inventory" then
        exports['qs-inventory']:AddItem(src, weaponName, 1)
    elseif Config.Inventory == "esx-inventory" then
        xPlayer.addWeapon(weaponName, 1)
    else
        print("Unsupported inventory system in Config!")
        return
        end
    end

    DroppedWeapons[weaponRandomID] = nil
end)

RegisterServerEvent('0r-weaponReality:weaponRemoveFromInventory', function(weaponName,victimID)
    local src = source
    if not Config then
        print("Config is not defined!")
        return
    end

    if not Config.Framework or not Config.Inventory then
        print("Framework or Inventory is not defined in Config!")
        return
    end


    if Config.Framework == "qb" or Config.Framework == "oldqb" then
        local xPlayer = QBCore.Functions.GetPlayer(victimID)
        if xPlayer then
            if Config.Inventory == "qb-inventory" then
                xPlayer.Functions.RemoveItem(weaponName, 1)
            elseif Config.Inventory == "ox-inventory" then
                exports['ox_inventory']:RemoveItem(src, weaponName, 1)
            elseif Config.Inventory == "lj-inventory" then
                xPlayer.Functions.RemoveItem(weaponName, 1)
            elseif Config.Inventory == "qs-inventory" then
                local itemNameLower = string.lower(weaponName)
                xPlayer.Functions.RemoveItem(itemNameLower, 1)
                -- exports['qs-inventory']:RemoveItem(src, weaponName, 1)
            end
        end
    elseif Config.Framework == "oldesx" or Config.Framework == "esx" then
        local xPlayer = ESX.GetPlayerFromId(victimID)
        if xPlayer then
            if Config.Inventory == "qb-inventory" then
                xPlayer.Functions.RemoveItem(weaponName, 1)
            elseif Config.Inventory == "ox-inventory" then
                exports['ox_inventory']:RemoveItem(src, weaponName, 1)
            elseif Config.Inventory == "lj-inventory" then
                xPlayer.Functions.RemoveItem(weaponName, 1)
            elseif Config.Inventory == "qs-inventory" then
                local itemNameLower = string.lower(weaponName)
                exports['qs-inventory']:RemoveItem(src, itemNameLower, 1)
                -- xPlayer.Functions.RemoveItem(weaponName, 1)
            elseif Config.Inventory == "esx-inventory" then
                xPlayer.removeWeapon(weaponName)
            end
        end
    end
end)

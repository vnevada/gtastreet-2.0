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

AddEventHandler('onResourceStart', function(resourceName)
  if (GetCurrentResourceName() ~= resourceName) then
    return
  end
  local resourceName = GetCurrentResourceName()
  local msg = "^3" ..  Config.Framework .. "^7"
  print("^4[" .. resourceName .. "]" .. "^2[INFO]^7 " .. "Script started. ^6[FRAMEWORK:]^7 " .. msg)
  if Config.WeaponAnimation == "always" then
    TriggerClientEvent('0r-weaponReality:weaponAnimation', -1, "xd")
  end
end)

RegisterServerEvent('0r-weaponReality:weaponThrown')
AddEventHandler('0r-weaponReality:weaponThrown', function(pickupHash, finalCoords, weaponName, weaponThrewAwayHash)
    local src = source
    local randomWeaponID = math.random(100, 999)

    while DroppedWeapons[randomWeaponID] do
        randomWeaponID = math.random(100, 999)
        Wait(0)
    end
    -- print("Weapon thrown: " .. weaponName .. " (" .. pickupHash .. ") at " .. finalCoords.x .. ", " .. finalCoords.y .. ", " .. finalCoords.z)
    DroppedWeapons[randomWeaponID] = {Owner = src, weaponThrewAwayHas = weaponThrewAwayHash, weaponName = weaponName}
    TriggerClientEvent('0r-weaponReality:createOnClient', -1, pickupHash, finalCoords, weaponName, weaponThrewAwayHash, randomWeaponID)
end)
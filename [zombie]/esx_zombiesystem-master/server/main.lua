ESX = ESX or nil

-- Hỗ trợ ESX Legacy & ESX cũ
if GetResourceState('es_extended') ~= 'missing' then
    if ESX == nil and exports['es_extended'] and exports['es_extended'].getSharedObject then
        ESX = exports["es_extended"]:getSharedObject()
    end
end
if ESX == nil then
    TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
end

----------------------------------------------------------
-- 🌍 Biến toàn cục
----------------------------------------------------------
local players          = {}
local zombiePlayers    = {}
local zombieEnabled    = false

----------------------------------------------------------
-- 🧩 Utils
----------------------------------------------------------
local function isWeaponItem(name)
    if not name then return false end
    name = string.upper(name)
    return name:find('WEAPON_') or name:find('AMMO') or name:find('CLIP') or name:find('COMPONENT_')
end

local function notify(src, msg)
    if ESX and ESX.GetPlayerFromId(src) then
        TriggerClientEvent('esx:showNotification', src, msg)
    else
        TriggerClientEvent('chat:addMessage', src, { args = { '^2[Zombie]', msg } })
    end
end

----------------------------------------------------------
-- 🚫 Xóa toàn bộ vũ khí (ESX + OX)
----------------------------------------------------------
local function stripWeaponsESX(src)
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then return end

    if xPlayer.getLoadout then
        for _, weapon in pairs(xPlayer.getLoadout()) do
            if weapon and weapon.name then
                xPlayer.removeWeapon(weapon.name)
            end
        end
    end

    if xPlayer.getInventory then
        for _, item in pairs(xPlayer.getInventory()) do
            if item and isWeaponItem(item.name) and item.count > 0 then
                xPlayer.removeInventoryItem(item.name, item.count)
            end
        end
    end
end

local function stripWeaponsOX(src)
    if not exports.ox_inventory then return end
    local ox = exports.ox_inventory
    local weapons = ox:Search(src, 'slots', function(item)
        return item and isWeaponItem(item.name)
    end)
    if weapons then
        for _, slot in pairs(weapons) do
            ox:RemoveItem(src, slot.name, slot.count or 1, slot.metadata, slot.slot)
        end
    end
end

local function stripAllWeapons(src)
    pcall(stripWeaponsESX, src)
    pcall(stripWeaponsOX, src)
    TriggerClientEvent('RemoveAllPedWeapons', src)
end

----------------------------------------------------------
-- ☣️ Set trạng thái Zombie
----------------------------------------------------------
local function setZombieState(src, state)
    zombiePlayers[src] = state == true
    local xPlayer = ESX.GetPlayerFromId(src)
    if xPlayer and xPlayer.set then
        xPlayer.set('isZombie', zombiePlayers[src])
    end

    if state then
        stripAllWeapons(src)
        notify(src, '☣️ Bạn đã trở thành Zombie — không thể dùng vật phẩm/vũ khí.')
    else
        notify(src, '💉 Bạn đã hồi phục, không còn là Zombie.')
    end
end

exports('IsZombiePlayer', function(src)
    return zombiePlayers[src] == true
end)

----------------------------------------------------------
-- 👥 Player Sync
----------------------------------------------------------
RegisterNetEvent('esx_zombiesystem:newplayer', function(id)
    local src = source
    players[src] = id
    TriggerClientEvent('esx_zombiesystem:playerupdate', -1, players)
end)

AddEventHandler('playerDropped', function()
    local src = source
    players[src] = nil
    zombiePlayers[src] = nil
    TriggerClientEvent('esx_zombiesystem:playerupdate', -1, players)
end)

----------------------------------------------------------
-- 💀 Start / Stop Zombie Event
----------------------------------------------------------
RegisterCommand('startzombie', function(source)
    if zombieEnabled then
        notify(source, '⚠️ Sự kiện zombie đã bật rồi!')
        return
    end
    zombieEnabled = true
    TriggerClientEvent('ZombieSync', -1)
    print('[ZOMBIE] Sự kiện zombie bắt đầu.')
    TriggerClientEvent('chat:addMessage', -1, { args = { '^2[Zombie]', '☣️ Thây ma đang trỗi dậy khắp thành phố!' } })
end, true)

RegisterCommand('stopzombie', function(source)
    if not zombieEnabled then
        notify(source, '⚠️ Sự kiện zombie chưa được bật!')
        return
    end
    zombieEnabled = false
    TriggerClientEvent('esx_zombiesystem:clear', -1)
    print('[ZOMBIE] Sự kiện zombie đã dừng.')
    TriggerClientEvent('chat:addMessage', -1, { args = { '^1[Zombie]', '💀 Cơn ác mộng zombie đã kết thúc.' } })
end, true)

----------------------------------------------------------
-- 🧟 Admin /setzombie
----------------------------------------------------------
RegisterCommand('setzombie', function(source, args)
    local target = tonumber(args[1])
    local state = tostring(args[2] or ''):lower()
    if not target or (state ~= 'true' and state ~= 'false') then
        notify(source, '📘 /setzombie [id] [true|false]')
        return
    end
    if GetPlayerPing(target) <= 0 then
        notify(source, '❌ Người chơi không hợp lệ.')
        return
    end

    local bool = (state == 'true')
    setZombieState(target, bool)
    if bool then TriggerClientEvent('zombie:TransformDirectly', target) end
end, true)

----------------------------------------------------------
-- ☣️ GIẾT = BIẾN ZOMBIE
----------------------------------------------------------
RegisterNetEvent('zombie:TransformByZombiePlayer', function(targetId)
    local target = tonumber(targetId)
    if target and GetPlayerPing(target) > 0 then
        setZombieState(target, true)
        TriggerClientEvent('zombie:TransformDirectly', target)
        print(('[ZOMBIE] [%s] bị zombie-player giết và hóa zombie.'):format(target))
    end
end)

RegisterNetEvent('zombie:TransformByNPC', function()
    local src = source
    setZombieState(src, true)
    TriggerClientEvent('zombie:TransformDirectly', src)
    print(('[ZOMBIE] [%s] bị zombie NPC giết và hóa zombie.'):format(src))
end)

----------------------------------------------------------
-- 🔁 Đồng bộ client gọi
----------------------------------------------------------
RegisterNetEvent('zombie:setState', function(state)
    setZombieState(source, state)
end)

----------------------------------------------------------
-- 🚫 CHẶN VŨ KHÍ & ITEM CHO ZOMBIE
----------------------------------------------------------
AddEventHandler('esx:addWeapon', function(source, weaponName)
    if zombiePlayers[source] then CancelEvent() end
end)

AddEventHandler('esx:giveInventoryItem', function(source, target, itemName)
    if zombiePlayers[target] and isWeaponItem(itemName) then CancelEvent() end
end)

AddEventHandler('ox_inventory:addItem', function(source, item, count, metadata)
    if zombiePlayers[source] and isWeaponItem(item) then
        CancelEvent()
        exports.ox_inventory:RemoveItem(source, item, count or 1, metadata)
    end
end)
AddEventHandler('ox_inventory:pickupItem', function(source)
    if zombiePlayers[source] then CancelEvent() end
end)
AddEventHandler('ox_inventory:swapItems', function(source)
    if zombiePlayers[source] then CancelEvent() end
end)

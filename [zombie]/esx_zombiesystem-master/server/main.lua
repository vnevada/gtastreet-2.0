ESX = ESX or nil

-- Hỗ trợ ESX Legacy & ESX cũ
if GetResourceState('es_extended') ~= 'missing' then
    if ESX == nil and exports['es_extended'] and exports['es_extended'].getSharedObject then
        ESX = exports['es_extended']:getSharedObject()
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
local lastLoot         = {}
local ENABLE_ZOMBIE_LOOT = false

----------------------------------------------------------
-- 🧩 Helper & Utils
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
-- 🧼 Clear weapons (ESX + OX)
----------------------------------------------------------
local function stripWeaponsESX(src)
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then return end

    if xPlayer.getLoadout then
        for _, weapon in pairs(xPlayer.getLoadout()) do
            if weapon and weapon.name then
                xPlayer.removeWeapon(weapon.name)
                print(('[ZOMBIE] RemoveWeapon %s from %s (ESX loadout)'):format(weapon.name, src))
            end
        end
    end

    if xPlayer.getInventory then
        for _, item in pairs(xPlayer.getInventory()) do
            if item and item.name and isWeaponItem(item.name) and item.count > 0 then
                xPlayer.removeInventoryItem(item.name, item.count)
                print(('[ZOMBIE] RemoveItem %s x%d from %s (ESX inv)'):format(item.name, item.count, src))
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
            print(('[ZOMBIE] OX RemoveItem %s x%d from %s'):format(slot.name, slot.count or 1, src))
        end
    end
end

local function stripAllWeapons(src)
    pcall(stripWeaponsESX, src)
    pcall(stripWeaponsOX, src)
    TriggerClientEvent('RemoveAllPedWeapons', src)
end

----------------------------------------------------------
-- ☣️ Set trạng thái zombie
----------------------------------------------------------
local function setZombieState(src, state)
    zombiePlayers[src] = state == true
    local xPlayer = ESX.GetPlayerFromId(src)
    if xPlayer and xPlayer.set then
        xPlayer.set('isZombie', zombiePlayers[src])
    end

    if state then
        stripAllWeapons(src)
        notify(src, '☣️ Bạn đã trở thành Zombie — tất cả vũ khí và vật phẩm bị vô hiệu.')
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

AddEventHandler('onResourceStop', function(res)
    if res == GetCurrentResourceName() then
        zombieEnabled = false
        TriggerClientEvent('esx_zombiesystem:clear', -1)
        print('[ZOMBIE] Dừng resource, dọn sạch client zombie.')
    end
end)

----------------------------------------------------------
-- 💀 Bật / tắt sự kiện zombie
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
-- 🧟 Admin set trạng thái zombie thủ công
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
    TriggerClientEvent('chat:addMessage', -1, {
        args = { '^2[Zombie]', ('Admin đặt trạng thái Zombie cho [%d] = %s'):format(target, tostring(bool)) }
    })
end, true)

----------------------------------------------------------
-- ☣️ Lây nhiễm: zombie-player giết người khác
----------------------------------------------------------
RegisterNetEvent('zombie:InfectPlayerByZombie', function(targetId)
    local target = tonumber(targetId)
    if target and GetPlayerPing(target) > 0 then
        setZombieState(target, true)
        TriggerClientEvent('zombie:TransformDirectly', target)
        print(('[ZOMBIE] [%s] bị lây nhiễm bởi zombie.'):format(target))
    end
end)

----------------------------------------------------------
-- 🔁 Đồng bộ client gọi setState
----------------------------------------------------------
RegisterNetEvent('zombie:setState', function(state)
    setZombieState(source, state)
end)

----------------------------------------------------------
-- 🚫 CHẶN VŨ KHÍ / ITEM: ESX & OX
----------------------------------------------------------
AddEventHandler('esx:addWeapon', function(source, weaponName)
    if zombiePlayers[source] then
        CancelEvent()
        print(("[ZOMBIE] Block esx:addWeapon '%s' cho zombie [%s]"):format(weaponName or 'nil', source))
    end
end)

AddEventHandler('esx:giveInventoryItem', function(source, target, itemName)
    if zombiePlayers[target] and isWeaponItem(itemName) then
        CancelEvent()
        print(("[ZOMBIE] Block giveInventoryItem '%s' cho zombie [%s]"):format(itemName, target))
    end
end)

-- OX Inventory
AddEventHandler('ox_inventory:addItem', function(source, item, count, metadata)
    if zombiePlayers[source] and isWeaponItem(item) then
        CancelEvent()
        exports.ox_inventory:RemoveItem(source, item, count or 1, metadata)
        print(("[ZOMBIE] Block OX addItem '%s' cho zombie [%s]"):format(item, source))
    end
end)

AddEventHandler('ox_inventory:pickupItem', function(source)
    if zombiePlayers[source] then CancelEvent() end
end)

AddEventHandler('ox_inventory:swapItems', function(source)
    if zombiePlayers[source] then CancelEvent() end
end)

AddEventHandler('ox_inventory:serverLog', function(data)
    local src = tonumber(data.source)
    if src and zombiePlayers[src] and data.name and isWeaponItem(data.name) then
        CancelEvent()
        print(("[ZOMBIE] Block OX serverLog '%s' cho zombie [%s]"):format(data.name, src))
    end
end)

if exports.ox_inventory and exports.ox_inventory.RemoveItem then
    AddEventHandler('ox_inventory:addedItem', function(inv, item, amount)
        if inv and inv.id and zombiePlayers[inv.id] and isWeaponItem(item.name) then
            exports.ox_inventory:RemoveItem(inv.id, item.name, amount or 1, item.metadata)
            print(("[ZOMBIE] RemoveItem '%s' x%d từ zombie [%s]"):format(item.name, amount or 1, inv.id))
        end
    end)
end

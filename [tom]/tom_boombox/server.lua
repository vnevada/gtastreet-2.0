-- server.lua (Optimized & in-sync with new client)

-- =========================
-- Config
-- =========================
local MIN_PLACE_RADIUS   = 25.0   -- bán kính cấm đặt gần boombox khác
local UPDATE_THROTTLE_MS = 400    -- chặn spam updateCoords
local CLEANUP_TICK_MS    = 30000  -- dọn rác mỗi 30s
local DEFAULT_VOLUME     = 0.80
local DEFAULT_RANGE      = 20.0

-- =========================
-- State
-- =========================
-- activeBoomboxes[soundId] = {
--   url=string, coords={x=,y=,z=}, startTime=ms,
--   netId=number, owner=source, volume=number, range=number,
--   isPaused=bool, pausedAt=sec
-- }
local activeBoomboxes = {}

-- throttle lưu lần cập nhật toạ độ gần nhất
local lastCoordUpdate = {} -- [soundId] = gameTimer(ms)

-- =========================
-- Utils
-- =========================
local function now() return GetGameTimer() end
local function safe_num(n, def) n = tonumber(n); return (n and n == n) and n or def end

local function log(fmt, ...)
    print(("[BOOMBOX] " .. fmt):format(...))
end

local function broadcast(ev, ...) TriggerClientEvent(ev, -1, ...) end
local function reply(src, ev, ...) TriggerClientEvent(ev, src, ...) end

-- Dọn những boombox có entity đã mất (ví dụ prop bị xoá)
CreateThread(function()
    while true do
        Wait(CLEANUP_TICK_MS)
        for sid, data in pairs(activeBoomboxes) do
            local netId = data.netId
            local entity = (netId and NetworkGetEntityFromNetworkId(netId)) or 0
            if entity == 0 or not DoesEntityExist(entity) then
                log("Cleanup: %s entity vanished. Removing.", sid)
                activeBoomboxes[sid] = nil
                broadcast('boombox:clientStop3D', sid)
            end
        end
    end
end)

-- =========================
-- Placement guard
-- =========================
RegisterNetEvent("boombox:canPlace", function(coords)
    local src = source
    local foundNearby = false

    if coords then
        local here = vector3(coords.x, coords.y, coords.z)
        for _, data in pairs(activeBoomboxes) do
            if data.coords then
                local there = vector3(data.coords.x, data.coords.y, data.coords.z)
                if #(here - there) < MIN_PLACE_RADIUS then
                    foundNearby = true
                    break
                end
            end
        end
    end

    if foundNearby then
        reply(src, "boombox:cannotPlace", ("❌ Có boombox khác đang phát nhạc trong bán kính %.0fm!"):format(MIN_PLACE_RADIUS))
    else
        reply(src, "boombox:canPlaceResult")
    end
end)

-- =========================
-- Play / Pause / Resume / Stop
-- =========================
RegisterNetEvent('boombox:play3D', function(netId, url, coords, seekTime)
    local src = source
    if not netId or not url or not coords then
        log("Play missing params from %s", tostring(src))
        return
    end

    local sid = "boombox_" .. netId
    local seek = safe_num(seekTime, 0)
    activeBoomboxes[sid] = {
        url       = url,
        coords    = coords,
        startTime = now() - (seek * 1000),
        netId     = tonumber(netId),
        owner     = src,
        volume    = DEFAULT_VOLUME,
        range     = DEFAULT_RANGE,
        isPaused  = false,
        pausedAt  = nil,
    }

    log("Play %s | URL=%s | seek=%ds", sid, url, seek)
    broadcast('boombox:clientPlay3D', sid, url, coords, seek)
end)

RegisterNetEvent("boombox:pause3D", function(soundId)
    local src = source
    local data = activeBoomboxes[soundId]
    if not data then return end

    local curSeek = math.max(0, math.floor((now() - data.startTime) / 1000))
    data.isPaused = true
    data.pausedAt = curSeek

    log("Pause %s at %ds (by %s)", soundId, curSeek, src)
    broadcast("boombox:clientPause3D", soundId)
end)

RegisterNetEvent('boombox:resume3D', function(soundId)
    local src = source
    local data = activeBoomboxes[soundId]
    if not data then return end

    local seek = 0
    if data.isPaused and data.pausedAt then
        seek = data.pausedAt
        data.startTime = now() - (seek * 1000)
        data.isPaused  = false
        data.pausedAt  = nil
    else
        seek = math.max(0, math.floor((now() - data.startTime) / 1000))
    end

    log("Resume %s at %ds (by %s)", soundId, seek, src)
    broadcast('boombox:clientSeek3D', soundId, seek)
    broadcast('boombox:clientResume3D', soundId)
end)

RegisterNetEvent('boombox:stop3D', function(soundId)
    local src = source
    if not soundId then return end
    log("Stop %s (by %s)", soundId, src)
    activeBoomboxes[soundId] = nil
    broadcast('boombox:clientStop3D', soundId)
end)

-- =========================
-- Range / Volume / Seek
-- =========================
RegisterNetEvent('boombox:setRange3D', function(soundId, range)
    local r = safe_num(range, DEFAULT_RANGE)
    if activeBoomboxes[soundId] then
        activeBoomboxes[soundId].range = r
    end
    log("SetRange %s → %.2f", soundId, r)
    broadcast('boombox:clientSetRange3D', soundId, r)
end)

RegisterNetEvent('boombox:setVolume3D', function(soundId, volume)
    local v = safe_num(volume, DEFAULT_VOLUME)
    if activeBoomboxes[soundId] then
        activeBoomboxes[soundId].volume = v
    end
    log("SetVolume %s → %.2f", soundId, v)
    broadcast('boombox:clientSetVolume3D', soundId, v)
end)

RegisterNetEvent('boombox:seek3D', function(soundId, seek)
    if not soundId or seek == nil then return end
    local s = safe_num(seek, 0)
    if activeBoomboxes[soundId] then
        activeBoomboxes[soundId].startTime = now() - (math.floor(s) * 1000)
        if activeBoomboxes[soundId].isPaused then
            activeBoomboxes[soundId].pausedAt = math.floor(s)
        end
    end
    log("Seek %s → %ds", soundId, s)
    broadcast('boombox:clientSeek3D', soundId, s)
end)

-- =========================
-- Coords sync (throttle)
-- =========================
RegisterNetEvent('boombox:updateCoords', function(soundId, coords)
    if not soundId or not coords then return end
    local t = now()
    local last = lastCoordUpdate[soundId] or 0
    if t - last < UPDATE_THROTTLE_MS then return end
    lastCoordUpdate[soundId] = t

    if activeBoomboxes[soundId] then
        activeBoomboxes[soundId].coords = coords
    end

    broadcast('boombox:clientUpdateCoords', soundId, coords)
end)

-- =========================
-- Sync cho client khi vào gần/khi vừa spawn
-- =========================
RegisterNetEvent('boombox:requestActiveBoomboxes', function()
    local src = source
    local tnow = now()

    for soundId, data in pairs(activeBoomboxes) do
        local netId = data.netId
        local ent   = (netId and NetworkGetEntityFromNetworkId(netId)) or 0

        if ent ~= 0 and DoesEntityExist(ent) and data.coords and data.url then
            local seek = 0
            if data.isPaused and data.pausedAt then
                seek = data.pausedAt
            else
                seek = math.max(0, math.floor((tnow - data.startTime) / 1000))
            end

            log("Sync %s → client %s (seek=%ds)", soundId, src, seek)
            -- Gửi play trước
            reply(src, 'boombox:clientPlay3D', soundId, data.url, data.coords, seek)

            -- Gửi kèm state hiện tại (range/volume) để đồng bộ hoàn chỉnh
            if data.range and data.range ~= DEFAULT_RANGE then
                reply(src, 'boombox:clientSetRange3D', soundId, data.range)
            end
            if data.volume and data.volume ~= DEFAULT_VOLUME then
                reply(src, 'boombox:clientSetVolume3D', soundId, data.volume)
            end
            if data.isPaused then
                reply(src, 'boombox:clientPause3D', soundId)
            end
        else
            -- Entity mất → dọn
            log("Sync drop %s: entity not found. Removing.", soundId)
            activeBoomboxes[soundId] = nil
            broadcast('boombox:clientStop3D', soundId)
        end
    end
end)

-- =========================
-- Chỉ trả về danh sách toạ độ để client cảnh báo (KHÔNG ép cất)
-- =========================
RegisterNetEvent("boombox:requestActiveCoords", function()
    local src = source
    local coordsList = {}
    for soundId, data in pairs(activeBoomboxes) do
        if data.coords then
            coordsList[#coordsList+1] = { soundId = soundId, x = data.coords.x, y = data.coords.y, z = data.coords.z }
        end
    end
    reply(src, "boombox:receiveActiveCoords", coordsList)
end)

-- =========================
-- Inventory (ox_inventory)
-- =========================
RegisterNetEvent('boombox:addItemToInventory', function(itemName, count)
    local src = source
    local ok, err = pcall(function()
        exports.ox_inventory:AddItem(src, itemName, safe_num(count, 1))
    end)
    if not ok then
        log("AddItem error for %s: %s", tostring(src), tostring(err))
    else
        log("Added %dx %s to %s", safe_num(count,1), itemName, src)
    end
end)

RegisterNetEvent('boombox:removeItemFromInventory', function(itemName, count)
    local src = source
    local ok, err = pcall(function()
        exports.ox_inventory:RemoveItem(src, itemName, safe_num(count, 1))
    end)
    if not ok then
        log("RemoveItem error for %s: %s", tostring(src), tostring(err))
    else
        log("Removed %dx %s from %s", safe_num(count,1), itemName, src)
    end
end)

-- =========================
-- Test commands (tùy chọn)
-- =========================
-- /test3d <netId> <url> <x> <y> <z> <seek>
RegisterCommand('test3d', function(source, args)
    local src   = source
    local netId = args[1] or '999'
    local url   = args[2] or 'https://youtu.be/VDaa2sspdLc'
    local coords = { x = tonumber(args[3]) or 0.0, y = tonumber(args[4]) or 0.0, z = tonumber(args[5]) or 0.0 }
    local seek  = tonumber(args[6]) or 0
    log('Test play %s | URL=%s | coords=(%.2f,%.2f,%.2f) | seek=%ds', netId, url, coords.x, coords.y, coords.z, seek)
    local sid = 'boombox_' .. netId
    activeBoomboxes[sid] = {
        url=url, coords=coords, startTime=now()-(seek*1000),
        netId=tonumber(netId), owner=src, volume=DEFAULT_VOLUME, range=DEFAULT_RANGE,
        isPaused=false, pausedAt=nil,
    }
    reply(src, 'boombox:clientPlay3D', sid, url, coords, seek)
end, false)

-- /stop3d <netId>
RegisterCommand('stop3d', function(source, args)
    local netId = args[1]
    if not netId then return end
    local sid = 'boombox_' .. netId
    activeBoomboxes[sid] = nil
    broadcast('boombox:clientStop3D', sid)
    log('Test stop %s', sid)
end, false)

-- /clearsound
RegisterCommand('clearsound', function()
    log('Force clear all sounds')
    for sid in pairs(activeBoomboxes) do
        broadcast('boombox:clientStop3D', sid)
    end
    activeBoomboxes = {}
end, false)

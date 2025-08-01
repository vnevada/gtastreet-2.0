-- server.lua (Optimized)

local activeBoomboxes = {}

local function getTime()
    return GetGameTimer()
end


-- Helpers
local function log(msg, ...) print(('[BOOMBOX] %s'):format(msg:format(...))) end
local function broadcast(event, ...) TriggerClientEvent(event, -1, ...) end
local function reply(src, event, ...) TriggerClientEvent(event, src, ...) end

-- Handle play request
RegisterNetEvent('boombox:play3D', function(netId, url, coords, seekTime)
    local src = source
    if not netId or not url or not coords then
        log('Missing params from %s', src)
        return
    end
    local soundId = 'boombox_' .. netId
    local startTime = getTime() - math.floor(seekTime or 0) * 1000
    activeBoomboxes[soundId] = {
        url = url,
        coords = coords,
        startTime = startTime,
    }
    log('Play %s | URL=%s | seek=%ds', soundId, url, seekTime or 0)
    broadcast('boombox:clientPlay3D', soundId, url, coords, seekTime)
end)

-- Sync active boomboxes when client approaches
RegisterNetEvent('boombox:requestActiveBoomboxes', function()
    local src = source
    local now = GetGameTimer()

    for soundId, data in pairs(activeBoomboxes) do
        local raw = soundId:match("^boombox_(%d+)$")  -- bóc tách netId từ soundId
        local netId = tonumber(raw)

        if netId then
            local entity = NetworkGetEntityFromNetworkId(netId)
            if entity ~= 0 and DoesEntityExist(entity) then
                local seek = math.floor(math.max(0, now - data.startTime) / 1000)
                log('Sync %s → client %s (seek=%ds)', soundId, src, seek)
                reply(src, 'boombox:clientPlay3D', soundId, data.url, data.coords, seek)
            else
                log('Boombox %s no longer exists, removing from active list.', soundId)
                activeBoomboxes[soundId] = nil
            end
        else
            log('Invalid soundId format: %s', soundId)
            activeBoomboxes[soundId] = nil
        end
    end
end)


RegisterNetEvent("boombox:canPlace", function(coords)
    local src = source
    local foundNearby = false

    for soundId, data in pairs(activeBoomboxes) do
        if data.coords then
            local dist = #(vector3(data.coords.x, data.coords.y, data.coords.z) - vector3(coords.x, coords.y, coords.z))
            if dist < 20.0 then
                foundNearby = true
                break
            end
        end
    end

    if foundNearby then
        TriggerClientEvent("boombox:cannotPlace", src, "❌ Có boombox khác đang phát nhạc trong bán kính 100m!")
    else
        TriggerClientEvent("boombox:canPlaceResult", src)
    end
end)


-- Stop and remove
RegisterNetEvent('boombox:stop3D', function(soundId)
    log('[🔇] Nhận yêu cầu stop: %s từ %s', soundId, source)
    activeBoomboxes[soundId] = nil
    broadcast('boombox:clientStop3D', soundId)
end)

RegisterNetEvent("boombox:pause3D", function(soundId)
    TriggerClientEvent("boombox:clientPause3D", -1, soundId)
end)

-- Resume
RegisterNetEvent('boombox:resume3D', function(soundId)
    local now = getTime()
    local data = activeBoomboxes[soundId]
    if data then
        local seek = math.floor((now - data.startTime) / 1000)
        log('Resume %s at %ds', soundId, seek)
        TriggerClientEvent('boombox:clientSeek3D', -1, soundId, seek)
        TriggerClientEvent('boombox:clientResume3D', -1, soundId)
    end
end)

-- Set range
RegisterNetEvent('boombox:setRange3D', function(soundId, range)
    log('Broadcast setRange %s → %d', soundId, range)
    broadcast('boombox:clientSetRange3D', soundId, range)
end)

RegisterNetEvent('boombox:setVolume3D', function(soundId, volume)
    log('Broadcast setVolume %s → %.2f', soundId, volume)
    broadcast('boombox:clientSetVolume3D', soundId, volume)
end)

RegisterNetEvent('boombox:seek3D', function(soundId, seek)
    if not soundId or seek == nil then return end
    if activeBoomboxes[soundId] then
        activeBoomboxes[soundId].startTime = getTime() - math.floor(seek) * 1000
    end
    log('Broadcast seek %s → %ds', soundId, seek)
    broadcast('boombox:clientSeek3D', soundId, seek)
end)

-- Update coordinates
RegisterNetEvent('boombox:updateCoords', function(soundId, coords)
    if not soundId or not coords then return end
    log('Update coords %s → (%.2f, %.2f, %.2f)', soundId, coords.x, coords.y, coords.z)
    broadcast('boombox:clientUpdateCoords', soundId, coords)
end)

-- Test command: expects args [netId, url, x, y, z, seek]
RegisterCommand('test3d', function(source, args)
    local src = source
    local netId = args[1] or 'test'
    local url   = args[2] or 'https://youtu.be/VDaa2sspdLc'
    local coords = { x = tonumber(args[3]) or 0, y = tonumber(args[4]) or 0, z = tonumber(args[5]) or 0 }
    local seek  = tonumber(args[6]) or 0
    log('Test play %s | URL=%s | coords=(%.2f,%.2f,%.2f) | seek=%ds', netId, url, coords.x, coords.y, coords.z, seek)
    reply(src, 'boombox:clientPlay3D', 'boombox_'..netId, url, coords, seek)
end, false)

-- Stop test sound
RegisterCommand('stop3d', function(source)
    broadcast('boombox:clientStop3D', 'test')
    log('Test stop')
end, false)

-- Clear all sounds
RegisterCommand('clearsound', function()
    log('Force clear all sounds')
    activeBoomboxes = {} -- ✅ reset server state
    broadcast('boombox:clientForceClearAll') -- ✅ dùng DestroyAll mạnh mẽ
end, false)

-- Inventory handlers
RegisterNetEvent('boombox:addItemToInventory', function(itemName, count)
    local src = source
    exports.ox_inventory:AddItem(src, itemName, count)
    log('Added %dx %s to %s', count, itemName, src)
end)

RegisterNetEvent('boombox:removeItemFromInventory', function(itemName, count)
    local src = source
    exports.ox_inventory:RemoveItem(src, itemName, count)
    log('Removed %dx %s from %s', count, itemName, src)
end)

-- Trả danh sách tất cả các boombox đang hoạt động cho client
RegisterNetEvent("boombox:requestActiveCoords", function()
    local src = source
    local coordsList = {}

    for soundId, data in pairs(activeBoomboxes) do
    if data.coords then
        table.insert(coordsList, {
            soundId = soundId,
            x = data.coords.x,
            y = data.coords.y,
            z = data.coords.z
        })
    end
end

    TriggerClientEvent("boombox:receiveActiveCoords", src, coordsList)
end)

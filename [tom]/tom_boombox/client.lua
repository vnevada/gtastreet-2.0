-- client.lua (Optimized & deglitched)
-- ✅ Bản này tập trung: chống spam network, không tự cất khi gần người khác, fix thread update,
-- ✅ cleanup chắc chắn, quản lý map netId<->soundId, sửa clear props, UI và carry logic ổn định.

-- =========================
-- State
-- =========================
local isUIOpen = false

local showHelpText, isCarryingBoombox = false, false
local carriedBoomboxObj = nil

local hasRequestedBoombox = {}
local lastSeekTime, boomboxStartTime = 0, 0

local boomboxEntities = {}  -- [netId] = entity
local boomboxCoords   = {}  -- [netId] = vector3
local boomboxSounds   = {}  -- [netId] = soundId (string "boombox_<netId>")
local sidToNetId      = {}  -- [soundId] = netId (để dọn map 2 chiều)

local currentNetId    = nil
local carriedSoundId  = nil

-- Thread flag cho cập nhật vị trí âm thanh khi đang bế (CreateThread KHÔNG trả handle!)
local isUpdateSoundRunning = false

-- Cấu hình nhỏ
local REQ_NEAR_DIST   = 20.0
local REQ_FAR_DIST    = 40.0
local PROMPT_DIST     = 2.0
local SOUND_RANGE_DEF = 20.0

-- =========================
-- Helpers
-- =========================
local function xSound() return exports.xsound end

local function loadModel(model)
    RequestModel(model)
    while not HasModelLoaded(model) do Wait(10) end
end

local function playAnim(dict, anim, flag, duration)
    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do Wait(10) end
    TaskPlayAnim(PlayerPedId(), dict, anim, 8.0, -8.0, duration or -1, flag or 1, 0, false, false, false)
end

local function sendServer(event, ...) TriggerServerEvent(event, ...) end

local function openBoomboxUI()
    isUIOpen = true
    SetNuiFocus(true, true)
    SendNUIMessage({ type = "show" })
end

local function mapSet(netId, soundId)
    boomboxSounds[netId] = soundId
    sidToNetId[soundId]  = netId
end

local function mapUnsetBySid(soundId)
    local nid = sidToNetId[soundId]
    if nid then boomboxSounds[nid] = nil end
    sidToNetId[soundId] = nil
end

local function destroySound(soundId, notifyServer)
    if not soundId then return end
    if xSound():soundExists(soundId) then
        if notifyServer then sendServer("boombox:stop3D", soundId) end
        xSound():Destroy(soundId)
    end
    mapUnsetBySid(soundId)
end

-- 3D Text
local function DrawText3D(x, y, z, text)
    local onScreen, sx, sy = World3dToScreen2d(x, y, z)
    if not onScreen then return end
    SetTextScale(0.35, 0.35)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextCentre(true)
    SetTextEntry("STRING")
    AddTextComponentString(text)
    DrawText(sx, sy)
end

-- =========================
-- Khởi động
-- =========================
AddEventHandler('onClientResourceStart', function(resName)
    if resName == GetCurrentResourceName() then
        TriggerServerEvent('boombox:requestActiveBoomboxes')
    end
end)

AddEventHandler('playerSpawned', function()
    TriggerServerEvent('boombox:requestActiveBoomboxes')
end)

-- =========================
-- Inventory helpers (giữ lại nếu còn dùng)
-- =========================
function hasItem(itemName, cb)
    local items = exports.ox_inventory:Search('count', itemName)
    cb(items and items > 0)
end

-- =========================
-- Spawn / Place
-- =========================
local function spawnBoomboxProp()
    local ped    = PlayerPedId()
    local coords = GetEntityCoords(ped)
    local model  = `prop_boombox_01`
    loadModel(model)

    local obj = CreateObject(model, coords.x, coords.y, coords.z - 1.0, true, true, false)
    PlaceObjectOnGroundProperly(obj)
    FreezeEntityPosition(obj, true)

    local netId = NetworkGetNetworkIdFromEntity(obj)
    boomboxEntities[netId] = obj
    boomboxCoords[netId]   = vector3(coords.x, coords.y, coords.z)
    showHelpText           = true

    return netId
end

exports('useBoombox', function(_, _slot)
    local coords = GetEntityCoords(PlayerPedId())
    TriggerServerEvent("boombox:canPlace", coords)
    return false
end)

RegisterNetEvent("boombox:canPlaceResult", function()
    playAnim("anim@heists@money_grab@briefcase", "put_down_case", 1, 1200)
    local netId = spawnBoomboxProp()
    -- Bạn có thể gửi server để lưu boombox mới đặt (nếu cần)
    sendServer("boombox:removeItemFromInventory", "boombox", 1)
end)

RegisterNetEvent("boombox:cannotPlace", function(reason)
    TriggerEvent("chat:addMessage", { color = {255, 0, 0}, args = {"[Boombox]", reason} })
end)

-- =========================
-- NUI
-- =========================
RegisterNUICallback("hideUI", function(_, cb)
    isUIOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({ type = "hide" })
    cb({})
end)

local nuiHandlers = {
    play_music = function(data, cb)
        local id = currentNetId
        if not id or not boomboxEntities[id] or not DoesEntityExist(boomboxEntities[id]) then
            return cb({})
        end
        local sid = "boombox_" .. id
        mapSet(id, sid)

        if isCarryingBoombox and carriedBoomboxObj then
            carriedSoundId = sid
        end

        sendServer("boombox:play3D", id, data.url, boomboxCoords[id], data.seekTime or 0)
        cb({})
    end,

    stop_music = function(data, cb)
        local id  = currentNetId
        local sid = boomboxSounds[id]
        if sid then
            lastSeekTime = data.seekTime or 0
            sendServer("boombox:pause3D", sid)
        end
        cb({})
    end,

    resume_music = function(_, cb)
        local id  = currentNetId
        local sid = boomboxSounds[id]
        if sid then sendServer("boombox:resume3D", sid) end
        cb({})
    end,

    set_volume = function(data, cb)
        local id  = currentNetId
        local sid = boomboxSounds[id]
        if sid and xSound():soundExists(sid) then
            local vol = (data.volume or 100) / 100
            xSound():setVolume(sid, vol)
            sendServer("boombox:setVolume3D", sid, vol)
        end
        cb({})
    end,

    get_current_volume = function(_, cb)
        local id  = currentNetId
        local sid = boomboxSounds[id]
        local vol = 100
        if sid and xSound():soundExists(sid) then
            vol = math.floor((xSound():getVolume(sid) or 1.0) * 100)
        end
        cb({ volume = vol })
    end,

    set_range = function(data, cb)
        local id  = currentNetId
        local sid = boomboxSounds[id]
        if sid then sendServer("boombox:setRange3D", sid, tonumber(data.range) or SOUND_RANGE_DEF) end
        cb({ success = true })
    end,

    seek_music = function(data, cb)
        local id  = currentNetId
        local sid = boomboxSounds[id]
        if sid and xSound():soundExists(sid) then
            local seek = tonumber(data.seekTime) or 0
            xSound():setTimeStamp(sid, seek)
            boomboxStartTime = GetGameTimer() - seek * 1000
            sendServer("boombox:seek3D", sid, seek)
        end
        cb({})
    end,
}

for name, fn in pairs(nuiHandlers) do
    RegisterNUICallback(name, fn)
end

-- =========================
-- Server → Client events
-- =========================
RegisterNetEvent("boombox:clientSetRange3D", function(soundId, range)
    if xSound():soundExists(soundId) then
        xSound():Distance(soundId, tonumber(range) or SOUND_RANGE_DEF)
    end
end)

RegisterNetEvent("boombox:clientSetVolume3D", function(soundId, volume)
    if xSound():soundExists(soundId) then
        xSound():setVolume(soundId, tonumber(volume) or 1.0)
    end
end)

RegisterNetEvent("boombox:clientSeek3D", function(soundId, seek)
    if xSound():soundExists(soundId) then
        xSound():setTimeStamp(soundId, tonumber(seek) or 0)
        if currentNetId and ("boombox_"..currentNetId) == soundId then
            boomboxStartTime = GetGameTimer() - (tonumber(seek) or 0) * 1000
        end
    end
end)

RegisterNetEvent("boombox:clientPause3D", function(soundId)
    if xSound():soundExists(soundId) then xSound():Pause(soundId) end
end)

RegisterNetEvent("boombox:clientPlay3D", function(soundId, url, coords, seek)
    -- Destroy cũ nếu trùng id
    if xSound():soundExists(soundId) then
        xSound():Destroy(soundId)
    end

    -- Play theo trạng thái đang cầm hay không
    if isCarryingBoombox and carriedBoomboxObj then
        xSound():PlayUrlEntity(soundId, url, 0.8, carriedBoomboxObj)
        carriedSoundId = soundId
    else
        xSound():PlayUrlPos(soundId, url, 0.8, coords)
    end

    xSound():Distance(soundId, SOUND_RANGE_DEF)

    if seek and seek > 0 then
        Wait(200)
        xSound():setTimeStamp(soundId, seek)
    end

    -- Cập nhật vị trí động nếu đang cầm
    if isCarryingBoombox and carriedBoomboxObj then
        -- kích hoạt updater (đã fix không tạo trùng)
        startUpdatingSoundPosition(soundId, carriedBoomboxObj)
    end
end)

RegisterNetEvent("boombox:clientUpdateCoords", function(soundId, coords)
    if xSound():soundExists(soundId) then
        xSound():Position(soundId, coords)
    end
end)

RegisterNetEvent("boombox:clientStop3D", function(soundId)
    destroySound(soundId, false)
end)

RegisterNetEvent("boombox:clientResume3D", function(soundId)
    if xSound():soundExists(soundId) then xSound():Resume(soundId) end
end)

RegisterNetEvent("boombox:clientClearSound", function(soundIds)
    -- Server gửi danh sách soundId cần xoá
    for _, sid in ipairs(soundIds or {}) do
        destroySound(sid, false)
    end
end)

RegisterNetEvent("boombox:clientForceClearAll", function()
    -- Dọn mọi âm thanh boombox_*
    for i = 1, 300 do
        destroySound("boombox_" .. i, false)
    end
end)

-- ⚠️ CHỈ CẢNH BÁO – KHÔNG TỰ CẤT NỮA
RegisterNetEvent("boombox:receiveActiveCoords", function(activeCoords)
    if not isCarryingBoombox or not carriedBoomboxObj then return end

    local ped = PlayerPedId()
    local playerCoords = GetEntityCoords(ped)

    local carriedNetId = NetworkGetNetworkIdFromEntity(carriedBoomboxObj)
    local carriedSid   = "boombox_" .. carriedNetId

    for _, b in ipairs(activeCoords or {}) do
        local sid = b.soundId
        if sid and sid ~= carriedSid then
            local t = vector3(b.x, b.y, b.z)
            local d = #(playerCoords - t)
            if d < 20.0 then
                TriggerEvent("chat:addMessage", {
                    color = {255, 200, 0},
                    args = {"[Boombox]", "Gần đây có boombox khác đang phát. Hãy di chuyển xa hơn hoặc giảm âm lượng."}
                })
                break
            end
        end
    end
end)

-- =========================
-- UI & Control threads
-- =========================
CreateThread(function()
    while true do
        Wait(isUIOpen and 0 or 500)
        if isUIOpen and IsControlJustReleased(0, 322) then
            isUIOpen = false
            SetNuiFocus(false, false)
            SendNUIMessage({ type = "hide" })
        end
    end
end)

CreateThread(function()
    while true do
        local sleep = 1000
        local pCoords = GetEntityCoords(PlayerPedId())

        for id, coord in pairs(boomboxCoords) do
            local d = #(pCoords - coord)

            if not hasRequestedBoombox[id] and d <= REQ_NEAR_DIST then
                sendServer("boombox:requestActiveBoomboxes")
                hasRequestedBoombox[id] = true
            elseif hasRequestedBoombox[id] and d > REQ_FAR_DIST then
                hasRequestedBoombox[id] = nil
            end

            if d < PROMPT_DIST then
                sleep = 0
                DrawText3D(coord.x, coord.y, coord.z - 0.30, "[~g~E~s~] Open Boombox")
                DrawText3D(coord.x, coord.y, coord.z - 0.20, "[~y~PgDn~s~] Pick up Boombox")
                DrawText3D(coord.x, coord.y, coord.z - 0.10, "[~r~PgUp~s~] Bring / Drop Boombox")

                if IsControlJustReleased(0, Config.KeyOpenBoombox) then
                    currentNetId = id
                    openBoomboxUI()
                end

                if IsControlJustReleased(0, Config.KeyPickupBoombox) then
                    -- nhặt về inventory: stop & xoá âm thanh + prop
                    local sid = boomboxSounds[id]
                    destroySound(sid, true)

                    if boomboxEntities[id] and DoesEntityExist(boomboxEntities[id]) then
                        DeleteEntity(boomboxEntities[id])
                    end
                    boomboxEntities[id] = nil
                    boomboxCoords[id]   = nil
                    hasRequestedBoombox[id] = nil

                    sendServer("boombox:addItemToInventory", "boombox", 1)
                end
            elseif d <= REQ_NEAR_DIST then
                sleep = math.min(sleep, 500)
            end
        end

        if IsControlJustReleased(0, Config.KeyCarryBoombox) then
            carryBoombox()
            sleep = 0
        end

        Wait(sleep)
    end
end)

-- =========================
-- Cập nhật vị trí âm thanh khi đang bế (CHỐNG TẠO TRÙNG THREAD)
-- =========================
function startUpdatingSoundPosition(soundId, entity)
    if isUpdateSoundRunning then return end
    isUpdateSoundRunning = true

    local lastSent = 0
    local lastPos  = nil

    CreateThread(function()
        while isCarryingBoombox and DoesEntityExist(entity) do
            local coords = GetEntityCoords(entity)

            if xSound():soundExists(soundId) then
                xSound():Position(soundId, coords)
            end

            local now   = GetGameTimer()
            local moved = (not lastPos) or #(coords - lastPos) > 1.0
            if moved or (now - lastSent > 2000) then
                TriggerServerEvent("boombox:updateCoords", soundId, { x = coords.x, y = coords.y, z = coords.z })
                lastSent = now
                lastPos  = coords
            end

            Wait(250)
        end
        isUpdateSoundRunning = false
    end)
end

-- =========================
-- Tìm gần nhất
-- =========================
local function findNearestBoombox()
    local ped = PlayerPedId()
    local pCoords = GetEntityCoords(ped)
    local nearestId, nearestDist = nil, 3.0
    for id, coord in pairs(boomboxCoords) do
        local dist = #(pCoords - coord)
        if dist < nearestDist then
            nearestId  = id
            nearestDist = dist
        end
    end
    return nearestId
end

-- =========================
-- Carry logic
-- =========================
local function completeCarry(obj)
    local ped = PlayerPedId()
    playAnim("missfinale_c2mcs_1", "fin_c2_mcs_1_camman", 51)
    AttachEntityToEntity(
        obj, ped, GetPedBoneIndex(ped, 28422),
        0, 0, 0.1, 0, 0, 0,
        true, true, false, true, 1, true
    )
    carriedBoomboxObj, isCarryingBoombox = obj, true

    local nid = NetworkGetNetworkIdFromEntity(obj)
    local sid = boomboxSounds[nid] or ("boombox_" .. nid)
    if xSound():soundExists(sid) then
        startUpdatingSoundPosition(sid, obj)
        carriedSoundId = sid
    else
        -- chờ server sync lại âm
        CreateThread(function()
            Wait(1200)
            if xSound():soundExists(sid) then
                startUpdatingSoundPosition(sid, obj)
                carriedSoundId = sid
            end
        end)
    end
end

function carryBoombox()
    local ped = PlayerPedId()

    -- Đang cầm → thả xuống đất
    if isCarryingBoombox then
        ClearPedTasks(ped)

        if DoesEntityExist(carriedBoomboxObj) then
            -- 1) mở khoá trước khi tách/đặt
            FreezeEntityPosition(carriedBoomboxObj, false)

            -- 2) tách ra khỏi ped (giữ vận tốc và collision an toàn)
            DetachEntity(carriedBoomboxObj, true, true)

            -- 3) đặt hơi lệch phía trước để tránh kẹt vào chân/ngưỡng cửa
            local pCoords = GetEntityCoords(ped)
            local forward = GetEntityForwardVector(ped)
            local dropDist = 0.7 -- có thể tăng 0.8–1.0 nếu vẫn kẹt
            local dropAt  = pCoords + (forward * dropDist)

            SetEntityCoords(carriedBoomboxObj, dropAt.x, dropAt.y, dropAt.z, false, false, false, false)

            -- 4) cố đặt sát mặt đất; nếu thất bại thì tự tính groundZ
            PlaceObjectOnGroundProperly(carriedBoomboxObj)
            Wait(0)
            local objCoords = GetEntityCoords(carriedBoomboxObj)
            local ok, groundZ = GetGroundZFor_3dCoord(objCoords.x, objCoords.y, objCoords.z + 1.0, false)
            if ok then
                SetEntityCoords(carriedBoomboxObj, objCoords.x, objCoords.y, groundZ, false, false, false, false)
            end

            -- 5) freeze lại sau khi đã ở đúng chỗ
            FreezeEntityPosition(carriedBoomboxObj, true)

            -- 6) cập nhật bảng theo dõi + âm thanh
            local coords = GetEntityCoords(carriedBoomboxObj)
            local nid    = NetworkGetNetworkIdFromEntity(carriedBoomboxObj)

            boomboxEntities[nid] = carriedBoomboxObj
            boomboxCoords[nid]   = coords

            local sid = boomboxSounds[nid] or ("boombox_" .. nid)
            if xSound():soundExists(sid) then
                xSound():Position(sid, coords)
                xSound():Distance(sid, SOUND_RANGE_DEF)
                -- gửi dạng vector/obj tuỳ server của bạn đang đọc; ở đây gửi table XYZ
                sendServer("boombox:updateCoords", sid, { x = coords.x, y = coords.y, z = coords.z })
            end
        end

        carriedBoomboxObj, isCarryingBoombox = nil, false
        return
    end

    -- Chưa cầm → tìm boombox gần nhất để cầm
    local id = findNearestBoombox()
    if id and boomboxEntities[id] and DoesEntityExist(boomboxEntities[id]) then
        local obj = boomboxEntities[id]
        boomboxEntities[id] = nil
        boomboxCoords[id]   = nil
        -- KHÔNG xoá âm thanh ở đây (vẫn phát khi bế)
        completeCarry(obj)
    else
        TriggerEvent("chat:addMessage", {
            color = {255, 0, 0},
            args  = {"[Boombox]", "❌ Chỉ có thể cầm boombox đã đặt sẵn trên đất."}
        })
        return
    end
end


-- =========================
-- Đồng bộ định kỳ khi đang bế (nhẹ)
-- =========================
CreateThread(function()
    while true do
        Wait(1500)
        if isCarryingBoombox and carriedBoomboxObj then
            TriggerServerEvent("boombox:requestActiveCoords")
        end
    end
end)

-- =========================
-- Debug / Cleanup
-- =========================
RegisterCommand("debug:xsound", function()
    for i = 1, 300 do
        local id = "boombox_" .. i
        if xSound():soundExists(id) then
            print("[DEBUG] 🔊 Sound tồn tại:", id)
        end
    end
end)

RegisterCommand("clearnearprops", function()
    local pCoords = GetEntityCoords(PlayerPedId())
    local count = 0
    local handle, obj = FindFirstObject()
    local finished = false
    if handle ~= -1 then
        repeat
            if DoesEntityExist(obj) and #(pCoords - GetEntityCoords(obj)) <= 10.0 then
                SetEntityAsMissionEntity(obj, true, true)
                DeleteEntity(obj)
                count = count + 1
            end
            finished, obj = FindNextObject(handle)
        until not finished
        EndFindObject(handle)
    end
    print(string.format("[CLEAR] ✅ Đã xoá %d object trong phạm vi 10m", count))
end)

RegisterCommand("boombox:clearsounds", function()
    print("[CLIENT] 🔇 Xoá tất cả âm thanh boombox_*.")
    for i = 1, 300 do destroySound("boombox_"..i, false) end
    xSound():DestroyAll()
end)

AddEventHandler('onResourceStop', function(res)
    if res ~= GetCurrentResourceName() then return end
    -- dọn sạch âm thanh và prop local
    for i = 1, 300 do
        destroySound("boombox_"..i, false)
    end
    for nid, ent in pairs(boomboxEntities) do
        if DoesEntityExist(ent) then DeleteEntity(ent) end
        boomboxEntities[nid] = nil
        boomboxCoords[nid]   = nil
    end
    carriedBoomboxObj, isCarryingBoombox = nil, false
end)

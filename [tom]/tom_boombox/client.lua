-- client.lua (Optimized)

-- UI state
local isUIOpen = false

-- Carry state
local showHelpText, isCarryingBoombox = false, false
local carriedBoomboxObj, updateSoundThread = nil, nil

-- Sync state
local hasRequestedBoombox = {}
local lastSeekTime, boomboxStartTime = 0, 0

-- Các table để quản lý nhiều boombox
local boomboxEntities = {}  -- [netId] = entity object
local boomboxCoords   = {}  -- [netId] = vector3 position
local boomboxSounds   = {}  -- [netId] = soundId string

-- NetID của boombox hiện đang tương tác
local currentNetId     = nil
local carriedSoundId = nil


AddEventHandler('onClientResourceStart', function(resName)
  if resName == GetCurrentResourceName() then
    TriggerServerEvent('boombox:requestActiveBoomboxes')
  end
end)

-- 2️⃣ Khi người chơi spawn lại (chẳng hạn mới vào server), cũng hỏi server
AddEventHandler('playerSpawned', function()
  TriggerServerEvent('boombox:requestActiveBoomboxes')
end)

-- Helpers
local function loadModel(model)
    RequestModel(model)
    while not HasModelLoaded(model) do Wait(10) end
end

local function playAnim(dict, anim, flag, duration)
    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do Wait(10) end
    TaskPlayAnim(PlayerPedId(), dict, anim, 8.0, -8.0, duration or -1, flag or 1, 0, false, false, false)
end

local function sendServer(event, ...)
    TriggerServerEvent(event, ...)
end

-- UI Control
local function openBoomboxUI()
    isUIOpen = true
    SetNuiFocus(true, true)
    SendNUIMessage({ type = "show" })
end

function hasItem(itemName, cb)
    local items = exports.ox_inventory:Search('count', itemName)
    cb(items and items > 0)
end

function completeCarry(obj)
    local ped = PlayerPedId()

    playAnim("missfinale_c2mcs_1", "fin_c2_mcs_1_camman", 51)
    AttachEntityToEntity(
        obj, ped,
        GetPedBoneIndex(ped, 28422),
        0, 0, 0.1, 0, 0, 0,
        true, true, false, true, 1, true
    )

    carriedBoomboxObj, isCarryingBoombox = obj, true

    local nid = NetworkGetNetworkIdFromEntity(obj)
    local sid = boomboxSounds[nid]
    if sid and exports.xsound:soundExists(sid) then
        startUpdatingSoundPosition(sid, obj)
    else
        CreateThread(function()
            Wait(2000)
            local sid2 = "boombox_" .. nid
            if exports.xsound:soundExists(sid2) then
                startUpdatingSoundPosition(sid2, obj)
            end
        end)
    end
end


RegisterNUICallback("hideUI", function(_, cb)
    isUIOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({ type = "hide" })
    cb({})
end)

-- Spawn/Put down
local function spawnBoomboxProp()
    local ped    = PlayerPedId()
    local coords = GetEntityCoords(ped)
    local model  = `prop_boombox_01`
    loadModel(model)
    -- Tạo prop và lưu vào tables
    local obj = CreateObject(model, coords.x, coords.y, coords.z - 1.0, true, true, false)
    PlaceObjectOnGroundProperly(obj)
    FreezeEntityPosition(obj, true)

    local netId = NetworkGetNetworkIdFromEntity(obj)
    boomboxEntities[netId] = obj
    boomboxCoords[netId]   = coords
    showHelpText          = true

    return netId  -- trả về netId để dễ dùng ở sau
end

exports('useBoombox', function(data, slot)
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    TriggerServerEvent("boombox:canPlace", coords)
    return false
end)

-- ✅ Nhận kết quả cho phép đặt boombox
RegisterNetEvent("boombox:canPlaceResult", function()
    playAnim("anim@heists@money_grab@briefcase", "put_down_case", 1, 1200)
    spawnBoomboxProp()
    sendServer("boombox:removeItemFromInventory", "boombox", 1)
end)

-- ❌ Nhận kết quả từ chối
RegisterNetEvent("boombox:cannotPlace", function(reason)
    TriggerEvent("chat:addMessage", {
        color = {255, 0, 0},
        args = {"[Boombox]", reason}
    })
end)

-- NUI callbacks table
local nuiHandlers = {
    play_music = function(data, cb)
        local id = currentNetId
        if not id 
           or not boomboxEntities[id] 
           or not DoesEntityExist(boomboxEntities[id]) then 
            return cb({}) 
        end

        -- đánh dấu soundId cho boombox này
        local sid = "boombox_" .. id
        boomboxSounds[id] = sid

        if isCarryingBoombox and carriedBoomboxObj then
            carriedSoundId = sid
            print("[DEBUG] 🔄 Gán carriedSoundId tại NUI: ", sid)
        end

        -- gửi lên server: netId, url, coords, seekTime
        sendServer("boombox:play3D", id, data.url, boomboxCoords[id], data.seekTime or 0)
        cb({})
    end,

    stop_music = function(data, cb)
        local id = currentNetId
        local sid = boomboxSounds[id]
        if not sid or not exports.xsound:soundExists(sid) then 
            return cb({}) 
        end

        lastSeekTime = data.seekTime or 0
        sendServer("boombox:pause3D", sid)
        cb({})
    end,

    resume_music = function(_, cb)
        local id = currentNetId
        local sid = boomboxSounds[id]
        if not sid or not exports.xsound:soundExists(sid) then 
            return cb({}) 
        end

        sendServer("boombox:resume3D", sid)
        cb({})
    end,

    set_volume = function(data, cb)
        local id = currentNetId
        local sid = boomboxSounds[id]
        if sid and exports.xsound:soundExists(sid) then
            local vol = (data.volume or 100) / 100
            exports.xsound:setVolume(sid, vol)
            sendServer("boombox:setVolume3D", sid, vol)
        end
        cb({})
    end,

    get_current_volume = function(_, cb)
        local id = currentNetId
        local sid = boomboxSounds[id]
        local vol = 100
        if sid and exports.xsound:soundExists(sid) then
            vol = math.floor(exports.xsound:getVolume(sid) * 100)
        end
        cb({ volume = vol })
    end,

    set_range = function(data, cb)
        local id = currentNetId
        local sid = boomboxSounds[id]
        if sid then 
            sendServer("boombox:setRange3D", sid, data.range) 
        end
        cb({ success = true })
    end,

    seek_music = function(data, cb)
        local id = currentNetId
        local sid = boomboxSounds[id]
        if sid and exports.xsound:soundExists(sid) then
            local seek = tonumber(data.seekTime) or 0
            exports.xsound:setTimeStamp(sid, seek)
            boomboxStartTime = GetGameTimer() - seek * 1000
            sendServer("boombox:seek3D", sid, seek)
        end
        cb({})
    end,
}

-- đăng ký tất cả callbacks
for name, fn in pairs(nuiHandlers) do
    RegisterNUICallback(name, fn)
end


-- Events
RegisterNetEvent("boombox:clientSetRange3D", function(soundId, range)
    if exports.xsound:soundExists(soundId) then
        exports.xsound:Distance(soundId, range)
    end
end)

RegisterNetEvent("boombox:clientSetVolume3D", function(soundId, volume)
    if exports.xsound:soundExists(soundId) then
        exports.xsound:setVolume(soundId, volume)
    end
end)

RegisterNetEvent("boombox:clientSeek3D", function(soundId, seek)
    if exports.xsound:soundExists(soundId) then
        exports.xsound:setTimeStamp(soundId, seek)
        -- nếu muốn track thời gian cho boombox đang mở UI:
        if currentNetId and ("boombox_"..currentNetId) == soundId then
            boomboxStartTime = GetGameTimer() - seek * 1000
        end
    end
end)

RegisterNetEvent("boombox:clientPause3D", function(soundId)
    if exports.xsound:soundExists(soundId) then
        exports.xsound:Pause(soundId)
    end
end)

RegisterNetEvent("boombox:clientPlay3D", function(soundId, url, coords, seek)
    local xSound = exports.xsound
    -- destroy nếu đã tồn tại
    if xSound:soundExists(soundId) then
        xSound:Destroy(soundId)
    end
    -- play
    if isCarryingBoombox and carriedBoomboxObj then
        xSound:PlayUrlEntity(soundId, url, 0.8, carriedBoomboxObj)

        carriedSoundId = soundId
        print("[DEBUG] ✅ Gán carriedSoundId = " .. soundId)
    else
        xSound:PlayUrlPos(soundId, url, 0.8, coords)
    end
    xSound:Distance(soundId, 20.0)
    if seek and seek > 0 then
        Wait(300)
        xSound:setTimeStamp(soundId, seek)
    end
    -- nếu đang cầm thì cập nhật vị trí động
    if isCarryingBoombox and carriedBoomboxObj then
        startUpdatingSoundPosition(soundId, carriedBoomboxObj)
    end
end)

RegisterNetEvent("boombox:clientUpdateCoords", function(soundId, coords)
    if exports.xsound:soundExists(soundId) then
        exports.xsound:Position(soundId, coords)
    end
end)

RegisterNetEvent("boombox:clientStop3D", function(soundId)
    if exports.xsound:soundExists(soundId) then
        exports.xsound:Destroy(soundId)
    end
end)

RegisterNetEvent("boombox:clientResume3D", function(soundId)
    if exports.xsound:soundExists(soundId) then
        exports.xsound:Resume(soundId)
    end
end)

-- nếu cần clear tất cả boombox, bạn có thể lặp qua table
RegisterNetEvent("boombox:clientClearSound", function(soundIds)
    print("[CLIENT] 🔥 Đã nhận event clearSound")

    for _, id in ipairs(soundIds) do
        if exports.xsound:soundExists(id) then
            exports.xsound:Destroy(id)
            print("[DEBUG] 🧹 Destroy:", id)
        else
            print("[DEBUG] ❌ Không tìm thấy:", id)
        end
        boomboxSounds[id] = nil
    end
end)

RegisterNetEvent("boombox:clientForceClearAll", function()
    print("[CLIENT] 🔥 Tự xoá tất cả âm thanh có prefix 'boombox_'")
    for i = 1, 300 do
        local id = "boombox_" .. i
        if exports.xsound:soundExists(id) then
            exports.xsound:Destroy(id)
            print("[CLEAR] 🔇 Đã xoá:", id)
        end
    end
end)

RegisterNetEvent("boombox:receiveActiveCoords", function(activeCoords)
    if not isCarryingBoombox or not carriedBoomboxObj then return end

    local ped          = PlayerPedId()
    local playerCoords = GetEntityCoords(ped)

    -- xác định soundId của boombox đang cầm
    local carriedNetId = NetworkGetNetworkIdFromEntity(carriedBoomboxObj)
    local carriedSid   = "boombox_" .. carriedNetId
    print("[DEBUG] 👤 Bạn đang cầm boombox với netId:", carriedNetId, "→ soundId:", carriedSid)

    for _, b in ipairs(activeCoords) do
        local sid = b.soundId
        -- skip entry chính mình
        if sid == carriedSid then goto continue end
        -- skip nếu sound đã bị xóa hoặc không tồn tại
        if not (sid and exports.xsound:soundExists(sid)) then goto continue end

        local targetCoords = vector3(b.x, b.y, b.z)
        local distToPlayer = #(playerCoords - targetCoords)
        if distToPlayer < 20.0 then
            -- ⚠️ Cảnh báo và cất boombox
            TriggerEvent("chat:addMessage", {
                color = {255, 50, 50},
                args = {"[Boombox]", "Có âm thanh đang phát gần đây, boombox đã được cất vào túi!"}
            })

            -- dừng âm thanh của boombox đang cầm
            local carriedId = NetworkGetNetworkIdFromEntity(carriedBoomboxObj)
            local soundOfMe = carriedSoundId
            if (not soundOfMe) and carriedBoomboxObj then
                local fallbackNetId = NetworkGetNetworkIdFromEntity(carriedBoomboxObj)
                local fallbackId = "boombox_" .. fallbackNetId
                if exports.xsound:soundExists(fallbackId) then
                    soundOfMe = fallbackId
                    print("[DEBUG] 🧩 Gán fallback soundId =", fallbackId)
                end
            end

            if soundOfMe and exports.xsound:soundExists(soundOfMe) then
                sendServer("boombox:stop3D", soundOfMe)
                exports.xsound:Destroy(soundOfMe)
                print("[DEBUG] 🔇 Destroy âm thanh của bạn khi bị cất:", soundOfMe)
                carriedSoundId = nil
            else
                print("[DEBUG] ⚠️ Không tìm thấy âm thanh để destroy:", tostring(soundOfMe))
            end


            -- xóa prop và trả item về inventory
            ClearPedTasks(ped)
            DetachEntity(carriedBoomboxObj)
            DeleteEntity(carriedBoomboxObj)
            carriedBoomboxObj = nil
            isCarryingBoombox = false
            sendServer("boombox:addItemToInventory", "boombox", 1)
            break
        end

        ::continue::
    end
end)







-- UI & Control threads
Citizen.CreateThread(function()
    while true do
        Wait(isUIOpen and 0 or 500)
        if isUIOpen and IsControlJustReleased(0, 322) then
            isUIOpen = false; SetNuiFocus(false, false); SendNUIMessage({ type = "hide" })
        end
    end
end)

Citizen.CreateThread(function()
    while true do
        Wait(0)
        local pCoords = GetEntityCoords(PlayerPedId())
        for id, coord in pairs(boomboxCoords) do
            local d = #(pCoords - coord)
            -- request nếu lần đầu đến gần (<20m)
            if not hasRequestedBoombox[id] and d <= 20.0 then
                sendServer("boombox:requestActiveBoomboxes")
                hasRequestedBoombox[id] = true
            elseif hasRequestedBoombox[id] and d > 40.0 then
                hasRequestedBoombox[id] = nil
            end
            if d < 2.0 then
                -- hiển thị prompt
                DrawText3D(coord.x, coord.y, coord.z - 0.3, "[~g~E~s~] Open Boombox")
                DrawText3D(coord.x, coord.y, coord.z - 0.2, "[~y~PgDn~s~] Pick up Boombox")
                DrawText3D(coord.x, coord.y, coord.z - 0.1, "[~r~PgUp~s~] Bring / Drop Boombox")

                -- Open UI cho boombox này
                if IsControlJustReleased(0, Config.KeyOpenBoombox) then
                    currentNetId = id
                    openBoomboxUI()
                end

                -- Pickup boombox
                if IsControlJustReleased(0, Config.KeyPickupBoombox) then
                    local sid = boomboxSounds[id]

                    -- 🛠️ BỔ SUNG: stop cả client và server
                    if sid and exports.xsound:soundExists(sid) then
                        sendServer("boombox:stop3D", sid)
                        exports.xsound:Destroy(sid)
                        boomboxSounds[id] = nil
                        print("[DEBUG] 🎵 Âm thanh đã stop & destroy:", sid)
                    end

                    DeleteEntity(boomboxEntities[id])
                    boomboxEntities[id] = nil
                    boomboxCoords[id]   = nil
                    hasRequestedBoombox[id] = nil

                    sendServer("boombox:addItemToInventory", "boombox", 1)
                end
            end
        end
        if IsControlJustReleased(0, Config.KeyCarryBoombox) then
            carryBoombox()
        end
    end
end)

-- 3D Text
function DrawText3D(x, y, z, text)
    local onScreen, sx, sy = World3dToScreen2d(x, y, z)
    SetTextScale(0.35, 0.35); SetTextFont(4); SetTextProportional(1)
    SetTextCentre(true); SetTextEntry("STRING"); AddTextComponentString(text)
    DrawText(sx, sy)
end

-- Update sound while carrying
function startUpdatingSoundPosition(id, entity)
    if updateSoundThread then return end
    updateSoundThread = CreateThread(function()
        while isCarryingBoombox and DoesEntityExist(entity) do
            local coords = GetEntityCoords(entity)
            exports.xsound:Position(id, coords)
            sendServer("boombox:updateCoords", id, coords)
            Wait(500)
        end
        updateSoundThread = nil
    end)
end

-- Near Boombox Logic
function findNearestBoombox()
    local ped = PlayerPedId()
    local pCoords = GetEntityCoords(ped)
    local nearestId = nil
    local nearestDist = 3.0 -- Giới hạn khoảng cách tối đa

    for id, coord in pairs(boomboxCoords) do
        local dist = #(pCoords - coord)
        if dist < nearestDist then
            nearestId = id
            nearestDist = dist
        end
    end

    return nearestId
end


-- Carry logic
function carryBoombox()
    local ped = PlayerPedId()

    -- 1️⃣ Nếu đang cầm boombox thì drop xuống
    if isCarryingBoombox then
        ClearPedTasks(ped)

        if DoesEntityExist(carriedBoomboxObj) then
            -- tính tọa độ mới và netId
            DetachEntity(carriedBoomboxObj)
            PlaceObjectOnGroundProperly(carriedBoomboxObj)
            FreezeEntityPosition(carriedBoomboxObj, true)

            local coords = GetEntityCoords(carriedBoomboxObj)
            local nid    = NetworkGetNetworkIdFromEntity(carriedBoomboxObj)

            -- lưu lại vào tables
            boomboxEntities[nid] = carriedBoomboxObj
            boomboxCoords[nid]   = coords

            -- update vị trí âm thanh nếu đang có
            local sid = boomboxSounds[nid]
            if sid and exports.xsound:soundExists(sid) then
                exports.xsound:Position(sid, coords)
                exports.xsound:Distance(sid, 20.0)
                sendServer("boombox:updateCoords", sid, coords)
            end
        end

        -- reset state carry
        carriedBoomboxObj, isCarryingBoombox = nil, false
        return
    end

    -- 2️⃣ Nếu chưa cầm: tìm boombox gần nhất để pick up
    local id  = findNearestBoombox()
    local obj = nil

    if id and boomboxEntities[id] and DoesEntityExist(boomboxEntities[id]) then
        -- lấy entity từ bảng và xóa khỏi ground
        obj = boomboxEntities[id]
        boomboxEntities[id] = nil
        boomboxCoords[id]   = nil

        -- stop theo dõi âm thanh cũ
        boomboxSounds[id]   = nil
    else
        hasItem("boombox", function(has)
            if not has then
                TriggerEvent("chat:addMessage", {
                    color = {255, 0, 0},
                    args = {"[Boombox]", "❌ Bạn không có boombox trong túi!"}
                })
                return
            end

            -- nếu có thì mới tạo
            local model = `prop_boombox_01`
            loadModel(model)
            obj = CreateObject(model, GetEntityCoords(ped), true, false, false)
            sendServer("boombox:removeItemFromInventory", "boombox", 1)

            -- gọi phần còn lại của carry logic trong callback này
            completeCarry(obj)
        end)
        return -- chặn carry logic tiếp theo chạy ngay
    end

    -- 3️⃣ Animation & attach lên vai
    playAnim("missfinale_c2mcs_1", "fin_c2_mcs_1_camman", 51)
    AttachEntityToEntity(
      obj, ped,
      GetPedBoneIndex(ped, 28422),
      0, 0, 0.1, 0, 0, 0,
      true, true, false, true, 1, true
    )

    -- đánh dấu đang cầm
    carriedBoomboxObj, isCarryingBoombox = obj, true

    -- 4️⃣ Nếu boombox này đang phát nhạc, update vị trí liên tục
    local nid = NetworkGetNetworkIdFromEntity(obj)
    local sid = boomboxSounds[nid]
    if sid and exports.xsound:soundExists(sid) then
        startUpdatingSoundPosition(sid, obj)
    else
        CreateThread(function()
            Wait(2000)
            local sid2 = "boombox_" .. nid
            if exports.xsound:soundExists(sid2) then
                startUpdatingSoundPosition(sid2, obj)
            end
        end)
    end
end


CreateThread(function()
    while true do
        Wait(1000)
        if isCarryingBoombox and carriedBoomboxObj then
            TriggerServerEvent("boombox:requestActiveCoords")
        end
    end
end)



RegisterCommand("debug:xsound", function()
    for i = 1, 300 do
        local id = "boombox_" .. i
        if exports.xsound:soundExists(id) then
            print("[DEBUG] 🔊 Sound đang tồn tại:", id)
        end
    end
end)

-- Cleanup command
RegisterCommand("clearnearprops", function()
    local pCoords = GetEntityCoords(PlayerPedId())
    local count = 0
    local handle, obj = FindFirstObject()
    repeat
        if DoesEntityExist(obj) and #(pCoords - GetEntityCoords(obj)) <= 10.0 then
            SetEntityAsMissionEntity(obj, true, true)
            DeleteEntity(obj); count = count + 1
        end
        success, obj = FindNextObject(handle)
    until not success
    EndFindObject(handle)
    print(string.format("[CLEAR] ✅ Đã xoá %d object trong phạm vi 10m", count))
end)

RegisterCommand("boombox:clearsounds", function()
    print("[CLIENT] 🔇 Lệnh tự xoá tất cả âm thanh.")
    exports.xsound:DestroyAll()
end)

local isOpen = false

local function setOpen(state)
    isOpen = state
    SendNUIMessage({ action = state and "open" or "close" })

    -- LẤY FOCUS CHO NUI, KHÔNG CHO INPUT LỌT VÀO GAME
    SetNuiFocus(state, state)          -- hasKeyboard, hasMouse
    if SetNuiFocusKeepInput then
        SetNuiFocusKeepInput(false)    -- quan trọng: KHÔNG cho pass-through
    end

    if state then
        CreateThread(function()
            while isOpen do
                -- Chặn bắn/đấm/ngắm cả khi focus lỗi
                DisablePlayerFiring(PlayerId(), true)  -- an toàn
                DisableControlAction(0, 24, true)   -- INPUT_ATTACK
                DisableControlAction(0, 25, true)   -- INPUT_AIM
                DisableControlAction(0, 140, true)  -- MELEE_LIGHT
                DisableControlAction(0, 141, true)  -- MELEE_HEAVY
                DisableControlAction(0, 142, true)  -- MELEE_ALT
                DisableControlAction(0, 257, true)  -- ATTACK2
                DisableControlAction(0, 37, true)   -- SELECT_WEAPON
                -- In-vehicle
                DisableControlAction(0, 68, true)   -- VEH_AIM
                DisableControlAction(0, 69, true)   -- VEH_ATTACK
                DisableControlAction(0, 346, true)  -- VEH_MELEE_L
                DisableControlAction(0, 347, true)  -- VEH_MELEE_R
                Wait(0)
            end
        end)
    else
        SetNuiFocus(false, false)
        if SetNuiFocusKeepInput then SetNuiFocusKeepInput(false) end
    end
end


RegisterCommand('minimap', function()
    setOpen(not isOpen)
end, false)

-- Gán phím mặc định (có thể đổi trong game Key Bindings)
RegisterKeyMapping('minimap', 'Toggle Tablet Minimap', 'keyboard', 'F9')

-- NUI -> Lua: bấm nút X
RegisterNUICallback('close', function(_, cb)
    setOpen(false)
    cb('ok')
end)

-- =========================
-- NUI: Set Way Point từ minimap (pixel -> world)
-- =========================

-- TODO: Bạn cần cấu hình 4 mốc biên thế giới GTA ứng với 4 cạnh ảnh minimap.
-- Giả sử ảnh minimap bao phủ khu vực [WORLD_MIN_X, WORLD_MIN_Y] -> [WORLD_MAX_X, WORLD_MAX_Y]
-- Lưu ý: trục Y của ảnh thường "tăng xuống dưới", còn world Y có thể ngược lại tuỳ bạn.
local WORLD_MIN_X = -4000.0
local WORLD_MAX_X =  4000.0
local WORLD_MIN_Y = -4000.0
local WORLD_MAX_Y =  4000.0

-- Kích thước ảnh minimap (pixel) phải khớp với IMG_W / IMG_H trong script.js
-- Nếu bạn biết chính xác (vd map.jpg là 4096x4096), điền thẳng số vào đây để không lệ thuộc NUI.
local IMG_W = 4096.0
local IMG_H = 4096.0

--- Chuyển toạ độ pixel (px, py) -> toạ độ thế giới (wx, wy)
--- px: 0..IMG_W (trục X của ảnh), py: 0..IMG_H (trục Y của ảnh, tăng xuống dưới)
--- Nếu world Y tăng lên phía "trên" ảnh, ta cần đảo trục Y: wy = MAX_Y - t*rangeY
local function Mapleaf_PixelToWorld(px, py)
    if not IMG_W or not IMG_H or IMG_W <= 0.0 or IMG_H <= 0.0 then return nil, nil end
    local tx = math.max(0.0, math.min(1.0, px / IMG_W))
    local ty = math.max(0.0, math.min(1.0, py / IMG_H))

    -- Tuyến tính X
    local wx = WORLD_MIN_X + tx * (WORLD_MAX_X - WORLD_MIN_X)

    -- Nếu world Y tăng lên phía "trên" ảnh: đảo Y
    local wy = WORLD_MAX_Y - ty * (WORLD_MAX_Y - WORLD_MIN_Y)

    return wx, wy
end

RegisterNUICallback('setWaypoint', function(data, cb)
    -- data.px = lng (X pixel), data.py = lat (Y pixel)
    local px = tonumber(data and data.px)
    local py = tonumber(data and data.py)

    if not px or not py then
        if cb then cb({ ok = false, error = 'bad_payload' }) end
        return
    end

    local wx, wy = Mapleaf_PixelToWorld(px, py)
    if wx and wy then
        -- Đặt waypoint trong GTA (minimap game)
        SetNewWaypoint(wx + 0.0, wy + 0.0)
        if cb then cb({ ok = true, x = wx, y = wy }) end
    else
        if cb then cb({ ok = false, error = 'no_mapping' }) end
    end
end)

-- A và B là toạ độ pixel trên ảnh (ax, ay, bx, by)
RegisterNUICallback('setWaypointPair', function(data, cb)
    local ax, ay = tonumber(data.ax), tonumber(data.ay)
    local bx, by = tonumber(data.bx), tonumber(data.by)
    -- TODO: Mapleaf_PixelToWorld(ax, ay) & (bx, by) -> (wx, wy), (wx2, wy2)
    -- rồi xử lý tuỳ ý (đặt waypoint, vẽ route, lưu, v.v.)
    if cb then cb({ ok = true }) end
end)



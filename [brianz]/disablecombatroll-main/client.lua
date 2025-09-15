--------------------------------
-- CONFIG
--------------------------------
local ENABLE_BLOCK_SPACE_WHEN_MOVING = false  -- Chế độ A
local ENABLE_BLOCK_RMB_WHEN_SPACE    = true   -- Chế độ B
local ONLY_ON_FOOT                   = true   -- Chỉ áp dụng khi đi bộ

--------------------------------
-- CACHE GLOBALS / CONSTS
--------------------------------
local PLAYER_ID          = PlayerId()
local INPUT_JUMP         = 22  -- Space
local INPUT_AIM          = 25  -- RMB
local INPUT_SPRINT       = 21  -- Shift
local INPUT_W            = 32
local INPUT_S            = 33
local INPUT_A            = 34
local INPUT_D            = 35

-- cache function refs để giảm global table lookup
local Wait                       = Wait
local PlayerPedId                = PlayerPedId
local IsPedArmed                 = IsPedArmed
local IsPedInAnyVehicle          = IsPedInAnyVehicle
local IsControlJustPressed       = IsControlJustPressed
local IsControlPressed           = IsControlPressed
local IsPlayerFreeAiming         = IsPlayerFreeAiming
local IsAimCamActive             = IsAimCamActive
local DisableControlAction       = DisableControlAction
local GetGameTimer               = GetGameTimer

--------------------------------
-- STATE
--------------------------------
local lastRMB   = 0
local GRACE_MS  = 250 -- khoảng thời gian chặn Space sau khi vừa nhấn RMB

--------------------------------
-- HELPERS
--------------------------------
local function onFootOnly(ped)
    if not ONLY_ON_FOOT then return true end
    return not IsPedInAnyVehicle(ped, false)
end

--------------------------------
-- MAIN LOOP (1 thread, sleep động)
--------------------------------
CreateThread(function()
    while true do
        local sleep = 250  -- mặc định thả sleep dài để tiết kiệm CPU
        local ped = PlayerPedId()

        -- Nếu không đáp ứng điều kiện cơ bản thì ngủ lâu hơn
        if not onFootOnly(ped) then
            Wait(sleep)
            goto continue
        end

        -- Chỉ khi có vũ khí mới cần đọc input liên tục
        if IsPedArmed(ped, 6) then
            -- ghi nhận thời điểm vừa nhấn RMB
            if IsControlJustPressed(0, INPUT_AIM) then
                lastRMB = GetGameTimer()
            end

            local now = GetGameTimer()
            local holdingRMB   = IsControlPressed(0, INPUT_AIM)
            local aimingLike   = holdingRMB
                                or IsPlayerFreeAiming(PLAYER_ID)
                                or IsAimCamActive()
                                or (now - lastRMB) < GRACE_MS

            -- Khi phải chặn theo frame -> đặt sleep = 0
            if aimingLike then
                DisableControlAction(0, INPUT_JUMP, true)  -- chặn nhảy/lộn khi aim
                sleep = 0
            end

            -- Chế độ A: di chuyển thì chặn Space
            if ENABLE_BLOCK_SPACE_WHEN_MOVING then
                local moving = IsControlPressed(0, INPUT_W)
                            or IsControlPressed(0, INPUT_S)
                            or IsControlPressed(0, INPUT_A)
                            or IsControlPressed(0, INPUT_D)
                if moving then
                    DisableControlAction(0, INPUT_JUMP, true)
                    sleep = 0
                end
            end

            -- Chế độ B: giữ Space thì chặn RMB (triệt Space+Aim)
            if ENABLE_BLOCK_RMB_WHEN_SPACE and IsControlPressed(0, INPUT_JUMP) then
                DisableControlAction(0, INPUT_AIM, true)
                -- (tuỳ chọn) chặn luôn sprint để tránh dive animation
                -- DisableControlAction(0, INPUT_SPRINT, true)
                sleep = 0
            end

            -- Bonus an toàn: nếu đang giữ RMB thì chắc chắn chặn Space
            if holdingRMB then
                DisableControlAction(0, INPUT_JUMP, true)
                sleep = 0
            end
        end

        Wait(sleep)
        ::continue::
    end
end)

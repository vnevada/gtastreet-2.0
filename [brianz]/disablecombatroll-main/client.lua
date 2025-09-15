local lastRMB = 0
local GRACE_MS = 250 -- khoảng thời gian chặn Space sau khi vừa nhấn RMB

CreateThread(function()
    while true do
        Wait(0)

        local ped = PlayerPedId()

        -- chỉ cần đang cầm vũ khí (2 | 4 = melee & firearm; 6 cũng được)
        if IsPedArmed(ped, 6) then
            -- ghi nhận thời điểm vừa nhấn RMB
            if IsControlJustPressed(0, 25) then
                lastRMB = GetGameTimer()
            end

            -- coi như đang "aiming" nếu:
            -- - đang free-aim (reticle hiện)
            -- - camera aim đang active (một số trường hợp reticle chưa hiện)
            -- - đang giữ RMB
            -- - hoặc mới nhấn RMB trong GRACE_MS (tránh lộn do timing)
            local aimingLike =
                IsPlayerFreeAiming(PlayerId()) or
                IsAimCamActive() or
                IsControlPressed(0, 25) or
                (GetGameTimer() - lastRMB) < GRACE_MS

            if aimingLike then
                -- Control 22 = nhảy/lộn. Phải gọi mỗi frame để vô hiệu.
                DisableControlAction(0, 22, true)
                -- (tuỳ bạn) Có thể chặn luôn roll bằng cách chặn sprint khi aim
                -- DisableControlAction(0, 21, true) -- shift/sprint
            end
        end
    end
end)

-- ================== CONFIG ==================
local ENABLE_BLOCK_SPACE_WHEN_MOVING = false   -- Chế độ A
local ENABLE_BLOCK_RMB_WHEN_SPACE    = true   -- Chế độ B
-- Chỉ áp dụng khi đang đi bộ (không ở trong xe)
local ONLY_ON_FOOT = true
-- ============================================

local function OnFootOnly()
    if not ONLY_ON_FOOT then return true end
    local ped = PlayerPedId()
    return not IsPedInAnyVehicle(ped, false)
end

CreateThread(function()
    while true do
        Wait(0)

        if not OnFootOnly() then goto continue end

        -- Trạng thái các phím
        local moving =
            IsControlPressed(0, 32) or -- W: INPUT_MOVE_UP_ONLY
            IsControlPressed(0, 33) or -- S: INPUT_MOVE_DOWN_ONLY
            IsControlPressed(0, 34) or -- A: INPUT_MOVE_LEFT_ONLY
            IsControlPressed(0, 35)    -- D: INPUT_MOVE_RIGHT_ONLY

        local holdingSPACE = IsControlPressed(0, 22) -- Space: INPUT_JUMP
        local holdingRMB   = IsControlPressed(0, 25) -- RMB: INPUT_AIM

        -- (A) Nếu đang di chuyển thì chặn Space => không thể nhảy/lộn khi chạy
        if ENABLE_BLOCK_SPACE_WHEN_MOVING and moving then
            DisableControlAction(0, 22, true)
        end

        -- (B) Nếu đang giữ Space thì chặn RMB => không thể aim => triệt lộn Space+Aim
        if ENABLE_BLOCK_RMB_WHEN_SPACE and holdingSPACE then
            DisableControlAction(0, 25, true)
            -- (tuỳ chọn) chặn luôn sprint để tránh dive animation
            -- DisableControlAction(0, 21, true) -- Shift: INPUT_SPRINT
        end

        -- Bonus an toàn: khi đã aim thì cũng chặn Space để chắc kèo
        if holdingRMB then
            DisableControlAction(0, 22, true)
        end

        ::continue::
    end
end)
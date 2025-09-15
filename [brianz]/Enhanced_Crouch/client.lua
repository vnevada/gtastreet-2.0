--------------------------------
-- STATE / CONFIG
--------------------------------
local Crouched, CrouchedForce, Aimed, CoolDown = false, false, false, false
local CoolDownTime = 500 -- ms (0/false = tắt cooldown)

local PlayerInfo = {
    playerPed = PlayerPedId(),
    playerID  = PlayerId(),      -- dùng PlayerId() nhanh & chuẩn hơn
    nextCheck = GetGameTimer() + 1500
}

--------------------------------
-- CACHE GLOBALS
--------------------------------
local Wait                      = Wait
local GetGameTimer              = GetGameTimer
local PlayerPedId               = PlayerPedId
local PlayerId                  = PlayerId
local IsPedOnFoot               = IsPedOnFoot
local IsPedJumping              = IsPedJumping
local IsPedFalling              = IsPedFalling
local IsPedDeadOrDying          = IsPedDeadOrDying
local IsPedInAnyVehicle         = IsPedInAnyVehicle
local IsPlayerFreeAiming        = IsPlayerFreeAiming
local IsAimCamActive            = IsAimCamActive
local IsFirstPersonAimCamActive = IsFirstPersonAimCamActive
local DisableFirstPersonCamThisFrame = DisableFirstPersonCamThisFrame

local SetPedMaxMoveBlendRatio       = SetPedMaxMoveBlendRatio
local ResetPedMovementClipset       = ResetPedMovementClipset
local ResetPedStrafeClipset         = ResetPedStrafeClipset
local SetPedCanPlayAmbientAnims     = SetPedCanPlayAmbientAnims
local SetPedCanPlayAmbientBaseAnims = SetPedCanPlayAmbientBaseAnims
local ResetPedWeaponMovementClipset = ResetPedWeaponMovementClipset
local SetPedUsingActionMode         = SetPedUsingActionMode
local SetPedMovementClipset         = SetPedMovementClipset
local SetPedStrafeClipset           = SetPedStrafeClipset
local SetWeaponAnimationOverride    = SetWeaponAnimationOverride

local RequestAnimSet   = RequestAnimSet
local HasAnimSetLoaded = HasAnimSetLoaded
local RemoveAnimSet    = RemoveAnimSet

--------------------------------
-- HELPERS
--------------------------------
local function RefreshPlayerInfo(force)
    local now = GetGameTimer()
    if force or now >= PlayerInfo.nextCheck then
        PlayerInfo.playerPed = PlayerPedId()
        PlayerInfo.playerID  = PlayerId()
        PlayerInfo.nextCheck = now + 1500
    end
end

local function NormalWalk()
    local ped = PlayerInfo.playerPed
    SetPedMaxMoveBlendRatio(ped, 1.0)
    ResetPedMovementClipset(ped, 0.55)
    ResetPedStrafeClipset(ped)
    SetPedCanPlayAmbientAnims(ped, true)
    SetPedCanPlayAmbientBaseAnims(ped, true)
    ResetPedWeaponMovementClipset(ped)
    Crouched = false
    Aimed = false
end

local function SetupCrouch()
    if not HasAnimSetLoaded('move_ped_crouched') then
        RequestAnimSet('move_ped_crouched')
        -- chờ theo frame, không spam Wait(5)
        while not HasAnimSetLoaded('move_ped_crouched') do
            Wait(0)
        end
    end
end

local function RemoveCrouchAnim()
    if HasAnimSetLoaded('move_ped_crouched') then
        RemoveAnimSet('move_ped_crouched')
    end
end

local function CanCrouch()
    local ped = PlayerInfo.playerPed
    -- IsPedOnFoot đã bao hàm not in vehicle, nhưng một số mod có thể làm sai
    if IsPedOnFoot(ped) and not IsPedInAnyVehicle(ped, false)
    and not IsPedJumping(ped) and not IsPedFalling(ped)
    and not IsPedDeadOrDying(ped) then
        return true
    end
    return false
end

local function CrouchPlayer()
    local ped = PlayerInfo.playerPed
    SetPedUsingActionMode(ped, false, -1, "DEFAULT_ACTION")
    SetPedMovementClipset(ped, 'move_ped_crouched', 0.55)
    SetPedStrafeClipset(ped, 'move_ped_crouched_strafing')
    SetWeaponAnimationOverride(ped, "Ballistic")
    Crouched = true
    Aimed = false
end

local function IsPlayerFreeAimed()
    -- gom 3 điều kiện, hạn chế gọi lặp hàm lấy ID
    local id = PlayerInfo.playerID
    return IsPlayerFreeAiming(id) or IsAimCamActive() or IsFirstPersonAimCamActive()
end

--------------------------------
-- MAIN LOOP (spawn-on-demand + sleep động)
--------------------------------
local function CrouchLoop()
    SetupCrouch()

    -- chạy khi CrouchedForce bật, tự thoát khi tắt hoặc điều kiện không cho phép
    while CrouchedForce do
        -- nhẹ CPU: refresh info ~1.5s/lần
        RefreshPlayerInfo()

        local sleep = 150  -- mặc định ngủ lâu để tiết kiệm CPU
        local canDo = CanCrouch()

        if canDo then
            -- nếu đang crouch mà bắt đầu aim -> đứng lên & thoát
            if Crouched and IsPlayerFreeAimed() then
                CrouchedForce = false
                NormalWalk()
                break
            end

            -- nếu chưa crouch (hoặc vừa aim xong) thì áp dụng crouch một lần
            if (not Crouched) or Aimed then
                CrouchPlayer()
                sleep = 0 -- frame này apply animset, ưu tiên bám sát frame
            else
                -- đang crouch bình thường: vẫn vô hiệu hoá FPP để tránh freeze
                DisableFirstPersonCamThisFrame()
                -- chỉ cần bám nhẹ frame, không cần 0ms
                sleep = 60
            end
        else
            -- không còn điều kiện crouch -> thoát nhanh
            if Crouched then NormalWalk() end
            CrouchedForce = false
            break
        end

        Wait(sleep)
    end

    -- đảm bảo reset khi vòng lặp dừng
    NormalWalk()
    RemoveCrouchAnim()
end

--------------------------------
-- COMMAND / KEYBIND
--------------------------------
RegisterCommand('crouch', function()
    if CoolDown then return end

    RefreshPlayerInfo(true)
    local canDo = CanCrouch()

    -- toggle: chỉ bật khi có thể crouch; tắt nếu đang bật
    CrouchedForce = canDo and not CrouchedForce or false

    if CrouchedForce then
        CreateThread(CrouchLoop)
    end

    if CoolDownTime and CoolDownTime ~= 0 then
        CoolDown = true
        SetTimeout(CoolDownTime, function() CoolDown = false end)
    end
end, false)

RegisterKeyMapping('crouch', 'Crouch', 'keyboard', 'LCONTROL')

-- Exports
local function IsCrouched()
    return Crouched
end
exports("IsCrouched", IsCrouched)

--[[
    Client-side script for Firing Mode selection
    Ported from C# to Lua.
    *** MODIFIED TO USE WEAPON GROUPS (RIFLE & SMG) ***
]]

--- ============================================================================
--- Biến chung (General variables)
--- ============================================================================
local weaponSafety = false
local firemode = 0 -- 0: Full Auto, 1: Burst, 2: Single
local switchFiringModeKey = 7 -- Mặc định: 7 (L)
local safetyToggleKey = 311 -- Mặc định: 311 (K)

-- Lấy hash của các nhóm vũ khí mục tiêu
local rifleGroupHash = GetHashKey("GROUP_RIFLE")
local smgGroupHash = GetHashKey("GROUP_SMG")

--- ============================================================================
--- Hàm trợ giúp (Helper Functions)
--- ============================================================================

---
--- Kiểm tra xem vũ khí có thuộc nhóm RIFLE hoặc SMG hay không và người chơi không ở trong xe.
--- (Đã được cập nhật để sử dụng GetWeapontypeGroup)
---
--- @param weaponHash number Băm (hash) của vũ khí
--- @return boolean
---
function IsAutomaticWeapon(weaponHash)
    -- Nếu người chơi ở trong xe, luôn trả về false (không áp dụng)
    if IsPedInAnyVehicle(PlayerPedId(), false) then
        return false
    end

    -- Lấy nhóm của vũ khí hiện tại
    local weaponGroup = GetWeapontypeGroup(weaponHash)

    -- Kiểm tra xem nhóm vũ khí có phải là RIFLE hoặc SMG không
    if weaponGroup == rifleGroupHash or weaponGroup == smgGroupHash then
        return true
    end

    -- Nếu không, trả về false
    return false
end

---
--- Hiển thị phụ đề (Subtitle)
---
--- @param message string Tin nhắn cần hiển thị
--- @param duration number Thời gian hiển thị (ms)
---
function ShowSubtitle(message, duration)
    BeginTextCommandPrint("STRING")
    AddTextComponentSubstringPlayerName(message)
    EndTextCommandPrint(duration, true)
end

---
--- Hiển thị thông báo (Notification)
---
--- @param message string Tin nhắn cần hiển thị
--- @param blink boolean Thông báo có nhấp nháy hay không
---
function ShowNotification(message, blink)
    SetNotificationTextEntry("STRING")
    AddTextComponentSubstringPlayerName(message)
    DrawNotification(blink, true)
end

---
--- Hiển thị văn bản trên màn hình (Draw Text)
---
--- @param text string Văn bản cần hiển thị
--- @param posx number Vị trí X
--- @param posy number Vị trí Y
---
function ShowText(text, posx, posy)
    SetTextFont(4)
    SetTextScale(0.0, 0.31)
    SetTextJustification(1)
    SetTextColour(250, 250, 120, 255)
    SetTextDropshadow(1, 255, 255, 255, 255)
    SetTextEdge(1, 0, 0, 0, 205)
    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    EndTextCommandDisplayText(posx, posy)
end

--- ============================================================================
--- Khởi tạo (Initialization) - (Tương đương với Constructor)
--- ============================================================================

local switchKeyMeta = GetResourceMetadata(GetCurrentResourceName(), "switchFiringModeKey", 0)
local safetyKeyMeta = GetResourceMetadata(GetCurrentResourceName(), "safetyToggleKey", 0)
local disableIconsMeta = GetResourceMetadata(GetCurrentResourceName(), "disableIcons", 0)

-- Thử phân tích cú pháp (parse) khóa chuyển đổi chế độ bắn
local parsedSwitchKey = tonumber(switchKeyMeta)
if parsedSwitchKey then
    switchFiringModeKey = parsedSwitchKey
    print("Switch Firingmode Key has been set to: " .. switchFiringModeKey)
end

-- Thử phân tích cú pháp khóa an toàn
local parsedSafetyKey = tonumber(safetyKeyMeta)
if parsedSafetyKey then
    safetyToggleKey = parsedSafetyKey
    print("Safety Toggle Key has been set to: " .. safetyToggleKey)
end

--- ============================================================================
--- Luồng chính (Main Tick)
--- ============================================================================
CreateThread(function()
    while true do
        -- Đợi mỗi tick
        Wait(0)

        -- Tải từ điển texture (texture dictionary)
        if not HasStreamedTextureDictLoaded("mpweaponsgang0") then
            RequestStreamedTextureDict("mpweaponsgang0", true)
            while not HasStreamedTextureDictLoaded("mpweaponsgang0") do
                Wait(0)
            end
        end

        local ped = PlayerPedId()
        local weaponHash = GetSelectedPedWeapon(ped)

        -- Chỉ chạy phần còn lại của mã khi người chơi cầm vũ khí tự động (thuộc nhóm SMG hoặc RIFLE)
        if IsAutomaticWeapon(weaponHash) then

            -- Nếu bật chế độ an toàn, vô hiệu hóa bắn
            if weaponSafety then
                DisablePlayerFiring(PlayerId(), true)

                -- Nếu người dùng cố bắn, thông báo cho họ
                if IsDisabledControlJustPressed(0, 24) then -- 24 = ControlAttack
                    ShowNotification("~r~Weapon safety mode is enabled!~n~~w~Press ~y~K ~w~to switch it off.", true)
                    PlaySoundFrontend(-1, "Place_Prop_Fail", "DLC_Dmod_Prop_Editor_Sounds", false)
                end
            end

            -- Nếu người chơi nhấn phím L (7)
            if IsInputDisabled(2) and IsControlJustPressed(0, switchFiringModeKey) then
                -- Chuyển đổi chế độ bắn
                if firemode == 0 then
                    firemode = 1
                    ShowSubtitle("Weapon firing mode switched to ~b~burst fire~w~.", 3000)
                elseif firemode == 1 then
                    firemode = 2
                    ShowSubtitle("Weapon firing mode switched to ~b~single shot~w~.", 3000)
                else -- 2 hoặc mặc định
                    firemode = 0
                    ShowSubtitle("Weapon firing mode switched to ~b~full auto~w~.", 3000)
                end
                PlaySoundFrontend(-1, "Place_Prop_Success", "DLC_Dmod_Prop_Editor_Sounds", false)
            end

            -- Nếu người chơi nhấn phím K (311)
            if IsInputDisabled(2) and IsControlJustPressed(0, safetyToggleKey) then
                weaponSafety = not weaponSafety
                local status = (weaponSafety and "~g~enabled" or "~r~disabled")
                ShowSubtitle("~y~Weapon safety mode " .. status .. "~y~.", 3000)
                PlaySoundFrontend(-1, "Place_Prop_Success", "DLC_Dmod_Prop_Editor_Sounds", false)
            end

            -- Xử lý các chế độ bắn khác nhau
            if firemode == 1 then -- (1) Chế độ Burst
                if IsControlJustPressed(0, 24) then
                    Wait(300) -- Chờ 300ms (cho phép khoảng 3 viên đạn)

                    -- Vô hiệu hóa bắn miễn là người chơi vẫn giữ cò
                    while IsControlPressed(0, 24) or IsDisabledControlPressed(0, 24) do
                        DisablePlayerFiring(PlayerId(), true)
                        Wait(0)
                    end
                end
            elseif firemode == 2 then -- (2) Chế độ Single
                if IsControlJustPressed(0, 24) then
                    -- Vô hiệu hóa bắn miễn là người chơi vẫn giữ cò
                    while IsControlPressed(0, 24) or IsDisabledControlPressed(0, 24) do
                        DisablePlayerFiring(PlayerId(), true)
                        Wait(0)
                    end
                end
            end
            -- Không cần xử lý cho firemode == 0 (full auto)
        end
    end
end)

--- ============================================================================
--- Luồng hiển thị (Display Tick)
--- ============================================================================
if disableIconsMeta ~= "true" then
    print("Icons are enabled.")
    CreateThread(function()
        while true do
            Wait(0)

            -- Nếu vũ khí hợp lệ, hiển thị chế độ
            if IsAutomaticWeapon(GetSelectedPedWeapon(PlayerPedId())) then
                if weaponSafety then
                    ShowText(" ~r~X", 0.975, 0.065)
                else
                    if firemode == 1 then
                        ShowText("||", 0.975, 0.065) -- Burst
                    elseif firemode == 2 then
                        ShowText("|", 0.975, 0.065) -- Single
                    else -- 0 hoặc mặc định
                        ShowText("|||", 0.975, 0.065) -- Auto
                    end
                end
                DrawSprite("mpweaponsgang0", "w_ar_carbinerifle_mag1", 0.975, 0.06, 0.099, 0.099, 0.0, 200, 200, 200, 255)
            end
        end
    end)
else
    print("Icons are disabled.")
end
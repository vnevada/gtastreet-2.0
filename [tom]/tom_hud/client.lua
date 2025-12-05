-- ✅ Tối ưu và sửa lỗi bởi ChatGPT
-- Test
ESX = exports["es_extended"]:getSharedObject()
local vCore

local Config = {}
Config.HiddenHudAircrafts = {
    [GetHashKey("as350")] = true,
    [GetHashKey("polmav")] = true,
}

CreateThread(function()
    while GetResourceState('vCore') ~= 'started' do
        Wait(1000)
    end

    repeat
        vCore = exports['vCore']:getCore()
        Wait(1000)
    until vCore ~= nil

    print('[Tom Hud] vCore loaded successfully!')
end)

local isHudVisible = true
local lastSpeed = -1
local lastInVehicle = false
local lastStatus = {}
local voiceLevel = 1 -- 1: 30%, 2: 60%, 3: 100%
local seatbeltOn = false
local screenW, screenH = 1920, 1080  -- default fallback
local minimapOffsets = {
  ["1920x1080"] = {
    minimap      = { x = 0.0,   y = -0.057, w = 0.1638, h = 0.183 },
    minimap_mask = { x = 0.0,   y = -0.01,  w = 0.128,  h = 0.20  },
    minimap_blur = { x = -0.01, y = 0.035,  w = 0.262,  h = 0.300 },
  },
  ["2560x1080"] = {
    minimap      = { x = -0.175,  y = -0.065,  w = 0.20,  h = 0.20  },  -- từ -0.035 ➝ -0.065
    minimap_mask = { x = -0.17,  y = -0.025,  w = 0.17,  h = 0.27   },  -- từ 0.012 ➝ -0.025
    minimap_blur = { x = -0.18,  y = 0.015,   w = 0.30,  h = 0.31  },  -- từ 0.055 ➝ 0.015
},
["1600x900"] = {
        minimap      = { x = 0.0,   y = -0.057, w = 0.1638, h = 0.183 },
        minimap_mask = { x = 0.0,   y = -0.01,  w = 0.128,  h = 0.20  },
        minimap_blur = { x = -0.01, y = 0.035,  w = 0.262,  h = 0.300 },
}

  -- nếu cần thêm resolution khác thì add ở đây
}

-- Ngăn NPC spawn với súng
SetWeaponDamageModifier(`WEAPON_PISTOL`, 0.0)

Citizen.CreateThread(function()
    local lastPos = vector3(0,0,0)

    while true do
        local sleep = 1000
        local ped = PlayerPedId()
        local pos = GetEntityCoords(ped)
        local inVeh = IsPedInAnyVehicle(ped, false)

        local range = inVeh and 150.0 or 100.0

        if #(pos - lastPos) < 20.0 then
            sleep = 5000
        else
            local peds = GetGamePool("CPed")
            local totalPeds = #peds

            if totalPeds == 0 then
                sleep = 10000
            else
                local nearbyCount = 0

                for _, pedEntity in ipairs(peds) do
                    if not IsPedAPlayer(pedEntity) then
                        local pedPos = GetEntityCoords(pedEntity)
                        if #(pos - pedPos) < range then
                            RemoveAllPedWeapons(pedEntity, true)
                            nearbyCount = nearbyCount + 1
                        end
                    end
                end

                if nearbyCount == 0 then
                    sleep = 10000
                elseif nearbyCount < 5 then
                    sleep = 5000
                elseif nearbyCount < 15 then
                    sleep = 3500
                else
                    sleep = 2000
                end
            end
        end

        lastPos = pos
        Wait(sleep)
    end
end)






RegisterNUICallback('setResolution', function(data)
  screenW, screenH = data.width, data.height
end)

RegisterNetEvent('hud:toggle', function()
    isHudVisible = not isHudVisible
    SetNuiFocus(false, false)
    SendNUIMessage({ action = isHudVisible and 'show' or 'hide' })
end)

RegisterCommand("togglehud", function()
    isHudVisible = not isHudVisible
    SendNUIMessage({ action = isHudVisible and 'show' or 'hide' })
end, false)

RegisterKeyMapping("togglehud", "Toggle HUD", "keyboard", "F11")

Functions = Functions or {}

function IsElectricVehicle(vehicle)
    local class = GetVehicleClass(vehicle)
    -- Một số class phổ biến của xe điện như: 13 (công nghiệp), 8 (xe thể thao điện)
    -- Nhưng chuẩn nhất là dựa vào tên model
    local electricModels = {
        [`teslax`] = true,
        [`tezeract`] = true,
        [`cyclone`] = true,
        [`voltic`] = true,
        [`raiden`] = true,
        [`iwagen`] = true,
        [`neon`] = true,
        [`dilettante`] = true
        -- Thêm các model xe điện custom nếu bạn có
    }

    local model = GetEntityModel(vehicle)
    return electricModels[model] == true
end

function Functions.loadMinimap(state)
  DisplayRadar(state)
  RequestStreamedTextureDict("squaremap", false)
  while not HasStreamedTextureDictLoaded("squaremap") do
    Wait(150)
  end

  SetMinimapClipType(0)
  AddReplaceTexture("platform:/textures/graphics", "radarmasksm", "squaremap", "radarmasksm")
  AddReplaceTexture("platform:/textures/graphics", "radarmask1g",  "squaremap", "radarmasksm")

  -- chọn offsets dựa trên resolution hiện tại
  local key = tostring(screenW) .. "x" .. tostring(screenH)
  local cfg = minimapOffsets[key] or minimapOffsets["1920x1080"]

  -- apply từng thành phần
  SetMinimapComponentPosition("minimap",
    "L", "B",
    cfg.minimap.x, cfg.minimap.y,
    cfg.minimap.w, cfg.minimap.h
  )
  SetMinimapComponentPosition("minimap_mask",
    "L", "B",
    cfg.minimap_mask.x, cfg.minimap_mask.y,
    cfg.minimap_mask.w, cfg.minimap_mask.h
  )
  SetMinimapComponentPosition("minimap_blur",
    "L", "B",
    cfg.minimap_blur.x, cfg.minimap_blur.y,
    cfg.minimap_blur.w, cfg.minimap_blur.h
  )

  SetBlipAlpha(GetNorthRadarBlip(), 0)
  SetRadarBigmapEnabled(true, false)
  Wait(5000)
  SetRadarBigmapEnabled(false, false)
end

-- khởi tạo thread
CreateThread(function()
  Wait(1000)
  SendNUIMessage({ action = 'show' })
  Functions.loadMinimap(true)
end)


CreateThread(function()
    Wait(2000) -- chờ player load vào game

    -- ❗ Cài lại chỉ số stamina về thấp để có hiệu ứng mệt khi chạy
    StatSetInt(`MP0_STAMINA`, 0, true)
end)


CreateThread(function()
    while true do
        Wait(500)

        local ped = PlayerPedId()
        if not DoesEntityExist(ped) then goto continue end

        local coords  = GetEntityCoords(ped)
        local heading = GetEntityHeading(ped)
        local health  = IsPedDeadOrDying(ped, true) and 0 or (GetEntityHealth(ped) - 100)
        local armor   = GetPedArmour(ped)

        -- Lấy raw từ state
        local rawHunger = type(LocalPlayer.state.Hunger) == "number" and LocalPlayer.state.Hunger or 100
        local rawThirst = type(LocalPlayer.state.Thirst) == "number" and LocalPlayer.state.Thirst or 100

        -- ✅ KẸP 0..100
        local hunger = math.max(0, math.min(100, rawHunger))
        local thirst = math.max(0, math.min(100, rawThirst))

        -- Nếu phát hiện lệch (âm/>100) thì ghi ngược về state + (tùy hệ) esx_status
        if hunger ~= rawHunger then
            LocalPlayer.state:set("Hunger", hunger, true)
            -- Nếu bạn dùng esx_status, giữ lại dòng dưới; không dùng thì có thể xóa:
            TriggerEvent('esx_status:set', 'hunger', hunger * 10000)
        end
        if thirst ~= rawThirst then
            LocalPlayer.state:set("Thirst", thirst, true)
            TriggerEvent('esx_status:set', 'thirst', thirst * 10000)
        end

        -- Oxy/Stamina
        local oxy = 0
        if IsPedSwimmingUnderWater(ped) then
            oxy = math.floor((GetPlayerUnderwaterTimeRemaining(PlayerId()) / 10.0) * 100)
        else
            oxy = 100 - math.floor(GetPlayerSprintStaminaRemaining(PlayerId()))
        end
        oxy = math.max(0, math.min(100, oxy))

        -- Hướng + đường
        local dir = (heading < 45 or heading >= 315) and "N"
                 or (heading < 135) and "E"
                 or (heading < 225) and "S"
                 or "W"
        local street = GetStreetNameFromHashKey(GetStreetNameAtCoord(coords.x, coords.y, coords.z))

        local status = {
            health = health,
            armor = armor,
            hunger = hunger,
            thirst = thirst,
            oxy = oxy,
            direction = dir,
            street = street
        }

        if json.encode(status) ~= json.encode(lastStatus) then
            lastStatus = status
            SendNUIMessage({ action = "updateAll", data = status })
        end

        ::continue::
    end
end)





CreateThread(function()
    while true do
        Wait(1000)
        local ped = PlayerPedId()
        local inVehicle = IsPedInAnyVehicle(ped, false)

        if inVehicle ~= lastInVehicle then
            lastInVehicle = inVehicle
            SendNUIMessage({ action = "toggleVehicleUI", show = inVehicle })
        end
    end
end)


-- local lastVeh = nil

-- CreateThread(function()
--     while true do
--         Wait(500)
--         local ped = PlayerPedId()
--         local veh = GetVehiclePedIsIn(ped, false)

--         if veh ~= 0 then
--             DisplayRadar(true)

--             -- Chỉ thực hiện khi vừa vào xe hoặc đổi xe
--             if veh ~= lastVeh then
--                 lastVeh = veh
--                 -- local fuel = Entity(veh).state.fuel or 0.0
--                 -- local fuel = exports["frkn-fuelstationv4"]:GetFuel(veh) or 0.0
--                 local fuel = vCore.Vehicle.GetFuel(veh)

--                 if GetPedInVehicleSeat(veh, -1) == ped and not IsElectricVehicle(veh) then
--                     if fuel <= 0.1 then
--                         SetVehicleEngineOn(veh, false, true, true)
--                     end
--                 end
--             end
--         else
--             DisplayRadar(false)
--             lastVeh = nil
--         end
--     end
-- end)


CreateThread(function()
    local lastSpeed = -1
    local lastVeh = 0
    local wasInVehicle = false
    local lastHiddenState = false

    while true do
        local ped = PlayerPedId()
        local veh = GetVehiclePedIsIn(ped, false)
        local inVehicle = (veh ~= 0)

        if inVehicle then
            local sleep = 150 -- Update rate for speed
            
            if not wasInVehicle or veh ~= lastVeh then
                wasInVehicle = true
                lastVeh = veh
                DisplayRadar(true)
                SendNUIMessage({ action = "toggleVehicleUI", show = true })
                
                
                if GetPedInVehicleSeat(veh, -1) == ped and not IsElectricVehicle(veh) then
                    local fuel = vCore and vCore.Vehicle.GetFuel(veh) or 65
                    if fuel <= 0.1 then SetVehicleEngineOn(veh, false, true, true) end
                end
            end

            -- Hidden HUD Check
            local model = GetEntityModel(veh)
            local isHidden = Config.HiddenHudAircrafts[model] == true
            
            if isHidden ~= lastHiddenState then
                lastHiddenState = isHidden
                SendNUIMessage({ action = "toggleVehicleStats", show = not isHidden })
            end

            if not isHidden then
                -- Only calc and send speed if visible
                local speed = math.floor(GetEntitySpeed(veh) * 2.23694) -- MPH
                if speed ~= lastSpeed then
                    lastSpeed = speed
                    local percentSpeed = math.min(math.floor(speed), 100)
                    local fuel = vCore and vCore.Vehicle.GetFuel(veh) or 65
                    local showFuel = not IsElectricVehicle(veh)
                    local fuelValue = showFuel and fuel or -1
                    
                    SendNUIMessage({
                        action = "updateSpeed",
                        speed = speed,
                        speedBar = percentSpeed,
                        fuel = fuelValue
                    })
                end
            end
            
            Wait(sleep)
        else
            if wasInVehicle then
                wasInVehicle = false
                lastVeh = 0
                lastSpeed = -1
                lastHiddenState = false -- Reset
                DisplayRadar(false)
                SendNUIMessage({ action = "toggleVehicleUI", show = false })
                SendNUIMessage({ action = "toggleVehicleStats", show = true }) -- Ensure it resets
            end
            Wait(1000)
        end
    end
end)

-- CreateThread(function()
--     while true do
--         Wait(150)
--         local ped = PlayerPedId()
--         local veh = GetVehiclePedIsIn(ped, false)
--         if veh ~= 0 then
--             local speed = math.floor(GetEntitySpeed(veh) * 2.23694)
--             if speed ~= lastSpeed then
--                 lastSpeed = speed
--                 local percentSpeed = math.min(math.floor(speed), 100)
--                 -- local fuel = Entity(veh).state.fuel or 0.0
--                 -- local fuel = exports["frkn-fuelstationv4"]:GetFuel(veh) or 0.0
--                 local fuel = vCore.Vehicle.GetFuel(veh)

--                 local showFuel = not IsElectricVehicle(veh)
--                 local fuelValue = showFuel and fuel or -1
--                 SendNUIMessage({
--                     action = "updateSpeed",
--                     speed = speed,
--                     speedBar = percentSpeed,
--                     fuel = fuelValue
--                 })

--             end
--         end
--     end
-- end)

CreateThread(function()
    local wasPaused = false
    while true do
        Wait(1000)
        local isPaused = IsPauseMenuActive()
        if isPaused and not wasPaused then
            wasPaused = true
            SendNUIMessage({ action = 'hide' })
        elseif not isPaused and wasPaused then
            wasPaused = false
            if isHudVisible then
                SendNUIMessage({ action = 'show' })
            end
        end
    end
end)

CreateThread(function()
    local lastTalking = false
    while true do
        Wait(300)
        local isTalking = NetworkIsPlayerTalking(PlayerId())

        if isTalking ~= lastTalking then
            lastTalking = isTalking
            -- print("[MIC DEBUG] Đang nói:", isTalking) -- ✅ In ra console
            SendNUIMessage({ action = "micTalking", talking = isTalking })
        end
    end
end)

-- AddEventHandler('pma-voice:radioActive', function(isTalking)
--     if isTalking then
--         SendNUIMessage({ action = "micTalking", talking = isTalking })
--     else
--         SendNUIMessage({ action = "micTalking", talking = isTalking })
--     end
-- end)

RegisterCommand("togglemic", function()
    voiceLevel = voiceLevel % 3 + 1
    local proximity = voiceLevel == 1 and 2.0 or voiceLevel == 2 and 8.0 or 20.0
    local micPercent = voiceLevel == 1 and 30 or voiceLevel == 2 and 60 or 100

    NetworkSetTalkerProximity(proximity)
    SendNUIMessage({ action = "updateMic", mic = micPercent })

    -- TriggerEvent('chat:addMessage', {
    --     color = { 0, 200, 255 },
    --     args = { "[Voice]", "🎙️ Voice Level: " .. micPercent .. "%" }
    -- })
end, false)

RegisterKeyMapping("togglemic", "🔊 Đổi chế độ mic (voice proximity)", "keyboard", "Z")

-- RegisterCommand("setfuel", function(_, args)
--     local ped = PlayerPedId()
--     local veh = GetVehiclePedIsIn(ped, false)
--     if veh and veh ~= 0 then
--         local amount = tonumber(args[1]) or 100
--         Entity(veh).state:set('fuel', math.min(math.max(amount, 0), 100), true)
--         -- print(("⛽ Đã đặt fuel = %s%%"):format(amount))
--     else
--         -- print("❌ Bạn không ở trong xe.")
--     end
-- end, false)

-- for _, stat in ipairs({"thirst", "hunger"}) do
--     RegisterCommand("set"..stat, function(_, args)
--         local percent = tonumber(args[1])
--         if percent then
--             local clamped = math.min(100, math.max(0, percent))
--             TriggerEvent('esx_status:set', stat, clamped * 10000)

--             -- Đồng bộ lại LocalPlayer.state
--             if stat == "hunger" then
--                 LocalPlayer.state:set("Hunger", clamped, true)
--             elseif stat == "thirst" then
--                 LocalPlayer.state:set("Thirst", clamped, true)
--             end
--             TriggerEvent('chat:addMessage', {
--                 color = stat == "hunger" and {0,255,0} or {0,255,255},
--                 args = {"["..stat:sub(1,1):upper()..stat:sub(2).."]", "Đã set "..stat..": "..clamped.."%"}
--             })
--         else
--             TriggerEvent('chat:addMessage', {
--                 color = {255, 0, 0},
--                 args = {"["..stat.."]", "❌ Gõ đúng định dạng: /set"..stat.." 80"}
--             })
--         end
--     end, false)
-- end

-- RegisterCommand("setarmor", function(_, args)
--     local amount = tonumber(args[1])
--     if amount then
--         SetPedArmour(PlayerPedId(), amount)
--         TriggerEvent('chat:addMessage', { color = { 0, 255, 0 }, args = { "[HUD]", "🛡️ Đã set giáp: " .. amount } })
--     else
--         TriggerEvent('chat:addMessage', { color = { 255, 0, 0 }, args = { "[HUD]", "❌ Vui lòng nhập số. Ví dụ: /setarmor 50" } })
--     end
-- end, false)

-- Hàm toggle seatbelt
function ToggleSeatbelt()
    seatbeltOn = not seatbeltOn
    TriggerEvent("seatbelt:statusUpdate", seatbeltOn) -- gọi event cập nhật
end

RegisterNetEvent('tom_hud:seatbelt', function(isOn)
    SendNUIMessage({
        action = "updateSeatbelt",
        status = isOn
    })
end)





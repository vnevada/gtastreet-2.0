-- ✅ Tối ưu hóa bởi ChatGPT

ESX = exports["es_extended"]:getSharedObject()

local isHudVisible = true
local lastSpeed = -1
local lastInVehicle = false
local lastStatus = {}
local voiceLevel = 1 -- 1: 30%, 2: 60%, 3: 100%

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

function Functions.loadMinimap(state)
    DisplayRadar(state)
    RequestStreamedTextureDict("squaremap", false)
    while not HasStreamedTextureDictLoaded("squaremap") do Wait(150) end
    SetMinimapClipType(0)
    AddReplaceTexture("platform:/textures/graphics", "radarmasksm", "squaremap", "radarmasksm")
    AddReplaceTexture("platform:/textures/graphics", "radarmask1g", "squaremap", "radarmasksm")
    SetMinimapComponentPosition("minimap", "L", "B", 0.0, -0.057, 0.1638, 0.183)
    SetMinimapComponentPosition("minimap_mask", "L", "B", 0.0, -0.01, 0.128, 0.20)
    SetMinimapComponentPosition("minimap_blur", "L", "B", -0.01, 0.035, 0.262, 0.300)
    SetBlipAlpha(GetNorthRadarBlip(), 0)
    SetRadarBigmapEnabled(true, false)
    Wait(50)
    SetRadarBigmapEnabled(false, false)
end

CreateThread(function()
    Wait(2000)
    SendNUIMessage({ action = 'show' })
    Functions.loadMinimap(true)
end)

CreateThread(function()
    while true do
        Wait(1500)
        local ped = PlayerPedId()
        if not DoesEntityExist(ped) then return end

        local coords = GetEntityCoords(ped)
        local heading = GetEntityHeading(ped)
        local health = IsPedDeadOrDying(ped, true) and 0 or (GetEntityHealth(ped) - 100)
        local armor = GetPedArmour(ped)
        local oxy = math.floor((GetPlayerUnderwaterTimeRemaining(PlayerId()) / 10.0) * 100)

        local dir = heading < 45 or heading >= 315 and "N" or heading < 135 and "E" or heading < 225 and "S" or "W"
        local street = GetStreetNameFromHashKey(GetStreetNameAtCoord(coords.x, coords.y, coords.z))

        TriggerEvent('esx_status:getStatus', 'hunger', function(hungerStatus)
            TriggerEvent('esx_status:getStatus', 'thirst', function(thirstStatus)
                local status = {
                    health = health,
                    armor = armor,
                    hunger = math.floor((hungerStatus.val or 0) / 10000),
                    thirst = math.floor((thirstStatus.val or 0) / 10000),
                    oxy = oxy,
                    direction = dir,
                    street = street
                }

                if json.encode(status) ~= json.encode(lastStatus) then
                    lastStatus = status
                    SendNUIMessage({ action = "updateAll", data = status })
                end
            end)
        end)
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

CreateThread(function()
    while true do
        Wait(250)
        local ped = PlayerPedId()
        local veh = GetVehiclePedIsIn(ped, false)
        if veh ~= 0 and GetPedInVehicleSeat(veh, -1) == ped then
            local fuel = Entity(veh).state.fuel or 0.0
            DisplayRadar(true)
            SetVehicleEngineOn(veh, fuel > 0.1, fuel <= 0.1, true)
        else
            DisplayRadar(false)
        end
    end
end)

CreateThread(function()
    while true do
        Wait(150)
        local ped = PlayerPedId()
        local veh = GetVehiclePedIsIn(ped, false)
        if veh ~= 0 then
            local speed = math.floor(GetEntitySpeed(veh) * 2.23694)
            if speed ~= lastSpeed then
                lastSpeed = speed
                local percentSpeed = math.min(math.floor(speed), 100)
                local fuel = Entity(veh).state.fuel or 0.0
                SendNUIMessage({ action = "updateSpeed", speed = speed, speedBar = percentSpeed, fuel = fuel })
            end
        end

        if IsControlJustPressed(0, 29) then
            seatbeltOn = not seatbeltOn
            SendNUIMessage({ action = "updateSeatbelt", status = seatbeltOn })
            TriggerEvent('chat:addMessage', { args = { seatbeltOn and '^2✅ Seatbelt On' or '^1❌ Seatbelt Off' } })
        end
    end
end)

local wasPaused = false

Citizen.CreateThread(function()
    while true do
        Wait(500)

        if IsPauseMenuActive() and not wasPaused then
            wasPaused = true
            SendNUIMessage({ action = 'hide' })
        elseif not IsPauseMenuActive() and wasPaused then
            wasPaused = false
            if isHudVisible then
                SendNUIMessage({ action = 'show' })
            end
        end
    end
end)


RegisterCommand("togglemic", function()
    voiceLevel = voiceLevel % 3 + 1
    local proximity = voiceLevel == 1 and 2.0 or voiceLevel == 2 and 8.0 or 20.0
    local micPercent = voiceLevel == 1 and 30 or voiceLevel == 2 and 60 or 100

    NetworkSetTalkerProximity(proximity)
    SendNUIMessage({ action = "updateMic", mic = micPercent })

    TriggerEvent('chat:addMessage', {
        color = { 0, 200, 255 },
        args = { "[Voice]", "🎙️ Voice Level: " .. micPercent .. "%" }
    })
end, false)

RegisterKeyMapping("togglemic", "🔊 Đổi chế độ mic (voice proximity)", "keyboard", "Z")

RegisterCommand("setfuel", function(_, args)
    local ped = PlayerPedId()
    local veh = GetVehiclePedIsIn(ped, false)
    if veh and veh ~= 0 then
        local amount = tonumber(args[1]) or 100
        Entity(veh).state:set('fuel', math.min(math.max(amount, 0), 100), true)
        print(("⛽ Đã đặt fuel = %s%%"):format(amount))
    else
        print("❌ Bạn không ở trong xe.")
    end
end, false)

for _, stat in ipairs({"thirst", "hunger"}) do
    RegisterCommand("set"..stat, function(_, args)
        local percent = tonumber(args[1])
        if percent then
            local clamped = math.min(100, math.max(0, percent))
            TriggerEvent('esx_status:set', stat, clamped * 10000)
            TriggerEvent('chat:addMessage', {
                color = stat == "hunger" and {0,255,0} or {0,255,255},
                args = {"["..stat:sub(1,1):upper()..stat:sub(2).."]", "Đã set "..stat..": "..clamped.."%"}
            })
        else
            TriggerEvent('chat:addMessage', {
                color = {255, 0, 0},
                args = {"["..stat.."]", "❌ Gõ đúng định dạng: /set"..stat.." 80"}
            })
        end
    end, false)
end

RegisterCommand("setarmor", function(_, args)
    local amount = tonumber(args[1])
    if amount then
        SetPedArmour(PlayerPedId(), amount)
        TriggerEvent('chat:addMessage', { color = { 0, 255, 0 }, args = { "[HUD]", "🛡️ Đã set giáp: " .. amount } })
    else
        TriggerEvent('chat:addMessage', { color = { 255, 0, 0 }, args = { "[HUD]", "❌ Vui lòng nhập số. Ví dụ: /setarmor 50" } })
    end
end, false)

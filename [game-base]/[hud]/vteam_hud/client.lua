local core = exports.core_function

local v = {}

local directions = { [0] = 'Bắc (N)', [1] = 'Tây Bắc (NW)', [2] = 'Tây (W)', [3] = 'Tây Nam (SW)', [4] = 'Nam (S)', [5] = 'Đông Nam (SE)', [6] = 'Đông (E)', [7] = 'Đông Bắc (NE)', [8] = 'Bắc (N)' } 

function formatInt(amount)
	local formatted = amount
	while true do  
		formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1,%2')
		if (k==0) then
			break
		end
	end
	return formatted
end


-- RegisterCommand('vhud', function(src)
--     v.displayHud()
-- end)

-- RegisterCommand('status', function(src, args)
--     LocalPlayer.state:set('Hunger', tonumber(args[1]), true)
--     LocalPlayer.state:set('Thirst', tonumber(args[2]), true)

-- end)

-- RegisterCommand('setfuels', function(src, args)
--     Entity(GetVehiclePedIsIn(PlayerPedId(), false)).state:set('fuel', tonumber(args[1]), true)

-- end)

local HUDStatus = true

local displayHud = false 

-- function SetDefaultHUD(boolen)
--     HUDStatus = boolen
--     if HUDStatus then
--         SendNUIMessage({
--             display = true
--         })
--         displayHud = true
--     else
--         SendNUIMessage({
--             display = false
--         })
--         displayHud = false
--     end
-- end

-- v.displayHud = function(state, status, vehicle, gps)
--     displayHud = true
-- 	SendNUIMessage({
--         display = true,
--         state = state,
--         status = status,
--         vehicle = vehicle,
--         gps = gps
-- 	})
-- end

-- Citizen.CreateThread(function()
--     while true do
--         local Sleep = 5000
--         local IsLoaded = ESX.IsPlayerLoaded()
-- 		if IsLoaded and HUDStatus then
--             Sleep = 1000
--             if IsPauseMenuActive() ~= 1 then
--                 if not IsPedInAnyVehicle(PlayerPedId()) then
--                     --------------- STATUS ------------------
--                     local money = exports.ox_inventory:Search('count', 'money')

--                     local voiceMode = LocalPlayer.state.proximity.mode
--                     if GetResourceState('police'):find("start") ~= nil then
--                         if exports.police.GetPlayerMegaphone() then
--                             voiceMode = 'Megaphone'
--                         end
--                     end

--                     local status = {
--                         hunger = LocalPlayer.state.Hunger,
--                         thirsty = LocalPlayer.state.Thirst,
--                         money = ('$%s'):format(formatInt(money)),
--                         voice = voiceMode,
--                         talking = NetworkIsPlayerTalking(PlayerId()),
--                     }
--                     v.displayHud('onfoot', status)
--                 else
--                     local playerCoords = GetEntityCoords(PlayerPedId())

--                     --------------- STATUS ------------------
--                     local money = exports.ox_inventory:Search('count', 'money')

--                     local voiceMode = LocalPlayer.state.proximity.mode
--                     if GetResourceState('police'):find("start") ~= nil then
--                         if exports.police.GetPlayerMegaphone() then
--                             voiceMode = 'Megaphone'
--                         end
--                     end

--                     local status = {
--                         hunger = LocalPlayer.state.Hunger,
--                         thirsty = LocalPlayer.state.Thirst,
--                         money = ('$%s'):format(formatInt(money)),
--                         voice = voiceMode,
--                         talking = NetworkIsPlayerTalking(PlayerId()),
--                     }
--                     --------------- VEHICLE -----------------

--                     local vehicleId = GetVehiclePedIsIn(PlayerPedId(), false)
--                     MPH = GetEntitySpeed(vehicleId)
--                     if ShouldUseMetricMeasurements() then MPH = MPH*3.6
--                     else MPH = MPH*2.23694 end

--                     local fuel
--                     if Entity(vehicleId).state.fuel then
--                         fuel = math.ceil(Entity(vehicleId).state.fuel)
--                     else fuel = '100' end

--                     local vehicle = {
--                         fuel = ("%.1d"):format(fuel);
--                         seatbelt = exports.vehicleSeatbelt:GetPlayerSeatbelt();
--                         mph = ("%.1d"):format(math.ceil(MPH)),
--                         mileage = ("%.2f"):format(exports['vehicle-mileage'].GetVehicleMileage())
--                     }

--                     --------------- GPS ---------------------
--                     local streetName = GetStreetNameFromHashKey(GetStreetNameAtCoord(playerCoords.x, playerCoords.y, playerCoords.z))
--                     local dist = 250.0
--                     local forwardCoords = GetOffsetFromEntityInWorldCoords(PlayerPedId(), 0.0, dist, 0.0)
--                     local forwardStreetName = GetStreetNameFromHashKey(GetStreetNameAtCoord(forwardCoords.x, forwardCoords.y, forwardCoords.z))
--                     local location = ('%s / %s'):format(streetName, forwardStreetName)
--                     local direction = directions[math.floor((GetEntityHeading(PlayerPedId()) + 22.5) / 45.0)]

--                     local gps = {
--                         location = location,
--                         direction = direction
--                     }
--                     v.displayHud('vehicle', status, vehicle, gps)
--                 end
--                 Sleep = 100
--             else
--                 if displayHud then
--                     SendNUIMessage({
--                         display = false,
--                     })
--                 end
--             end
--         end
--         Citizen.Wait(Sleep)
--     end
-- end)

-- Citizen.CreateThread(function()
--     TriggerEvent('chat:addSuggestion', '/hud', 'Dùng để thay đổi giao diện HUD cũ và mới.', {
--         { name = "type", help = "1 hoặc 2"  }
--     })
-- end)

-- RegisterCommand('hud', function(source, args)
--     local playerId = GetPlayerServerId(PlayerId())
--     if string.len(tostring(args[1])) > 1 then return core:SendClientMessage(playerId, 255, 255, 255, "Sử dụng: ~r~/hud [type]~w~ - Type: 1, 2.") end

--     if args[1] == '2' then
--         exports['0r-hud-v3']:ToggleVisible(true)
--         exports.v_hud:SetHUDPlayer(false)
--         exports.v_hud:SetHUDMoney(false)
--     elseif args[1] == '1' then
--         exports['0r-hud-v3']:ToggleVisible(false)
--         exports.v_hud:SetHUDPlayer(true)
--         exports.v_hud:SetHUDMoney(true)
--         core:SendClientMessage(playerId, 255, 255, 255, "~s~Bạn đã chuyển sang HUD-2, sử dụng ~b~/direction~s~ để chuyển sang tiếng ~b~Việt~s~/~b~Anh~s~.")
--     end
-- end)

RegisterNetEvent('vHud:client:ChangeHUD', function(style)
    if style == 1 then
        exports['0r-hud-v3']:ToggleVisible(true)
        exports.v_hud:SetHUDPlayer(false)
        exports.v_hud:SetHUDMoney(false)
    else
        exports['0r-hud-v3']:ToggleVisible(false)
        exports.v_hud:SetHUDPlayer(true)
        exports.v_hud:SetHUDMoney(true)
    end
end)

local currentHud = nil
local CHAT_HIDE_STATES = {
    SHOW_WHEN_ACTIVE = 0,
    ALWAYS_SHOW = 1,
    ALWAYS_HIDE = 2
}

-- Citizen.CreateThread(function()
--     while true do
--         local Sleep = 5000
--         if LocalPlayer.state.HideHUD then
            
--             if HUDStatus then
--                 SetDefaultHUD(false)
--             else
--                 exports.v_hud:SetHUDPlayer(false)
--                 exports.v_hud:SetHUDMoney(false)
--             end

--             ExecuteCommand('chatbox hide')

--             DisplayRadar(false)

--         end
--     end
-- end)

RegisterCommand('togglehud', function(source)
    local state = LocalPlayer.state.HideHUD
    LocalPlayer.state:set('HideHUD', not state, true)

    if not state then
        -- if HUDStatus then currentHud = 2
        -- else currentHud = 1 end

        exports['0r-hud-v3']:ToggleVisible(false)
        exports.v_hud:SetHUDPlayer(false)
        exports.v_hud:SetHUDMoney(false)
        TriggerEvent('vNewbieStatus:client:Toggle', false)
        ExecuteCommand('chatbox hide')
    else
        if LocalPlayer.state.ToggleHUD == 1 then
            exports['0r-hud-v3']:ToggleVisible(true)
            exports.v_hud:SetHUDPlayer(false)
            exports.v_hud:SetHUDMoney(false)
        else
            exports['0r-hud-v3']:ToggleVisible(false)
            exports.v_hud:SetHUDPlayer(true)
            exports.v_hud:SetHUDMoney(true)
        end
        ExecuteCommand('chatbox show')
        TriggerEvent('vNewbieStatus:client:Toggle', true)
    end

    while LocalPlayer.state.HideHUD do
        local Sleep = 1
        DisplayRadar(false)
        Citizen.Wait(Sleep)
    end

end)

RegisterKeyMapping('togglehud', 'GTA:STREET - Toggle All HUD', "keyboard", 'F7')

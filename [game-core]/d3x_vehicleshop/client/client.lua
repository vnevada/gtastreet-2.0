local v = exports.core_function

local Keys = {
	["ESC"] = 322,
	["F1"] = 288,
	["F2"] = 289,
	["F3"] = 170,
	["F5"] = 166,
	["F6"] = 167,
	["F7"] = 168,
	["F8"] = 169,
	["F9"] = 56,
	["F10"] = 57,
	["~"] = 243,
	["1"] = 157,
	["2"] = 158,
	["3"] = 160,
	["4"] = 164,
	["5"] = 165,
	["6"] = 159,
	["7"] = 161,
	["8"] = 162,
	["9"] = 163,
	["-"] = 84,
	["="] = 83,
	["BACKSPACE"] = 177,
	["TAB"] = 37,
	["Q"] = 44,
	["W"] = 32,
	["E"] = 38,
	["R"] = 45,
	["T"] = 245,
	["Y"] = 246,
	["U"] = 303,
	["P"] = 199,
	["["] = 39,
	["]"] = 40,
	["ENTER"] = 18,
	["CAPS"] = 137,
	["A"] = 34,
	["S"] = 8,
	["D"] = 9,
	["F"] = 23,
	["G"] = 47,
	["H"] = 74,
	["K"] = 311,
	["L"] = 182,
	["LEFTSHIFT"] = 21,
	["Z"] = 20,
	["X"] = 73,
	["C"] = 26,
	["V"] = 0,
	["B"] = 29,
	["N"] = 249,
	["M"] = 244,
	[","] = 82,
	["."] = 81,
	["LEFTCTRL"] = 36,
	["LEFTALT"] = 19,
	["SPACE"] = 22,
	["RIGHTCTRL"] = 70,
	["HOME"] = 213,
	["PAGEUP"] = 10,
	["PAGEDOWN"] = 11,
	["DELETE"] = 178,
	["LEFT"] = 174,
	["RIGHT"] = 175,
	["TOP"] = 27,
	["DOWN"] = 173,
	["NENTER"] = 201,
	["N4"] = 108,
	["N5"] = 60,
	["N6"] = 107,
	["N+"] = 96,
	["N-"] = 97,
	["N7"] = 117,
	["N8"] = 61,
	["N9"] = 118,
}

local HasAlreadyEnteredMarker = false
local LastZone = nil
local actionDisplayed = false
local CurrentAction = nil
local CurrentActionMsg = ""
local CurrentActionData = {}
local IsInShopMenu = false
local Categories = {}
local Vehicles = {}
local LastVehicles = {}
local CurrentVehicleData = nil
local testdrive_timer = 30
local isUIOpen = false
local cam = nil
local originalPlayerPos = nil
local previewVehicle = nil
local isRotating = false
local isTestDriving = false
local VehiclesRandom = {}

Citizen.CreateThread(function()
	ESX.TriggerServerCallback("d3x_vehicleshop:getVehicles", function(vehicles)
		Vehicles = vehicles
	end)
	Citizen.Wait(1000)
	ESX.TriggerServerCallback("d3x_vehicleshop:getCategories", function(categories)
		Categories = categories
	end)
end)

RegisterNetEvent("esx:playerLoaded")
AddEventHandler("esx:playerLoaded", function(xPlayer)
	ESX.PlayerData = xPlayer
end)

RegisterNetEvent("d3x_vehicleshop:sendCategories")
AddEventHandler("d3x_vehicleshop:sendCategories", function(categories)
	Categories = categories
end)

RegisterNetEvent("d3x_vehicleshop:sendVehicles")
AddEventHandler("d3x_vehicleshop:sendVehicles", function(vehicles)
	Vehicles = vehicles
end)

RegisterNetEvent("d3x_vehicleshop:ShowVehicleShop")
AddEventHandler("d3x_vehicleshop:ShowVehicleShop", function(vehicles)
	OpenVehicleShopUI()
end)

function DeleteShopInsideVehicles()
	while #LastVehicles > 0 do
		local vehicle = LastVehicles[1]

		ESX.Game.DeleteVehicle(vehicle)
		table.remove(LastVehicles, 1)
	end
end

function StartShopRestriction()
	Citizen.CreateThread(function()
		while IsInShopMenu do
			Citizen.Wait(1)

			DisableControlAction(0, 75, true) -- Disable exit vehicle
			DisableControlAction(27, 75, true) -- Disable exit vehicle
		end
	end)
end

function OpenVehicleShopUI()
	if isUIOpen then
		return
	end
	isUIOpen = true
	TriggerServerEvent("d3x_vehicleshop:SetPreviewBucket")
	Wait(200)
	LocalPlayer.state:set("ToggleKeybind", 0, true)
	SetNuiFocus(true, true)

	local camCoords = vector3(-46.61, -1102.71, 26.84)
	local camRot = vector3(0.0, 0.0, -20.0)
	cam = CreateCam("DEFAULT_SCRIPTED_CAMERA", true)
	SetCamCoord(cam, camCoords)
	SetCamRot(cam, camRot.x, camRot.y, camRot.z, 2)
	SetCamActive(cam, true)
	RenderScriptCams(true, true, 500, true, true)

	local ped = PlayerPedId()
	SetEntityVisible(ped, false, false)
	FreezeEntityPosition(ped, true)

	ESX.TriggerServerCallback("d3x_vehicleshop:getCategories", function(categories)
		Categories = categories

		ESX.TriggerServerCallback("d3x_vehicleshop:getVehicles", function(vehicles)
			Vehicles = vehicles

			SendNUIMessage({
				action = "showUI",
				categories = Categories,
				cars = Vehicles,
			})
		end)
	end)
end

function CloseVehicleShopUI()
	if not isUIOpen then
		return
	end
	isUIOpen = false

	-- Hiện lại HUD
	-- LocalPlayer.state:set("ToggleKeybind", 1, true)
	-- exports.vKeybind:ShowKeybind()

	-- Tắt NUI
	SetNuiFocus(false, false)
	SendNUIMessage({ action = "hideUI" })

	-- Xoá camera
	if cam then
		RenderScriptCams(false, true, 500, true, true)
		DestroyCam(cam, false)
		cam = nil
	end

	-- Xử lý người chơi
	local ped = PlayerPedId()
	SetEntityVisible(ped, true, false)
	NetworkFadeInEntity(ped, true)
	FreezeEntityPosition(ped, false)

	print("[DEBUG] CloseUI - originalPlayerPos:", originalPlayerPos)
	print("[DEBUG] CloseUI - isTestDriving:", isTestDriving)

	-- Trả về vị trí cũ nếu không test drive
	if originalPlayerPos and not isTestDriving then
		SetEntityCoords(ped, originalPlayerPos.x or 0.0, originalPlayerPos.y or 0.0, originalPlayerPos.z or 0.0)
		originalPlayerPos = nil
	end

	-- Reset bucket
	TriggerServerEvent("d3x_vehicleshop:ResetBucket")

	-- Xoá preview vehicle nếu có
	if previewVehicle and DoesEntityExist(previewVehicle) then
		DeleteEntity(previewVehicle)
		previewVehicle = nil
	end

	-- Tắt quay camera
	isRotating = false
end

RegisterNUICallback("SetNuiFocus", function(data, cb)
	local focus = data.focus == true
	SetNuiFocus(focus, focus)
	cb({})
end)

-- Khai báo biến global để nhớ điểm trả về
local TestDriveReturn = nil

RegisterNUICallback("TestDrive", function(data, cb)
	SetNuiFocus(false, false)
	isTestDriving = true

	local model = data.model
	local playerPed = PlayerPedId()
	local testDriveCoords = vector3(-14.256677, -1096.839233, 26.675522)
	local testDriveHeading = 157.0

	IsInShopMenu = false

	-- Xoá preview vehicle nếu có
	if previewVehicle and DoesEntityExist(previewVehicle) then
		DeleteEntity(previewVehicle)
		previewVehicle = nil
	end

	isRotating = false
	CloseVehicleShopUI()
	Wait(300)

	-- ✅ LƯU VỊ TRÍ & HEADING TRƯỚC KHI DỊCH ĐI TEST
	local prevCoords = GetEntityCoords(playerPed)
	local prevHeading = GetEntityHeading(playerPed)
	-- Nếu bạn xài routing bucket riêng cho shop thì nhớ lại luôn (tuỳ framework)
	local prevBucket = LocalPlayer and LocalPlayer.state and LocalPlayer.state.routingbucket or 0
	TestDriveReturn = { coords = prevCoords, heading = prevHeading, bucket = prevBucket }

	-- ✅ Đưa người chơi về bucket mặc định TRƯỚC
	TriggerServerEvent("d3x_vehicleshop:ResetBucket")
	Wait(500)

	-- ✅ Kiểm tra điểm spawn test có trống
	if not ESX.Game.IsSpawnPointClear(testDriveCoords, 8.0) then
		exports.core_function:SendErrorMessage(GetPlayerServerId(PlayerId()), "Khu test đang có xe khác.")
		isTestDriving = false
		cb({})
		return
	end

	-- Tải model
	local hash = GetHashKey(model)
	RequestModel(hash)
	while not HasModelLoaded(hash) do
		Wait(10)
	end

	-- ✅ Teleport tới bãi test (có collision để khỏi rớt map)
	DoScreenFadeOut(300)
	while not IsScreenFadedOut() do
		Wait(10)
	end
	RequestCollisionAtCoord(testDriveCoords.x, testDriveCoords.y, testDriveCoords.z)
	SetEntityCoordsNoOffset(playerPed, testDriveCoords.x, testDriveCoords.y, testDriveCoords.z, false, false, true)
	SetEntityHeading(playerPed, testDriveHeading)
	local ticks = 0
	while not HasCollisionLoadedAroundEntity(playerPed) and ticks < 200 do
		RequestCollisionAtCoord(testDriveCoords.x, testDriveCoords.y, testDriveCoords.z)
		ticks = ticks + 1
		Wait(10)
	end
	DoScreenFadeIn(300)
	print("[DEBUG] TELEPORT! TO TEST AREA")

	-- ✅ Spawn xe test
	ESX.Game.SpawnVehicle(model, testDriveCoords, testDriveHeading, function(vehicle)
		if not DoesEntityExist(vehicle) then
			ESX.ShowNotification("Không spawn được xe test.")
			isTestDriving = false
			return
		end

		local netId = NetworkGetNetworkIdFromEntity(vehicle)
		while not NetworkDoesEntityExistWithNetworkId(netId) do
			Wait(10)
		end

		TaskWarpPedIntoVehicle(playerPed, vehicle, -1)
		local plate = ("TEST%s"):format(GetPlayerServerId(PlayerId()))
		SetVehicleNumberPlateText(vehicle, plate)
		SetVehicleEngineOn(vehicle, true, true, false)

		SetVehicleDoorsLocked(vehicle, 1)
		Entity(vehicle).state:set("Locked", false, true)
		Entity(vehicle).state:set("PlayerVehicle", true, true)
		Entity(vehicle).state:set("Engine", true, true)

		-- ✅ Đếm giờ test
		CreateThread(function()
			local counter = (testdrive_timer or 30)
			while counter > 0 and DoesEntityExist(vehicle) do
				counter -= 1
				Wait(1000)
			end

			-- Xoá xe test (chắc chắn ped đã ra khỏi xe)
			if IsPedInAnyVehicle(playerPed, false) then
				TaskLeaveVehicle(playerPed, vehicle, 16)
				Wait(600)
			end

			if DoesEntityExist(vehicle) then
				SetEntityAsMissionEntity(vehicle, true, true)
				DeleteVehicle(vehicle)
				DeleteEntity(vehicle)
			end

			ESX.ShowNotification("Thử xe đã kết thúc.")

			-- ✅ Trả người chơi về điểm cũ (có collision + heading)
			local back = (TestDriveReturn and TestDriveReturn.coords) or vector3(-56.49, -1096.58, 26.42) -- fallback: cửa hàng
			local backHeading = (TestDriveReturn and TestDriveReturn.heading) or 70.0

			DoScreenFadeOut(300)
			while not IsScreenFadedOut() do
				Wait(10)
			end

			RequestCollisionAtCoord(back.x, back.y, back.z)
			SetEntityCoordsNoOffset(playerPed, back.x, back.y, back.z, false, false, true)
			SetEntityHeading(playerPed, backHeading)
			local tries = 0
			while not HasCollisionLoadedAroundEntity(playerPed) and tries < 200 do
				tries += 1
				Wait(10)
			end
			DoScreenFadeIn(300)

			-- Gọi reset trạng thái
			TriggerServerEvent("d3x_vehicleshop:endTestDrive")
			Wait(250)

			-- ✅ Trả bucket về như cũ (nếu bạn có dùng)
			TriggerServerEvent("d3x_vehicleshop:ResetBucket")

			-- Reset biến
			isTestDriving = false
			TestDriveReturn = nil
		end)
	end)

	cb({})
end)

-- UI reset như cũ
RegisterNetEvent("d3x_vehicleshop:resetTestDrive")
AddEventHandler("d3x_vehicleshop:resetTestDrive", function()
	isTestDriving = false
	print("[LUA DEBUG] Sending resetTestDrive to UI")
	SendNUIMessage({ action = "resetTestDrive" })
end)

function format_int(amount)
	local formatted = amount
	while true do
		formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", "%1,%2")
		if k == 0 then
			break
		end
	end
	return formatted
end

RegisterNUICallback("BuyVehicle", function(data, cb)
	CloseVehicleShopUI()
	if LocalPlayer.state.isRansack then
		return exports.core_function:SendErrorMessage(
			GetPlayerServerId(PlayerId()),
			"Bạn ~r~không thể thực hiện~w~ hành động này khi đang bị lục soát."
		)
	end

	local model = data.model
	local playerPed = PlayerPedId()
	local playerId = GetPlayerServerId(PlayerId())
	IsInShopMenu = false

	print("[DEBUG] BuyVehicle callback bắt đầu")
	print("[DEBUG] Nhận được model:", model)
	print("[DEBUG] Giá:", data.price)

	local input = lib.inputDialog("Lựa chọn màu xe", {
		{ type = "color", label = "", format = "rgb", default = "rgb(255, 255, 255)" },
	})

	if not input then
		print("[DEBUG] Người chơi huỷ chọn màu, thoát mua")
		return
	end

	if v:GetPlayerCash(playerId) < data.price then
		print("[DEBUG] Người chơi không đủ tiền, có:", v:GetPlayerCash(playerId), "cần:", data.price)

		v:SendErrorMessage(
			playerId,
			("Bạn ~r~không có đủ tiền~w~ để mua phương tiện ~r~%s~w~."):format(model)
		)
		cb({ success = false, message = "❌ Bạn không có đủ tiền để mua xe!" }) -- ✅ THÊM
		return
	end

	ESX.TriggerServerCallback("d3x_vehicleshop:buyVehicle", function(cb)
		if cb.plate then
			print("[DEBUG] Mua thành công, plate:", cb.plate)

			if data.model ~= "bmx" then
				TriggerServerEvent("VehicleControl:server:SetPlayerKeys", playerId, cb.plate)
			end

			if GetResourceState("vTutorial"):find("start") ~= nil and not exports.vTutorial:CheckPlayerTask("kd5") then
				exports.vTutorial:SetPlayerTask("kd5", true)
				TriggerEvent("vTutorial:client:StartTutorial")
			end

			-- v:FinePlayerCash(playerId, data.price)
			v:SendClientMessage(
				playerId,
				255,
				255,
				255,
				("~y~[Vehicle Buy]~w~ Bạn đã mua phương tiện ~y~%s~w~ với giá ~g~$%s~w~, hãy ~y~/v list~w~ để lấy phương tiện."):format(
					model,
					format_int(data.price)
				)
			)

			-- ✅ Debug vị trí và teleport
			-- ✅ TELE về
			if originalPlayerPos then
				print("[DEBUG] Teleport player về vị trí ban đầu:", originalPlayerPos)
				SetEntityCoords(playerPed, originalPlayerPos)
				originalPlayerPos = nil
			else
				print("[DEBUG] ❌ originalPlayerPos bị nil → không thể teleport")
			end

			-- ✅ Dọn preview
			if previewVehicle and DoesEntityExist(previewVehicle) then
				print("[DEBUG] Xoá preview vehicle")
				DeleteEntity(previewVehicle)
				previewVehicle = nil
			end

			-- ✅ Cleanup camera & hiện player
			if cam then
				RenderScriptCams(false, true, 500, true, true)
				DestroyCam(cam, false)
				cam = nil
			end

			SetEntityVisible(playerPed, true, false)
			FreezeEntityPosition(playerPed, false)

			isUIOpen = false
			isRotating = false
			TriggerServerEvent("d3x_vehicleshop:ResetBucket")
			print("[DEBUG] Đã hoàn tất callback BuyVehicle")
		else
			print("[DEBUG] ❌ Server callback không trả về plate, mua thất bại?")
		end
	end, model, input[1], data.price)
end)

Citizen.CreateThread(function()
	while true do
		local Sleep = 10000
		if IsInShopMenu and LocalPlayer.state.isRansack then
			SetNuiFocus(false, false)
			SendNUIMessage({
				close = true,
			})
			IsInShopMenu = false
			Sleep = 100
		end
		Wait(Sleep)
	end
end)

RegisterNUICallback("CloseMenu", function(data, cb)
	SetNuiFocus(false, false)
	IsInShopMenu = false
	cb(false)
end)

RegisterCommand("closeshop", function()
	SetNuiFocus(false, false)
	IsInShopMenu = false
end)

function OpenShopMenu()
	if not IsInShopMenu then
		local playerId = GetPlayerServerId(PlayerId())
		if LocalPlayer.state.isRansack then
			return exports.core_function:SendErrorMessage(
				playerId,
				"Bạn ~r~không thể thực hiện~w~ hành động này khi đang bị lục soát."
			)
		end
		IsInShopMenu = true
		SetNuiFocus(true, true)

		SendNUIMessage({
			action = "showUI",
			cars = Vehicles,
			categories = Categories,
		})
	end
end

RegisterNetEvent("esx:setJob")
AddEventHandler("esx:setJob", function(job)
	ESX.PlayerData.job = job
end)

AddEventHandler("d3x_vehicleshop:hasEnteredMarker", function(zone)
	if zone == "ShopEntering" or zone == "Shop2" or zone == "Shop3" then
		CurrentAction = "shop_menu"
		CurrentActionMsg = _U("shop_menu")
		CurrentActionData = {}
		actionDisplayed = true
	end
end)

AddEventHandler("d3x_vehicleshop:hasExitedMarker", function(zone)
	if not IsInShopMenu then
		ESX.UI.Menu.CloseAll()
	end

	CurrentAction = nil
end)

AddEventHandler("onResourceStop", function(resource)
	if resource == GetCurrentResourceName() then
		if IsInShopMenu then
			ESX.UI.Menu.CloseAll()

			DeleteShopInsideVehicles()

			local playerPed = PlayerPedId()

			FreezeEntityPosition(playerPed, false)
			SetEntityVisible(playerPed, true)
			SetEntityCoords(
				playerPed,
				Config.Zones.ShopEntering.Pos.x,
				Config.Zones.ShopEntering.Pos.y,
				Config.Zones.ShopEntering.Pos.z
			)
		end
	end
end)

-- Create Blips
Citizen.CreateThread(function()
	local blip = AddBlipForCoord(
		Config.Zones.ShopEntering.Pos.x,
		Config.Zones.ShopEntering.Pos.y,
		Config.Zones.ShopEntering.Pos.z
	)

	SetBlipSprite(blip, 326)
	SetBlipDisplay(blip, 4)
	SetBlipScale(blip, 0.8)
	SetBlipAsShortRange(blip, true)

	BeginTextCommandSetBlipName("STRING")
	AddTextComponentString("Vehicle Shop")
	EndTextCommandSetBlipName(blip)
end)

function Draw3DText(x, y, z, text, scale)
	local onScreen, _x, _y = World3dToScreen2d(x, y, z)
	local pX, pY, pZ = table.unpack(GetGameplayCamCoords())
	SetTextScale(scale, scale)
	SetTextFont(4)
	SetTextProportional(1)
	SetTextEntry("STRING")
	SetTextCentre(true)
	SetTextColour(255, 255, 255, 255)
	AddTextComponentString(text)
	DrawText(_x, _y)
	local factor = (string.len(text)) / 700
	DrawRect(_x, _y + 0.0150, 0.06 + factor, 0.03, 0, 0, 0, 200)
end

-- Citizen.CreateThread(function()
-- 	while true do
-- 		local Sleep = 10000
-- 		local coords      = GetEntityCoords(PlayerPedId())
-- 		for k,v in pairs(Config.Zones) do
-- 			if v.Type == 36 then
-- 				if #(coords - v.Pos) <= 8 then
--                     Sleep = 5
-- 					Draw3DText(v.Pos.x, v.Pos.y, v.Pos.z, _U('watch_catalog'),0.4)
-- 				end
-- 			end
-- 		end
--         Citizen.Wait(Sleep)
-- 	end
-- end)

-- Enter / Exit marker events
Citizen.CreateThread(function()
	while true do
		local Sleep = 10000

		local coords = GetEntityCoords(PlayerPedId())
		local isInMarker = false
		local currentZone = nil

		for k, v in pairs(Config.Zones) do
			if #(coords - v.Pos) < 3.5 then
				isInMarker = true
				currentZone = k
			end
		end

		if isInMarker then
			Sleep = 5
			HasAlreadyEnteredMarker = true
			LastZone = currentZone
			TriggerEvent("d3x_vehicleshop:hasEnteredMarker", currentZone)
		end

		if not isInMarker and HasAlreadyEnteredMarker then
			HasAlreadyEnteredMarker = false
			TriggerEvent("d3x_vehicleshop:hasExitedMarker", LastZone)
		end
		Wait(Sleep)
	end
end)

-- Key controls
Citizen.CreateThread(function()
	while true do
		local Sleep = 10000

		if CurrentAction == nil then
			Sleep = 1000
		else
			Sleep = 5
			if IsControlJustReleased(0, Keys["E"]) then
				if CurrentAction == "shop_menu" then
					if LocalPlayer.state.isRansack then
						exports.core_function:SendErrorMessage(
							GetPlayerServerId(PlayerId()),
							"Bạn ~r~không thể~w~ xem xe khi đang bị lục soát."
						)
						return
					end
					originalPlayerPos = GetEntityCoords(PlayerPedId())
					OpenVehicleShopUI()

					SendNUIMessage({
						action = "showUI",
						cars = Vehicles,
						categories = Categories,
					})

					IsInShopMenu = true
				end
				CurrentAction = nil
			end
		end
		Citizen.Wait(Sleep)
	end
end)

Citizen.CreateThread(function()
	RequestIpl("shr_int") -- Load walls and floor

	local interiorID = 7170
	LoadInterior(interiorID)
	EnableInteriorProp(interiorID, "csr_beforeMission") -- Load large window
	RefreshInterior(interiorID)
end)

RegisterNUICallback("closeUI", function(_, cb)
	CloseVehicleShopUI()
	cb({})
end)

Citizen.CreateThread(function()
	while true do
		Wait(0)
		if isUIOpen then
			-- Ẩn HUD và radar
			TriggerEvent("hud:forceHide")

			-- Ẩn chat (native GTA V)
			HideHudComponentThisFrame(7) -- Area Name
			HideHudComponentThisFrame(9) -- Street Name
			HideHudComponentThisFrame(6) -- Vehicle Name
			HideHudComponentThisFrame(8) -- Vehicle Class
			HideHudComponentThisFrame(19) -- Weapon Wheel
			HideHudComponentThisFrame(20) -- Weapon Stats

			-- Ẩn chat GTA-FiveM
			TriggerEvent("chat:clear") -- tùy chọn nếu muốn xóa chat cũ
		else
			TriggerEvent("hud:forceShow")
		end
	end
end)

RegisterNUICallback("PreviewVehicle", function(data, cb)
	if isUIOpen and not isTestDriving then
		TriggerServerEvent("d3x_vehicleshop:PreviewVehicle", data.model)
	end
	cb({})
end)

Citizen.CreateThread(function()
	while true do
		Wait(0)
		if isRotating and previewVehicle and DoesEntityExist(previewVehicle) then
			local heading = GetEntityHeading(previewVehicle)
			SetEntityHeading(previewVehicle, heading + 0.1)
		end
	end
end)

RegisterNetEvent("d3x_vehicleshop:SpawnPreviewVehicle")
AddEventHandler("d3x_vehicleshop:SpawnPreviewVehicle", function(model)
	if isTestDriving then
		print("[DEBUG] BLOCKED preview spawn because isTestDriving = true")
		return
	end

	local ped = PlayerPedId()

	if previewVehicle and DoesEntityExist(previewVehicle) then
		DeleteEntity(previewVehicle)
		previewVehicle = nil
	end

	local coords = vector3(-43.83, -1095.85, 26.01)
	local heading = 0.0

	if isUIOpen then
		SetEntityCoords(ped, coords)
		SetEntityHeading(ped, heading)
	end

	local hash = GetHashKey(model)
	RequestModel(hash)
	while not HasModelLoaded(hash) do
		Wait(10)
	end

	ESX.Game.SpawnVehicle(model, coords, heading, function(vehicle)
		previewVehicle = vehicle

		if isUIOpen then
			TaskWarpPedIntoVehicle(ped, vehicle, -1)
			SetEntityInvincible(vehicle, true) -- ✅ đúng
			FreezeEntityPosition(vehicle, true)
		end

		SetVehicleNumberPlateText(vehicle, "PREVIEW")
		SetVehicleEngineOn(vehicle, true, true, false)

		isRotating = isUIOpen
	end)
end)

RegisterNetEvent("d3x_vehicleshop:StopPreviewRotation")
AddEventHandler("d3x_vehicleshop:StopPreviewRotation", function()
	isRotating = false
end)

RegisterNUICallback("ForceClose", function(data, cb)
	CloseVehicleShopUI()

	if data.reason then
		ESX.ShowNotification(data.reason)
	else
		ESX.ShowNotification("❌ Giao dịch không thành công.")
	end

	cb({})
end)

RegisterNUICallback("RequestVehicleInfo", function(data, cb)
	local model = data.model
	local vehicleHash = GetHashKey(model)

	-- Tính toán thông số xe
	local speed = GetVehicleModelEstimatedMaxSpeed(vehicleHash) * 3.6 -- m/s to KM/h
	local accel = GetVehicleModelAcceleration(vehicleHash) * 100
	local brake = GetVehicleModelMaxBraking(vehicleHash) * 100

	-- Tìm thông tin xe trong Vehicles table nếu có
	local vehicleInfo = nil
	for i = 1, #Vehicles do
		if Vehicles[i].model == model then
			vehicleInfo = Vehicles[i]
			break
		end
	end

	local name = vehicleInfo and vehicleInfo.name or model
	local brand = vehicleInfo and vehicleInfo.brand or "Unknown"
	local type = vehicleInfo and vehicleInfo.category or "Unknown"
	local price = vehicleInfo and vehicleInfo.price or 0

	-- Gửi dữ liệu về UI
	SendNUIMessage({
		action = "setVehicleInfo",
		name = name,
		brand = brand,
		type = type:upper(),
		price = price,
		model = model,
		speed = string.format("%.0f KM/H", speed),
		speedPercent = string.format("%.0f%%", math.min(speed / 300 * 100, 100)),
		accel = string.format("%.0f%%", accel),
		accelPercent = string.format("%.0f%%", math.min(accel, 100)),
		brake = string.format("%.0f%%", brake),
		brakePercent = string.format("%.0f%%", math.min(brake, 100)),
	})

	cb({})
end)

RegisterNetEvent("d3x_vehicleshop:sendVehicles", function(vehicles)
	VehiclesRandom = vehicles

	if isUIOpen then
		SendNUIMessage({
			action = "showUI",
			categories = Categories,
			cars = VehiclesRandom,
		})
	end
end)

RegisterNUICallback("UpdateStockList", function(data, cb)
	if not data or not data.updates then
		return cb({})
	end

	-- Gửi về server để xử lý
	TriggerServerEvent("d3x_vehicleshop:updateStockBatch", data.updates)
	cb({})
end)

-- client.lua
RegisterNUICallback("UpdateSellList", function(data, cb)
	-- data.updates = [{ model, enabled, price }, ...]
	local updates = {}

	for _, v in ipairs(data.updates or {}) do
		local m = tostring(v.model or ""):gsub("^%s*(.-)%s*$", "%1"):lower()
		local en = v.enabled and true or false
		local p = tonumber(v.price) or 0
		table.insert(updates, { model = m, enabled = en, price = p })
		print(("[ADMINSELLCARS] send model=%s enabled=%s price=%s"):format(m, tostring(en), tostring(p)))
	end

	TriggerServerEvent("d3x_vehicleshop:updateSellListBatch", updates)
	cb({ ok = true })
end)

RegisterCommand("setstock", function()
	ESX.TriggerServerCallback("d3x_vehicleshop:getVehicles", function(vehicles)
		SendNUIMessage({
			action = "showStockManager",
			vehicles = vehicles,
		})
		SetNuiFocus(true, true)
	end)
end)

RegisterNetEvent("showSellManagerUI", function(vehicles)
	SendNUIMessage({
		action = "showSellManager",
		vehicles = vehicles,
	})
	SetNuiFocus(true, true)
end)

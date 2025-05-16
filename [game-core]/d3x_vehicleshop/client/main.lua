local Keys = {
  ["ESC"] = 322, ["F1"] = 288, ["F2"] = 289, ["F3"] = 170, ["F5"] = 166, ["F6"] = 167, ["F7"] = 168, ["F8"] = 169, ["F9"] = 56, ["F10"] = 57,
  ["~"] = 243, ["1"] = 157, ["2"] = 158, ["3"] = 160, ["4"] = 164, ["5"] = 165, ["6"] = 159, ["7"] = 161, ["8"] = 162, ["9"] = 163, ["-"] = 84, ["="] = 83, ["BACKSPACE"] = 177,
  ["TAB"] = 37, ["Q"] = 44, ["W"] = 32, ["E"] = 38, ["R"] = 45, ["T"] = 245, ["Y"] = 246, ["U"] = 303, ["P"] = 199, ["["] = 39, ["]"] = 40, ["ENTER"] = 18,
  ["CAPS"] = 137, ["A"] = 34, ["S"] = 8, ["D"] = 9, ["F"] = 23, ["G"] = 47, ["H"] = 74, ["K"] = 311, ["L"] = 182,
  ["LEFTSHIFT"] = 21, ["Z"] = 20, ["X"] = 73, ["C"] = 26, ["V"] = 0, ["B"] = 29, ["N"] = 249, ["M"] = 244, [","] = 82, ["."] = 81,
  ["LEFTCTRL"] = 36, ["LEFTALT"] = 19, ["SPACE"] = 22, ["RIGHTCTRL"] = 70,
  ["HOME"] = 213, ["PAGEUP"] = 10, ["PAGEDOWN"] = 11, ["DELETE"] = 178,
  ["LEFT"] = 174, ["RIGHT"] = 175, ["TOP"] = 27, ["DOWN"] = 173,
  ["NENTER"] = 201, ["N4"] = 108, ["N5"] = 60, ["N6"] = 107, ["N+"] = 96, ["N-"] = 97, ["N7"] = 117, ["N8"] = 61, ["N9"] = 118
}

local HasAlreadyEnteredMarker = false
local LastZone                = nil
local actionDisplayed         = false
local CurrentAction           = nil
local CurrentActionMsg        = ''
local CurrentActionData       = {}
local IsInShopMenu            = false
local Categories              = {}
local Vehicles                = {}
local LastVehicles            = {}
local CurrentVehicleData      = nil
local testdrive_timer 		  = 30

Citizen.CreateThread(function ()
	ESX.TriggerServerCallback('d3x_vehicleshop:getVehicles', function (vehicles)
		Vehicles = vehicles
	end)
	Citizen.Wait(1000)
	ESX.TriggerServerCallback('d3x_vehicleshop:getCategories', function (categories)
		Categories = categories
	end)
	
end)

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
	ESX.PlayerData = xPlayer
end)

RegisterNetEvent('d3x_vehicleshop:sendCategories')
AddEventHandler('d3x_vehicleshop:sendCategories', function (categories)
	Categories = categories
end)

RegisterNetEvent('d3x_vehicleshop:sendVehicles')
AddEventHandler('d3x_vehicleshop:sendVehicles', function (vehicles)
	Vehicles = vehicles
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
	
			DisableControlAction(0, 75,  true) -- Disable exit vehicle
			DisableControlAction(27, 75, true) -- Disable exit vehicle
		end
	end)

end

RegisterNUICallback('TestDrive', function(data, cb) 
	SetNuiFocus(false, false)
	
	local model = data.model
	local playerPed = PlayerPedId()
	local playerpos = GetEntityCoords(playerPed)
	local coords = vector3(-14.256677, -1096.839233, 26.675522)
	IsInShopMenu = false

	if not ESX.Game.IsSpawnPointClear(coords, 8.0) then
		return exports.core_function:SendErrorMessage(GetPlayerServerId(PlayerId()), 'Nơi này đang có phương tiện đậu, bạn không thể spawn phương tiện này ra.')
	end

	SetEntityCoords(playerPed, coords)
	ESX.Game.SpawnVehicle(model, coords, 157.0, function(vehicle)
		TaskWarpPedIntoVehicle(playerPed, vehicle, -1)
		SetVehicleNumberPlateText(vehicle, "TEST"..GetPlayerServerId(PlayerId()))
		SetVehicleEngineOn(vehicle, true, true, false)

		SetVehicleDoorsLocked(vehicle, 1)
		Entity(vehicle).state:set('Locked', false, true)
        Entity(vehicle).state:set('PlayerVehicle', true, true)
    	Entity(vehicle).state:set('Engine', true, true)
		Citizen.CreateThread(function () 
			local counter = testdrive_timer
			
			while counter > 0 do 
				print('Time left:', counter)
				counter = counter -1
				Citizen.Wait(1000)
			end
			TriggerServerEvent('vehicleshop:server:removevehicle', "TEST"..GetPlayerServerId(PlayerId()))
			SetEntityCoords(playerPed, playerpos, false, false, false, false)

			ESX.ShowNotification(_U('testdrive_finished'))
		end)
	end)
end)

function format_int(amount)
	local formatted = amount
	while true do  
		formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1,%2')
		if (k==0) then
			break
		end
	end
	return formatted
end

RegisterNUICallback('BuyVehicle', function(data, cb)
	if LocalPlayer.state.isRansack then return v:SendErrorMessage(GetPlayerServerId(PlayerId()), 'Bạn ~r~không thể thực hiện~w~ hành động này khi đang bị lục soát.') end

	SetNuiFocus(false, false)

    local model = data.model
	local playerPed = PlayerPedId()
	IsInShopMenu = false

	local input = lib.inputDialog('Lựa chọn màu xe', {
		{type = 'color', label = '', format = 'rgb', default = 'rgb(255, 255, 255)'},
	})
	local v = exports.core_function
	local playerId = GetPlayerServerId(PlayerId())
	if v:GetPlayerCash(playerId) < data.price then
		return v:SendErrorMessage(playerId, ('Bạn ~r~không có đủ tiền~w~ để mua phương tiện ~r~%s~w~.'):format(model))
	end
    ESX.TriggerServerCallback('d3x_vehicleshop:buyVehicle', function(cb)
		if cb.plate then
			if data.model ~= 'bmx' then
				TriggerServerEvent('VehicleControl:server:SetPlayerKeys', playerId, cb.plate)
			end
			v:FinePlayerCash(playerId, data.price)
			v:SendClientMessage(playerId, 255, 255, 255, ('~y~[Vehicle Buy]~w~ Bạn đã mua phương tiện ~y~%s~w~ với giá ~g~$%s~w~, hãy ~y~/v list~w~ để lấy phương tiện.'):format(model, format_int(data.price)))
		end
	end, model, input[1], data.price)
end)

Citizen.CreateThread(function()
    while true do
        Wait(0)
        if IsInShopMenu and LocalPlayer.state.isRansack then
            SetNuiFocus(false, false)
            SendNUIMessage({
                close = true
            })
            IsInShopMenu = false
        end
    end
end)

RegisterNUICallback('CloseMenu', function(data, cb)
    SetNuiFocus(false, false)
	IsInShopMenu = false
	cb(false)
end)

RegisterCommand('closeshop', function() 
	SetNuiFocus(false, false)
    IsInShopMenu = false
end)

function OpenShopMenu()

	if not IsInShopMenu then
		local playerId = GetPlayerServerId(PlayerId())
		if LocalPlayer.state.isRansack then return exports.core_function:SendErrorMessage(playerId, 'Bạn ~r~không thể thực hiện~w~ hành động này khi đang bị lục soát.') end
		IsInShopMenu = true
		SetNuiFocus(true, true)
		
		SendNUIMessage({
            show = true,
			cars = Vehicles,
			categories = Categories
        })
	end

end


RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function (job)
	ESX.PlayerData.job = job
end)

AddEventHandler('d3x_vehicleshop:hasEnteredMarker', function (zone)
	if zone == 'ShopEntering' or zone == 'Shop2' or zone == 'Shop3'  then

		CurrentAction     = 'shop_menu'
		CurrentActionMsg  = _U('shop_menu')
		CurrentActionData = {}
		actionDisplayed = true

	end
end)

AddEventHandler('d3x_vehicleshop:hasExitedMarker', function (zone)
	if not IsInShopMenu then
		ESX.UI.Menu.CloseAll()
	end

	CurrentAction = nil
end)

AddEventHandler('onResourceStop', function(resource)
	if resource == GetCurrentResourceName() then
		if IsInShopMenu then
			ESX.UI.Menu.CloseAll()

			DeleteShopInsideVehicles()

			local playerPed = PlayerPedId()
			
			FreezeEntityPosition(playerPed, false)
			SetEntityVisible(playerPed, true)
			SetEntityCoords(playerPed, Config.Zones.ShopEntering.Pos.x, Config.Zones.ShopEntering.Pos.y, Config.Zones.ShopEntering.Pos.z)
		end
	end
end)

-- Create Blips
Citizen.CreateThread(function ()
	local blip = AddBlipForCoord(Config.Zones.ShopEntering.Pos.x, Config.Zones.ShopEntering.Pos.y, Config.Zones.ShopEntering.Pos.z)

	SetBlipSprite (blip, 326)
	SetBlipDisplay(blip, 4)
	SetBlipScale  (blip, 0.8)
	SetBlipAsShortRange(blip, true)

	BeginTextCommandSetBlipName("STRING")
	AddTextComponentString("Vehicle Shop")
	EndTextCommandSetBlipName(blip)
end)

function Draw3DText(x,y,z,text,scale)
	local onScreen, _x, _y = World3dToScreen2d(x,y,z)
	local pX,pY,pZ = table.unpack(GetGameplayCamCoords())
	SetTextScale(scale, scale)
	SetTextFont(4)
	SetTextProportional(1)
	SetTextEntry("STRING")
	SetTextCentre(true)
	SetTextColour(255, 255, 255, 255)
	AddTextComponentString(text)
	DrawText(_x,_y)
	local factor = (string.len( text )) / 700
	DrawRect(_x, _y + 0.0150, 0.06 +factor, 0.03, 0, 0, 0, 200)
end


Citizen.CreateThread(function() 
	
	while true do
		Citizen.Wait(0)
		local coords      = GetEntityCoords(PlayerPedId())
		for k,v in pairs(Config.Zones) do
			if v.Type == 36 then
				if #(coords - v.Pos) <= 8 then
					Draw3DText(v.Pos.x, v.Pos.y, v.Pos.z, _U('watch_catalog'),0.4)
				end
			end
		end
	end
end)


-- Enter / Exit marker events
Citizen.CreateThread(function ()
	while true do
		Citizen.Wait(0)

		local coords      = GetEntityCoords(PlayerPedId())
		local isInMarker  = false
		local currentZone = nil

		for k,v in pairs(Config.Zones) do
			if(#(coords - v.Pos) < 3.5) then
				isInMarker  = true
				currentZone = k
			end
		end

		if isInMarker  then
			HasAlreadyEnteredMarker = true
			LastZone                = currentZone
			TriggerEvent('d3x_vehicleshop:hasEnteredMarker', currentZone)
		end

		if not isInMarker and HasAlreadyEnteredMarker then
			HasAlreadyEnteredMarker = false
			TriggerEvent('d3x_vehicleshop:hasExitedMarker', LastZone)
		end
	end
end)

-- Key controls
Citizen.CreateThread(function()
	while true do
		Citizen.Wait(10)

		if CurrentAction == nil then
			Citizen.Wait(500)
		else
			if IsControlJustReleased(0, Keys['E']) then
				if CurrentAction == 'shop_menu' then
					print('a')
					OpenShopMenu()
				end
				CurrentAction = nil
			end
		end
	end
end)

Citizen.CreateThread(function()
	RequestIpl('shr_int') -- Load walls and floor

	local interiorID = 7170
	LoadInterior(interiorID)
	EnableInteriorProp(interiorID, 'csr_beforeMission') -- Load large window
	RefreshInterior(interiorID)
end)

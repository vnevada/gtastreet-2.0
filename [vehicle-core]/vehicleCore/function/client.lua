-- Kiểm tra trạng thái cửa xe:   IsVehicleDoorDamaged(vehicleId, doorId)
-- Làm hư cửa xe:                SetVehicleDoorBroken(vehicleId, doorId, boolen) -- Boolen: True = mất cửa | False = Rơi cửa
-- [{"name": "door_lf", "id": 0, "status": 0}, {"name": "door_rf", "id": 1, "status": 0}, {"name": "door_lr", "id": 2, "status": 0}, {"name": "door_rr", "id": 3, "status": 0}, {"name": "hood", "id": 4, "status": 0}, {"name": "trunk", "id": 5, "status": 0}]
------------------------------------------------------------------------------
-- ID   |      NAME       |         NOTE        
--  0   |     door_lf     |      Ghế tài xế    
--  1   |     door_rf     |      Ghế phụ 1
--  2   |     door_lr     |      Ghế sau tài xế
--  3   |     door_rr     |      Ghế sau ghế phụ 1
--  4   |     hood        |      Mui xe
--  5   |     trunk       |      Cốp xe
------------------------------------------------------------------------------

-- Kiểm tra trạng thái cửa kính xe:   SmashVehicleWindow(vehicleId, windowId)
-- Làm hư cửa xe:                     IsVehicleWindowIntact(vehicleId, windowId)
-- [{"name":"window_lf","id":0,"status":1},{"name":"window_rf","id":1,"status":1},{"name":"window_lr","id":2,"status":1},{"name":"window_rr","id":3,"status":1},{"name":"window_lm","id":4,"status":1},{"name":"window_rm","id":5,"status":1},{"name":"window_sc","id":6,"status":1},{"name":"window_scr","id":7,"status":1}]
------------------------------------------------------------------------------
-- ID   |      NAME         |         NOTE        
--  0   |     window_lf     |      Kính ghế tài xế    
--  1   |     window_rf     |      Kính ghế phụ 1
--  2   |     window_lr     |      Kính ghế sau tài xế
--  3   |     window_rr     |      Kính ghế sau ghế phụ 1
--  4   |     window_lm     |      Kính phía sau window_lr
--  5   |     window_rm     |      Kính phía sau window_rr
--  6   |     window_sc     |      Kính phía trước xe
--  7   |     window_scr    |      Kính phía sau xe
------------------------------------------------------------------------------

-- Kiểm tra trạng thái lốp xe phương tiện: IsVehicleTyreBurst(vehicleId, tireIndex, false)
-- Làm hư lốp xe phương tiện:              SetVehicleTyreBurst(vehicleId, tireIndex, 0, 100.0)
----------------------------------------------------------------------------------------------
-- id  |   wheel name         note
--  0  |    wheel_lf    |   Bánh trái phía trước phương tiện (đồng thời là bánh trước của loại phương tiện: Bike, Plane, Jet)
--  1  |    wheel_rf    |   Bánh phải phía trước phương tiện (không bao gồm các loại phương tiện khác)
--  2  |    wheel_lm    |   Bánh đầu tiên bên trái của Trailer (6 bánh), Plane, Jett 
--  3  |    wheel_rm    |   Bánh đầu tiên bên phải của Trailer (6 bánh), Plane, Jett
--  4  |    wheel_lr    |   Bánh cuối cùng bên trái của Trailer (6 bánh), Plane, Jett (bao gồm loại phương tiện: Bike)
--  5  |    wheel_rr    |   Bánh cuối cùng bên phải của Trailer (6 bánh), Plane, Jett
-- 45  |                |   Bánh giữa bên trái của Trailer (6 bánh)
-- 47  |                |   Bánh giữa bên phải của Trailer (6 bánh)
--
-- Các loại xe 4 bánh sẽ là: 0, 1, 4, 5. (xem chi tiết hình ảnh trong folder > tires/example.png)
----------------------------------------------------------------------------------------------

-- RegisterCommand('vtire', function(source, args)
--     playerId = cache.serverId
--     local vehicle = GetClosestVehicleToPlayer(playerId)
--     local vehicleTire = GetClosestVehicleTire(playerId, vehicle)

--     SetVehicleTyreBurst(vehicle, vehicleTire.tireIndex, 0, 100.0)
--     --print(IsVehicleTyreBurst(vehicle, vehicleTire.tireIndex, false))
-- end)

-- RegisterCommand('testwd', function(source, args)
--     local windowId = tonumber(args[1])
--     local vehicleId = GetClosestVehicleToPlayer(cache.serverId)    
--     FixVehicleWindow(vehicleId, windowId)
-- end)

-- RegisterCommand('checkwd', function(source, args)
--     local windowId = tonumber(args[1])
--     local vehicleId = GetClosestVehicleToPlayer(cache.serverId)    
--     print(IsVehicleWindowIntact(vehicleId, windowId))
-- end)

-- RegisterCommand('checkvhealth', function(source)
--     playerId = cache.serverId

--     local vehicleId = GetClosestVehicleToPlayer(playerId)
--     local vehicleProp = ESX.Game.GetVehicleProperties(vehicleId)
--     print(Entity(vehicleId).state.fuel)
-- end)

-------------------------------------------------------------------------------------------------
------------------------------------------- FUNCTIONS -------------------------------------------
-------------------------------------------------------------------------------------------------

-- vehicleCore/function/client.lua
function IsPlayerOwnedVehicle(plate)
    plate = (plate or ''):gsub('%s+', '')
    if plate == '' then return false end
    return lib.callback.await('VehicleCore:callback:IsPlayerOwnedVehicle', false, plate) or false
end



function GetClosestVehicleToPlayer(playerId)
	local playerPed = GetPlayerPed(GetPlayerFromServerId(playerId))
	local playerPos = GetEntityCoords(playerPed, false)
	local plyOffset = GetOffsetFromEntityInWorldCoords(playerPed, 0.0, 1.0, 0.0)
	local radius = 3.0
	local rayHandle = StartShapeTestCapsule(playerPos.x, playerPos.y, playerPos.z, plyOffset.x, plyOffset.y, plyOffset.z, radius, 10, playerPed, 7)
	local _, _, _, _, vehicle = GetShapeTestResult(rayHandle)
	return vehicle
end

function GetClosestVehicleTire(playerId, vehicle)
	local tireBones = {"wheel_lf", "wheel_rf", "wheel_lm1", "wheel_rm1", "wheel_lm2", "wheel_rm2", "wheel_lm3", "wheel_rm3", "wheel_lr", "wheel_rr"}
	local tireIndex = {
		["wheel_lf"] = 0,
		["wheel_rf"] = 1,
		["wheel_lm1"] = 2,
		["wheel_rm1"] = 3,
		["wheel_lm2"] = 45,
		["wheel_rm2"] = 47,
		["wheel_lm3"] = 46,
		["wheel_rm3"] = 48,
		["wheel_lr"] = 4,
		["wheel_rr"] = 5,
	}
	local playerPed = GetPlayerPed(GetPlayerFromServerId(playerId))
	local playerPos = GetEntityCoords(playerPed)
	local minDistance = 1.0
	local closestTire = nil

	for a = 1, #tireBones do
		local bonePos = GetWorldPositionOfEntityBone(vehicle, GetEntityBoneIndexByName(vehicle, tireBones[a]))
		local distance = Vdist(playerPos.x, playerPos.y, playerPos.z, bonePos.x, bonePos.y, bonePos.z)
        
		if closestTire == nil then
			if distance <= minDistance then
				closestTire = {bone = tireBones[a], boneDist = distance, bonePos = bonePos, tireIndex = tireIndex[tireBones[a]]}
			end
		else
			if distance < closestTire.boneDist then
				closestTire = {bone = tireBones[a], boneDist = distance, bonePos = bonePos, tireIndex = tireIndex[tireBones[a]]}
			end
		end
	end
	return closestTire
end

local playerShowVehicleInfo = false

function draw3dText(coords, text)
    SetTextColour(255,255,255,255)
    SetTextScale(0.4, 0.3)
    SetTextFont(8)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(coords.x, coords.y, coords.z, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

function DrawVehicleLock(coords, text, alpha)
    SetTextColour(255,255,255,alpha)
    SetTextScale(0.4, 0.3)
    SetTextFont(8)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(coords.x, coords.y, coords.z, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

RegisterCommand('dl', function(source)
    local myID = PlayerId()
	local pID = GetPlayerFromServerId(cache.serverId)
	if pID == myID then
        if playerShowVehicleInfo then
            playerShowVehicleInfo = false
        else
            playerShowVehicleInfo = true
        end
	end
end)

Citizen.CreateThread(function()
    while true do
		local sleep = 3000
        
        if playerShowVehicleInfo then
            local vehicles = ESX.Game.GetVehicles()

            for i, vehId in ipairs(vehicles) do
                local vehicleProp = ESX.Game.GetVehicleProperties(vehId)
                local vehicleCoords = GetEntityCoords(vehId)
                local playerCoords = GetEntityCoords(PlayerPedId())
                local dist = #(playerCoords - vehicleCoords)

                if dist < 30 then
					sleep = 5
                    -- draw3dText(vehicleCoords, ('ID: %s~n~Engine Health: %s | Body Health: %s | Tank Health: %s'):format(vehId, vehicleProp.engineHealth, vehicleProp.bodyHealth, vehicleProp.tankHealth))
					draw3dText(vehicleCoords, ('ID: %s'):format(vehId))
                end
            end
        end
		Wait(sleep)
    end
end)

function GetClosestVehicleFromPlayer(playerId)
	local playerPed = GetPlayerPed(GetPlayerFromServerId(playerId))
	local playerPos = GetEntityCoords(playerPed, false)
	local plyOffset = GetOffsetFromEntityInWorldCoords(playerPed, 0.0, 1.0, 0.0)
	local radius = 10.0
	local rayHandle = StartShapeTestCapsule(playerPos.x, playerPos.y, playerPos.z, plyOffset.x, plyOffset.y, plyOffset.z, radius, 10, playerPed, 7)
	local _, _, _, _, vehicle = GetShapeTestResult(rayHandle)
	return vehicle
end

-- Citizen.CreateThread(function()
-- 	while true do
-- 		local Sleep = 1
-- 		local IsLoaded = ESX.IsPlayerLoaded()
--         if IsLoaded then
-- 			if IsControlPressed(1, 38) then
-- 				local playerId = GetPlayerServerId(PlayerId())
-- 				local playerPed = PlayerPedId()
-- 				local vehicle = GetClosestVehicleFromPlayer(playerId)
-- 				local vehicleTrunkCoords = GetWorldPositionOfEntityBone(vehicle, GetEntityBoneIndexByName(vehicle,"platelight"))
-- 				local tdistance = #(GetEntityCoords(playerPed) - vehicleTrunkCoords)

-- 				if tdistance < 1 then
-- 					if vehicle ~= 0 and GetVehiclePedIsIn(playerPed, false) == 0 then
-- 						if GetVehicleClass(vehicle) == 18 then
-- 							if LocalPlayer.state.factionType ~= 'gov' then
-- 								exports.core_function:Notify(playerId, 6000, 'error', 'Thao tác thất bại', 'Bạn không thể mở cốp xe thuộc phương tiện của chính phủ.')
-- 								Wait(2000)
-- 							else
-- 								OpenGlovebox(vehicle, tdistance)
-- 								Wait(2000)
-- 							end
-- 						else
-- 							OpenGlovebox(vehicle, tdistance)
-- 							Wait(2000)
-- 						end
-- 					end
-- 				end
-- 			end
-- 		end
-- 		Citizen.Wait(Sleep)
-- 	end
-- end)


RegisterKeyMapping('trunk', 'Engine - Khoi dong xe', 'keyboard', 'E')


local TrunkData = {
	[`faggio`] = {distance = 10}
}

RegisterCommand('trunk', function(source)
    local playerId = GetPlayerServerId(PlayerId())
	local vehicle = lib.getClosestVehicle(GetEntityCoords(PlayerPedId()), 10)

	while not vehicle do
		vehicle = lib.getClosestVehicle(GetEntityCoords(PlayerPedId()), 10)
		Wait(100)
	end

	local vTrunkCoords = GetWorldPositionOfEntityBone(vehicle, GetEntityBoneIndexByName(vehicle,"platelight"))
	local tdistance = #(GetEntityCoords(PlayerPedId()) - vTrunkCoords)

	local maxDistance = 2
	for i, v in pairs(TrunkData) do
		if i == GetEntityModel(vehicle) then
			maxDistance = v.distance
			tdistance = #(GetEntityCoords(PlayerPedId()) - GetEntityCoords(vehicle))
		end
	end

	-- print(('Debug Vehicle - Open Trunk: Biển số xe (%s) - Khoảng cách với cốp xe: %s - Có thể mở: %s?'):format(GetVehicleNumberPlateText(vehicle), tdistance, tdistance < maxDistance))
	if tdistance < maxDistance then
		if GetVehicleClass(vehicle) == 18 then
			if LocalPlayer.state.factionType ~= 'gov' then
				return exports.core_function:Notify(playerId, 6000, 'error', 'Thao tác thất bại', 'Bạn không thể mở cốp xe thuộc phương tiện của chính phủ.')
			end
		end
		OpenGlovebox(vehicle, tdistance)
	end
end)

function OpenGlovebox(vehicle, tdistance)
	exports.ox_inventory:closeInventory()
	local playerId = GetPlayerServerId(PlayerId())
	if GetVehicleNumberPlateText(vehicle) ~= nil then
		if string.find(GetVehicleNumberPlateText(vehicle), 'GC') == nil and string.find(GetVehicleNumberPlateText(vehicle), 'GP') == nil then
			print(tdistance)
			if tdistance < 1.1 then
				if GetVehicleDoorLockStatus(vehicle) == 2 or Entity(vehicle).state.Locked then
					return exports.core_function:Notify(playerId, 6000, 'error', 'Phương tiện đã bị khóa', 'Bạn không thể mở cốp xe phương tiện đang bị khóa.')
				else
					SetVehicleDoorOpen(vehicle, 5, false, true)

					exports.ox_inventory:openInventory('glovebox', { id = 'glove'..GetVehicleNumberPlateText(vehicle), netid = NetworkGetNetworkIdFromEntity(vehicle) })
					
					local dict = 'anim@heists@prison_heiststation@cop_reactions'
					lib.requestAnimDict(dict)
					return TaskPlayAnim(PlayerPedId(), dict, 'cop_b_idle', 3.0, 3.0, -1, 49, 0.0, 0, 0, 0)
				end
			end
		end
	end
end

RegisterNetEvent('VehicleCore:client:CloseTrunk', function(plate)
	exports.ox_inventory:closeInventory()
	if GetVehiclePedIsIn(PlayerPedId(), false) < 1 then
		ClearPedTasksImmediately(PlayerPedId())
	end
	for i, v in pairs(ESX.Game.GetVehicles()) do
		if GetVehicleNumberPlateText(v) == plate then
			Wait(1000)
			SetVehicleDoorShut(v, 5, true)
			break
		end
	end
end)

RegisterCommand('testglove', function(source)
	local vehicle = GetVehiclePedIsIn(PlayerPedId(), false)
local plate = GetVehicleNumberPlateText(vehicle):gsub("%s+", "")

exports.ox_inventory:openInventory('glovebox', { id = plate })
end)
local Bridge = require("bridge.loader"):Load()

--== Biến trạng thái ==
local activeTaxi, taxiDriver, taxiBlip, destinationBlip = nil, nil, nil, nil
local isInTaxi, tripStarted, awaitingDestination = false, false, false
local tripDistance, tripCost, stuckCounter = 0.0, 0, 0
local lastPosition, lastWaypointCoords, pickupLocation = nil, nil, nil
local hasShownDestinationMessage = false
local taxiSpawnTime, lastStuckCheck, cooldownTime = 0, 0, 0
local lastTeleportTime, lastWaypointDialogAt = 0, 0
local teleportCooldown = 30000
local taxiArrivalTimeout = 120000

--== UI State ==
local textUIState = { active = false, currentText = nil }

local function ShowTaxiTextUI(text)
	if not textUIState.active or textUIState.currentText ~= text then
		textUIState.active = true
		textUIState.currentText = text
		Bridge.ShowTextUI(text, { style = "taxi" })
	end
end

local function HideTaxiTextUI()
	if textUIState.active then
		textUIState.active = false
		textUIState.currentText = nil
		Bridge.HideTextUI()
	end
end

--== Utility ==
local function GeneratePlate()
	local plate = Config.Taxi.PlateFormat
	plate = plate:gsub("#", function() return tostring(math.random(0, 9)) end)
	plate = plate:gsub("@", function() return string.char(math.random(65, 90)) end)
	return plate
end

local function GetGroundZ(coords)
	local success, z = GetGroundZFor_3dCoord(coords.x, coords.y, coords.z + 100.0, false)
	return success and z or coords.z
end

local function IsInBlacklistedArea(coords)
	for _, area in ipairs(Config.BlacklistedAreas) do
		if #(coords - area.coords) <= area.radius then return true end
	end
	return false
end

local function FallbackToNearbyRoad(pt)
	local found, road = GetClosestVehicleNode(pt.x, pt.y, pt.z, 1, 3.0, 0)
	if found then return vector3(road.x, road.y, road.z) end
	for r = 5, 30, 5 do
		local ang = math.random() * math.pi * 2
		local cand = vector3(pt.x + math.cos(ang)*r, pt.y + math.sin(ang)*r, pt.z)
		local ok, node = GetClosestVehicleNode(cand.x, cand.y, cand.z, 1, 3.0, 0)
		if ok then return vector3(node.x, node.y, node.z) end
	end
	return pt
end

local function FindSafeSpawnPoint(playerCoords)
	if IsInBlacklistedArea(playerCoords) then return nil end
	for i=1, Config.Taxi.MaxSpawnAttempts do
		local angle = math.random() * math.pi * 2
		local distance = math.random(50, Config.Taxi.SpawnRadius)
		local x = playerCoords.x + math.cos(angle)*distance
		local y = playerCoords.y + math.sin(angle)*distance
		local ok, roadCoords, heading = GetClosestVehicleNodeWithHeading(x, y, playerCoords.z, 1, 3.0, 0)
		if ok then
			roadCoords = vector3(roadCoords.x, roadCoords.y, GetGroundZ(roadCoords))
			if IsPointOnRoad(roadCoords.x, roadCoords.y, roadCoords.z, 0)
			and #(playerCoords - roadCoords) > 30.0
			and #(playerCoords - roadCoords) < Config.Taxi.SpawnRadius
			and not IsAnyVehicleNearPoint(roadCoords.x, roadCoords.y, roadCoords.z, 5.0) then
				return { coords = roadCoords, heading = heading }
			end
		end
	end
	local fb = FallbackToNearbyRoad(playerCoords)
	if fb and #(playerCoords - fb) > 30.0 then
		return { coords = fb, heading = GetEntityHeading(PlayerPedId()) }
	end
	return nil
end

--== Cleanup ==
function CleanupTaxi()
	if taxiBlip then RemoveBlip(taxiBlip) end
	if destinationBlip then SetBlipRoute(destinationBlip, false) RemoveBlip(destinationBlip) end
	if taxiDriver and DoesEntityExist(taxiDriver) and activeTaxi and DoesEntityExist(activeTaxi) then
		if IsPedInVehicle(taxiDriver, activeTaxi, false) then TaskLeaveVehicle(taxiDriver, activeTaxi, 0) Wait(300) end
	end
	if taxiDriver then DeletePed(taxiDriver) end
	if activeTaxi then DeleteVehicle(activeTaxi) end
	taxiBlip, destinationBlip, taxiDriver, activeTaxi = nil, nil, nil, nil
	isInTaxi, tripStarted, awaitingDestination = false, false, false
	tripDistance, tripCost, stuckCounter = 0, 0, 0
	lastPosition, lastWaypointCoords, pickupLocation = nil, nil, nil
	hasShownDestinationMessage = false
	taxiSpawnTime, lastTeleportTime = 0, 0
	pcall(HideTaxiTextUI)
end

--== Spawn Taxi ==
local function SpawnTaxi(spawnPoint)
	local model = Config.Taxi.Models[math.random(#Config.Taxi.Models)]
	local mHash = GetHashKey(model)
	RequestModel(mHash) while not HasModelLoaded(mHash) do Wait(10) end
	activeTaxi = CreateVehicle(mHash, spawnPoint.coords.x, spawnPoint.coords.y, spawnPoint.coords.z, spawnPoint.heading, true, true)
	SetModelAsNoLongerNeeded(mHash)
	SetVehicleNumberPlateText(activeTaxi, GeneratePlate())
	SetVehicleOnGroundProperly(activeTaxi)
	SetVehicleEngineOn(activeTaxi, true, true, false)
	SetVehicleDoorsLocked(activeTaxi, 0)

	local driverModel = Config.Taxi.DriverModels[math.random(#Config.Taxi.DriverModels)]
	local dHash = GetHashKey(driverModel)
	RequestModel(dHash) while not HasModelLoaded(dHash) do Wait(10) end
	taxiDriver = CreatePedInsideVehicle(activeTaxi, 26, dHash, -1, true, true)
	SetModelAsNoLongerNeeded(dHash)
	SetBlockingOfNonTemporaryEvents(taxiDriver, true)

	if Config.Blips.ShowTaxiBlip then
		taxiBlip = AddBlipForEntity(activeTaxi)
		SetBlipSprite(taxiBlip, Config.Blips.TaxiBlip.Sprite)
		SetBlipColour(taxiBlip, Config.Blips.TaxiBlip.Color)
		SetBlipScale(taxiBlip, Config.Blips.TaxiBlip.Scale)
		BeginTextCommandSetBlipName("STRING")
		AddTextComponentString(Config.Blips.TaxiBlip.Label)
		EndTextCommandSetBlipName(taxiBlip)
	end

	local playerCoords = GetEntityCoords(PlayerPedId())
	TaskVehicleDriveToCoordLongrange(taxiDriver, activeTaxi, playerCoords.x, playerCoords.y, playerCoords.z, Config.Taxi.MaxSpeed, Config.Taxi.DrivingStyle, 10.0)
	taxiSpawnTime = GetGameTimer()
	return true
end

--== Command: /autotaxi ==
RegisterCommand("autotaxi", function()
	if cooldownTime > GetGameTimer() then
		local remain = math.ceil((cooldownTime - GetGameTimer()) / 1000)
		Bridge.Notify(nil, "Auto Taxi", _L("notifications.on_cooldown", remain), "error")
		return
	end
	if activeTaxi and DoesEntityExist(activeTaxi) then
		Bridge.Notify(nil, "Auto Taxi", _L("notifications.already_have_taxi"), "error")
		return
	end

	cooldownTime = GetGameTimer() + (Config.Cooldown.CommandCooldown * 1000)
	lib.callback("anox-autotaxi:server:requestTaxi", false, function(canSpawn)
		if not canSpawn then
			Bridge.Notify(nil, "Auto Taxi", _L("notifications.max_taxis_reached"), "error")
			return
		end

		local playerCoords = GetEntityCoords(PlayerPedId())
		if IsInBlacklistedArea(playerCoords) then
			Bridge.Notify(nil, "Auto Taxi", _L("notifications.cannot_call_here"), "error")
			lib.callback("anox-autotaxi:server:taxiFailed", false, function() end)
			return
		end

		local spawn = FindSafeSpawnPoint(playerCoords)
		if not spawn then
			Bridge.Notify(nil, "Auto Taxi", _L("notifications.no_spawn_location"), "error")
			lib.callback("anox-autotaxi:server:taxiFailed", false, function() end)
			return
		end

		if SpawnTaxi(spawn) then
			Bridge.Notify(nil, "Auto Taxi", _L("notifications.taxi_called"), "success")
			awaitingDestination = true
			pickupLocation = playerCoords

			-- 🕒 Nếu người chơi không lên xe => taxi rời đi rồi xoá
			CreateThread(function()
				local arrived, arrivalTime = false, 0
				while activeTaxi and DoesEntityExist(activeTaxi) and not isInTaxi do
					Wait(1000)
					local taxiCoords = GetEntityCoords(activeTaxi)
					local dist = #(playerCoords - taxiCoords)

					if not arrived and dist < 20.0 then
						arrived, arrivalTime = true, GetGameTimer()
						Bridge.Notify(nil, "Auto Taxi", _L("notifications.taxi_arrived"), "success")
					end

					if arrived and not isInTaxi then
						local elapsed = GetGameTimer() - arrivalTime
						if elapsed >= (Config.Taxi.DespawnTimeout or 60000) then
							Bridge.Notify(nil, "Auto Taxi", _L("notifications.taxi_left_due_to_inactivity"), "warning")
							if taxiDriver and DoesEntityExist(taxiDriver) then
								local away = (GetEntityCoords(activeTaxi) - playerCoords)
								local dir = away / #away
								local target = GetEntityCoords(activeTaxi) + dir * 100.0
								TaskVehicleDriveToCoordLongrange(taxiDriver, activeTaxi, target.x, target.y, target.z, 25.0, Config.Taxi.DrivingStyle, 5.0)
							end
							Wait(5000) -- để taxi rời đi rồi mới xoá
							CleanupTaxi()
							break
						end
					end
				end
			end)
		else
			Bridge.Notify(nil, "Auto Taxi", _L("notifications.failed_to_spawn"), "error")
			lib.callback("anox-autotaxi:server:taxiFailed", false, function() end)
		end
	end)
end, false)

--== Command: /canceltaxi ==
RegisterCommand("canceltaxi", function()
	if activeTaxi and DoesEntityExist(activeTaxi) then
		if tripStarted then
			Bridge.Notify(nil, "Auto Taxi", _L("notifications.cannot_cancel_during_trip"), "error")
		else
			Bridge.Notify(nil, "Auto Taxi", _L("notifications.taxi_cancelled"), "info")
			cooldownTime = GetGameTimer() + (Config.Cooldown.CancelCooldown * 1000)
			lib.callback("anox-autotaxi:server:cancelTaxi", false, function() end)
			CleanupTaxi()
		end
	end
end, false)

--== Cleanup on stop ==
AddEventHandler("onResourceStop", function(res)
	if GetCurrentResourceName() == res then CleanupTaxi() end
end)

AddEventHandler("onResourceStart", function(res)
	if GetCurrentResourceName() == res then HideTaxiTextUI() end
end)

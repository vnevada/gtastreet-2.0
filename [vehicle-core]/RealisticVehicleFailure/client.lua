local v = exports.core_function

------------------------------------------
--	iEnsomatic RealisticVehicleFailure  --
------------------------------------------
--
--	Created by Jens Sandalgaard
--      FIXED by Hyperz#0001 ( https://github.com/Itz-Hyperz/RealisticVehicleFailure-FIXED )
--
--	This work is licensed under a Creative Commons Attribution-ShareAlike 4.0 International License.
--
--	https://github.com/iEns/RealisticVehicleFailure
--


local pedInSameVehicleLast=false
local vehicle
local lastVehicle
local vehicleClass
local fCollisionDamageMult = 0.0
local fDeformationDamageMult = 0.0
local fEngineDamageMult = 0.0
local fBrakeForce = 1.0
local isBrakingForward = false
local isBrakingReverse = false

local healthEngineLast = 1000.0
local healthEngineCurrent = 1000.0
local healthEngineNew = 1000.0
local healthEngineDelta = 0.0
local healthEngineDeltaScaled = 0.0

local healthBodyLast = 1000.0
local healthBodyCurrent = 1000.0
local healthBodyNew = 1000.0
local healthBodyDelta = 0.0
local healthBodyDeltaScaled = 0.0

local healthPetrolTankLast = 1000.0
local healthPetrolTankCurrent = 1000.0
local healthPetrolTankNew = 1000.0
local healthPetrolTankDelta = 0.0
local healthPetrolTankDeltaScaled = 0.0
local tireBurstLuckyNumber

math.randomseed(GetGameTimer());

local tireBurstMaxNumber = cfg.randomTireBurstInterval * 1200; 												-- the tire burst lottery runs roughly 1200 times per minute
if cfg.randomTireBurstInterval ~= 0 then tireBurstLuckyNumber = math.random(tireBurstMaxNumber) end			-- If we hit this number again randomly, a tire will burst.

local fixMessagePos = math.random(repairCfg.fixMessageCount)
local noFixMessagePos = math.random(repairCfg.noFixMessageCount)

-- Display blips on map
Citizen.CreateThread(function()
	if (cfg.displayBlips == true) then
		for _, item in pairs(repairCfg.mechanics) do
			item.blip = AddBlipForCoord(item.x, item.y, item.z)
			SetBlipSprite(item.blip, item.id)
			SetBlipAsShortRange(item.blip, true)
			BeginTextCommandSetBlipName("STRING")
			AddTextComponentString(item.name)
			EndTextCommandSetBlipName(item.blip)
		end
	end
end)

local function notification(msg)
	SetNotificationTextEntry("STRING")
	AddTextComponentString(msg)
	DrawNotification(false, false)
end

local function isPedDrivingAVehicle()
	local ped = PlayerPedId()
	vehicle = GetVehiclePedIsIn(ped, false)
	if IsPedInAnyVehicle(ped, false) then
		-- Check if ped is in driver seat
		if GetPedInVehicleSeat(vehicle, -1) == ped then
			local class = GetVehicleClass(vehicle)
			-- We don't want planes, helicopters, bicycles and trains
			if class ~= 15 and class ~= 16 and class ~=21 and class ~=13 then
				return true
			end
		end
	end
	return false
end

local function IsNearMechanic()
	local ped = PlayerPedId()
	local pedLocation = GetEntityCoords(ped, 0)
	for _, item in pairs(repairCfg.mechanics) do
		local distance = GetDistanceBetweenCoords(item.x, item.y, item.z,  pedLocation["x"], pedLocation["y"], pedLocation["z"], true)
		if distance <= item.r then
			return true
		end
	end
end

local function fscale(inputValue, originalMin, originalMax, newBegin, newEnd, curve)
	local OriginalRange = 0.0
	local NewRange = 0.0
	local zeroRefCurVal = 0.0
	local normalizedCurVal = 0.0
	local rangedValue = 0.0
	local invFlag = 0

	if (curve > 10.0) then curve = 10.0 end
	if (curve < -10.0) then curve = -10.0 end

	curve = (curve * -.1)
	curve = 10.0 ^ curve

	if (inputValue < originalMin) then
	  inputValue = originalMin
	end
	if inputValue > originalMax then
	  inputValue = originalMax
	end

	OriginalRange = originalMax - originalMin

	if (newEnd > newBegin) then
		NewRange = newEnd - newBegin
	else
	  NewRange = newBegin - newEnd
	  invFlag = 1
	end

	zeroRefCurVal = inputValue - originalMin
	normalizedCurVal  =  zeroRefCurVal / OriginalRange

	if (originalMin > originalMax ) then
	  return 0
	end

	if (invFlag == 0) then
		rangedValue =  ((normalizedCurVal ^ curve) * NewRange) + newBegin
	else
		rangedValue =  newBegin - ((normalizedCurVal ^ curve) * NewRange)
	end

	return rangedValue
end

local function tireBurstLottery()
	local tireBurstNumber = math.random(tireBurstMaxNumber)
	if tireBurstNumber == tireBurstLuckyNumber then
		-- We won the lottery, lets burst a tire.
		if GetVehicleTyresCanBurst(vehicle) == false then return end
		local numWheels = GetVehicleNumberOfWheels(vehicle)
		local affectedTire
		if numWheels == 2 then
			affectedTire = (math.random(2)-1)*4		-- wheel 0 or 4
		elseif numWheels == 4 then
			affectedTire = (math.random(4)-1)
			if affectedTire > 1 then affectedTire = affectedTire + 2 end	-- 0, 1, 4, 5
		elseif numWheels == 6 then
			affectedTire = (math.random(6)-1)
		else
			affectedTire = 0
		end
		SetVehicleTyreBurst(vehicle, affectedTire, false, 1000.0)
		tireBurstLuckyNumber = math.random(tireBurstMaxNumber)			-- Select a new number to hit, just in case some numbers occur more often than others
	end
end

function Draw3DText(coords, text)
    SetTextColour(95, 123, 153, 255)
    SetTextScale(0.4, 0.3)
    SetTextFont(8)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName('<font face="Roboto">'..text..'</font>')
    SetDrawOrigin(coords.x, coords.y, coords.z+0.4, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

local serverHour = nil

Citizen.CreateThread(function()
	while true do
		serverHour = lib.callback.await('RealisticVehicleFailure:client:GetTime')
		Wait(30000)
	end
end)

-- ========== REPAIR USING ox_target (IndicatorDot + SphereZone) ==========

-- Mỗi entry: { dotId = "string", zoneId = number }
local repairCitizen = {}
local repairPolice  = {}
local repairMedic   = {}

local function removePairs(list)
    for i = 1, #list do
        local pair = list[i]
        if pair then
            if pair.dotId  then pcall(function() exports.ox_target:RemoveIndicatorDot(pair.dotId) end) end
            if pair.zoneId then pcall(function() exports.ox_target:removeZone(pair.zoneId) end) end
            list[i] = nil
        end
    end
end

-- Tạo ID ổn định từ toạ độ (để tránh trùng/khó gỡ)
local function makeStableId(prefix, kind, coords)
    return (("%s_%s_%.2f_%.2f_%.2f"):format(prefix, kind, coords.x, coords.y, coords.z)):gsub("%-","_")
end

--- Tạo 1 điểm sửa xe: DOT (hiển thị) + ZONE (target)
--- @param coords vector3
--- @param prompt string
--- @param kind "citizen" | "faction"
local function createRepairPoint(coords, prompt, kind)
    local idBase = makeStableId("repair", kind, coords)

    -- 1) DOT hiển thị (nếu đã tồn tại ID này thì remove trước cho chắc)
    pcall(function() exports.ox_target:RemoveIndicatorDot(idBase) end)
    exports.ox_target:AddIndicatorDot(idBase, coords, {
        distance = 3.0,  -- tầm mà eye nhìn thấy dot
        zOffset  = 0.55, -- nâng chấm cho dễ thấy
    })

    -- 2) ZONE target (ẩn sprite vì đã có dot)
    local zoneId = exports.ox_target:addSphereZone({
        coords      = coords,
        radius      = 2.2,     -- vùng bắt target; hơi rộng để eye dễ “đá”
        debug       = false,
        drawSprite  = false,
        showRadius  = false,
        zOffset     = 0.55,
        options     = {
            {
                name     = idBase .. ":repair",
                icon     = "fa-solid fa-wrench",
                label    = prompt,
                distance = 2.8,   -- tầm để option hiện khi eye bám
                -- Nếu muốn chặn khi đang ngồi trong xe thì bật đoạn sau:
                -- canInteract = function()
                --     return not IsPedInAnyVehicle(PlayerPedId(), false)
                -- end,
                onSelect = function()
                    TriggerEvent("RealisticVehicleFailure:client:StartRepair", kind)
                end
            }
        }
    })

    return { dotId = idBase, zoneId = zoneId }
end

-- ========== Citizen ==========
local function buildCitizen()
    removePairs(repairCitizen)
    if not repairCfg or not repairCfg.mechanics then return end
    local prompt = "Bấm để sửa xe ($300/lần sửa chữa)"
    for _, item in pairs(repairCfg.mechanics) do
        local coords = vector3(item.x, item.y, item.z)
        repairCitizen[#repairCitizen+1] = createRepairPoint(coords, prompt, "citizen")
    end
end

-- ========== Police ==========
local policeCoords = {
    vector3(477.77, -1035.61, 20.00),
    vector3(446.864, -985.005, 43.691)
}
local function buildPolice()
    removePairs(repairPolice)
    local prompt = "Bấm để sửa xe ($300/lần sửa chữa)"
    for i = 1, #policeCoords do
        repairPolice[#repairPolice+1] = createRepairPoint(policeCoords[i], prompt, "faction")
    end
end

-- ========== Medic ==========
local medicCoords = {
    vector3(249.074, -1403.470, 30.587),
}
local function buildMedic()
    removePairs(repairMedic)
    local prompt = "Bấm để sửa xe ($300/lần sửa chữa)"
    for i = 1, #medicCoords do
        repairMedic[#repairMedic+1] = createRepairPoint(medicCoords[i], prompt, "faction")
    end
end

-- ========== Khởi tạo + theo dõi faction ==========
CreateThread(function()
    Wait(500) -- chờ exports sẵn sàng

    -- Citizen luôn có
    buildCitizen()

    -- Theo dõi factionCategory để build điểm phù hợp
    local lastFaction = nil
    while true do
        local fac = LocalPlayer.state and LocalPlayer.state.factionCategory or nil
        if fac ~= lastFaction then
            removePairs(repairPolice)
            removePairs(repairMedic)

            if fac == "police" then
                buildPolice()
            elseif fac == "medic" then
                buildMedic()
            end
            lastFaction = fac
        end
        Wait(1000)
    end
end)

-- ========== Cleanup khi resource stop ==========
AddEventHandler("onResourceStop", function(res)
    if res ~= GetCurrentResourceName() then return end
    removePairs(repairCitizen)
    removePairs(reairPolice)  -- typo? giữ đúng:
    removePairs(repairPolice)
    removePairs(repairMedic)
end)


RegisterNetEvent('RealisticVehicleFailure:client:StartRepair', function(type)
	local playerId = GetPlayerServerId(PlayerId())
    local vehicleId = GetVehiclePedIsIn(PlayerPedId(), false)
	local dirtLevel = exports.vehicleDirt:GetDirtLevel(vehicleId)

    if vehicleId == 0 then return v:SendErrorMessage(playerId, 'Bạn ~r~không ngồi~w~ trên phương tiện nào cả.') end
	if exports.ox_inventory:GetItemCount('money') < 300 then return v:SendErrorMessage(GetPlayerServerId(PlayerId()), 'Bạn ~r~không có đủ $300~w~ để sửa xe.') end

	if Entity(vehicleId).state.RepairVehicle == true then
		return v:SendErrorMessage(playerId, 'Phương tiện này ~r~đang được sửa chữa~w~.')
	end

	SetVehicleEngineOn(vehicleId, false, true, false)
    Entity(vehicleId).state:set('Engine', false, true)

	TriggerServerEvent('RealisticVehicleFailure:server:RemoveMoney', playerId, 300)
	-- Entity(vehicleId).state:set('RepairVehicle', true, true)
	-- Entity(vehicleId).state:set('RepairTimeleft', 60, true)
	-- v:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255, ('~y~[Vehicle Repair]~s~ Tiến hành sửa chữa phương tiện: ~y~%s~s~ trong ~y~60 giây~s~.'):format(GetVehicleNumberPlateText(vehicleId)))
	-- Wait(1000)
	-- v:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255, '~y~[Vehicle Repair]~s~ Bạn có thể xuống xe nhưng không được phép di chuyển phương tiện ra khỏi khu vực này.')
	SetVehicleUndriveable(vehicleId,false)
	SetVehicleFixed(vehicleId)
	
	print(dirtLevel)
	exports.vehicleDirt:GetDirtLevel(vehicleId, dirtLevel)

	SetVehicleBodyHealth(vehicleId, 1000.0)
	SetVehicleEngineHealth(vehicleId, 1000.0)
	SetVehiclePetrolTankHealth(vehicleId, 1000.0)

	healthBodyLast = 1000.0
	healthEngineLast = 1000.0
	healthPetrolTankLast = 1000.0
	
	SetVehicleEngineOn(vehicleId, true, false)
    Entity(vehicleId).state:set('Engine', true, true)

	if type == 'faction' then
		Entity(vehicleId).state:set('fuel', 100, true)
	end

	Entity(vehicleId).state:set('RepairVehicle', false, true)
	Entity(vehicleId).state:set('RepairTimeleft', -1, true)
	if vehicleId == GetVehiclePedIsIn(PlayerPedId(), true) then
		return v:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255, ('~y~[Vehicle Repair]~s~ Sửa chữa ~g~thành công~s~ phương tiện ~y~%s~s~.'):format(plate))
	end
end)

function Draw2DText(content, font, x, y, align)
    SetTextJustification(align)
    SetTextFont(font)
    SetTextScale(0.5, 0.5)
    SetTextColour(255, 255, 255, 255)
    SetTextEntry("STRING")
    SetTextDropShadow(0, 0, 0, 0,255)
    SetTextDropShadow()
    SetTextEdge(4, 0, 0, 0, 255)
    SetTextOutline()
    AddTextComponentString(content)
    DrawText(x, y)
end

RegisterNetEvent('RealisticVehicleFailure:client:CompleteRepair', function(plate, type)
	if type then
		for i, vehicle in pairs(ESX.Game.GetVehicles()) do
			if GetVehicleNumberPlateText(vehicle) == plate then
				SetVehicleUndriveable(vehicle,false)
				SetVehicleFixed(vehicle)
				healthBodyLast=1000.0
				healthEngineLast=1000.0
				healthPetrolTankLast=1000.0
				SetVehicleEngineOn(vehicle, true, false)

				Entity(vehicle).state:set('RepairVehicle', false, true)
				Entity(vehicle).state:set('RepairTimeleft', -1, true)
				if vehicle == GetVehiclePedIsIn(PlayerPedId(), true) then
					return v:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255, ('~y~[Vehicle Repair]~s~ Sửa chữa ~g~thành công~s~ phương tiện ~y~%s~s~.'):format(plate))
				end
				return
			end
		end
	else
		for i, vehicle in pairs(ESX.Game.GetVehicles()) do
			if GetVehicleNumberPlateText(vehicle) == plate then
				Entity(vehicle).state:set('RepairVehicle', false, true)
				Entity(vehicle).state:set('RepairTimeleft', -1, true)
				if vehicle == GetVehiclePedIsIn(PlayerPedId(), true) then
					return v:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255, ('~y~[Vehicle Repair]~s~ Sửa chữa ~r~thất bại~s~ vì phương tiện  ~y~%s~s~ đã ra khỏi khu vực sửa xe.'):format(plate))
				end
				return
			end
		end
	end
end)


RegisterNetEvent('iens:repair')
AddEventHandler('iens:repair', function()
	if exports.ox_inventory:GetItemCount('money') < 300 then return v:SendErrorMessage(GetPlayerServerId(PlayerId()), 'Bạn ~r~không có đủ $300~w~ để sửa xe.') end

	if isPedDrivingAVehicle() then
		local ped = PlayerPedId()
		vehicle = GetVehiclePedIsIn(ped, false)
		if IsNearMechanic() then
			notification("~y~Dang kiem tra tinh trang phuong tien, vui long khong di chuyen ra khoi khu vuc nay")
			Citizen.SetTimeout(cfg.repairTimeoutMS, function()
				if IsNearMechanic() then
					SetVehicleUndriveable(vehicle,false)
					SetVehicleFixed(vehicle)
					healthBodyLast=1000.0
					healthEngineLast=1000.0
					healthPetrolTankLast=1000.0
					SetVehicleEngineOn(vehicle, true, false )
					TriggerServerEvent('RealisticVehicleFailure:server:RemoveMoney', GetPlayerServerId(PlayerId()), 300)
					notification("~g~Phuong tien cua ban da duoc sua toan bo")
				else
					notification("~r~Phuong tien cua ban khong duoc sua chua vi ban da di chuyen ra kho ikhu vuc.")
				end
			end)
			return
		end
		if GetVehicleEngineHealth(vehicle) < cfg.cascadingFailureThreshold + 5 then
			if GetVehicleOilLevel(vehicle) > 0 then
				SetVehicleUndriveable(vehicle,false)
				SetVehicleEngineHealth(vehicle, cfg.cascadingFailureThreshold + 5)
				SetVehiclePetrolTankHealth(vehicle, 750.0)
				healthEngineLast=cfg.cascadingFailureThreshold +5
				healthPetrolTankLast=750.0
				SetVehicleEngineOn(vehicle, true, false )
				SetVehicleOilLevel(vehicle,(GetVehicleOilLevel(vehicle)/3)-0.5)
				notification("~g~" .. repairCfg.fixMessages[fixMessagePos] .. ", now get to a mechanic!")
				fixMessagePos = fixMessagePos + 1
				if fixMessagePos > repairCfg.fixMessageCount then fixMessagePos = 1 end
			else
				notification("~r~Your vehicle was too badly damaged. Unable to repair!")
			end
		else
			notification("~y~" .. repairCfg.noFixMessages[noFixMessagePos] )
			noFixMessagePos = noFixMessagePos + 1
			if noFixMessagePos > repairCfg.noFixMessageCount then noFixMessagePos = 1 end
		end
	else
		notification("~y~You must be in a vehicle to be able to repair it")
	end
end)

if cfg.torqueMultiplierEnabled or cfg.preventVehicleFlip or cfg.limpMode then
	Citizen.CreateThread(function()
		while true do
			local veh = GetVehiclePedIsIn(PlayerPedId(), false)
			local Sleep = 10000
			if cfg.torqueMultiplierEnabled or cfg.sundayDriver or cfg.limpMode then
				if pedInSameVehicleLast then
					local factor = 1.0
					if cfg.torqueMultiplierEnabled and healthEngineNew < 900 then
						factor = (healthEngineNew+200.0) / 1100
					end
					if cfg.sundayDriver and GetVehicleClass(vehicle) ~= 14 then -- Not for boats
						local accelerator = GetControlValue(2,71)
						local brake = GetControlValue(2,72)
						local speed = GetEntitySpeedVector(vehicle, true)['y']
						-- Change Braking force
						local brk = fBrakeForce
						if speed >= 1.0 then
							-- Going forward
							if accelerator > 127 then
								-- Forward and accelerating
								local acc = fscale(accelerator, 127.0, 254.0, 0.1, 1.0, 10.0-(cfg.sundayDriverAcceleratorCurve*2.0))
								factor = factor * acc
							end
							if brake > 127 then
								-- Forward and braking
								isBrakingForward = true
								brk = fscale(brake, 127.0, 254.0, 0.01, fBrakeForce, 10.0-(cfg.sundayDriverBrakeCurve*2.0))
							end
						elseif speed <= -1.0 then
							-- Going reverse
							if brake > 127 then
								-- Reversing and accelerating (using the brake)
								local rev = fscale(brake, 127.0, 254.0, 0.1, 1.0, 10.0-(cfg.sundayDriverAcceleratorCurve*2.0))
								factor = factor * rev
							end
							if accelerator > 127 then
								-- Reversing and braking (Using the accelerator)
								isBrakingReverse = true
								brk = fscale(accelerator, 127.0, 254.0, 0.01, fBrakeForce, 10.0-(cfg.sundayDriverBrakeCurve*2.0))
							end
						else
							-- Stopped or almost stopped or sliding sideways
							local entitySpeed = GetEntitySpeed(vehicle)
							if entitySpeed < 1 then
								-- Not sliding sideways
								if isBrakingForward == true then
									--Stopped or going slightly forward while braking
									DisableControlAction(2,72,true) -- Disable Brake until user lets go of brake
									SetVehicleForwardSpeed(vehicle,speed*0.98)
									SetVehicleBrakeLights(vehicle,true)
								end
								if isBrakingReverse == true then
									--Stopped or going slightly in reverse while braking
									DisableControlAction(2,71,true) -- Disable reverse Brake until user lets go of reverse brake (Accelerator)
									SetVehicleForwardSpeed(vehicle,speed*0.98)
									SetVehicleBrakeLights(vehicle,true)
								end
								if isBrakingForward == true and GetDisabledControlNormal(2,72) == 0 then
									-- We let go of the brake
									isBrakingForward=false
								end
								if isBrakingReverse == true and GetDisabledControlNormal(2,71) == 0 then
									-- We let go of the reverse brake (Accelerator)
									isBrakingReverse=false
								end
							end
						end
						if brk > fBrakeForce - 0.02 then brk = fBrakeForce end -- Make sure we can brake max.
						SetVehicleHandlingFloat(vehicle, 'CHandlingData', 'fBrakeForce', brk)  -- Set new Brake Force multiplier
					end
					if cfg.limpMode == true and healthEngineNew < cfg.engineSafeGuard + 5 then
						factor = cfg.limpModeMultiplier
					end
					SetVehicleEngineTorqueMultiplier(vehicle, factor)
					Sleep = 10
				end
			end
			if cfg.preventVehicleFlip then
				local roll = GetEntityRoll(vehicle)
				if (roll > 75.0 or roll < -75.0) and GetEntitySpeed(vehicle) < 2 then
					DisableControlAction(2,59,true) -- Disable left/right
					DisableControlAction(2,60,true) -- Disable up/down
					Sleep = 5
				end
			end
			Wait(Sleep)
		end
	end)
end

Citizen.CreateThread(function()
	while true do
		Citizen.Wait(50)
		local ped = PlayerPedId()
		if isPedDrivingAVehicle() then
			vehicle = GetVehiclePedIsIn(ped, false)
			vehicleClass = GetVehicleClass(vehicle)
			healthEngineCurrent = GetVehicleEngineHealth(vehicle)
			if healthEngineCurrent == 1000 then healthEngineLast = 1000.0 end
			healthEngineNew = healthEngineCurrent
			healthEngineDelta = healthEngineLast - healthEngineCurrent
			healthEngineDeltaScaled = healthEngineDelta * cfg.damageFactorEngine * cfg.classDamageMultiplier[vehicleClass]

			healthBodyCurrent = GetVehicleBodyHealth(vehicle)
			if healthBodyCurrent == 1000 then healthBodyLast = 1000.0 end
			healthBodyNew = healthBodyCurrent
			healthBodyDelta = healthBodyLast - healthBodyCurrent
			healthBodyDeltaScaled = healthBodyDelta * cfg.damageFactorBody * cfg.classDamageMultiplier[vehicleClass]

			healthPetrolTankCurrent = GetVehiclePetrolTankHealth(vehicle)
			if cfg.compatibilityMode and healthPetrolTankCurrent < 1 then
				--	SetVehiclePetrolTankHealth(vehicle, healthPetrolTankLast)
				--	healthPetrolTankCurrent = healthPetrolTankLast
				healthPetrolTankLast = healthPetrolTankCurrent
			end
			if healthPetrolTankCurrent == 1000 then healthPetrolTankLast = 1000.0 end
			healthPetrolTankNew = healthPetrolTankCurrent
			healthPetrolTankDelta = healthPetrolTankLast-healthPetrolTankCurrent
			healthPetrolTankDeltaScaled = healthPetrolTankDelta * cfg.damageFactorPetrolTank * cfg.classDamageMultiplier[vehicleClass]

			if healthEngineCurrent > cfg.engineSafeGuard+1 then
				SetVehicleUndriveable(vehicle,false)
			end

			if healthEngineCurrent <= cfg.engineSafeGuard+1 and cfg.limpMode == false then
				SetVehicleUndriveable(vehicle,true)
			end

			-- If ped spawned a new vehicle while in a vehicle or teleported from one vehicle to another, handle as if we just entered the car
			if vehicle ~= lastVehicle then
				pedInSameVehicleLast = false
			end

			if pedInSameVehicleLast == true then
				-- Damage happened while in the car = can be multiplied

				-- Only do calculations if any damage is present on the car. Prevents weird behavior when fixing using trainer or other script
				if healthEngineCurrent ~= 1000.0 or healthBodyCurrent ~= 1000.0 or healthPetrolTankCurrent ~= 1000.0 then

					-- Combine the delta values (Get the largest of the three)
					local healthEngineCombinedDelta = math.max(healthEngineDeltaScaled, healthBodyDeltaScaled, healthPetrolTankDeltaScaled)

					-- If huge damage, scale back a bit
					if healthEngineCombinedDelta > (healthEngineCurrent - cfg.engineSafeGuard) then
						healthEngineCombinedDelta = healthEngineCombinedDelta * 0.7
					end

					-- If complete damage, but not catastrophic (ie. explosion territory) pull back a bit, to give a couple of seconds og engine runtime before dying
					if healthEngineCombinedDelta > healthEngineCurrent then
						healthEngineCombinedDelta = healthEngineCurrent - (cfg.cascadingFailureThreshold / 5)
					end


					------- Calculate new value

					healthEngineNew = healthEngineLast - healthEngineCombinedDelta


					------- Sanity Check on new values and further manipulations

					-- If somewhat damaged, slowly degrade until slightly before cascading failure sets in, then stop

					if healthEngineNew > (cfg.cascadingFailureThreshold + 5) and healthEngineNew < cfg.degradingFailureThreshold then
						healthEngineNew = healthEngineNew-(0.038 * cfg.degradingHealthSpeedFactor)
					end

					-- If Damage is near catastrophic, cascade the failure
					if healthEngineNew < cfg.cascadingFailureThreshold then
						healthEngineNew = healthEngineNew-(0.1 * cfg.cascadingFailureSpeedFactor)
					end

					-- Prevent Engine going to or below zero. Ensures you can reenter a damaged car.
					if healthEngineNew < cfg.engineSafeGuard then
						healthEngineNew = cfg.engineSafeGuard
					end

					-- Prevent Explosions
					if cfg.compatibilityMode == false and healthPetrolTankCurrent < 750 then
						healthPetrolTankNew = 750.0
					end

					-- Prevent negative body damage.
					if healthBodyNew < 0  then
						healthBodyNew = 0.0
					end
				end
			else
				-- Just got in the vehicle. Damage can not be multiplied this round
				-- Set vehicle handling data
				fDeformationDamageMult = GetVehicleHandlingFloat(vehicle, 'CHandlingData', 'fDeformationDamageMult')
				fBrakeForce = GetVehicleHandlingFloat(vehicle, 'CHandlingData', 'fBrakeForce')
				local newFDeformationDamageMult = fDeformationDamageMult ^ cfg.deformationExponent	-- Pull the handling file value closer to 1
				if cfg.deformationMultiplier ~= -1 then SetVehicleHandlingFloat(vehicle, 'CHandlingData', 'fDeformationDamageMult', newFDeformationDamageMult * cfg.deformationMultiplier) end  -- Multiply by our factor
				if cfg.weaponsDamageMultiplier ~= -1 then SetVehicleHandlingFloat(vehicle, 'CHandlingData', 'fWeaponDamageMult', cfg.weaponsDamageMultiplier/cfg.damageFactorBody) end -- Set weaponsDamageMultiplier and compensate for damageFactorBody

				--Get the CollisionDamageMultiplier
				fCollisionDamageMult = GetVehicleHandlingFloat(vehicle, 'CHandlingData', 'fCollisionDamageMult')
				--Modify it by pulling all number a towards 1.0
				local newFCollisionDamageMultiplier = fCollisionDamageMult ^ cfg.collisionDamageExponent	-- Pull the handling file value closer to 1
				SetVehicleHandlingFloat(vehicle, 'CHandlingData', 'fCollisionDamageMult', newFCollisionDamageMultiplier)

				--Get the EngineDamageMultiplier
				fEngineDamageMult = GetVehicleHandlingFloat(vehicle, 'CHandlingData', 'fEngineDamageMult')
				--Modify it by pulling all number a towards 1.0
				local newFEngineDamageMult = fEngineDamageMult ^ cfg.engineDamageExponent	-- Pull the handling file value closer to 1
				SetVehicleHandlingFloat(vehicle, 'CHandlingData', 'fEngineDamageMult', newFEngineDamageMult)

				-- If body damage catastrophic, reset somewhat so we can get new damage to multiply
				if healthBodyCurrent < cfg.cascadingFailureThreshold then
					healthBodyNew = cfg.cascadingFailureThreshold
				end
				pedInSameVehicleLast = true
			end

			-- set the actual new values
			if healthEngineNew ~= healthEngineCurrent then
				SetVehicleEngineHealth(vehicle, healthEngineNew)
			end
			if healthBodyNew ~= healthBodyCurrent then SetVehicleBodyHealth(vehicle, healthBodyNew) end
			if healthPetrolTankNew ~= healthPetrolTankCurrent then SetVehiclePetrolTankHealth(vehicle, healthPetrolTankNew) end

			-- Store current values, so we can calculate delta next time around
			healthEngineLast = healthEngineNew
			healthBodyLast = healthBodyNew
			healthPetrolTankLast = healthPetrolTankNew
			lastVehicle=vehicle
			if cfg.randomTireBurstInterval ~= 0 and GetEntitySpeed(vehicle) > 10 then tireBurstLottery() end
		else
			if pedInSameVehicleLast == true then
				-- We just got out of the vehicle
				lastVehicle = GetVehiclePedIsIn(ped, true)				
				if cfg.deformationMultiplier ~= -1 then SetVehicleHandlingFloat(lastVehicle, 'CHandlingData', 'fDeformationDamageMult', fDeformationDamageMult) end -- Restore deformation multiplier
				SetVehicleHandlingFloat(lastVehicle, 'CHandlingData', 'fBrakeForce', fBrakeForce)  -- Restore Brake Force multiplier
				if cfg.weaponsDamageMultiplier ~= -1 then SetVehicleHandlingFloat(lastVehicle, 'CHandlingData', 'fWeaponDamageMult', cfg.weaponsDamageMultiplier) end	-- Since we are out of the vehicle, we should no longer compensate for bodyDamageFactor
				SetVehicleHandlingFloat(lastVehicle, 'CHandlingData', 'fCollisionDamageMult', fCollisionDamageMult) -- Restore the original CollisionDamageMultiplier
				SetVehicleHandlingFloat(lastVehicle, 'CHandlingData', 'fEngineDamageMult', fEngineDamageMult) -- Restore the original EngineDamageMultiplier
			end
			pedInSameVehicleLast = false
		end
	end
end)
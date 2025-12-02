local applyRecoil = { Pitch, Yaw }
local hashLast = nil
local CurrentPedGunSkill = CurrentPedGunSkill or 0

AddEventHandler('ox_inventory:currentWeapon', function(currentWeapon)
	if not currentWeapon or not currentWeapon.hash then
		TriggerServerEvent("weapon:changed", hashLast, 0, CurrentPedGunSkill)
		-- print('[ox_inventory:currentWeapon] not found hash')
		hashLast = 0
		return
	end
	
	local hashCurrent = currentWeapon.hash

	-- print(DumpTable(currentWeapon))
	if hashCurrent ~= hashLast then
		TriggerServerEvent("weapon:changed", hashLast, hashCurrent, CurrentPedGunSkill)

		hashLast = hashCurrent
	else
		-- CurrentPedGunSkill = CurrentPedGunSkill + 1
	end
end)

Citizen.CreateThread(function()
	while true do

		local ped = PlayerPedId()
		local hasWeapon, weaponHash = GetCurrentPedWeapon(ped, true)


		if not hasWeapon or weaponHash == `WEAPON_UNARMED` then
			Citizen.Wait(1500)
			-- print('no arm')
		elseif weaponHash == `WEAPON_G2CTX` then
			Citizen.Wait(3)
		else
			Citizen.Wait(1)
		end

		if IsPedDoingDriveby(ped) then
			if GetFollowVehicleCamViewMode() ~= 4 then
				SetFollowVehicleCamViewMode(4)
			end
		end


		if IsPedShooting(ped) then
			local weaponData = WeaponsByHash[weaponHash]
			local recoil = weaponData.recoil
			local veh = GetVehiclePedIsIn(ped, false)
			local MovementSpeed = math.ceil(GetEntitySpeed(ped))
            local skillPitch, skillYaw
			local pitch, yaw

			CurrentPedGunSkill = CurrentPedGunSkill + 1
			-- print('name: '.. weaponData.NameSec .. 'skill ' ..CurrentPedGunSkill)

			if MovementSpeed > 69 then
				MovementSpeed = 69
			end

			local spdPitch, spdYaw = calOnVehicleRecoil(MovementSpeed)


			if weaponData then
				
				local currentPitch 	= GetGameplayCamRelativePitch()
				local currentYaw 	= GetGameplayCamRelativeHeading()
				
                if veh == 0 then
					pitch 	= recoil.pitch + spdPitch
					yaw 	= (math.random() * 2 - 1) * recoil.yaw + spdYaw
					skillPitch, skillYaw = calSkillReduceRecoil(CurrentPedGunSkill, pitch, yaw)
                else
					pitch 	= recoil.vehiclePitch + spdPitch
					yaw 	= (math.random() * 2 - 1) * recoil.vehicleYaw + spdYaw
					skillPitch, skillYaw = calSkillReduceRecoil(CurrentPedGunSkill, pitch, yaw)
				end


				-- print(pitch.. ' ' .. yaw)

				applyRecoil.Pitch, applyRecoil.Yaw = calComponentRecoil(weaponHash, skillPitch, skillYaw)
                -- HandleCameraDistanceScale(ped)
				
				SetGameplayCamRelativePitch(currentPitch + pitch, 1.0)
				SetGameplayCamRelativeHeading(currentYaw + yaw)
				
				ShakeGameplayCam('SMALL_EXPLOSION_SHAKE', 0.03)				
			end
        end
	end
end)




-- RegisterCommand("givecomp", function(source, args)
--     local ped = PlayerPedId()
--     local weapon = GetSelectedPedWeapon(ped)

--     if not args[1] then
--         TriggerEvent('chat:addMessage', { args = { "[INFO]", "Usage: /givecomp <component>" } })
--         return
--     end

--     local compName = string.lower(args[1])
--     --local componentHash = componentMap[compName]

--     if weapon and weapon ~= `WEAPON_UNARMED` then

-- 		GiveWeaponComponentToPed(ped, weapon, compName)
-- 		TriggerEvent('chat:addMessage', {
-- 			args = { "[INFO]", "Added component: " .. compName .. " to your weapon!" }
-- 		})

--     else
--         TriggerEvent('chat:addMessage', {
--             args = { "[INFO]", "You don't have a weapon equipped." }
--         })
--     end
-- end, false)



function calOnVehicleRecoil(speed)
	
	local pitch = 1.8 * speed / 100
	local yaw 	= 1.8 * speed / 100

	return pitch, yaw
end



function HandleCameraDistanceScale(playerId)
    local camPos = GetGameplayCamCoord()
    local plyPos = GetEntityCoords(playerId)

    local cameraDistance = #(camPos - plyPos)
	local oldRecoil = applyRecoil.Pitch
    -- local scale = math.min(math.max(cameraDistance / 5.0, 1.0), 3.0)
	local scale = math.min(cameraDistance / 2.5, 7.0) 

    if GetVehiclePedIsIn(playerId, false) then
        applyRecoil.Pitch = applyRecoil.Pitch * scale

		TriggerEvent('chat:addMessage', {
			args = {
				string.format(
					'[HandleCameraDistanceScale] Dis %.2f scale ~g~%.2f Before ~r~%.2f After ~g~%.2f',
					cameraDistance, scale, oldRecoil, applyRecoil.Pitch
				)
			}
		})
    else
        applyRecoil.Pitch = applyRecoil.Pitch * 0.8 * scale

		TriggerEvent('chat:addMessage', {
			args = {
				string.format(
					'[HandleCameraDistanceScale] Dis %.2f  scale ~g~%.2f Before ~r~%.2f After ~g~%.2f',
					cameraDistance, scale, oldRecoil, applyRecoil.Pitch
				)
			}
		})
    end
end


function calSkillReduceRecoil(skill, pitch, yaw)
    local maxSkill = 10000
    local maxReduction = 0.25 -- 25% reduction

    -- clamp skill to 0..maxSkill
    skill = math.min(math.max(skill, 0), maxSkill)

    -- calculate reduction factor: 0 at 0 skill, maxReduction at maxSkill
    local reduction = (skill / maxSkill) * maxReduction
    local newPitch = pitch * (1 - reduction)
    local newYaw   = yaw   * (1 - reduction)

    return newPitch, newYaw
end


function calComponentRecoil(weaponHash, pitch, yaw)
    local beforePitch = pitch
	local beforeYaw = yaw
	local ped = PlayerPedId()
    local weaponData = WeaponsByHash[weaponHash]
    if not weaponData then return end

    local recoil = weaponData.recoil
    local comp = weaponData.components


    local pitchMult = 1.0
    local yawMult = 1.0


    if comp.grip and HasPedGotWeaponComponent(ped, weaponHash, comp.grip) then
        pitchMult = pitchMult * recoil.gripMultiplier
        yawMult = yawMult * recoil.gripMultiplier
    end


    if comp.suppressor and HasPedGotWeaponComponent(ped, weaponHash, comp.suppressor) then
        pitchMult = pitchMult * recoil.suppressorMultiplier
        yawMult = yawMult * recoil.suppressorMultiplier
    end

    pitch = pitch * pitchMult
    yaw   = yaw   * yawMult

	return pitch, yaw
end




RegisterNetEvent("weapon:returnSkill")
AddEventHandler("weapon:returnSkill", function(weapon, skill)
	print(("Got skill for %s: %d"):format(weapon, skill))
	CurrentPedGunSkill = skill
end)
local applyRecoil = { Pitch, Yaw }

local function calOnVehicleRecoil(speed)
	
	local pitch = 1.8 * speed / 100
	local yaw 	= 1.8 * speed / 100

	return pitch, yaw
end

local function HandleCameraDistanceScale(playerId)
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


local function calSkillReduceRecoil(skill, pitch, yaw)
    local maxSkill = 10000
    local maxReduction = 0.5 -- 50% reduction

    -- clamp skill to 0..maxSkill
    skill = math.min(math.max(skill, 0), maxSkill)

    -- calculate reduction factor: 0 at 0 skill, maxReduction at maxSkill
    local reduction = (skill / maxSkill) * maxReduction

    -- apply reduction
    local newPitch = pitch * (1 - reduction)
    local newYaw   = yaw   * (1 - reduction)

	TriggerEvent('chat:addMessage', {
        args = {
            string.format(
                '[calSkillReduceRecoil] Skill %d Pitch ~g~%.2f~s~ Yaw ~r~%.2f~s~ After P=%.2f, Y=%.2f)',
                skill, pitch, yaw, newPitch, newYaw)}})

    return newPitch, newYaw
end


local function calComponentRecoil(weaponHash, pitch, yaw)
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


    TriggerEvent('chat:addMessage', {
        args = {
            string.format(
                '[calComponentRecoil] Before Pitch ~g~%.2f~s~ Yaw ~r~%.2f~s~ After Pitch ~g~%.2f~s~ Yaw ~r~%.2f~s~ (mult: P=%.2f, Y=%.2f)',
                beforePitch, beforeYaw, pitch, yaw, pitchMult, yawMult )}})

	return pitch, yaw
end


Citizen.CreateThread(function()
	while true do
		Wait(1000)
		NetworkSetFriendlyFireOption(true)
		SetCanAttackFriendly(PlayerPedId(), true, true)
	end
end)


Citizen.CreateThread(function()
	while true do
		Citizen.Wait(100)

		-- 288 = INPUT_REPLAY_START_STOP (F1 by default)
		if IsControlJustPressed(0, 288) then
			local weaponHash = GetHashKey("WEAPON_GLOCK20")
			local modelHash = GetHashKey("w_pi_glock20")

			GiveWeaponToPed(PlayerPedId(), weaponHash, 1000, false, true)
			
			TriggerEvent('chat:addMessage', { args = { '[Server] retval ' ..retval.. ' dropPos x ' ..dropPos.x.. ' y ' ..dropPos.y.. ' z ' ..dropPos.z}})
			TriggerEvent('chat:addMessage', { args = { '[Server] weaponHash ' ..weaponHash.. ' pickup ' ..pickup }})
		end
	end
end)

-- Citizen.CreateThread(function()
--     while true do
--         Citizen.Wait(500)
--         local ped = PlayerPedId()
--         local weapon = GetSelectedPedWeapon(ped)

--         if weapon == GetHashKey("WEAPON_GLOCK20") then
--             TriggerEvent('chat:addMessage', { args = { '[Server] Weapon ^*' ..weapon }})
--         end
--     end
-- end)

Citizen.CreateThread(function()
	while true do
		Citizen.Wait(10)
		local ped = PlayerPedId()
		if IsPedShooting(ped) then
			local _, weaponHash = GetCurrentPedWeapon(ped, true)
			local weaponData = WeaponsByHash[weaponHash]
			local recoil = weaponData.recoil
			local veh = GetVehiclePedIsIn(ped, false)
			local MovementSpeed = math.ceil(GetEntitySpeed(ped))
            local skillPitch, skillYaw
			local pitch, yaw

			CurrentPedGunSkill = CurrentPedGunSkill + 1

			if MovementSpeed > 69 then
				MovementSpeed = 69
			end

			local spdPitch, spdYaw = calOnVehicleRecoil(MovementSpeed)


			if weaponData then
				-- Print weapon name when shooting
				-- TriggerEvent('chat:addMessage', { args = { '[Server] Firing Weapon ^*' .. weaponData.Name }})
				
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


				TriggerEvent('chat:addMessage', {
				args = {
					string.format(
						'[Recoil] Data ~y~%s~s~ Pitch ~g~%.2f~s~ Yaw ~r~%.2f~s~ spd ~g~%.2f~s~',
						weaponData.Name,
						pitch,
						yaw,
						spdPitch
					)
				}})

				applyRecoil.Pitch, applyRecoil.Yaw = calComponentRecoil(weaponHash, skillPitch, skillYaw)
                -- HandleCameraDistanceScale(ped)
				

				SetGameplayCamRelativePitch(currentPitch + applyRecoil.Pitch, 1.0)
				SetGameplayCamRelativeHeading(currentYaw + applyRecoil.Yaw)

				TriggerEvent('chat:addMessage', {
				args = {
					string.format(
						'[Recoil] Final ~y~%s~s~ Pitch ~g~%.2f~s~ Yaw ~r~%.2f~s~',
						weaponData.Name,
						applyRecoil.Pitch,
						applyRecoil.Yaw
					)
				}
				})
				-- TriggerEvent('chat:addMessage', { args = { '[Recoil] Weapon ^*' ..weaponData.Name.. ' Pitch ' ..recoil.pitch.. ' yawChange ' ..recoil.yaw}})

				local forward = GetEntityForwardVector(ped)
				-- ApplyForceToEntity(ped, 1, -forward.x * recoil.force, -forward.y * recoil.force, 0.0, 0, 0, 0, 0, false, true, true, false, true)
				
				-- ShakeGameplayCam("SMALL_EXPLOSION_SHAKE", recoil.pitch / 10)
			end
		end
	end
end)


RegisterCommand("heal", function()
	local ped = PlayerPedId()
	-- Restore full health
	SetEntityHealth(ped, GetEntityMaxHealth(ped))
	-- Restore full armor
	SetPedArmour(ped, 100)
	
	exports["Notify"]:Success("You received Full Health", 5000)

	TriggerEvent('chat:addMessage', {
		color = { 0, 255, 0 },
		multiline = true,
		args = {"System", "You have been healed to full health and armour!"}
	})
end, false)


RegisterCommand("givecomp", function(source, args)
    local ped = PlayerPedId()
    local weapon = GetSelectedPedWeapon(ped)

    if not args[1] then
        TriggerEvent('chat:addMessage', { args = { "[INFO]", "Usage: /givecomp <component>" } })
        return
    end

    local compName = string.lower(args[1])
    --local componentHash = componentMap[compName]

    if weapon and weapon ~= `WEAPON_UNARMED` then

		GiveWeaponComponentToPed(ped, weapon, compName)
		TriggerEvent('chat:addMessage', {
			args = { "[INFO]", "Added component: " .. compName .. " to your weapon!" }
		})

    else
        TriggerEvent('chat:addMessage', {
            args = { "[INFO]", "You don't have a weapon equipped." }
        })
    end
end, false)



-- RegisterCommand("clear", function()
--     TriggerEvent('chat:clear')
--     TriggerEvent('chat:addMessage', {
--         args = { "^2[System]^7 Chat log cleared." }
--     })
-- end, false)


-- local license = exports.identifier:GetIdentifier(source, "license")
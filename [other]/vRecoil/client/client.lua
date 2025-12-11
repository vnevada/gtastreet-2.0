local weapons = {
	[`WEAPON_GLOCK17G4T`] 		=   { recoil = 3.5, recoilveh = 5.0, shake = 0.08 },
	[`WEAPON_GLOCK18C`] 		=   { recoil = 4.1, recoilveh = 5.0, shake = 0.20 },
	[`WEAPON_GLOCK19`] 			=   { recoil = 3.5, recoilveh = 5.0, shake = 0.08 },
	[`WEAPON_GLOCK19G1`]		= 	{ recoil = 3.3, recoilveh = 4.8, shake = 0.06 },
	[`WEAPON_GLOCKSEMI`]		= 	{ recoil = 3.2, recoilveh = 4.7, shake = 0.06 },
	[`WEAPON_J941PSL`]			= 	{ recoil = 3.5, recoilveh = 5.0, shake = 0.08 },
	[`WEAPON_RENETTI`]			= 	{ recoil = 2.8, recoilveh = 4.8, shake = 0.06 },
	[`WEAPON_B1911`]			= 	{ recoil = 3.5, recoilveh = 5.0, shake = 0.08 },
	[`WEAPON_HKC45`]			= 	{ recoil = 4.0, recoilveh = 8.0, shake = 0.10 },
	[`WEAPON_TEC9`]				= 	{ recoil = 4.0, recoilveh = 8.0, shake = 0.10 },
	[`WEAPON_KSCMP9T`]			= 	{ recoil = 4.5, recoilveh = 10.0, shake = 0.15 },
	[`WEAPON_M16A2`]  			=   { recoil = 0.5,  recoilveh = 5.0, shake = 0.05 },
	[`WEAPON_HK416A`]  			=   { recoil = 0.5,  recoilveh = 5.0, shake = 0.05 },
	[`WEAPON_FN509`] 			=   { recoil = 2.4, recoilveh = 5.0, shake = 0.04 },
	[`WEAPON_GLOCK20`] 			=   { recoil = 2.5, recoilveh = 5.0, shake = 0.01 },
	[`WEAPON_GLOCK17`] 			=   { recoil = 2.8, recoilveh = 5.0, shake = 0.05 },
	[`WEAPON_G2CTX`] 			=   { recoil = 5.5, recoilveh = 5.0, shake = 0.08 },
	[`WEAPON_SNUBNOSED`] 		=   { recoil = 4.0, recoilveh = 5.0, shake = 0.08 },
	[`WEAPON_GLOCK20S`] 		=   { recoil = 3.5, recoilveh = 5.0, shake = 0.08 },
	[`WEAPON_PBGUN`]			= 	{ recoil = 3.5, recoilveh = 5.0, shake = 0.08 },
	[`WEAPON_PUMPSHOTGUN`]  	=   { recoil = 0.5,  recoilveh = 5.0, shake = 0.1 },
	[`WEAPON_MB500`]  			=   { recoil = 0.5,  recoilveh = 5.0, shake = 0.1 },
	[`WEAPON_LESSLETHAL`]  		=   { recoil = 0.5,  recoilveh = 5.0, shake = 0.1 },
	[`WEAPON_LESSLAUNCHER`]  	=   { recoil = 0.5,  recoilveh = 5.0, shake = 0.1 },
	[`WEAPON_MB590`]  			=   { recoil = 0.5,  recoilveh = 5.0, shake = 0.1 },
	[`WEAPON_REMINGTON870`]  	=   { recoil = 0.5,  recoilveh = 5.0, shake = 0.1 },
	[`WEAPON_59P`] 				=   { recoil = 2.4, recoilveh = 5.0, shake = 0.04 },
	[`WEAPON_NOVESKEN4`]  		=   { recoil = 0.5,  recoilveh = 5.0, shake = 0.05 },
	[`WEAPON_HKMP5K`]  			=   { recoil = 0.35,  recoilveh = 3.0, shake = 0.08 },

}




--separated coroutines

-- CreateThread(function()
-- 	while true do
-- 		Wait(0)
-- 		local ped = PlayerPedId()
-- 		local weapon = GetSelectedPedWeapon(ped)
-- 		for hash, data in pairs(weapons) do
-- 			if weapon == hash then	
-- 				if IsPedShooting(ped) then
-- 					ShakeGameplayCam('SMALL_EXPLOSION_SHAKE', data.shake)
-- 				end
-- 			end
-- 		end
-- 	end
-- end)

-- AddEventHandler('ox_inventory:currentWeapon', function(currentWeapon)
-- 	CurrentWeapon = currentWeapon
-- 	while true do
-- 		local Sleep = 5

-- 		local ped = PlayerPedId()
-- 		local weapon = GetSelectedPedWeapon(ped)
-- 		local data = weapons[weapon]

-- 		if data and IsPedShooting(ped) then
-- 			local Component = false
-- 			for i, v in pairs(CurrentWeapon.metadata.components or {}) do
-- 				if string.match(v, 'sup') then
-- 					Component = true
-- 					break
-- 				end
-- 			end

-- 			if Component then
-- 				ShakeGameplayCam('SMALL_EXPLOSION_SHAKE', data.shake - 0.02)
-- 			else
-- 				ShakeGameplayCam('SMALL_EXPLOSION_SHAKE', data.shake)
-- 			end
-- 		end

-- 		Wait(Sleep)
-- 	end
-- end)

-- CreateThread(function()
-- 	while true do
-- 		Wait(0)
-- 		if IsPedShooting(PlayerPedId()) then
-- 			local _,wep = GetCurrentPedWeapon(PlayerPedId())
-- 			_,cAmmo = GetAmmoInClip(PlayerPedId(), wep)
-- 			if weapons[wep] then
-- 				if weapons[wep].recoil and weapons[wep].recoil ~= 0 then
-- 					tv = 0
-- 					repeat 
-- 						Wait(0)
-- 						p = GetGameplayCamRelativePitch()
-- 						if GetFollowPedCamViewMode() ~= 4 then
-- 							SetGameplayCamRelativePitch(p+0.1, 0.2)
-- 						end
-- 						tv = tv+0.1
-- 					until tv >= weapons[wep].recoil
-- 				end
-- 			end
-- 		end
-- 	end
-- end)

local driveBy = false

function BlurScreen()
	if GetVehiclePedIsIn(PlayerPedId(), false) > 0 then
		local results, hash = GetCurrentPedWeapon(PlayerPedId())
		if hash ~= GetHashKey('WEAPON_UNARMED') then
			if IsPedDoingDriveby(PlayerPedId()) then
				driveBy = true
				Wait(1000)
				driveBy = true
				TriggerScreenblurFadeIn(1000)
				driveBy = true
				Wait(1000)
				driveBy = true
				TriggerScreenblurFadeOut(1000)
				driveBy = true
			else
				if driveBy then
					TriggerScreenblurFadeOut(10)
					driveBy = false
				end
			end
		else
			if driveBy then
				TriggerScreenblurFadeOut(10)
				driveBy = false
			end
		end
	else
		if driveBy then
			TriggerScreenblurFadeOut(10)
			driveBy = false
		end
	end
end

CrosshairMove = {
    Pattern     = "random", -- "circle", "figure8", "spiral"
    RadiusPitch = 2.0,      -- base vertical shake
    RadiusYaw   = 2.5,      -- base sideways shake
    Speed       = 6.0,      -- base twitch speed
    SpeedFactor = 0.02      -- how much vehicle speed boosts shaking
}

local drift = { pitch = 0.0, yaw = 0.0 }
local target = { pitch = 0.0, yaw = 0.0 }
local progress = 1.0
local t = 0.0

function MoveCrosshair()
    local ped = PlayerPedId()
    local veh = GetVehiclePedIsIn(ped, false)
    if veh == 0 or GetEntityModel(veh) == GetHashKey('scorcher') then return end

    local _, hash = GetCurrentPedWeapon(ped)
    if hash ~= GetHashKey('WEAPON_UNARMED') and IsPedDoingDriveby(ped) then

        local speedKmh = GetEntitySpeed(veh) * 3.6

        local mult = 0.0 + (speedKmh * CrosshairMove.SpeedFactor)

        local ch = CrosshairMove
        t = t + (ch.Speed * mult) * GetFrameTime()

        local offsetPitch, offsetYaw = 0.0, 0.0

        if ch.Pattern == "random" then
            if progress >= 1.0 then
                target.pitch = (math.random() * (ch.RadiusPitch * 2) - ch.RadiusPitch) * mult
                target.yaw   = (math.random() * (ch.RadiusYaw * 2) - ch.RadiusYaw) * mult
                progress = 0.0
            end

            local lerpSpeed = 0.25
            drift.pitch = drift.pitch + (target.pitch - drift.pitch) * lerpSpeed
            drift.yaw   = drift.yaw + (target.yaw - drift.yaw) * lerpSpeed
            offsetPitch, offsetYaw = drift.pitch, drift.yaw
            progress = progress + lerpSpeed

        elseif ch.Pattern == "circle" then
            offsetPitch = math.sin(t) * ch.RadiusPitch * mult
            offsetYaw   = math.cos(t) * ch.RadiusYaw * mult

        elseif ch.Pattern == "figure8" then
            offsetPitch = math.sin(t) * ch.RadiusPitch * mult
            offsetYaw   = math.sin(t * 2) * ch.RadiusYaw * mult

        elseif ch.Pattern == "spiral" then
            local r = t * 0.05
            offsetPitch = math.sin(t) * r * ch.RadiusPitch * mult
            offsetYaw   = math.cos(t) * r * ch.RadiusYaw * mult
        end

        local currentPitch = GetGameplayCamRelativePitch()
        local newPitch = currentPitch + offsetPitch
        if newPitch > 89.0 then newPitch = 89.0 end
        if newPitch < -89.0 then newPitch = -89.0 end

        SetGameplayCamRelativePitch(newPitch, 1.0)
        SetGameplayCamRelativeHeading(GetGameplayCamRelativeHeading() + offsetYaw)
    end
end



CreateThread(function()
	while true do
		Wait(10)
		local ped = PlayerPedId()
    	local veh = GetVehiclePedIsIn(ped, false)
		
		if veh == 0 then
			Wait(1000)
		end

		-- BlurScreen()
		MoveCrosshair()
	end
end)
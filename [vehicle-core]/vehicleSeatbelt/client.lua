local v = exports.core_function

local speedBuffer  = {}
local velBuffer    = {}
local beltOn       = false
local wasInCar     = false

function IsCar(vehicle)
    local vc = GetVehicleClass(vehicle)
    return (vc >= 0 and vc <= 7) or (vc >= 9 and vc <= 12) or (vc >= 17 and vc <= 20) or vc == 15
end	

function Fwv(entity)
    local hr = GetEntityHeading(entity) + 90.0
    if hr < 0.0 then hr = 360.0 + hr end
    hr = hr * 0.0174533
    return { x = math.cos(hr) * 2.0, y = math.sin(hr) * 2.0 }
end


RegisterKeyMapping('seatbelt', 'Seatbelt - Day an toan', 'keyboard', 'b')

RegisterCommand('sb', function()
	SetSeatBelt()
end)

RegisterCommand('seatbelt', function()
    SetSeatBelt()
end)

function SetSeatBelt()
	if GetVehiclePedIsIn(PlayerPedId()) ~= 0 then

		if not IsCar(GetVehiclePedIsIn(PlayerPedId())) or Is then return v:SendErrorMessage(GetPlayerServerId(PlayerId()), 'Phương tiện này ~r~không có dây an toàn~w~.') end

		beltOn = not beltOn
		PlaySoundFrontend(-1, "Faster_Click", "RESPAWN_ONLINE_SOUNDSET", 1)
		TriggerEvent('tom_hud:seatbelt', beltOn)
	end
end

function GetPlayerSeatbelt()
	return beltOn
end

-- Citizen.CreateThread(function()
-- 	while true do
-- 		local sleep = 1000
-- 		local ped = PlayerPedId()
-- 		local car = GetVehiclePedIsIn(ped)
-- 		if car ~= 0 and (wasInCar or IsCar(car)) then
-- 			wasInCar = true
-- 			if beltOn then DisableControlAction(0, 75) end
-- 			speedBuffer[2] = speedBuffer[1]
-- 			speedBuffer[1] = GetEntitySpeed(car)
-- 			if speedBuffer[2] ~= nil 
-- 			   and not beltOn
-- 			   and GetEntitySpeedVector(car, true).y > 1.0  
-- 			   and speedBuffer[1] > 19.25 
-- 			   and (speedBuffer[2] - speedBuffer[1]) > (speedBuffer[1] * 0.255) then
-- 				local co = GetEntityCoords(ped)
-- 				local fw = Fwv(ped)
-- 				SetEntityCoords(ped, co.x + fw.x, co.y + fw.y, co.z - 0.47, true, true, true)
-- 				SetEntityVelocity(ped, velBuffer[2].x, velBuffer[2].y, velBuffer[2].z)
-- 				sleep = 1
-- 				SetPedToRagdoll(ped, 1000, 1000, 0, 0, 0, 0)
-- 			end
-- 			velBuffer[2] = velBuffer[1]
-- 			velBuffer[1] = GetEntityVelocity(car)
-- 		elseif wasInCar then
-- 			wasInCar = false
-- 			beltOn = false
-- 			speedBuffer[1], speedBuffer[2] = 0.0, 0.0
-- 			TriggerEvent('tom_hud:seatbelt', false)
-- 			sleep = 1000
-- 		else
-- 			sleep = 1000
-- 		end
-- 		Wait(sleep)
-- 	end
-- end)

Citizen.CreateThread(function()
    while true do
        local sleep = 1000
        local ped = PlayerPedId()
        local car = GetVehiclePedIsIn(ped)

        if car ~= 0 and (wasInCar or IsCar(car)) then
            wasInCar = true

            speedBuffer[2] = speedBuffer[1]
            speedBuffer[1] = GetEntitySpeed(car)

            -- ChatLog("Crash GetEntitySpeedVector Y: %.2f", GetEntitySpeedVector(car, true).y)
            if speedBuffer[2] ~= nil 
            --    and GetEntitySpeedVector(car, true).y > 0.01  
               and speedBuffer[1] > 15 -- 19.25 
               and (speedBuffer[2] - speedBuffer[1]) > (speedBuffer[1] * 0.20) then
                

                local co = GetEntityCoords(ped)
                local fw = Fwv(ped)
                local damageIntensity = math.max((speedBuffer[2] - speedBuffer[1]) / 10.0, 1.0)

                -- ChatLog("Crash Intensity: %.2f", damageIntensity)


                if not beltOn then
                    -- ClearPedTasksImmediately(ped)
                    SetEntityCoords(ped, co.x + fw.x, co.y + fw.y, co.z + 0.5, true, true, true)
                    
                    Wait(5)
                    
                    SetPedCanRagdoll(ped, true)
                    SetPedToRagdoll(ped, 2000, 2000, 0, 0, 0, 0)
                    
                    if velBuffer[2] then
                        SetEntityVelocity(ped, velBuffer[2].x * 1.2, velBuffer[2].y * 1.2, velBuffer[2].z + 1.0)
                    end

                    CrashEffects(damageIntensity)
                else
                    local calculatedVolume = StartCrashVisualsAndSound(damageIntensity)
                    RunBlinkLoopAndCleanup(damageIntensity, calculatedVolume)
                end
                sleep = 1
            end

            velBuffer[2] = velBuffer[1]
            velBuffer[1] = GetEntityVelocity(car)
			sleep = 20

			if beltOn then
                DisableControlAction(0, 75) 
				sleep = 20
            end

        elseif wasInCar then
            wasInCar = false
            beltOn = false
            speedBuffer[1], speedBuffer[2] = 0.0, 0.0
            TriggerEvent('tom_hud:seatbelt', false)
            sleep = 1000
        else
            sleep = 1000
        end
        Wait(sleep)
    end
end)




-- CONFIGURATION
local MIN_SPEED_FOR_CRASH = 15.0 -- Speed to trigger crash (approx 33 MPH)
local SHAKE_MULTIPLIER = 2.0     -- How intense the shake is
local HEARTBEAT_URL = "https://www.youtube.com/watch?v=TgZjYIPPe50" 
local SOUND_NAME = "accident_heartbeat"

function RunBlinkLoopAndCleanup(intensity, startVol)
    Citizen.CreateThread(function()
        -- A. DETERMINE BLINK COUNT
        local blinkCount = math.floor(intensity)
        if blinkCount < 2 then blinkCount = 2 end
        if blinkCount > 5 then blinkCount = 5 end

        -- B. THE BLINKING LOOP
        for i = 1, blinkCount do
            -- Fast Fade Out
            DoScreenFadeOut(100) 
            while not IsScreenFadedOut() do Citizen.Wait(0) end

            -- [CHANGE 1] LONGER UNCONSCIOUS TIME
            -- Old: 200ms -> New: 1500ms (1.5 seconds minimum) + intensity bonus
            -- This makes you stay blacked out for much longer.
            Citizen.Wait(1500 + math.floor(intensity * 500))

            -- Dynamic Fade In (Slower every loop)
            local fadeInSpeed = 300 * i
            DoScreenFadeIn(fadeInSpeed)
            while not IsScreenFadedIn() do Citizen.Wait(0) end

            if i < blinkCount then
                Citizen.Wait(500) 
            end
        end

        -- C. CLEANUP (LONGER RECOVERY)
        -- We change the logic to use a "Decrease" system.
        -- This makes the fade last about 15-20 seconds depending on intensity.
        
        local currentBlur = intensity
        local currentVol = startVol
        
        -- Loop until the blur is completely gone
        while currentBlur > 0 do
            Citizen.Wait(100) -- Run every 0.1 seconds
            
            -- [CHANGE 2] SLOW DECAY
            -- We subtract a tiny amount (0.02) every 0.1 seconds.
            -- This creates a very smooth, long recovery.
            currentBlur = currentBlur - 0.02
            currentVol = currentVol - 0.005 -- Sound fades slightly slower than vision
            
            -- Apply Visuals
            if currentBlur < 0 then currentBlur = 0 end
            SetTimecycleModifierStrength(currentBlur)
            
            -- Apply Sound
            if currentVol < 0 then currentVol = 0 end
            if exports.xsound and exports.xsound:isPlaying(SOUND_NAME) then
                exports.xsound:setVolume(SOUND_NAME, currentVol)
            end
        end
        
        ClearTimecycleModifier()
        
        if exports.xsound then
            exports.xsound:Destroy(SOUND_NAME)
        end
    end)
end

function StartCrashVisualsAndSound(intensity)
    -- 1. Camera & Screen
    ShakeGameplayCam('DEATH_FAIL_IN_EFFECT_SHAKE', intensity * SHAKE_MULTIPLIER)
    SetTimecycleModifier("hud_def_blur") 
    SetTimecycleModifierStrength(intensity*-2)

    -- 2. Audio Setup
    local vol = intensity * 0.2
    if vol > 1.0 then vol = 1.0 end
    
    if exports.xsound then
        exports.xsound:PlayUrl(SOUND_NAME, HEARTBEAT_URL, vol, true)
    end

    Citizen.CreateThread(function()
        Wait(10000)
        if exports.xsound then
            exports.xsound:Destroy(SOUND_NAME)
        end
    end)
    

    return vol -- Return this so the cleanup function knows the volume level
end

function TriggerCrashRagdoll(intensity)
    if intensity < 2.0 then return end -- Skip if crash is too weak

    local ped = PlayerPedId()
    local duration = math.floor(intensity * 3000)
    if duration > 4000 then duration = 4000 end

    -- 1. Ragdoll Player
    -- ClearPedTasksImmediately(ped)
    SetPedCanRagdoll(ped, true)
    SetPedToRagdoll(ped, duration, duration, 0, false, false, false)

    -- 2. Calculate Push Direction (Reverse/Sideways)
    local heading = math.rad(GetEntityHeading(ped))
    local forceX = math.sin(heading) * -1.5
    local forceY = math.cos(heading) * -1.5

    -- 3. Apply Force Pulse
    Citizen.CreateThread(function()
        for i = 1, 3 do 
            ApplyForceToEntity(ped, 1, forceX, forceY, 0.5, 0.0, 0.0, 0.0, 0, false, true, true, false, true)
            Citizen.Wait(20)
        end
    end)
end

function CrashEffects(intensity)
    TriggerCrashRagdoll(intensity)

    local calculatedVolume = StartCrashVisualsAndSound(intensity)

    RunBlinkLoopAndCleanup(intensity, calculatedVolume)
end

function ChatLog(formatString, ...)
    -- 1. Format the message (handling %.2f, %s, etc.)
    local message = string.format(formatString, ...)

    -- 2. Send to In-Game Chat
    TriggerEvent('chat:addMessage', {
        color = {255, 50, 50}, -- Red color (R, G, B)
        multiline = true,
        args = {"[Crash System]", message}
    })

    -- 3. Also print to F8 Console (optional, good for logs)
    print("^1[Crash System] ^7" .. message)
end




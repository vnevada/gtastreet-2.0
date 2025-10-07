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
        local sleep = 500 -- default if not in car or stopped
        local ped = PlayerPedId()
        local car = GetVehiclePedIsIn(ped)

        if car ~= 0 and (wasInCar or IsCar(car)) then
            wasInCar = true

            speedBuffer[2] = speedBuffer[1]
            speedBuffer[1] = GetEntitySpeed(car)

            if speedBuffer[2] ~= nil 
               and not beltOn
               and GetEntitySpeedVector(car, true).y > 1.0  
               and speedBuffer[1] > 19.25 
               and (speedBuffer[2] - speedBuffer[1]) > (speedBuffer[1] * 0.255) then
                
                local co = GetEntityCoords(ped)
                local fw = Fwv(ped)
                SetEntityCoords(ped, co.x + fw.x, co.y + fw.y, co.z - 0.47, true, true, true)
                SetEntityVelocity(ped, velBuffer[2].x, velBuffer[2].y, velBuffer[2].z)
                SetPedToRagdoll(ped, 1000, 1000, 0, 0, 0, 0)
                sleep = 1
            end

            velBuffer[2] = velBuffer[1]
            velBuffer[1] = GetEntityVelocity(car)
			sleep = 50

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
		-- print(sleep)
        Wait(sleep)
    end
end)

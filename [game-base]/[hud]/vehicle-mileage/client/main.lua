ESX = exports["es_extended"]:getSharedObject()

local PlayerData = {}
local inVeh = false
local distance = 0
local vehPlate

local x = 0.01135
local y = 0.00
hasKM = 0
showKM = 0

Citizen.CreateThread(function()
end)

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
  PlayerData = xPlayer   
end)

RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
  PlayerData.job = job
end)

function DrawAdvancedText(x,y ,w,h,sc, text, r,g,b,a,font,jus)
		SetTextFont(font)
		SetTextProportional(0)
		SetTextScale(sc, sc)
		N_0x4e096588b13ffeca(jus)
		SetTextColour(r, g, b, a)
		SetTextDropShadow(0, 0, 0, 0,255)
		SetTextEdge(1, 0, 0, 0, 255)
		SetTextDropShadow()
		SetTextOutline()
		SetTextEntry("STRING")
		AddTextComponentString(text)
		DrawText(x - 0.1+w, y - 0.02+h)
end

-- print("Script starting...")


Citizen.CreateThread(function()
  	while true do
		Citizen.Wait(250)
		if IsPedInAnyVehicle(PlayerPedId(), false) and not inVeh then
			Citizen.Wait(50)
			local veh = GetVehiclePedIsIn(PlayerPedId(),false)
			local driver = GetPedInVehicleSeat(veh, -1)
			if driver == PlayerPedId() and GetVehicleClass(veh) ~= 13 and GetVehicleClass(veh) ~= 14 and GetVehicleClass(veh) ~= 15 and GetVehicleClass(veh) ~= 16 and GetVehicleClass(veh) ~= 17 and GetVehicleClass(veh) ~= 21 then
				inVeh = true
				Citizen.Wait(50)
				if veh and DoesEntityExist(veh) then
					vehPlate = GetVehicleNumberPlateText(veh)
					Citizen.Wait(1)
					-- print(vehPlate)
					if string.len(vehPlate) <= 8 then
						ESX.TriggerServerCallback('esx_carmileage:getMileage', function(hasKM)
							showKM = math.floor(hasKM*1.33)/1000
							local oldPos = GetEntityCoords(PlayerPedId())
							Citizen.Wait(1000)
							local curPos = GetEntityCoords(PlayerPedId())
							if IsVehicleOnAllWheels(veh) then
								dist = GetDistanceBetweenCoords(oldPos.x, oldPos.y, oldPos.z, curPos.x, curPos.y, curPos.z, true)
							else
								dist = 0
							end
							hasKM = hasKM + dist
							TriggerServerEvent('esx_carmileage:addMileage', GetPlayerServerId(PlayerId()), vehPlate, hasKM)
							inVeh = false
						end, GetVehicleNumberPlateText(veh))
					else
						print('Bien so xe khong dung ky tu')
					end
				end
			else
			end
		end
	end
end)

function GetVehicleMileage()
	return showKM
end

-- this will be used in the future to add damage to cars with more kms and make them slower

-- Citizen.CreateThread(function()
	-- while true do
	-- Citizen.Wait(250)
		-- if IsPedInAnyVehicle(PlayerPedId(), false) then
			-- local veh = GetVehiclePedIsIn(PlayerPedId(),false)
				-- local driver = GetPedInVehicleSeat(veh, -1)
					-- if driver == PlayerPedId() then
						-- if showKM >= 5000 then
						-- -- print("tiene mas de 5000 km")
						-- -- SetVehicleDirtLevel(veh, 15.0)
						-- SetVehicleEngineHealth(veh, 650)
						-- end
				-- end
			-- else
				-- Citizen.Wait(15000)
			-- end
		-- Citizen.Wait(1)
	-- end
-- end)
	
function round(num, numDecimalPlaces)
  local mult = 10^(numDecimalPlaces or 0)
  return math.floor(num * mult + 0.5) / mult
end
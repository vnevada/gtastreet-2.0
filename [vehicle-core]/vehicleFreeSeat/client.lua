
Citizen.CreateThread(function()
	while true do
		local Sleep = 1000
		local ped = PlayerPedId()
        local pco = GetEntityCoords(ped)
		local vehicle, vehicleCoords = lib.getClosestVehicle(pco, 5.0, true)
		if DoesEntityExist(vehicle) and IsEntityAVehicle(vehicle) then
			Sleep = 500
			local bldoor = GetWorldPositionOfEntityBone(vehicle, GetEntityBoneIndexByName(vehicle, "window_lr"))
			local brdoor = GetWorldPositionOfEntityBone(vehicle, GetEntityBoneIndexByName(vehicle, "window_rr"))
			local frdoor = GetWorldPositionOfEntityBone(vehicle, GetEntityBoneIndexByName(vehicle, "window_rf"))
			local playerpos = GetEntityCoords(GetPlayerPed(-1), 1)
			local distanceToBrdoor = GetDistanceBetweenCoords(brdoor, playerpos, 1)
			local distanceToBldoor = GetDistanceBetweenCoords(bldoor, playerpos, 1)
			local distanceToFrdoor = GetDistanceBetweenCoords(frdoor, playerpos, 1)
				-- print(distanceToBrdoor, distanceToBldoor, distanceToFrdoor)
		    if distanceToBrdoor < 0.9 and DoesVehicleHaveDoor(vehicle, 3) and not DoesEntityExist(GetPedInVehicleSeat(vehicle, 2)) and GetVehicleDoorLockStatus(vehicle) ~= 2 then
				if (IsControlJustPressed(1, 47)) then
                 TaskEnterVehicle(PlayerPedId(), vehicle, 10000, 2, 1.0, 1, 0)
                end
			elseif distanceToBldoor < 0.9 and DoesVehicleHaveDoor(vehicle, 2) and not DoesEntityExist(GetPedInVehicleSeat(vehicle, 1)) and GetVehicleDoorLockStatus(vehicle) ~= 2 then
				if (IsControlJustPressed(1, 47)) then
                 TaskEnterVehicle(PlayerPedId(), vehicle, 10000, 1, 1.0, 1, 0)
                end
			elseif distanceToFrdoor < 0.9 and DoesVehicleHaveDoor(vehicle, 1) and not DoesEntityExist(GetPedInVehicleSeat(vehicle, 0)) and GetVehicleDoorLockStatus(vehicle) ~= 2 then
                if (IsControlJustPressed(1, 47)) then
                 TaskEnterVehicle(PlayerPedId(), vehicle, 10000, 0, 1.0, 1, 0)
                end				
			end
		end
		Citizen.Wait(Sleep)
	end
end)
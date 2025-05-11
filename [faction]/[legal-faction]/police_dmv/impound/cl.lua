local v = exports.core_function
local playerId = GetPlayerServerId(PlayerId())

local ShowBlips = true
local BlipDMV = nil

local Impound = {}
Impound.Location = vector3(401.937988, -1632.121216, 29.291929)
Impound.InPoint = false

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1)
        ------ BLIPS ------
        if ShowBlips then
            ShowBlips = false
            BlipDMV = AddBlipForCoord(Impound.Location)
            SetBlipSprite(BlipDMV, 569) -- https://docs.fivem.net/docs/game-references/blips/#blips
            SetBlipColour(BlipDMV, 0) -- https://docs.fivem.net/docs/game-references/blips/#blip-colors
            SetBlipScale(BlipDMV, 1.0)
            SetBlipDisplay(BlipDMV, 4) -- https://docs.fivem.net/natives/?_0x9029B2F3DA924928
            SetBlipAsShortRange(BlipDMV, true)
            BeginTextCommandSetBlipName("STRING")
            AddTextComponentString("DMV")
            EndTextCommandSetBlipName(BlipDMV)
        end
    end
end)

Citizen.CreateThread(function()
	while true do
		Wait(0)
		local IsLoaded = ESX.IsPlayerLoaded()
        if IsLoaded then
			local playerCoords = GetEntityCoords(PlayerPedId())
			
			if LocalPlayer.state.factionCategory == 'police' then
				local dist = #(Impound.Location - playerCoords)
				if dist < 15 then
					if dist > 5 then Impound.InPoint = false end
					if dist < 2 then 
						if not Impound.InPoint then
							v:SendClientMessage(playerId, 255, 255, 255, '~g~Impound Vehicle~s~: Sử dụng lệnh ~g~/impound~s~ để giam phương tiện.')
							Impound.InPoint = true
						end
					else
						if Impound.InPoint then Impound.InPoint = false end
					end
					DrawMarker(1, Impound.Location - vector(0.0,0.0,1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 3.0, 3.0, 1.0, 255, 255, 255, 255, false, false, 2, true, false, false, false)
				end
			end
		end
	end
end)

function GetVehicleInDirection(coordFrom, coordTo)
	local rayHandle = CastRayPointToPoint(coordFrom.x, coordFrom.y, coordFrom.z, coordTo.x, coordTo.y, coordTo.z, 10, GetPlayerPed(-1), 0)
	local a, b, c, d, vehicle = GetRaycastResult(rayHandle)
	return vehicle
end

-- RegisterCommand('tow', function(source, args)
-- 	if tonumber(string.len(tostring(args[1]))) < 4 then
-- 		return v:ArgsNull('/tow [Vehicle ID]', 'Để đưa phương tiện gần đó lên phương tiện Flatbed, ~r~/dl~w~ để xem Vehicle ID')
-- 	end

--     local playerPed = PlayerPedId()
-- 	local coordA = GetEntityCoords(playerPed, 1)
-- 	local coordB = GetOffsetFromEntityInWorldCoords(playerPed, 0.0, 5.0, 0.0)
-- 	local vehicle = GetVehicleInDirection(coordA, coordB)
-- 	local towmodel = GetHashKey('flatbed')
-- 	local isVehicleTow = IsVehicleModel(vehicle, towmodel)

-- 	local targetVehicle = tonumber(args[1])

-- 	local flatbedCoords = GetEntityCoords(vehicle)
-- 	local targetVehCoords = GetEntityCoords(targetVehicle)

-- 	if not isVehicleTow then return v:SendErrorMessage(playerId, 'Bạn ~r~cần nhìn về phía~w~ phương tiện ~r~Flatbed~w~ khi sử dụng ~r~lệnh /tow~w~.') end
-- 	if #(flatbedCoords-targetVehCoords) > 10 then return v:SendErrorMessage(playerId, ('Phương tiện ~r~%s~w~ cần ~r~phải ở gần~w~ phương tiện ~r~Flatbed~w~.'):format(targetVehicle)) end	

-- 	local towedPlate = Entity(vehicle).state.TowedVehicle
-- 	if towedPlate then return v:SendErrorMessage(playerId, 'Phương tiện này ~r~đang chở 1 phương tiện~w~, vui lòng bỏ xuống trước khi đưa phương tiện khác lên.') end
	
-- 	if vehicle == targetVehicle then return v:SendErrorMessage(playerId, 'Vehicle ID ~r~không được trùng~w~ với ID phương tiện ~r~Flatbed~w~.') end

-- 	local veh = ESX.Game.GetVehicles()
-- 	for i = 1, #veh do
-- 		if targetVehicle == veh[i] then
-- 			AttachEntityToEntity(targetVehicle, vehicle, 20, -0.5, -5.0, 1.0, 0.0, 0.0, 0.0, false, false, false, false, 20, true)
-- 			Entity(vehicle).state:set('TowedVehicle', GetVehicleNumberPlateText(targetVehicle), true)
-- 			break
-- 		end
-- 	end
-- end)

-- RegisterCommand('untow', function(source)
--     local playerPed = PlayerPedId()
	
-- 	local coordA = GetEntityCoords(playerPed, 1)
-- 	local coordB = GetOffsetFromEntityInWorldCoords(playerPed, 0.0, 5.0, 0.0)
-- 	local vehicle = GetVehicleInDirection(coordA, coordB)
-- 	local towmodel = GetHashKey('flatbed')
-- 	local isVehicleTow = IsVehicleModel(vehicle, towmodel)

-- 	if not isVehicleTow then return v:SendErrorMessage(playerId, 'Bạn ~r~cần nhìn về phía~w~ phương tiện ~r~Flatbed~w~ khi sử dụng ~r~lệnh /tow~w~.') end

-- 	if Entity(vehicle).state.TowedVehicle then
-- 		print(vehicle, Entity(vehicle).state.TowedVehicle)
-- 		local veh = ESX.Game.GetVehicles() 
-- 		local towedveh = Entity(vehicle).state.TowedVehicle
-- 		for i = 1, #veh do
-- 			print('untow', towedveh, GetVehicleNumberPlateText(veh[i]))
-- 			if towedveh == GetVehicleNumberPlateText(veh[i]) then
-- 				AttachEntityToEntity(veh[i], vehicle, 20, -0.5, -12.0, 1.0, 0.0, 0.0, 0.0, false, false, false, false, 20, true)
-- 				DetachEntity(veh[i], true, true)
-- 				Entity(vehicle).state:set('TowedVehicle', nil, true)
-- 				break
-- 			end
-- 		end
-- 	end
-- end)

RegisterCommand('impound', function()
	if GetPlayerFromDistance(PlayerPedId(), Impound.Location) > 2 then return v:SendErrorMessage(playerId, 'Bạn không ở gần ~r~địa điểm giam xe~w~.') end
	local playerPed = PlayerPedId()
	local vehicle = GetVehiclePedIsIn(playerPed, false)
	local towmodel = GetHashKey('flatbed')
	local isVehicleTow = IsVehicleModel(vehicle, towmodel)

	if not isVehicleTow then v:SendErrorMessage(playerId, 'Bạn ~r~cần ngồi trên~w~ phương tiện Flatbed để thực hiện lệnh này.') end
	if Entity(vehicle).state.TowedVehicle == nil then v:SendErrorMessage(playerId, 'Bạn ~r~cần chất 1 phương tiện bất kỳ~w~ lên Flatbed mới có thể Impound.') end
	local input = lib.inputDialog('Impound Vehicle', {
		{type = 'input', label = 'Lý do giam', description = 'Hãy nhập lý do giam xe để chủ xe có thể xem tại DMV', required = true},
		{type = 'number', label = 'Số tiền phạt', description = 'e.g. 8000 = $8,000', icon = 'dollar', required = true},
	})
	if not input then return end

	local data = {
		reason 	= input[1],
		price 	= input[2]
	}

	ESX.TriggerServerCallback('PoliceImpound:server:CheckVehiclePersonal', function(callback)
		if callback.results == 'false1' then return v:SendErrorMessage(playerId, 'Phương tiện này ~r~không có chủ sở hữu~w~.')
		elseif callback.results == 'false2' then return v:SendErrorMessage(playerId, 'Bạn ~r~chỉ có thể giam~w~ phương tiện ~r~Personal~w~ hoặc ~r~Business~w~.')
		end
		Entity(vehicle).state:set('TowedVehicle', nil, true)
	end, Entity(vehicle).state.TowedVehicle, data)
end)
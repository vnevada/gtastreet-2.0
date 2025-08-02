local playerId = GetPlayerServerId(PlayerId())

local ShowBlips = true
local BlipDMV = nil

local Impound = {}
Impound.Location = vector3(401.937988, -1632.121216, 29.291929)
Impound.InPoint = false

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1)
        if ShowBlips then
            ShowBlips = false
            BlipDMV = AddBlipForCoord(Impound.Location)
            SetBlipSprite(BlipDMV, 569)
            SetBlipColour(BlipDMV, 0)
            SetBlipScale(BlipDMV, 1.0)
            SetBlipDisplay(BlipDMV, 4)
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
        if ESX.IsPlayerLoaded() and LocalPlayer.state.factionCategory == 'police' then
			local dist = #(GetEntityCoords(PlayerPedId()) - Impound.Location)
			if dist < 15 then
				if dist > 5 then Impound.InPoint = false end
				if dist < 2 and not Impound.InPoint then
					lib.notify({
						title = 'Giam xe',
						description = 'Sử dụng lệnh /impound để giam phương tiện.',
						type = 'inform'
					})
					Impound.InPoint = true
				elseif dist >= 2 and Impound.InPoint then
					Impound.InPoint = false
				end
				DrawMarker(1, Impound.Location - vector3(0,0,1), 0, 0, 0, 0, 0, 0, 3.0, 3.0, 1.0, 255, 255, 255, 255, false, false, 2, true, false, false, false)
			end
		end
	end
end)

function GetVehicleInDirection(coordFrom, coordTo)
	local rayHandle = CastRayPointToPoint(coordFrom, coordTo, 10, GetPlayerPed(-1), 0)
	local _, _, _, _, vehicle = GetRaycastResult(rayHandle)
	return vehicle
end

RegisterCommand('tow', function(_, args)
    local ok, err = pcall(function()
        if not args[1] or #args[1] < 4 then
            return lib.notify({
                title = 'Flatbed',
                description = 'Sử dụng: /tow [Vehicle ID]',
                type = 'error'
            })
        end

        local playerPed = PlayerPedId()
        local flatbed = GetVehicleInDirection(GetEntityCoords(playerPed), GetOffsetFromEntityInWorldCoords(playerPed, 0.0, 5.0, 0.0))
        if not DoesEntityExist(flatbed) or not IsVehicleModel(flatbed, `flatbed`) then
            return lib.notify({ title = 'Flatbed', description = 'Bạn cần nhìn vào xe Flatbed.', type = 'error' })
        end

        local targetVehicle = tonumber(args[1])
        if not DoesEntityExist(targetVehicle) then
            return lib.notify({ title = 'Flatbed', description = 'Vehicle ID không tồn tại.', type = 'error' })
        end

        if flatbed == targetVehicle then
            return lib.notify({ title = 'Flatbed', description = 'Vehicle ID không được trùng Flatbed.', type = 'error' })
        end

        if Entity(flatbed).state.TowedVehicle then
            return lib.notify({ title = 'Flatbed', description = 'Xe đang chở phương tiện khác.', type = 'error' })
        end

        if #(GetEntityCoords(flatbed) - GetEntityCoords(targetVehicle)) > 10.0 then
            return lib.notify({ title = 'Flatbed', description = 'Xe mục tiêu quá xa.', type = 'error' })
        end

        local vehList = ESX.Game.GetVehicles()
        for i = 1, #vehList do
            if vehList[i] == targetVehicle then
                AttachEntityToEntity(targetVehicle, flatbed, 20, -0.5, -5.0, 1.0, 0, 0, 0, false, false, false, false, 20, true)
                Entity(flatbed).state:set('TowedVehicle', GetVehicleNumberPlateText(targetVehicle), true)
                break
            end
        end
    end)

    if not ok then
        print('[TOW] Lỗi không xác định:', err)
    end
end)

RegisterCommand('untow', function()
    local ok, err = pcall(function()
        local playerPed = PlayerPedId()
        local flatbed = GetVehicleInDirection(GetEntityCoords(playerPed), GetOffsetFromEntityInWorldCoords(playerPed, 0.0, 5.0, 0.0))
        if not DoesEntityExist(flatbed) or not IsVehicleModel(flatbed, `flatbed`) then
            return lib.notify({ title = 'Flatbed', description = 'Bạn cần nhìn vào xe Flatbed.', type = 'error' })
        end

        local towedPlate = Entity(flatbed).state.TowedVehicle
        if not towedPlate then
            return lib.notify({ title = 'Flatbed', description = 'Không có phương tiện nào đang được chở.', type = 'error' })
        end

        local vehList = ESX.Game.GetVehicles()
        for i = 1, #vehList do
            if towedPlate == GetVehicleNumberPlateText(vehList[i]) then
                DetachEntity(vehList[i], true, true)
                Entity(flatbed).state:set('TowedVehicle', nil, true)
                break
            end
        end
    end)

    if not ok then
        print('[UNTOW] Lỗi không xác định:', err)
    end
end)

RegisterCommand('impound', function()
    local ok, err = pcall(function()
        local ped = PlayerPedId()
        if #(GetEntityCoords(ped) - Impound.Location) > 2.0 then
            return lib.notify({ title = 'Impound', description = 'Bạn không ở gần khu vực giam xe.', type = 'error' })
        end

        local flatbed = GetVehiclePedIsIn(ped, false)
        if not DoesEntityExist(flatbed) or not IsVehicleModel(flatbed, `flatbed`) then
            return lib.notify({ title = 'Impound', description = 'Bạn phải ngồi trên Flatbed.', type = 'error' })
        end

        local plate = Entity(flatbed).state.TowedVehicle
        if not plate then
            return lib.notify({ title = 'Impound', description = 'Flatbed không chở phương tiện nào.', type = 'error' })
        end

        local input = lib.inputDialog('Giam phương tiện', {
            {type = 'input', label = 'Lý do', required = true},
            {type = 'number', label = 'Số tiền phạt', icon = 'dollar', required = true},
        })

        if not input or not input[1] or not input[2] then return end

        local data = {
            reason = input[1],
            price = input[2]
        }

        ESX.TriggerServerCallback('PoliceImpound:server:CheckVehiclePersonal', function(cb)
            if not cb or not cb.results then
                return lib.notify({ title = 'Impound', description = 'Lỗi không xác định từ server.', type = 'error' })
            end

            if cb.results == 'false1' then
                lib.notify({ title = 'Impound', description = 'Xe không có chủ.', type = 'error' })
            elseif cb.results == 'false2' then
                lib.notify({ title = 'Impound', description = 'Chỉ giam xe personal/business.', type = 'error' })
            elseif cb.results == 'success' then
                Entity(flatbed).state:set('TowedVehicle', nil, true)
                lib.notify({ title = 'Impound', description = 'Đã giam phương tiện thành công.', type = 'success' })
            else
                lib.notify({ title = 'Impound', description = 'Có lỗi xảy ra khi giam phương tiện.', type = 'error' })
            end
        end, plate, data)
    end)

    if not ok then
        print('[IMPOUND] Lỗi không xác định:', err)
    end
end)

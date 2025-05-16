local playerId = GetPlayerServerId(PlayerId())
local vlib = exports.core_function


function TriggerNetEvent(event, ...)
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        exports["fiveguard"]:ExecuteServerEvent(event, ...)
    else TriggerServerEvent(event, ...)
    end
end

function GetClosestVehicleToPlayer(distance)
	local pCoords = GetEntityCoords(PlayerPedId(), false)
	local plyOffset = GetOffsetFromEntityInWorldCoords(PlayerPedId(), 0.0, 1.0, 0.0)
	local radius = distance
	local rayHandle = StartShapeTestCapsule(pCoords.x, pCoords.y, pCoords.z, plyOffset.x, plyOffset.y, plyOffset.z, radius, 10, playerPed, 7)
	local _, _, _, _, vehicle = GetShapeTestResult(rayHandle)
	return vehicle
end

function GetVehicleFromBone(bone)
    local vehicleId = nil
    local distance  = 10

    ----------------------- Get Closet Vehicle -----------------------
    if Config.Lib == 'ox_lib' then
        vehicleId = lib.getClosestVehicle(GetEntityCoords(PlayerPedId()), distance, false)
    elseif Config.Lib == 'esx' then
        vehicleId = ESX.Game.GetClosestVehicle(GetEntityCoords(PlayerPedId()))
    elseif Config.Lib == 'none' then
        vehicleId = GetClosestVehicleToPlayer(distance)
    end
    -------------------------------------------------------------------

    local boneCoords = GetWorldPositionOfEntityBone(vehicleId, GetEntityBoneIndexByName(vehicleId, "platelight"))
    distance   = #(GetEntityCoords(PlayerPedId()) - boneCoords)

    if distance > 1.5 then
        return vlib:Notify(playerId, 6000, 'error', 'Không ở gần vị trí biển số xe', 'Bạn cần phải đứng tại vị trí biển số xe của phương tiện mới có thể sử dụng Fake Plate.')
    end

    return vehicleId
end

function PlacePlate()
    local vehicleId = GetVehicleFromBone('platelight')

    if vehicleId then
        local input = lib.inputDialog('Thiết lập biển số giả', {
            {type = 'input', label = 'Biển số mặc định', placeholder = GetVehicleNumberPlateText(vehicleId), disabled = true},
            {type = 'input', label = 'Biển số Fake',    description = 'Hãy nhập biển số giả của bạn vào ô này, yêu cầu không nhập kí tự. Chỉ nhập chữ hoặc chữ số.', required = true, min = 3, max = 8},
        })

        local response = lib.callback.await('vFakePlate:server:CheckPlate', source, input[2])

        if not response then
            return vlib:Notify(playerId, 6000, 'error', 'Plate đã được sử dụng', 'Plate bạn vừa nhập đã có người sử dụng, hãy thử với biển số khác khác.')
        end
        
        TriggerNetEvent('vFakePlate:server:PlacePlate', VehToNet(vehicleId), GetVehicleNumberPlateText(vehicleId), input[2])
        vlib:Notify(playerId, 6000, 'success', 'Đã thiết lập Fake Plate', ('Bạn đã thiết lập biển số giả là %s cho phương tiện %s.'):format(input[2], GetVehicleNumberPlateText(vehicleId)))
    end
end

function RemovePlate()
    
    local vehicleId = GetVehicleFromBone('platelight')

    if vehicleId then
        local response = lib.callback.await('vFakePlate:server:CheckFakePlate', source, GetVehicleNumberPlateText(vehicleId))

        if not response or not Entity(vehicleId).state.RealPlate then
            return vlib:Notify(playerId, 6000, 'error', 'Không thể gỡ Plate', 'Phương tiện này chưa được thiết lập Fake Plate.')
        end

        if Entity(vehicleId).state.RealPlate then
            local alert = lib.alertDialog({
                header = ('Gỡ bỏ biển số giả %s?'):format(GetVehicleNumberPlateText(vehicleId)),
                content = ('Bạn có muốn gỡ biển số giả là %s và lắp lại biển số thật là %s?'):format(GetVehicleNumberPlateText(vehicleId), Entity(vehicleId).state.RealPlate),
                centered = true,
                cancel = true,
                labels = {
                    confirm = 'Gỡ bỏ',
                    cancel  = 'Hủy bỏ'
                }
            })
            
            if alert == 'confirm' then
                TriggerNetEvent('vFakePlate:server:RemovePlate', GetVehicleNumberPlateText(vehicleId))
                SetVehicleNumberPlateText(vehicleId, Entity(vehicleId).state.RealPlate)
                Entity(vehicleId).state:set('RealPlate', nil, true)
                vlib:Notify(playerId, 6000, 'success', 'Đã gỡ biển số giả', ('Bây giờ phương tiện này đã quay trở lại biển số %s.'):format(GetVehicleNumberPlateText(vehicleId)))
            end
        end
    end
end
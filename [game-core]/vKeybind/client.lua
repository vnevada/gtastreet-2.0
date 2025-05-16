local PlayerData = {
    ['Display']         = false,
    ['OnFoot']          = false,
    ['InVehicle']       = false,
    ['VehicleEngine']   = false,
    ['VehicleLock']     = false,
    ['VehicleSeatbelt'] = false,
    ['RangeVehicle']    = false,
}

-- RegisterCommand('on', function(source)
--     ShowKeybind()
-- end)

function ShowKeybind()
    if not PlayerData['Display'] then
        PlayerData['Display'] = true
        SendNUIMessage({
            display = true,
        })
    else
        local Update = false

        local vehicleId = GetVehiclePedIsIn(PlayerPedId(), false)
        if vehicleId > 0 then
            if not PlayerData['InVehicle'] then
                PlayerData['InVehicle'] = true
                Update = true
            end

            if Entity(vehicleId).state.Engine ~= PlayerData['VehicleEngine']  then
                PlayerData['VehicleEngine'] = Entity(vehicleId).state.Engine
                Update = true
            end

            local seatbelt = exports.vehicleSeatbelt:GetPlayerSeatbelt()
            if seatbelt ~= PlayerData['VehicleSeatbelt'] then
                PlayerData['VehicleSeatbelt'] = seatbelt
                Update = true
            end
            
            if PlayerData['VehicleLocked'] ~= Entity(vehicleId).state.Locked then
                PlayerData['VehicleLocked'] = Entity(vehicleId).state.Locked
                Update = true
            end
        else
            local vehicle, coords = lib.getClosestVehicle(GetEntityCoords(PlayerPedId()), 5, true)

            if not PlayerData['RangeVehicle'] then
                if vehicle then
                    PlayerData['RangeVehicle'] = true
                    Update = true
                end
            else
                if not vehicle then
                    PlayerData['RangeVehicle'] = false
                    Update = true
                end
                if vehicle then
                    if PlayerData['VehicleLocked'] == true ~= Entity(vehicle).state.Locked then
                        PlayerData['VehicleLocked'] = Entity(vehicle).state.Locked
                        Update = true
                    end
                end
            end
            if PlayerData['InVehicle'] then
                PlayerData['InVehicle'] = false
                Update = true
            end
        end

        if Update then
            SendNUIMessage({
                display = true,
                RangeVehicle = PlayerData['RangeVehicle'],
                InVehicle = PlayerData['InVehicle'],
                VehicleLock = PlayerData['VehicleLocked'],
                VehicleEngine = PlayerData['VehicleEngine'],
                VehicleSeatbelt = PlayerData['VehicleSeatbelt'],
            })
        end
    end
end

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        local IsLoaded = ESX.IsPlayerLoaded()
		if IsLoaded then
            Sleep = 2000
            if LocalPlayer.state.ToggleKeybind == 1 then
                ShowKeybind()
            end

            if PlayerData['Display'] and LocalPlayer.state.ToggleKeybind == 0 then
                PlayerData['Display']         = false
                PlayerData['OnFoot']          = false
                PlayerData['InVehicle']       = false
                PlayerData['VehicleEngine']   = false
                PlayerData['VehicleLock']     = false
                PlayerData['VehicleSeatbelt'] = false
                PlayerData['RangeVehicle']    = false
                SendNUIMessage({
                    display = false,
                })
            end
        end
        Citizen.Wait(Sleep)
    end
end)

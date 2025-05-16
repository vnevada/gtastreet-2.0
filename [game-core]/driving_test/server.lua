RegisterNetEvent('esx:playerDropped', function(playerId, reason)
    local globalVehicles = GetAllVehicles()
    for i = 1, #globalVehicles, 1 do
        exportPID = string.gsub(GetVehicleNumberPlateText(globalVehicles[i]), 'DRVT', "")
        if tonumber(exportPID) == tonumber(playerId) then
            DeleteEntity(globalVehicles[i])
        end
    end
end)

RegisterServerEvent('DrivingTest:server:ClearVehicle', function(playerId)
    local globalVehicles = GetAllVehicles()
    for i = 1, #globalVehicles, 1 do
        exportPID = string.gsub(GetVehicleNumberPlateText(globalVehicles[i]), 'DRVT', "")
        if tonumber(exportPID) == tonumber(playerId) then
            DeleteEntity(globalVehicles[i])
        end
    end
end)

RegisterServerEvent('DrivingTest:server:FineMoney', function(playerId, value)
    exports.ox_inventory:RemoveItem(playerId, 'money', value)
end)

RegisterServerEvent('DrivingTest:server:debug', function(debug)
    print(debug)
end)
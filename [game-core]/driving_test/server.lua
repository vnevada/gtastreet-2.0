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

RegisterNetEvent("DrivingTest:server:PlayVoice", function(url)
    local src = source
    TriggerClientEvent("DrivingTest:client:PlayVoice", src, url)
end)

RegisterServerEvent('DrivingTest:GiveGiayChungNhan')
AddEventHandler('DrivingTest:GiveGiayChungNhan', function(playerName)
    local src = source
    local itemName = 'giaychungnhan'
    local amount = 1

    local label = ('Giấy Chứng Nhận - %s'):format(playerName or 'Người Chơi')

    local success = exports.ox_inventory:AddItem(src, itemName, amount, {
        label = label,
        description = 'Hoàn Thành Bài Thi Thực Hành Lái Xe'
    })

    if success then
        print(('Đã cấp %s cho %s (%s)'):format(itemName, playerName, src))
    else
        print(('Không thể cấp %s cho player %s'):format(itemName, src))
    end
end)


-- target nhận event và tự đưa chính mình vào xe gần nhất
RegisterNetEvent('putinveh:clientPutOtherInNearest', function(sourceId)
    local ped = PlayerPedId()

    -- Check khoảng cách với người gọi lệnh
    local srcPed = GetPlayerPed(GetPlayerFromServerId(sourceId))
    if srcPed == 0 then return end

    local coords = GetEntityCoords(ped)
    local srcCoords = GetEntityCoords(srcPed)
    if #(coords - srcCoords) > 3.0 then
        ESX.ShowNotification("~r~Bạn không đứng gần người đó.")
        return
    end

    -- Tìm xe gần bạn (target)
    local vehicle = GetClosestVehicle(coords.x, coords.y, coords.z, 5.0, 0, 70)
    if vehicle == 0 or not DoesEntityExist(vehicle) then
        ESX.ShowNotification("~r~Không tìm thấy xe gần bạn.")
        return
    end

    -- Ghế ưu tiên: 2,3,4
    local seats = {2, 3, 4}
    for _, seat in ipairs(seats) do
        if IsVehicleSeatFree(vehicle, seat) then
            TaskWarpPedIntoVehicle(ped, vehicle, seat)
            ESX.ShowNotification("~g~Bạn đã được đưa lên xe.")
            return
        end
    end

    ESX.ShowNotification("~r~Xe này đã hết chỗ trống.")
end)

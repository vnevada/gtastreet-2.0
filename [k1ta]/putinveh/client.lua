RegisterNetEvent('putinveh:clientPutOtherInNearest', function(targetId)
    local targetPed = GetPlayerPed(GetPlayerFromServerId(targetId))
    if not targetPed or targetPed == 0 then return end

    local coords = GetEntityCoords(targetPed)
    local vehicle = GetClosestVehicle(coords.x, coords.y, coords.z, 5.0, 0, 70)

    if vehicle == 0 or not DoesEntityExist(vehicle) then
        ESX.ShowNotification("~r~Không tìm thấy xe gần người chơi này.")
        return
    end

    -- Ghế ưu tiên: 2,3,4
    local seats = {2, 3, 4}
    local put = false

    for _, seat in ipairs(seats) do
        if IsVehicleSeatFree(vehicle, seat) then
            TaskWarpPedIntoVehicle(targetPed, vehicle, seat)
            ESX.ShowNotification("~g~Người chơi đã được đưa lên xe.")
            put = true
            break
        end
    end

    if not put then
        ESX.ShowNotification("~r~Xe này đã hết chỗ trống.")
    end
end)
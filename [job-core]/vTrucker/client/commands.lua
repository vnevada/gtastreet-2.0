local playerId = GetPlayerServerId(PlayerId())

RegisterCommand('startshipment', function(source)
    local playerJob = LocalPlayer.state.mainJob

    if playerJob ~= 'Trucker' then
        return vlib:Notify(playerId, 6000, 'error', 'Không thể Start Shipment', 'Hiện tại, bạn không phải là nhân viên của Truck Company.')
    end
    if GetVehiclePedIsIn(PlayerPedId()) == 0 then
        return vlib:Notify(playerId, 6000, 'error', 'Không thể Start Shipment', 'Bạn cần phải ở trên phương tiện mới có thể sử dụng lệnh này.')
    end

    StartShipment()
end)

RegisterCommand('checkshipments', function(source)
    CheckShipments('supply')
end)
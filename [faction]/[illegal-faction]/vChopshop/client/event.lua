local playerId = GetPlayerServerId(PlayerId())

local Data = nil

function TriggerNetEvent(event, ...)
    if Client.Function.HasResource(Config.TriggerSecurity) then
        if GetConvar('fiveguard_enable', 'true') == 'true' and Config.TriggerSecurity == 'fiveguard' then
            exports["fiveguard"]:ExecuteServerEvent(event, ...)
        else TriggerServerEvent(event, ...)
        end
    end
end

function ClearInvite()
    Data = nil
end

RegisterNetEvent('Chopshop:client:SendInvite', function(data, name)
    if Data then
        return TriggerNetEvent('Chopshop:server:Notify', Data.Starter, 10000, 'error', 'Chưa thể mời người này', 'Họ đang có một lời mời tham gia khác đang chờ họ xác nhận...')
    end

    Data = data

    local alert = lib.alertDialog({
        header = ('Lời mời tham gia của %s'):format(name),
        content = ('Nhiệm vụ cấp %s  \n Phần thưởng: %s GCoin, %s EXP và Dirty Money.  \n Yêu cầu đánh cấp phương tiện %s.'):format(Data.Class, Data.Rewards.GCoin, Data.Rewards.EXP, Data.Vehicle.Model),
        centered = true,
        cancel = true,
        labels = {
            confirm = 'Tham gia',
            cancel  = 'Từ chối'
        }
    })
    if alert == 'confirm' then
        if LocalPlayer.state.Chopshop then
            TriggerNetEvent('Chopshop:server:Notify', Data.Starter, 10000, 'error', 'Không thể mời người này', 'Người này đang trong 1 nhóm khác, họ cần phải rời khỏi nhóm trước.')
            return vlib:Notify(playerId, 6000, 'error', 'Không thể tham gia', 'Bạn đang trong 1 nhóm khác, hãy rời nhóm đó trước thông qua lệnh /chopshop.')
        end

        local res = lib.callback.await('Chopshop:callback:CanInvite', source, Data.Starter)
        if not res then
            TriggerNetEvent('Chopshop:server:Notify', Data.Starter, 10000, 'error', ('%s không thể tham gia'):format(LocalPlayer.state.playerName), 'Họ không thể tham gia vì nhóm bạn đã đến quy trình giao phương tiện.')
            return vlib:Notify(playerId, 6000, 'error', 'Không thể tham gia', 'Nhóm này đã đến bước giao phương tiện, bạn không thể tham gia vào ngay bây giờ.')
        end

        LocalPlayer.state:set('Chopshop', Data, true)
        vlib:Notify(playerId, 10000, 'success', 'Đã tham gia vào nhóm', ('Bạn đã đồng ý lời mời tham gia vào nhóm của %s.'):format(name))
        TriggerNetEvent('Chopshop:server:Notify', Data.Starter, 10000, 'success', 'Lời mời đã được đồng ý', ('%s đã đồng ý tham gia nhóm của bạn.'):format(LocalPlayer.state.playerName))
    else
        vlib:Notify(playerId, 10000, 'success', 'Đã từ chối lời mời', ('Bạn đã từ chối lời mời tham gia vào nhóm của %s.'):format(name))
        TriggerNetEvent('Chopshop:server:Notify', Data.Starter, 10000, 'hint', 'Lời mời đã bị từ chối', ('%s đã từ chối lời mời tham gia của bạn.'):format(LocalPlayer.state.playerName))
        Data = nil
    end
end)

RegisterNetEvent('Chopshop:client:KickPlayer', function(name)
    LocalPlayer.state:set('Chopshop', nil, true)
    vlib:Notify(playerId, 10000, 'hint', 'Đã bị đuổi khỏi nhóm', ('Bạn đã bị đuổi khỏi nhóm bởi %s.'):format(name))
end)

if Config.ClearIfStarterDropped then
    RegisterNetEvent('Chopshop:client:StarterDropped', function(name)
        Data = nil
        LocalPlayer.state:set('Chopshop', nil, true)
        vlib:Notify(playerId, 10000, 'hint', 'Nhóm của bạn đã giải tán', ('Leader %s của nhóm bạn đã thoát khỏi máy chủ, vì thế nhóm bạn đã bị giải tán và nhiệm vụ đã bị hủy bỏ.'):format(name))
    end)
end

RegisterNetEvent('Chopshop:client:CompleteMission', function(name)
    local nData = LocalPlayer.state.Chopshop
    if nData then
        vlib:Notify(playerId, 10000, 'success', 'Đã hoàn thành nhiệm vụ', ('%s đã giao phương tiện %s đến nơi yêu cầu và đã nhận thưởng.'):format(name, nData.Vehicle.Model))
        Wait(1500)        
        local res = lib.callback.await('Chopshop:callback:SetPlayerRewards', source, nData)
        if res then
            vlib:Notify(playerId, 15000, res.type, res.title, res.content)
        else
            vlib:Notify(playerId, 15000, 'error', 'Đã có lỗi xảy ra...', ('Hãy báo IFM để nhận %s GCoin và %s EXP.'):format(nData.Rewards.GCoin, nData.Rewards.EXP))
        end

        LocalPlayer.state:set('Chopshop', nil, true)
        ClearData()
    end
end)

RegisterNetEvent('Chopshop:client:SetTeamInvite', function(data)
    local nData = LocalPlayer.state.Chopshop
    if nData.Starter == data.Starter then
        LocalPlayer.state:set('Chopshop', data, true)
    end
end)

RegisterNetEvent('Chopshop:client:TaskLeaveVehicle', function(plate)
    print('Chopshop:client:TaskLeaveVehicle', plate)
    TaskLeaveAnyVehicle(PlayerPedId(), false, 1)
    local vehicles = lib.getNearbyVehicles(GetEntityCoords(PlayerPedId()), 10, true)
    for i, v in pairs(vehicles) do
        if string.match(GetVehicleNumberPlateText(v.vehicle), plate) then
            TaskLeaveVehicle(PlayerPedId(), v.vehicle, 0)
        end
    end 
end)
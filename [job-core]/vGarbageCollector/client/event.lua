local JobFunc   = exports['job_function']
local vlib      = exports['core_function']

local playerId  = GetPlayerServerId(PlayerId()) or cache.serverId

function TriggerNetEvent(event, ...)
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        exports["fiveguard"]:ExecuteServerEvent(event, ...)
    else TriggerServerEvent(event, ...)
    end
end

RegisterNetEvent('GarbageCollector:client:SetPartyProperties', function(properties, data)
    local Data = LocalPlayer.state.GarbageCollector

    if properties == 'Leader' then
        Data.Leader = data or false
    elseif properties == 'Party' then
        Data.Party = data.data
        if not data.data then
            vlib:Notify(playerId, 10000, 'hint', 'Nhóm của bạn đã giải tán', ('%s đã giải tán nhóm của bạn, bây giờ bạn không còn trong Party nào cả.'):format(data.leader))
        end
    end

    LocalPlayer.state:set('GarbageCollector', Data, true)
end)

RegisterNetEvent('GarbageCollector:server:SendRequestInviteParty', function(PartyTag, leaderId)
    local Data = LocalPlayer.state.GarbageCollector

    local alert = lib.alertDialog({
        header = 'Gừi lời mời tham gia vào nhóm',
        content = ('%s đang muốn bạn tham gia vào nhóm %s của họ. Công việc của nhóm là Garbage Collector.'):format(Player(leaderId).state.playerName, PartyTag),
        centered = true,
        cancel = true,
        labels = {
            confirm = 'Tham gia',
            cancel  = 'Từ chối'
        }
    })
    
    if alert == 'confirm' then
        local data = LocalPlayer.state.GarbageCollector

        data.Party = {
            ID = PartyTag,
            Tag = PartyTag,
            Members = { LocalPlayer.state.playerName }
        }

        LocalPlayer.state:set('GarbageCollector', data, true)

        vlib:Notify(playerId, 10000, 'success', ('Đã tham gia vào nhóm %s'):format(PartyTag), ('Bạn đã chấp nhận lời mời tham gia nhóm của %s.'):format(Player(leaderId).state.playerName))
        vlib:Notify(leaderId, 10000, 'success', ('%s đã chấp nhận tham gia'):format(LocalPlayer.state.playerName), ('%s đã chấp nhận lời mời tham gia nhóm của bạn.'):format(LocalPlayer.state.playerName))

        TriggerNetEvent('GarbageCollector:server:UpdateMemberFromParty', PartyTag)
    else
        vlib:Notify(playerId, 10000, 'hint', 'Từ chối lời mời', ('Bạn đã từ chối lời mời tham gia vào nhóm %s của %s.'):format(PartyTag, Player(leaderId).state.playerName))
        vlib:Notify(leaderId, 10000, 'error', 'Từ chối lời mời', ('%s đã từ chối tham gia nhóm của bạn.'):format(LocalPlayer.state.playerName))
    end
end)

RegisterNetEvent('GarbageCollector:client:UpdateMemberFromParty', function(data)
    local Data = LocalPlayer.state.GarbageCollector

    Data.Party.Members = data or {}

    LocalPlayer.state:set('GarbageCollector', Data, true)
end)

RegisterNetEvent('GarbageCollector:client:KickParty', function(leaderId)
    local Data = LocalPlayer.state.GarbageCollector
    local PartyTag = Data.Party.ID
    Data.Party = nil
    if Data.Leader then
        Data.Leader = false
    end

    vlib:Notify(playerId, 6000, 'error', 'Bạn đã bị kick khỏi nhóm', ('Bạn đã bị đuổi ra khỏi nhóm bởi %s.'):format(Player(leaderId).state.playerName))
    vlib:Notify(leaderId, 6000, 'success', 'Đuổi 1 người khỏi nhóm', ('Bạn đã kick %s ra khỏi nhóm %s.'):format(LocalPlayer.state.playerName, PartyTag))

    
    LocalPlayer.state:set('GarbageCollector', Data, true)
end)

RegisterNetEvent('GarbageCollector:client:StartJobFromParty', function(leaderId, plate)
    local Data = LocalPlayer.state.GarbageCollector

    for i, v in pairs(ESX.Game.GetVehicles()) do
        if GetVehicleNumberPlateText(v) then
            if string.match(GetVehicleNumberPlateText(v), plate) then
                Data.IsVehicle = {ID = v, Plate = plate}
                TriggerNetEvent('GarbageCollector:server:GivePlayerKeys', plate)
                vlib:Notify(playerId, 6000, 'hint', ('%s đã bắt đầu công việc'):format(Player(leaderId).state.playerName), ('%s đã lấy phương tiện và sẵn sàng bắt đầu công việc, hãy đi đến điểm đánh dấu trên baản đồ để lấy phương tiện.'):format(Player(leaderId).state.playerName))

                LocalPlayer.state:set('GarbageCollector', Data, true)
                SetVehicleGarbageZone()
                break
            end
        end
    end
end)

RegisterNetEvent('GarbageCollector:client:SendClientMessage', function(message)
    vlib:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255, message)
end)

RegisterNetEvent('GarbageCollector:client:ResetVehicleFromParty', function(leaderId)
    vlib:Notify(playerId, 6000, 'hint', ('%s đã trả phương tiện'):format(Player(leaderId).state.playerName), ('Phương tiện công việc của nhóm bạn đã được yêu cầu trả lại bởi %s.'):format(Player(leaderId).state.playerName))
    ResetVehicleData()
end)

RegisterNetEvent('GarbageCollector:client:SetPartyCash', function(cash)
    if type(cash) ~= 'number' then
        return print('Có lỗi xảy ra, #ERROR-4: Hãy liên hệ Developer để tiến hành kiểm tra & xử lý lỗi này.')
    end
    exports['core_function']:GivePlayerCash(GetPlayerServerId(PlayerId()), cash or 1)
end)

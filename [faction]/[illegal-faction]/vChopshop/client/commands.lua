local playerId = GetPlayerServerId(PlayerId())

RegisterCommand('chopshop', function(source)
    if not LocalPlayer.state.Chopshop then return vlib:Notify(playerId, 6000, 'error', 'Thao tác không thành công', 'Bạn cần phải ở trong 1 nhóm để thực hiện lệnh này.') end

    SelectOption()
end)

function SelectOption()
    local options = {
        {value = 'view', label = 'Xem nhiệm vụ'},
    }

    if LocalPlayer.state.Chopshop.Starter == playerId then
        if LocalPlayer.state.Chopshop.Invite then
            table.insert(options, {value = 'invite', label = 'Mời thành viên'})
        end
        table.insert(options, {value = 'members', label = 'Quản lý thành viên'})
    end

    local input = lib.inputDialog('Lựa chọn thao tác', {
        { type = 'select',   label = 'Tùy chọn',  options = options, required = true },

    })
    if not input then return end
    local Data = LocalPlayer.state.Chopshop

    if input[1] == 'view' then

        local veh = ''
        if Data.FindVehicle > 1 then
            for _, vData in pairs(Data.Vehicle) do
                if _ ~= Data.FindVehicle then veh = ('%s%s, '):format(veh, vData.Model)
                else veh = ('%s%s'):format(veh, vData.Model) end
            end
        else
            veh = ('%s'):format(Data[1].Model)
        end

        local alert = lib.alertDialog({
            header = ('Nhận nhiệm vụ %s'):format(Data.Key or 'Không xác định'),
            content = ('Nhiệm vụ cấp %s  \n Phần thưởng: %s GCoin, %s EXP và Dirty Money.  \n Yêu cầu đánh cấp phương tiện %s.'):format(Data.Class, Data.Rewards.GCoin, Data.Rewards.EXP, veh),
            centered = true,
            cancel = false,
            labels = {
                confirm = 'Okay!',
            }
        })
        if alert then
            SelectOption()
        end
    elseif input[1] == 'invite' then
        local players = {}
        for i, v in pairs(lib.getNearbyPlayers(GetEntityCoords(PlayerPedId()), 10)) do
            table.insert(players, i, {value = GetPlayerServerId(v.id), label = ('%s (%s)'):format(Player(GetPlayerServerId(v.id)).state.playerName, GetPlayerServerId(v.id))})
        end

        input = lib.inputDialog('Mời thành viên', {
            { type = 'select',   label = 'Người chơi',  options = players, required = true },
        })
        if not input then return end
        
        if Player(tonumber(input[1])).state.Chopshop then
            return vlib:Notify(playerId, 6000, 'error', 'Không thể mời người này', 'Người này đang trong 1 nhóm khác, họ cần phải rời khỏi nhóm trước.')
        end

        local res = lib.callback.await('Chopshop:callback:InvitePlayer', source, input[1], Data)

        if res then vlib:Notify(playerId, 6000, res.type, res.title, res.content)
        else vlib:Notify(playerId, 6000, 'error', 'Đã có lỗi xảy ra, hãy thử lại...')
        end
    elseif input[1] == 'members' then
        
        local players = lib.callback.await('Chopshop:callback:GetPlayerGroup', source, Data.Starter)
        
        for i, v in pairs(players) do
            players[i] = { value = v.id, label = ('[ID: %s] %s'):format(v.id, v.name)}
        end

        print(json.encode(players))

        input = lib.inputDialog('Thành viên nhóm', {
            { type = 'select',   label = 'Người chơi',  options = players, required = true },
            { type = 'checkbox', label = 'Đuổi khỏi nhóm' },
        })
        if not input then return end

        if input[2] then
            local res = lib.callback.await('Chopshop:callback:KickPlayer', source, input[1])
            
            if res then vlib:Notify(playerId, 6000, res.type, res.title, res.content)
            else vlib:Notify(playerId, 6000, 'error', 'Đã có lỗi xảy ra, hãy thử lại...')
            end
        end
    end
end
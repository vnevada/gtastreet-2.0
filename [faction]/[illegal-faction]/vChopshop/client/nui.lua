local vlib = exports.core_function
local playerId = GetPlayerServerId(PlayerId())

--- @params focus boolean
--- @return nil
function OpenNUI(focus)
    local response = lib.callback.await('vChopshop:callback:GetMissionData', source)
    SendNUIMessage({
        display = true,
        data  = response,
    })
    SetNuiFocus(focus, focus)
end

--- @params focus boolean
--- @params clear boolean
--- @return nil
function ClosedNUI(focus, clear)
    SendNUIMessage({
        display = false,
        clear   = clear,
    })
    SetNuiFocus(focus, focus)
end

RegisterNUICallback('selected-item', function(data, cb)
    local Data = LocalPlayer.state.Chopshop

    if Data then return vlib:Notify(playerId, 6000, 'error', 'Bạn đang trong một nhiệm vụ khác, hãy hoàn thành nó trước...') end
    local response = lib.callback.await('vChopshop:callback:GetMissionData', source)

    if response then
        for i, v in pairs(response) do
            if data.key == i then
                if v.Status then
                    local alert = lib.alertDialog({
                        header = ('Nhận nhiệm vụ %s'):format(data.key),
                        content = ('Nhiệm vụ cấp %s  \n Phần thưởng: %s GCoin, %s EXP và Dirty Money.'):format(v.Class, v.Rewards.GCoin, v.Rewards.EXP),
                        centered = true,
                        cancel = true,
                        labels = {
                            confirm = 'Xác nhận',
                            cancel  = 'Hủy bỏ'
                        }
                    })
                    if alert == 'confirm' then
                        local res = lib.callback.await('vChopshop:callback:SetPlayerMission', source, data.key)
                        if not res or not res.Status and res.Starter ~= playerId then vlib:Notify(playerId, 6000, 'error', 'Mission đã có người nhận hoặc không tồn tại.') end

                        if res.FindVehicle > 1 then
                            local veh = ''
                            for _, vData in pairs(res.Vehicle) do
                                if _ ~= res.FindVehicle then veh = ('%s%s, '):format(veh, vData.Model)
                                else veh = ('%s%s'):format(veh, vData.Model) end
                            end

                            vlib:SendClientMessage(playerId, 255, 255, 255, ('~y~[Choshop Mission]~s~ Nhiệm vụ của bạn là ~y~đánh cấp 1 trong %s phương tiện %s~s~ bất kỳ trong thành phố.'):format(res.FindVehicle, veh))
                        else
                            vlib:SendClientMessage(playerId, 255, 255, 255, ('~y~[Choshop Mission]~s~ Nhiệm vụ của bạn là ~y~đánh cấp phương tiện %s~s~ bất kỳ trong thành phố.'):format(res.Vehicle[1].Model))
                        end
                        vlib:SendClientMessage(playerId, 255, 255, 255, '~y~[Choshop Team]~s~ Các lệnh dành cho Leader: ~y~/chopshop~s~.')
                        vlib:SendClientMessage(playerId, 255, 255, 255, '~y~[Choshop Team]~s~ Bạn có thể ~w~quản lý nhóm thông qua lệnh ở~s~ trên và đọc thêm thông tin về nhiệm vụ.')
                        LocalPlayer.state:set('Chopshop', res, true)
                    end
                else
                    vlib:Notify(playerId, 6000, 'error', 'Mission nãy đã có người nhận.')
                end
                break
            end
        end
    end
    ClosedNUI(false, true)
    cb('ok')
end)

RegisterNUICallback('finished', function(data, cb)
    ClosedNUI(false, true)
    cb('ok')
end)

RegisterNUICallback('check-history', function(data, cb)
    local response = lib.callback.await('vInvestment:callbacK:GetPlayerHistory')
    if json.encode(response) == '[]' or not response then return Notify(6000, 'error', 'Không có lịch sử đầu tư.') end
    
    SendNUIMessage({
        display = true,
        type    = 'history',
        history  = response,
    })
    cb('ok')
end)
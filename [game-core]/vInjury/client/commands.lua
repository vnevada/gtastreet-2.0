local self = GetSelf()

if Config.Developer.Commands then
    RegisterCommand('viset', function(source, args)
        local victim = tonumber(args[1])
        local status = args[2]:lower()
        local boolen = args[3]

        if boolen then boolen = true end
        if not boolen then boolen = false end

        TriggerNetEvent('Injury:server:SetPlayerStatus', victim, tonumber(status), boolen)
    end)

    RegisterCommand('debug', function(source)
        LocalPlayer.state:set('Helpup', nil, true)
        LocalPlayer.state:set('Injured', nil, true)
        LocalPlayer.state:set('Dead', nil, true)
    end)
end

RegisterCommand('respawnme', function(source)
    local State = LocalPlayer.state.Dead
    if not State or State and not State.Status then return vlib:Notify(self.id, 6000, 'error', 'Không thể thực hiện', 'Nhân vật của bạn chưa chết, lệnh chỉ cho phép nhân vật đã chết sử dụng.') end
    if State and State.LeftTime > 0 then return vlib:Notify(self.id, 6000, 'error', 'Không thể thực hiện', 'Bạn chưa thể sử dụng lệnh này ngay lúc này.') end
    local alert = lib.alertDialog({
        header = 'Bạn muốn Respawn?',
        content = 'Trong một tình huống vẫn đang diễn ra, nếu bạn sử dụng lệnh này sẽ có khả năng bị kiện vì trốn tránh.\n\nViệc sử dụng lệnh này sẽ khiến nhân vật bạn chết hoàn toàn và sẽ không còn nhớ những gì diễn ra trước đó.\n\nChi phí sử dụng lệnh này là: $200',
        centered = true,
        cancel = true,
        labels = {
            confirm = 'Đồng ý',
            cancel = 'Hủy bỏ'
        }
    })
     
    if alert == 'confirm' then
        TriggerServerEvent('esx_ambulancejob:payFine')
        TriggerNetEvent('Injury:server:FinePlayerCash', 200)
        TriggerServerEvent('vBodydamages:server:RemoveData', self.id)
        RemoveItem()

        LocalPlayer.state:set('Hunger', 50, true)
        LocalPlayer.state:set('Thirst', 50, true)

        LocalPlayer.state:set('handCuff', false, true)
        SetEnableHandcuffs(PlayerPedId(), false)
        LocalPlayer.state.invBusy = true
        TriggerEvent('esx_ambulancejob:revive')
    
        TriggerEvent('ars_ambulancejob:healPlayer', { revive = true, targetServerId = GetPlayerServerId(PlayerId()) })
    end
end)

RegisterCommand('skipems', function(source, args)
    local State = LocalPlayer.state.Dead

    if State and State.Status then return vlib:Notify(self.id, 6000, 'error', 'Không thể thực hiện', 'Bạn không thể sử dụng lệnh này khi nhân vật đã chết.') end
    local InjuredState, HelpupState = LocalPlayer.state.Injured, LocalPlayer.state.Helpup
    if not InjuredState and not HelpupState then
        return vlib:Notify(self.id, 6000, 'error', 'Không thể thực hiện', 'Lệnh chỉ cho phép các nhân vật đang ở trạng thái bị thương sử dụng.')
    end

    if HelpupState and HelpupState.LeftTime > 0 then
        return vlib:Notify(self.id, 6000, 'error', 'Chưa thể thực hiện', ('Bạn chưa thể sử dụng lệnh này ngay lúc này, cần %s giây nữa.'):format(HelpupState.LeftTime))
    end

    if InjuredState and InjuredState.LeftTime > 0 then
        return vlib:Notify(self.id, 6000, 'error', 'Chưa thể thực hiện', ('Bạn chưa thể sử dụng lệnh này ngay lúc này, cần %s giây nữa.'):format(HelpupState.LeftTime))
    end
    ExecuteCommand(('me đang được bác sĩ đưa lên xe và chở về bệnh viện.'):format(name))

    DoScreenFadeOut(5000)
    RespawnPlayer(PlayerPedId(), vector3(294.561, -1448.652, 29.968), 247.5)
    FreezeEntityPosition(PlayerPedId(), true)
    while not IsScreenFadedOut() do
        Wait(50)
    end

    Wait(10000)
    TriggerServerEvent('esx_ambulancejob:setDeathStatus', false)
    LocalPlayer.state:set('Hunger', 50, true)
    LocalPlayer.state:set('Thirst', 50, true)
    SetEntityHealth(PlayerPedId(), GetEntityMaxHealth(PlayerPedId()) - 50)
    ExecuteCommand('me đang được bác sĩ đưa lên giường và kiểm tra cơ thể.')
    Wait(3000)


    vlib:SendClientMessage(self.id, 255, 255, 255, '~r~[SKIP EMS]~s~ Nhân vật bạn đã được các bác sĩ điều trị, bây giờ bạn có thể xuất viện.')
    vlib:SendClientMessage(self.id, 255, 255, 255, '~s~(( Bạn đã phải trả ~r~$150~s~ tiền viện phí ))')
    Wait(1000)
    DoScreenFadeIn(5000)
    FreezeEntityPosition(PlayerPedId(), false)
    TriggerServerEvent('vBodydamages:server:RemoveData', self.id)
    TriggerNetEvent('Injury:server:FinePlayerCash', 150)


    if LocalPlayer.state.invBusy then LocalPlayer.state.invBusy = false end
    LocalPlayer.state:set('handCuff', false, true)
    SetEnableHandcuffs(PlayerPedId(), false)
    TriggerEvent('esx_ambulancejob:revive')
    
    TriggerEvent('ars_ambulancejob:healPlayer', { revive = true, targetServerId = GetPlayerServerId(PlayerId()) })
end)

RegisterCommand('helpup', function(source, args)
    local targetId = tonumber(args[1])
    if self.id == targetId then return vlib:Notify(self.id, 6000, 'error', 'Không thể thực hiện', "Bạn không thể Help Up chính mình.") end
    if type(targetId) ~= 'number' then return vlib:Notify(self.id, 6000, 'error', 'Không thể thực hiện', "Vui lòng nhập giá trị là chữ số.") end

    local playerValid = false
    local playerPed = PlayerPedId()
    for _, id in pairs(ESX.Game.GetPlayers()) do
        local serverId          = GetPlayerServerId(id)
        if serverId == targetId then
            local anotherCoords = GetEntityCoords(GetPlayerPed(id))
            local playerCoords  = GetEntityCoords (playerPed)
            local dist          = #(anotherCoords - playerCoords)
            if Player(serverId).state.Helpup and not Player(serverId).state.Injured and not Player(serverId).state.Dead then
                if dist < 5 then
                    playerValid = true
                    TriggerNetEvent('Injury:server:StartHelpUp', self.id, serverId)
                end
            end
            break
        end
    end
    if not playerValid then
        vlib:Notify(self.id, 6000, 'error', "Không thể thực hiện", "Người chơi bạn vừa nhập không tồn tại trong máy chủ.")
    end
end)
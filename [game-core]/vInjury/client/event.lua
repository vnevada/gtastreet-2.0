AddEventHandler('baseevents:onPlayerDied', function(killerType, deathCoords)
    LocalPlayer.state:set('DeadthCoords', {X = deathCoords[1], Y = deathCoords[2], Z = deathCoords[3]})
    local HelpupState = LocalPlayer.state.Helpup
    local InjuryState = LocalPlayer.state.Injured
    local DeadState   = LocalPlayer.state.Dead
    local Status = nil
    if not HelpupState and not InjuryState and not DeadState then
        Status = 1
    end
    if not Status and not InjuryState and not DeadState then
        Status = 2
    end

    if not Status and not DeadState then
        Status = 3
    end
    SetPlayerStatus(Status or 2, true)
end)

RegisterNetEvent('Injury:client:SetPlayerStatus', function(status, boolen, deathCoords)
    SetPlayerStatus(status, boolen, deathCoords)
end)

RegisterNetEvent('Injury:client:ShowInformation', function()
    TriggerEvent('Injury:client:CountingTime')
    local HelpupState = LocalPlayer.state.Helpup
    local InjuryState = LocalPlayer.state.Injured
    local DeadState   = LocalPlayer.state.Dead

    while HelpupState and HelpupState.Status or InjuryState and InjuryState.Status or DeadState and DeadState.Status do
        Sleep = 1000
        HelpupState = LocalPlayer.state.Helpup
        InjuryState = LocalPlayer.state.Injured
        DeadState   = LocalPlayer.state.Dead

        local Text = {}
        if HelpupState and HelpupState.Status then
            Text = {}
            table.insert(Text, '~w~Nhân vật của bạn ~o~đang bị thương~w~.')
            table.insert(Text, '~w~Hãy ~o~/ems~w~ để gọi cấp cứu hoặc ~o~/skipems~w~.')
            if HelpupState.LeftTime and type(HelpupState.LeftTime) == 'number' and HelpupState.LeftTime > 0 then
                table.insert(Text, ('~w~Bạn có thể ~o~/skipems~w~ sau ~o~%s~w~ giây...'):format(HelpupState.LeftTime))
            else
                table.insert(Text, '~w~Bạn có thể ~o~/skipems~w~ ngay bây giờ.')
            end

        end

        if InjuryState and InjuryState.Status then
            Text = {}
            table.insert(Text, '~w~Nhân vật của bạn ~o~đang bị thương nặng~w~.')
            table.insert(Text, '~w~Hãy ~o~/ems~w~ để gọi cấp cứu hoặc ~o~/skipems~w~.')
            if InjuryState.LeftTime and type(InjuryState.LeftTime) == 'number' and InjuryState.LeftTime > 0 then
                table.insert(Text, ('~w~Bạn có thể ~o~/skipems~w~ sau ~o~%s~w~ giây...'):format(InjuryState.LeftTime))
            else
                table.insert(Text, '~w~Bạn có thể ~o~/skipems~w~ ngay bây giờ.')
            end
        end

        if DeadState and DeadState.Status then
            Text = {}
            SetEntityHealth(PlayerPedId(), GetEntityMaxHealth(PlayerPedId()))
            table.insert(Text, '~w~Nhân vật của bạn ~r~đã chết~w~.')
            if DeadState.LeftTime and type(DeadState.LeftTime) == 'number' and DeadState.LeftTime > 0 then
                table.insert(Text, ('~w~Bạn có thể ~r~/respawnme~w~ sau ~r~%s~w~ giây...'):format(DeadState.LeftTime))
            else
                table.insert(Text, '~w~Bạn có thể ~r~/respawnme~w~ ngay bây giờ.')
            end
        end

        local x, y = 0.5, 0.78
        for i, v in pairs(Text) do
            y += 0.02
            Draw2DText(x, y, v)
            EffectUpdate()
            Sleep = 1
        end

        Citizen.Wait(Sleep)
    end
end)

local Counting = false
RegisterNetEvent('Injury:client:CountingTime', function()
    if Counting then
        Counting = false
        Wait(1000)
        Counting = true
    else
        Counting = true
    end

    local HelpupState = LocalPlayer.state.Helpup
    local InjuryState = LocalPlayer.state.Injured
    local DeadState   = LocalPlayer.state.Dead
    while Counting and HelpupState and HelpupState.Status or InjuryState and InjuryState.Status or DeadState and DeadState.Status do
        Sleep = 1000
        HelpupState = LocalPlayer.state.Helpup
        InjuryState = LocalPlayer.state.Injured
        DeadState   = LocalPlayer.state.Dead

        if HelpupState and HelpupState.Status then
            if HelpupState.LeftTime and type(HelpupState.LeftTime) == 'number' and HelpupState.LeftTime > 0 then
                HelpupState.LeftTime -= 1
                LocalPlayer.state:set('Helpup', HelpupState, true)
            end
        end

        if InjuryState and InjuryState.Status then

            if InjuryState.LeftTime and type(InjuryState.LeftTime) == 'number' and InjuryState.LeftTime > 0 then
                InjuryState.LeftTime -= 1
                LocalPlayer.state:set('Injured', InjuryState, true)
            end
        end

        if DeadState and DeadState.Status then
            if DeadState.LeftTime and 
            type(DeadState.LeftTime) == 'number' and DeadState.LeftTime > 0 then
                DeadState.LeftTime -= 1
                LocalPlayer.state:set('Dead', DeadState, true)
            end
        end

        if not Counting then break end

        Citizen.Wait(Sleep)
    end
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
		local IsLoaded = ESX.IsPlayerLoaded()
		if IsLoaded then
            Sleep = 1000
            local players = lib.getNearbyPlayers(GetEntityCoords(PlayerPedId()), 10, true)
            for _, data in pairs(players) do
                data.id      = GetPlayerServerId(data.id)
                local HelpupState = Player(data.id).state.Helpup
                local InjuryState = Player(data.id).state.Injured
                local DeadState   = Player(data.id).state.Dead

                local Text = {}
                if HelpupState and HelpupState.Status then
                    Text = {}
                    table.insert(Text, '~o~(( Người chơi đang bị thương nhẹ ))')
                    table.insert(Text, ('~n~~o~(( ~w~/helpup %s~o~ hoặc ~w~/damages %s~o~ Để kiểm tra ))'):format(data.id, data.id))
                end
                if InjuryState and InjuryState.Status then
                    Text = {}
                    table.insert(Text, '~o~(( Người chơi đang bị thương ))')
                    table.insert(Text, ('~n~~o~(( ~w~/damages %s~o~ để kiểm tra tình trạng ))'):format(data.id))
                end
                if DeadState and DeadState.Status then
                    Text = {}
                    table.insert(Text, '~r~(( NGƯỜI CHƠI NÀY ĐÃ CHẾT ))')
                end

                local Coords = data.coords-vec3(0.0, 0.0, 0.5)
                for i, v in pairs(Text) do
                    Draw3DText(Coords, v)
                    Sleep = 1
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)
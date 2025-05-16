RegisterNetEvent('vBodydamages:client:SetHelpUpAnimation', function(status, targetId)
    if status then
        local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
        local targetcoords = GetEntityCoords(ped)
        local playerCoords = GetEntityCoords(PlayerPedId())
        local headingX = targetcoords.x - playerCoords.x
        local headingY = targetcoords.y - playerCoords.y
        local heading = GetHeadingFromVector_2d(headingX, headingY)
        SetEntityHeading(PlayerPedId(), heading)

        FreezeEntityPosition(PlayerPedId(), true)
        TaskStartScenarioInPlace(PlayerPedId(), 'CODE_HUMAN_MEDIC_KNEEL', 0, true)
    else
        ClearPedTasks(PlayerPedId())
        FreezeEntityPosition(PlayerPedId(), false)
    end
end)

RegisterNetEvent('vBodydamages:client:SetHelpUpAnimation2', function(status, targetId)
    if status then
        local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
        local targetcoords = GetEntityCoords(ped)
        local playerCoords = GetEntityCoords(PlayerPedId())
        local headingX = targetcoords.x - playerCoords.x
        local headingY = targetcoords.y - playerCoords.y
        local heading = GetHeadingFromVector_2d(headingX, headingY)
        SetEntityHeading(PlayerPedId(), heading)

        while not HasAnimDictLoaded('amb@world_human_stupor@male@idle_a') do Wait(0) RequestAnimDict('amb@world_human_stupor@male@idle_a') end
				
        FreezeEntityPosition(PlayerPedId(), true)
        TaskPlayAnim(PlayerPedId(), 'amb@world_human_stupor@male@idle_a', 'idle_a', 8.0, 0.0, -1, 1, 0, 0, 0, 0)
    else
        FreezeEntityPosition(PlayerPedId(), false)
        ClearPedTasksImmediately(PlayerPedId())
        Wait(5000)
        SetEntityHealth(PlayerPedId(), GetEntityMaxHealth(PlayerPedId())-75)
    end
end)

RegisterNetEvent('BodyDamages:client:HelpUpPlayer', function()
    LocalPlayer.state:set('CanHelpUp', false, true)
end)

RegisterNetEvent('BodyDamages:client:RemoveHelpUp', function()
    LocalPlayer.state:set('CanHelpUp', false, true)
end)

RegisterNetEvent('vBodydamages:client:SetPlayerHelpUp', function(boolen)
    LocalPlayer.state:set('CanHelpUp', boolen, true)
end)

function CheckPlayerHelpUp(victim)
    local name, timestamp, response = lib.callback.await('vBodydamages:callback:GetPlayerDamages', source, GetPlayerServerId(PlayerId()))
    local cantHelp = false
    if response then
        local damages = response
        for i, data in pairs(damages) do
            if string.match(data.caused, 'Ammo') then
                cantHelp = true
            end
        end
        if not cantHelp then
            TriggerServerEvent('vBodydamages:server:SetPlayerHelpUp', victim)
        end
    end
end
Citizen.CreateThread(function()
    while true do
        local Sleep = 60000
        if LocalPlayer.state.IsNewbie then
            local IsNewbie = lib.callback.await('vNewbieStatus:callback:PlayerIsNewbie', source)

            if not IsNewbie then
                LocalPlayer.state:set('IsNewbie', nil, true)
            end
        end
        Citizen.Wait(Sleep)
    end
end)

function Draw3DText(coords, r, g, b, text)
    SetTextColour(r, g, b, 255)
    SetTextScale(0.23, 0.23)
    SetTextFont(0)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(coords.x, coords.y, coords.z-0.07, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

local TagStatus = true

RegisterNetEvent('vNewbieStatus:client:Toggle')
AddEventHandler('vNewbieStatus:client:Toggle', function(status)
    TagStatus = status
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 5000
        if TagStatus then
            local count = false
            for i, v in pairs(ESX.Game.GetPlayers()) do
                local coords = GetEntityCoords(GetPlayerPed(v))
                local playerCoords = GetEntityCoords(PlayerPedId())
                
                local serverId = GetPlayerServerId(v)
                if #(coords - playerCoords) < 5 and Player(serverId).state.IsNewbie and Player(serverId).state.NewbieTag then
                    coords = GetOffsetFromEntityInWorldCoords(GetPlayerPed(v), 0.0, 0.0, 1.18)
                    Draw3DText(coords, 123, 181, 107, '[Newbie]')
                    Sleep = 6
                    count = true
                end
            end
            if not count then Sleep = 3000 end
        end
        Citizen.Wait(Sleep)
    end
end)
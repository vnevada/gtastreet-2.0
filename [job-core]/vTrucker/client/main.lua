local NPC = nil

Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        local distance = #(GetEntityCoords(PlayerPedId()) - vec3(Config.NPC.Coords.x, Config.NPC.Coords.y, Config.NPC.Coords.z))
        if distance < 50 then
            if not NPC then
                NPC = CreateNPC(Config.NPC.Model, Config.NPC.Coords, false)
            else
                distance = #(GetEntityCoords(NPC) - vec3(Config.NPC.Coords.x, Config.NPC.Coords.y, Config.NPC.Coords.z))
                if distance > 5 then
                    NPC = CreateNPC(Config.NPC.Model, Config.NPC.Coords, false)
                end
            end
        else
            if NPC then
                RemoveNPC(NPC)
            end
        end
        Wait(Sleep)
    end
end)

local MainBlip = nil

Citizen.CreateThread(function()
    MainBlip = AddBlipForCoord(Config.Blips.Coords)
    SetBlipSprite(MainBlip, Config.Blips.Icon)
    SetBlipDisplay(MainBlip, 4)
    SetBlipScale(MainBlip, 0.8)
    SetBlipColour(MainBlip, Config.Blips.Color)
    SetBlipAsShortRange(MainBlip, true)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString(Config.Blips.TextColor .. Config.Blips.Text)
    EndTextCommandSetBlipName(MainBlip)
end)

RegisterCommand('shipments', function(source)
    local pData = lib.callback.await('Trucker:callback:GetPlayerCrateCount', source)
    local playerId = GetPlayerServerId(PlayerId())
    vlib:SendClientMessage(playerId, 255, 255, 255, ('Thùng hàng đã bán: ~b~%s~w~ thùng.'):format(pData))
    vlib:SendClientMessage(playerId, 255, 255, 255,  '[1] ~b~Bobcat & 2015 RAM 1500~w~: Không yêu cầu số thùng.')
    vlib:SendClientMessage(playerId, 255, 255, 255, ('[2] ~b~Rumpo, Burrito & 2021 RAM 1500 TRX~w~: %d thùng.'):format(760/2))
    vlib:SendClientMessage(playerId, 255, 255, 255, ('[3] ~b~Boxville~w~: %d thùng.'):format(3760/2))
    vlib:SendClientMessage(playerId, 255, 255, 255, ('[4] ~b~Mule~w~: %d thùng.'):format(11760/2))
    vlib:SendClientMessage(playerId, 255, 255, 255, ('[5] ~b~Benson~w~: %d thùng.'):format(29750/2))
    vlib:SendClientMessage(playerId, 255, 255, 255, ('[6] ~b~Pounder~w~: %d thùng.'):format(67260/2))
end)
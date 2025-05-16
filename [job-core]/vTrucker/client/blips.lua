local playerId = GetPlayerServerId(PlayerId())

local Blip = nil

function SetBlips(BlipName, Coords)

    if Blips then
        RemoveBlip(Blip)
    end

    Blips = AddBlipForCoord(Coords)
    SetBlipSprite(Blips, 8)
    SetBlipDisplay(Blips, 4)
    SetBlipScale(Blips, 1.0)
    SetBlipColour(Blips, 27)
    SetBlipRoute(Blips, true)
    SetBlipRouteColour(Blips, 27)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString(BlipName)
    EndTextCommandSetBlipName(Blips)

    vlib:Notify(playerId, 6000, 'success', 'Đã đánh dấu vị trí', ('Bạn đã đánh dấu vị trí %s trên bản đồ, hãy đi theo điểm đánh dấu trên bản đồ.'):format(BlipName))

    while Blips do
        local Sleep = 10000
        local pCoords = GetEntityCoords(PlayerPedId())
        local distance = #(pCoords - Coords)
        if distance < 50 then
            Sleep = 1000
            if distance < 20 then
                if distance < 4 then
                    RemoveBlip(Blips)
                    break
                end
                DrawMarker(1, Coords-vector(0.0,0.0,1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 3.0, 3.0, 3.0, 222, 0, 0, 255, false, false, 2, true, false, false, false)
                Sleep = 4
            end
        end
        Citizen.Wait(Sleep)
    end
end

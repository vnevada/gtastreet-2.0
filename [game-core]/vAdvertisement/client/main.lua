Citizen.CreateThread(function()
    while true do
        local Sleep = 10000

        for i, v in pairs(Config.Point) do
            local pCoords = GetEntityCoords(PlayerPedId())
            local aCoords = v.Coords
            local dist    = #(pCoords - aCoords)

            if dist < 30 then
                Sleep = 1000
                if dist > 5 and dist < 15 then
                    Sleep = 5
                    local R, G, B = 199, 53, 42
                    if v.Status then R, G, B = 83, 153, 80 end
                    DrawMarker(1, aCoords-vector3(0.0,0.0,1.0), 0, 0, 0, 0.0, 0, 0, 1.5, 1.5, 1.5,  R, G, B, 155, false, true, 2, false, nil, nil, false)
                else
                    if v.Status then
                        Sleep = 3
                        -- Draw3DText(aCoords, '~g~Advertisement~n~~s~(( Bam phim ~g~[E]~s~ de tien hanh dang quang cao ))')
                        if IsControlPressed(0, 38) then
                            vlib:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Hiện tại chức năng này đang được phát triển.')
                            Wait(1000)
                        end
                    else
                        Sleep = 3
                        Draw3DText(aCoords, '~r~Advertisement~n~Diem quang cao nay dang ngung hoat dong')
                    end
                end
            end
        end

        Citizen.Wait(Sleep)
    end
end)
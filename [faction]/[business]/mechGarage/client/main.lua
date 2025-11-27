Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        if LocalPlayer.state.Business then
            Sleep = 5000
            for i, v in pairs(Config.Mechanic) do
                if LocalPlayer.state.Business.tag == i then
                    local pCoords = GetEntityCoords(PlayerPedId())
                    local GarageCoords = vec3(v.GarageCoords.x, v.GarageCoords.y, v.GarageCoords.z)
                    local SpawnCoords = vec3(v.SpawnCoords.x, v.SpawnCoords.y, v.SpawnCoords.z)
                    
                    if GetVehiclePedIsIn(PlayerPedId(), false) == 0 then
                        local gDist = #(GarageCoords - pCoords)
                        if gDist < 20 then
                            Sleep = 1000

                            if gDist >= 4 then
                                Sleep = 2
                                DrawMarker(0, GarageCoords, 0.0, 0.0, 0.0, 0, 0.0, 0.0, 0.8, 0.8, 0.8, 66, 100, 122, 150, false, false, 2, true, false, false, false)
                            else
                                Sleep = 2
                                Client.Function.Draw3DText(('~c~%s~n~Bam ~b~[E]~c~ de tuong tac'):format(v.Name), GarageCoords)
                                if IsControlPressed(0, 38) then
                                    ShowMechGarage(i)
                                    Sleep = 5000
                                end
                            end
                        end
                    else
                        local gDist = #(SpawnCoords - pCoords)
                        if gDist < 20 then
                            Sleep = 1000
                            if gDist >= 4 then
                                Sleep = 2
                                DrawMarker(0, SpawnCoords, 0.0, 0.0, 0.0, 0, 0.0, 0.0, 0.8, 0.8, 0.8, 66, 100, 122, 150, false, false, 2, true, false, false, false)
                            else
                                Sleep = 2
                                Client.Function.Draw3DText(('~c~%s~n~Bam ~b~[E]~c~ de tuong tac'):format(v.Name), SpawnCoords)
                                if IsControlPressed(0, 38) then
                                    DespawnVehicle(i, GetVehicleNumberPlateText(GetVehiclePedIsIn(PlayerPedId(), false)))
                                    Sleep = 5000
                                end
                            end
                        end
                    end
                end
                
            end
        end
        Citizen.Wait(Sleep)
    end
end)
if Config.Interaction == 'is_interaction' then

    Citizen.CreateThread(function()
        if Client.Function.HasResource(Config.Interaction) then
            for i, v in pairs(Config.Manufacturing) do
                if v.Status then
                    for CraftName, Data in pairs(v.Position) do
                        for id, Coords in pairs(Data.Coords) do
                            local coords = vec3(Coords.x, Coords.y, Coords.z)
                            exports[Config.Interaction]:addInteractionCoords(CraftName, coords, {
                                hideSquare = false,
                                checkVisibility = false,
                                showInVehicle = false,
                                distance = 5.0,
                                distanceText = 1.0,
                                offset = Data.Offset,
                                options = Data.Option
                            })
                        end
                    end
                end
            end
        end
    end)

elseif Config.Interaction == '3dText' then
    Citizen.CreateThread(function()
        while true do
            local Sleep = 5000
            local pCoords = GetEntityCoords(PlayerPedId())
            for i, v in pairs(Config.Manufacturing) do
                if v.Status then
                    for CraftName, Data in pairs(v.Position) do
                        for id, Coords in pairs(Data.Coords) do
                            local coords = vec3(Coords.x, Coords.y, Coords.z)
                            local pDistance = #(pCoords - coords)

                            if pDistance < 5 then
                                local title = ('~c~%s\nBam phim ~y~[E]~c~ de che tao'):format(Config.Label[CraftName][Config.Interaction])
                                Client.Function.Draw3DText(title, coords)
                                
                                Sleep = 1
                            end
                        end
                    end
                end
            end
            Wait(Sleep)
        end
    end)

end
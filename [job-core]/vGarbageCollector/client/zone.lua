Citizen.CreateThread(function()
    while true do
        if Config.ZoneData.Debug then
            for i, v in pairs(Config.GarbageZone) do
                DrawMarker(1, v.Coords+vec3(0.0,0.0, 1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, v.Distance, v.Distance, v.Distance, 31, 161, 48, 255, false, false, 2, false, false, false, false)
            end
        end
        Wait(0)
    end
end)
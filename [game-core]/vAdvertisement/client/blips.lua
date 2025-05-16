local Blips = {}
Citizen.CreateThread(function()
    for i, v in pairs(Config.Point) do
        if v.Blip.Show then
            local Text = '~r~Advertisement (Closed)'
            if v.Status then
                Text = '~g~Advertisement'
            end
            Blips[i] = AddBlipForCoord(v.Coords)
            SetBlipSprite(Blips[i], v.Blip.Sprite)
            SetBlipDisplay(Blips[i], 4)
            SetBlipScale(Blips[i], 0.8)
            SetBlipColour(Blips[i], v.Blip.Color)
            SetBlipAsShortRange(Blips[i], true)
            BeginTextCommandSetBlipName("STRING")
            AddTextComponentString(Text)
            EndTextCommandSetBlipName(Blips[i])
        end
    end
end)
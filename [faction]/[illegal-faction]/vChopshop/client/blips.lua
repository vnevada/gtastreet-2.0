local Blip = nil
if Config.NPC.Blip.Enable then
    Citizen.CreateThread(function()
        local Coords = vec3(Config.NPC.Coords.x, Config.NPC.Coords.y, Config.NPC.Coords.z)
        Blip = AddBlipForCoord(Coords)
        SetBlipSprite(Blip, Config.NPC.Blip.Icon)
        SetBlipDisplay(Blip, 4)
        SetBlipScale(Blip, 0.8)
        SetBlipColour(Blip, 6)
        SetBlipAsShortRange(Blip, true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString(Config.NPC.Blip.Name)
        EndTextCommandSetBlipName(Blip)
    end)
end
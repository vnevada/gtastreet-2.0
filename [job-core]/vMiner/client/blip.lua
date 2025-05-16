local JobBlip
Citizen.CreateThread(function()
    JobBlip = AddBlipForCoord(Config.Blips.Coords)
    SetBlipSprite(JobBlip, Config.Blips.Sprite)
    SetBlipDisplay(JobBlip, 4)
    SetBlipScale(JobBlip, 0.9)
    SetBlipColour(JobBlip, Config.Blips.Color)
    SetBlipAsShortRange(JobBlip, true)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString(Config.Blips.Name)
    EndTextCommandSetBlipName(JobBlip)
end)

local Smelting = {}
Citizen.CreateThread(function()
    for i, v in pairs(Config.Smelting) do
        local Coords = vec3(v.Coords.x, v.Coords.y, v.Coords.z)
        Smelting[i] = AddBlipForCoord(Coords)
        SetBlipSprite(Smelting[i], 436)
        SetBlipDisplay(Smelting[i], 4)
        SetBlipScale(Smelting[i], 0.9)
        SetBlipColour(Smelting[i], 47)
        SetBlipAsShortRange(Smelting[i], true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString('~o~Smelting')
        EndTextCommandSetBlipName(Smelting[i])
    end
end)

local Cleaning = {}
Citizen.CreateThread(function()
    for i, v in pairs(Config.Cleaning) do
        local Coords = vec3(v.Coords.x, v.Coords.y, v.Coords.z)
        Cleaning[i] = AddBlipForCoord(Coords)
        SetBlipSprite(Cleaning[i], 66)
        SetBlipDisplay(Cleaning[i], 4)
        SetBlipScale(Cleaning[i], 0.9)
        SetBlipColour(Cleaning[i], 47)
        SetBlipAsShortRange(Cleaning[i], true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString('~o~Cleaning Ore')
        EndTextCommandSetBlipName(Cleaning[i])
    end
end)
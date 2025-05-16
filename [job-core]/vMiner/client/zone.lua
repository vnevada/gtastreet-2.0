local PlayerData = {
    InCave = false,
    InSmelting = false,
    InCleaning = false,
}

local Cave = {}
local Smelting = {}
local Cleaning = {}

function IsPlayerCave()
    return PlayerData.InCave
end

Citizen.CreateThread(function()

    while not Until.Function.HasResource('PolyZone') do
        print('PolyZone chưa được khởi động, vui lòng chờ...')
        Wait(5000)
    end

    for name, data in pairs(Config.Cave) do
        Cave[name] = PolyZone:Create(data.Coords, {
            name        = "Cave_" .. name,
            minZ        = data.MinZ,
            maxZ        = data.MaxZ,
            debugGrid   = Config.PolyZone.debugGrid,
            debugPoly   = Config.PolyZone.debugPoly,
            gridDivisions = Config.PolyZone.gridDivisions,
        })
        Cave[name]:onPointInOut(function()
            return GetEntityCoords(PlayerPedId())
        end, function(isPointInside, point)
            if isPointInside then
                PlayerData.InCave = name
                -- StartMinerData()
            else
                PlayerData.InCave = false
            end
        end)
    end
end)

function IsPlayerSmelting()
    return PlayerData.InSmelting
end

Citizen.CreateThread(function()

    while not Until.Function.HasResource('PolyZone') do
        print('PolyZone chưa được khởi động, vui lòng chờ...')
        Wait(5000)
    end

    for name, data in pairs(Config.Smelting) do
        Smelting[name] = PolyZone:Create(data.Zone, {
            name        = "Smelting_" .. name,
            minZ        = data.MinZ,
            maxZ        = data.MaxZ,
            debugGrid   = Config.PolyZone.debugGrid,
            debugPoly   = Config.PolyZone.debugPoly,
            gridDivisions = Config.PolyZone.gridDivisions,
        })
        Smelting[name]:onPointInOut(function()
            return GetEntityCoords(PlayerPedId())
        end, function(isPointInside, point)
            if isPointInside then
                PlayerData.InSmelting = name
                -- StartSmeltingData()
            else
                PlayerData.InSmelting = false
            end
        end)
    end
end)

function IsPlayerInCleaning()
    return PlayerData.InCleaning
end

Citizen.CreateThread(function()
    while not Until.Function.HasResource('PolyZone') do
        print('PolyZone chưa được khởi động, vui lòng chờ...')
        Wait(5000)
    end
    
    for name, data in pairs(Config.Cleaning) do
        Cleaning[name] = PolyZone:Create(data.Zone, {
            name        = "Cleaning_" .. name,
            minZ        = data.MinZ,
            maxZ        = data.MaxZ,
            debugGrid   = Config.PolyZone.debugGrid,
            debugPoly   = Config.PolyZone.debugPoly,
            gridDivisions = Config.PolyZone.gridDivisions,
        })
        Cleaning[name]:onPointInOut(function()
            return GetEntityCoords(PlayerPedId())
        end, function(isPointInside, point)
            if isPointInside then
                PlayerData.InCleaning = name
            else
                PlayerData.InCleaning = false
            end
        end)
    end
end)


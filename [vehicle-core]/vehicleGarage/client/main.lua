local GarageZone = {}
local Blips = {}
local PlayerData = {
    InGarage = nil,
}

Citizen.CreateThread(function()

    for name, data in pairs(Config.GarageInfo) do
        if data.Status then
            GarageZone[name] = PolyZone:Create(data.Zone, {
                name        = "Garage_"..name,
                minZ        = data.MinZ,
                maxZ        = data.MaxZ,
                debugGrid   = Config.PolyZone.debugGrid,
                debugPoly   = Config.PolyZone.debugPoly,
                gridDivisions = Config.PolyZone.gridDivisions,
            })

            GarageZone[name]:onPointInOut(function()
                return GetEntityCoords(PlayerPedId())
            end, function(isPointInside, point)
                if isPointInside then PlayerData.InGarage = name
                else PlayerData.InGarage = nil
                end
            end)

            Blips['garage'] = AddBlipForCoord(data.Coords)
            SetBlipSprite(Blips['garage'], Config.BlipInfo.Icon)
            SetBlipDisplay(Blips['garage'], 4)
            SetBlipScale(Blips['garage'], 0.8)
            SetBlipColour(Blips['garage'], Config.BlipInfo.Color)
            SetBlipAsShortRange(Blips['garage'], true)
            BeginTextCommandSetBlipName("STRING")
            AddTextComponentString(data.Name)
            EndTextCommandSetBlipName(Blips['garage'])
        end
    end
end)

function GetPlayerInGarage()
    return PlayerData.InGarage
end

function FirstToUpper(str)
    return (str:gsub("^%l", string.upper))
end

function GetGarageName(zone)
    local zone, select = zone, true
    select = Config.GarageInfo[zone].Status

    if Config.GarageInfo[zone].Name then
        zone = Config.GarageInfo[zone].Name
    else
        zone = FirstToUpper(zone)
    end
    return zone, select
end
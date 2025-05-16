function GetGarageParking(zone)
    return Config.GarageInfo[zone].Parking
end

exports("GetGarageParking", GetGarageParking)
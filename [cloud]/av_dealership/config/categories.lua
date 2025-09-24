Config = Config or {}
Config.Categories = { -- Based on the veh category we will use basePrice at the moment of registering vehicles
    ["0"] = {value = "compacts", label = "Compacts", basePrice = 1000},
    ["1"] = {value = "sedans", label = "Sedans", basePrice = 1000},
    ["2"] = {value = "suvs", label = "SUVs", basePrice = 1000},
    ["3"] = {value = "coupes", label = "Coupes", basePrice = 1000},
    ["4"] = {value = "muscle", label = "Muscle", basePrice = 1000},
    ["5"] = {value = "sportsclassic", label = "Sports Classics", basePrice = 1000},
    ["6"] = {value = "sports", label = "Sports", basePrice = 1000},
    ["7"] = {value = "super", label = "Super", basePrice = 1000},
    ["8"] = { value = "motorcycles", label = "Motorcycles", basePrice = 1000 },
    ["9"] = {value = "offroad", label = "Off-road", basePrice = 1000},
    ["10"] = {value = "industrial", label = "Industrial", basePrice = 1000},
    ["11"] = {value = "utility", label = "Utility", basePrice = 1000},
    ["12"] = {value = "vans", label = "Vans", basePrice = 1000},
    ["13"] = {value = "cycles", label = "Cycles", basePrice = 1000},
    ["14"] = {value = "boats", label = "Boats", basePrice = 1000},
    ["15"] = {value = "helicopters", label = "Helicopters", basePrice = 1000},
    ["16"] = {value = "planes", label = "Planes", basePrice = 1000},
    ["17"] = {value = "service", label = "Service", basePrice = 1000},
    ["18"] = {value = "emergency", label = "Emergency", basePrice = 1000},
    ["19"] = {value = "military", label = "Military", basePrice = 1000},
    ["20"] = {value = "commercial", label = "Commercial", basePrice = 1000},
    ["21"] = {value = "trains", label = "Trains", basePrice = 1000},
    ["22"] = {value = "openwheel", label = "Open Wheel", basePrice = 1000},
}

-- Used for ESX garage (table "owned_vehicles" > field "type")
Config.DefaultType = "car"
Config.Types = {
    ['boats'] = "boat",
    ['helicopters'] = "helicopter",
}
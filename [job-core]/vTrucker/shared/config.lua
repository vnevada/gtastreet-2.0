vlib = exports.core_function 

Config = {}

Config.Language = 'vi'

Config.JobName = 'Trucker'

Config.Lib = 'ox_lib'
Config.Interaction = 'ox_target'
Config.TriggerSecurity = 'fiveguard'

Config.Logs = {
    Enable = true,
    Name   = 'v.youngnigga',
    Hooks  = 'https://discordapp.com/api/webhooks/1222054027387469855/ME1FnYLiTD8FXHlahpI2B7uTvyb6YOyE3yDeNFOUziMOS3IYzZNUuP3KNeeQ1a4oLQ15'
}

Config.NPC = {
    Model   = `ig_stevehains`,
    Coords  = vector4(797.820, -2988.613, 6.020, 90.78),
    Interaction = 'NPC_TRUCKER'
}

Config.Blips = {
    Enable    = true,
    Text      = 'Trucker',
    TextColor = '~b~',
    Icon      = 477,
    Color     = 3,
    Coords    = vector3(797.820, -2988.613, 6.020),
}

Config.Status = {
    TrunkObject = true, 
}

Config.TruckVehicles = {
    [`BOBCATXL`]    = { CrateCount =     0, MaxCrate =  3},
    [`dl2016`]      = { CrateCount =     0, MaxCrate =  3},
    [`RUMPO`]       = { CrateCount =   380, MaxCrate =  5},   
    [`BURRITO3`]    = { CrateCount =   380, MaxCrate =  5},
    [`theramtrx21`] = { CrateCount =   380, MaxCrate =  5},
    [`BOXVILLE3`]   = { CrateCount =  1500, MaxCrate =  8},
    [`MULE3`]       = { CrateCount =  4000, MaxCrate = 12},
    [`BENSON`]      = { CrateCount = 9000, MaxCrate = 15},
    [`POUNDER`]     = { CrateCount = 20000, MaxCrate = 20},
}
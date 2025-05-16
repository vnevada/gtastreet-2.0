vlib = exports.core_function 

Config = {}

Config.Language = 'vi'

Config.JobName = 'Trucker'

Config.Lib = 'ox_lib'
Config.Interaction = 'is_interaction'
Config.TriggerSecurity = 'fiveguard'

Config.Logs = {
    Enable = true,
    Name   = 'v.youngnigga',
    Hooks  = 'https://discord.com/api/webhooks/1254751596294836375/BP3Ga25e5gbHAKKavmFHenRw1aoY7MAEL1XlqMjgsX_K-p3FbBQz9sUpXsbWaEL-tFkl'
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
    [`RUMPO`]       = { CrateCount =   760/2, MaxCrate =  5},   
    [`BURRITO3`]    = { CrateCount =   760/2, MaxCrate =  5},
    [`theramtrx21`] = { CrateCount =   760/2, MaxCrate =  5},
    [`BOXVILLE3`]   = { CrateCount =  3760/2, MaxCrate =  8},
    [`MULE3`]       = { CrateCount = 11760/2, MaxCrate = 12},
    [`BENSON`]      = { CrateCount = 29760/2, MaxCrate = 15},
    [`POUNDER`]     = { CrateCount = 67260/2, MaxCrate = 20},
}
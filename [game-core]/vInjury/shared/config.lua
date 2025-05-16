vlib = exports.core_function

Config = {}

Config.Framework = 'esx' -- [[ Available: esx, standalone ]
Config.Lib = 'ox_lib'    -- [[ Available: ox_lib, esx ]]
Config.Inventory = 'ox_inventory' -- [[ Available: ox_inventory ]]
Config.TriggerSecurity = 'fiveguard'  -- [[ Available: none, fiveguard ]] *(Current only fiveguard)

Config.Developer = {
    Debug = false,
    Commands = false,
}

Config.Cooldown = {
    Injury = 200,
    Dead   = 600,
}
vlib = exports.core_function

Config = {}

Config.Maintenance      = false
Config.Lib              = 'ox_lib' -- [[ Available: ox_lib, esx ]]

Config.Permission       = false
Config.Inventory        = 'ox_inventory'   -- [[ Available: ox_inventory ]] *(Current only ox_inventory)
Config.Interaction      = 'is_interaction' -- [[ Available: is_interaction, 3dText (if u dont have is_interaction) ]]
Config.TriggerSecurity  = 'fiveguard'  -- [[ Available: none, fiveguard ]] *(Current only fiveguard)


Config.Pot  = {
    Outdoor = true, -- Có thể trồng ngoài trời? | True or False
    Indoor  = true, -- Có thể trồng trong nhà?  | True or False

    Plant   = 'weed_pot_empty',
    Growth  = {
        [0] = 'weed_pot_empty',
        [1] = 'sf_prop_sf_weed_01_small_01a',
        [2] = 'sf_prop_sf_weed_med_01a',
        [3] = 'sf_prop_sf_weed_lrg_01a',
    },
}

Config.Ratio = {
    Increase = {
        Growth = 0.0005     -- 0.0005 / 1 giây -- Mức tăng trưởng sẽ tăng trong 1 giây.
    },
    Decrease = {
        Hydration = 0.0015, -- 0.0015 / 1 giây -- Mức nước sẽ giảm trong 1 giây.
    },
    LackOfHydration = 1200  -- 20 phút -- Thời gian cây sẽ hư nếu thiếu nước đến 20 phút. 
}
vlib = exports.core_function

Config = {}

Config.Framework = 'esx' -- [[ Available: esx, standalone ]
Config.Lib = 'ox_lib'    -- [[ Available: ox_lib, esx ]]
Config.Inventory = 'ox_inventory' -- [[ Available: ox_inventory ]]
Config.TriggerSecurity = 'fiveguard'  -- [[ Available: none, fiveguard ]] *(Current only fiveguard)


Config.Blips = {
    Sprite = 559,
    Color  = 0,
    Name   = '~y~Miner',
    Coords = vec3(-595.956, 2089.035, 131.412)
}

Config.Developer = {
    Debug = false,
    Commands = false,
}

Config.PolyZone = {
    debugGrid = false,
    debugPoly = false,
    gridDivisions = 70,
}

Config.Degrade = {
    Hunger = 1,
    Thirsty = 2,
}

Config.Cave = {
    ['GalileoRd'] = {
        Coords = {
            vec2(-601.221, 2088.320),
            vec2(-559.254, 1851.744),
            vec2(-472.587, 1890.331),
            vec2(-420.322, 2016.725),
            vec2(-428.337, 2081.775),
        },
        MinZ = 125.0,
        MaxZ = 140.0,
    }
}

Config.MiningCoords = {
    vec4(-552.436, 1995.820, 127.103, 118.136),
    vec4(-548.858, 1990.180, 127.026, 122.56),
    vec4(-548.862, 1994.886, 127.283, 308.309),
    vec4(-550.640, 1997.978, 127.061, 306.291),
    vec4(-545.027, 1988.138, 127.207, 313.188),
    vec4(-542.818, 1981.025, 127.007, 242.384),
    vec4(-542.130, 1976.122, 127.050, 280.486),
    vec4(-533.039, 1979.513, 127.141, 173.294),
    vec4(-531.076, 1981.807, 126.969, 351.216),
}

Config.MiningRewards = {
    { Chance = 80, Item = 'ore',    Min = 1, Max = 1 },
    { Chance = 20, Item = 'coal',   Min = 1, Max = 1 },
}

Config.CleaningDuration = 15 * 1000
Config.CleaningRewards = {
    { Chance = 40, Item = 'bauxite_raw',   Min = 1, Max = 5, Scarce = false}, -- Quặng bô-xít ( nhôm
    { Chance = 85, Item = 'copper_raw',    Min = 1, Max = 3, Scarce = false}, -- Quặng đồng
    { Chance = 40, Item = 'iron_raw',      Min = 1, Max = 2, Scarce = false}, -- Quặng sắt
    { Chance = 20, Item = 'gold_raw',      Min = 1, Max = 1, Scarce = false}, -- Quặng vàng
    { Chance =  1, Item = 'diamond_raw',   Min = 1, Max = 1, Scarce = true}, -- Quặng Diamond
    { Chance =  1, Item = 'emerald_raw',   Min = 1, Max = 1, Scarce = true}, -- Quặng Emerald
    { Chance =  1, Item = 'ruby_raw',      Min = 1, Max = 1, Scarce = true}, -- Quặng Ruby
    { Chance =  1, Item = 'sapphire_raw',  Min = 1, Max = 1, Scarce = true}, -- Quặng Sapphire
}

Config.Cleaning = {
    ['Route68'] = {
        Coords = vec4(-344.503, 3022.064, 14.505, 94.404),
        Zone = {
            vec2(-335.436, 3014.424),
            vec2(-361.463, 3011.369),
            vec2(-382.043, 3015.286),
            vec2(-374.454, 3021.688),
            vec2(-360.512, 3027.107),
            vec2(-343.945, 3032.675),
        },
        MinZ = 8.0,
        MaxZ = 23.0,
    }
}

Config.CraftCoords = vec4(1070.934, -2006.143, 32.083, 318.364)
Config.Smelting = {
    ['ElRanchoBlvd'] = {
        Coords = vec4(1088.070, -2001.382, 30.879, 145.336),
        Zone = {
            vec2(1065.318, -1999.757),
            vec2(1111.151, -2029.999),
            vec2(1131.944, -2001.502),
            vec2(1110.360, -1987.683),
            vec2(1104.167, -1993.193),
            vec2(1075.563, -1975.246),
        },
        MinZ = 25.0,
        MaxZ = 43.0,
    }
}

Config.SmeltingItems = {
    ['steel'] = {
        { Item = 'iron_raw',    Count = 1 },
        { Item = 'coal',        Count = 2 }
    },
    -------------------------
    ['bauxite'] = {
        { Item = 'bauxite_raw',  Count = 2 }
    },
    -------------------------
    ['copper'] = {
        { Item = 'copper_raw',  Count = 2 }
    },
    -------------------------
    ['iron'] = {
        { Item = 'iron_raw',    Count = 3 }
    },
    ['silver'] = {
        { Item = 'copper',    Count = 2 },
        { Item = 'gold_raw',  Count = 1 }
    },
    -------------------------
    ['aluminum'] = nil,
    -------------------------
    ['charcoal'] = {
        { Item = 'coal',        Count = 2 }
    },
    -------------------------
    ['gold'] = {
        { Item = 'gold_raw', Count = 5 },
        { Item = 'coal',     Count = 10 }
    },
    -------------------------
    ['diamond'] = {
        { Item = 'diamond_raw', Count = 3 }
    },
    -------------------------
    ['emerald'] = {
        { Item = 'emerald_raw', Count = 2 }
    },
    -------------------------
    ['ruby'] = {
        { Item = 'ruby_raw',    Count = 2 }
    },
    -------------------------
    ['sapphire'] = {
        { Item = 'sapphire_raw', Count = 2 }
    },
    -------------------------
}
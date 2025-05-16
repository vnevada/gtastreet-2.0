vlib = exports.core_function 

Config = {}

Config.Language = 'vi'

Config.Logs = {
    Enable = true,
    Name   = 'v.youngnigga',
    Hooks  = 'https://discord.com/api/webhooks/1254751596294836375/BP3Ga25e5gbHAKKavmFHenRw1aoY7MAEL1XlqMjgsX_K-p3FbBQz9sUpXsbWaEL-tFkl'
}

Config.NPC = {
    Model   = `s_m_m_gardener_01`,
    Coords  = vector4(-322.249, -1545.811, 31.019, 265.809),
    Interaction = 'NPC_GARBAGE_COLLECTOR'
}

Config.Blips = {
    Enable    = true,
    Text      = 'Garbage Collector',
    TextColor = '~y~',
    Icon      = 318,
    Color     = 5,
    Coords    = vector3(-322.249, -1545.811, 31.019),
}

Config.Trashbag = {
    Min = 500,
    Max = 1000,
}

Config.Classify = {
    Enable    = true,
    Text      = 'Khu phan loai rac',
    TextColor = '~y~',
    Icon      = 467,
    Color     = 5,
    GarbageRate = 1.5, -- Tất là (gram của Trashbag/GarbageRate) > sẽ được số gram của Recycling/Organic/Inorganic
                       -- Example: 750g Trashbag/1.5 > 500g (Recycling or Organic or Inorganic)
    Coords          = vec3(-588.580, -1637.107, 19.933),
    CoordsInside    = vec3(-597.706, -1607.127, 27.010),
    CoordsOutside   = vec3(-600.954, -1586.196, 26.751),
}

Config.PartyBonus = {
    { partyCount = 3, rate = 1.7 }, -- 3 người/1 Party sẽ được hưởng 1.5%
    { partyCount = 4, rate = 2.3 }
}

Config.Disposal = {
    Enable    = true,
    Text      = 'Disposal Garbage',
    TextColor = '~g~',
    Icon      = 467,
    Color     = 25,
    RandomMax = 30,
    Data    = {
        ['Recycling'] = {
            Text   = '~g~Recycling Disposal~w~~n~Bam phim ~g~[E]~w~ de tien hanh xu ly',
            RGB    = {255, 255, 255},
            Coords = vector3(1276.346, -1990.365, 43.526),
            ProgressTime = 15000,
            Price  = 0.3*2, -- $0.1/1gram rác
            -- (0.1 * 1000) * 10 - Công thức: (Price * 1000gram) * 10kg
            -- > 10kg == 1000
            Random = { Min = 0, Max = 10 },
        },
        ['Organic'] = {
            Text   = '~g~Organic Disposal~w~~n~Bam phim ~g~[E]~w~ de tien hanh xu ly',
            RGB    = {255, 255, 255},
            Coords = vector3(995.845, -2533.563, 28.300),
            ProgressTime = 15000,
            Price  = 0.4*3, -- $0.1/1gram rác
            -- (0.1 * 1000) * 10 - Công thức: (Price * 1000gram) * 10kg
            -- > 10kg == 1000
            Random = { Min = 11, Max = 18 },
        },
        ['Inorganic'] = {
            Text   = '~g~Inorganic Disposal~w~~n~Bam phim ~g~[E]~w~ de tien hanh xu ly',
            RGB    = {255, 255, 255},
            Coords = vector3(729.827, -1291.548, 26.284),
            ProgressTime = 15000,
            Price  = 0.1*2, -- $0.1/1gram rác
            -- (0.1 * 1000) * 10 - Công thức: (Price * 1000gram) * 10kg
            -- > 10kg == 1000
            Random = { Min = 19, Max = 30 },
        }
    }
}

Config.Keys = {
    Garbage = {
        Pickup      = 38,
        Throw       = 38,
        Classify    = 38,
        TakeTrashbag = 38,
        Disposal    = 38,
    }
}

Config.Job = {
    Name    = 'Garbage Collector',
    Vehicle = {
        Name    = 'trash',
        Weight  = 10000,
        Marker  = true,
        Blips   = true,
        Garbage = {
            ['Trashbag'] = {},
            ['Recycling'] = {},
            ['Organic']   = {},
            ['Inorganic'] = {},
        },
        Statebag = 'TrashData'
    },
    VehicleSpawn = {
        vec4(-334.143, -1564.981, 25.231, 56.514),
        vec4(-348.697, -1567.322, 25.229, 18.114),
        vec4(-369.163, -1527.127, 27.776, 174.971),
        vec4(-347.942, -1521.177, 27.729, 271.811)
    },
    Props = {
        ['Trashbag'] = {
            model   = 'hei_prop_heist_binbag',
            hash    = GetHashKey(`hei_prop_heist_binbag`),
            bone    = 57005,
            offset  = {
                x  = 0.12, y  = 0.0,   z  = 0.00,
                rx = 25.0, ry = 270.0, rz = 180.0
            }
        }
    },
    Dumpster = {
        `prop_dumpster_01a`,
        `prop_dumpster_02a`,
        `prop_dumpster_02b`,
        `prop_dumpster_03a`,
        `prop_dumpster_04a`,
        `prop_dumpster_04a`,
        `prop_dumpster_3a`,
        `prop_bin_08a`,
    }
}

Config.Personal = {
    StateBag = {
        Name = 'GarbageCollector',
        Value = {
            IsVehicle = nil,
            Party = {
                ID = '',
                Tag = '',
                Members = {}
            },
            Leader = false,
        }
    },
}

Config.ZoneData = {
    Debug = false,
    Garbage = {
        Marker = false,
        Outline = {
            Enable = true,
            RBGA = {36, 191, 39, 180}
        }
    }
}

Config.Clothing = {
    [`mp_m_freemode_01`] = {
        Outfit = {
            { Component = 11, Drawable =  56 }, -- Jacket
            { Component =  8, Drawable =  59 }, -- Shirt
            { Component =  6, Drawable =  50 }, -- Shoes
            { Component =  3, Drawable = 203 }, -- Hand
            { Component =  4, Drawable =   9 }, -- Pants
        },
        HideComponent = {
            { Component = 9, Drawable = 0 }, -- Armour
        }
    },
    [`mp_f_freemode_01`] = {
        Outfit = {
            { Component = 11, Drawable =  0 }, -- Jacket
            { Component =  8, Drawable = 36 }, -- Shirt
            { Component =  6, Drawable = 52 }, -- Shoes
            { Component =  3, Drawable = 76 }, -- Hand
            { Component =  4, Drawable = 45 }, -- Pants
        },
        HideComponent = {
            { Component = 9, Drawable = 0 }, -- Armour
        }
    }
}

Config.GarbageZone = {
    ['Macdonald Street'] = {
        Coords = vector3(276.203, -1672.181, 29.363),
        Distance = 350.0
    },

    ['Grove Street'] = {
        Coords = vector3(9.539, -1861.574, 24.510),
        Distance = 350.0
    },

    ['Jamestown Street'] = {
        Coords = vector3(346.319, -2047.234, 23.590),
        Distance = 350.0
    },

    ['Little Bighom Ave'] = {
        Coords = vector3(545.037, -1808.456, 27.726),
        Distance = 300.0
    },

    ['Davis Ave'] = {
        Coords = vector3(455.493, -1425.486, 30.096),
        Distance = 300.0
    },

    ['Vespucci Boulevard'] = {
        Coords = vector3(221.867, -1042.913, 29.736),
        Distance = 300.0
    },

    ['Sinner Street'] = {
        Coords = vector3(405.350, -853.070, 30.876),
        Distance = 300.0
    },

    ['Little Seoul'] = {
        Coords = vector3(-643.080, -836.095, 24.955),
        Distance = 400.0
    },
}


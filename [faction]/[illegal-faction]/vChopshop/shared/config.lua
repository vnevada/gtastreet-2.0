vlib = exports.core_function

Config = {}

Config.Lib = 'ox_lib' -- [[ Available: ox_lib, esx ]]

Config.Inventory   = 'ox_inventory'   -- [[ Available: ox_inventory ]] *(Current only ox_inventory)
Config.Interaction = 'is_interaction' -- [[ Available: is_interaction, 3dText (if u dont have is_interaction) ]]
Config.TriggerSecurity = 'fiveguard'  -- [[ Available: none, fiveguard ]] *(Current only fiveguard)

Config.Logs = {
    Enable  = true,
    Name    = 'GTA:S @ Chop Shop',
    Hooks   = 'https://discord.com/api/webhooks/1261313091472330824/ExzQwKlOBgR1_w-JJ0J2Ou_tlCBP6fCQzTrDmxukqvuhmiHgHVWlyjICG_KFFvVWaX_-',
}

Config.NPC      = {
    Model       = `g_m_y_famfor_01`,
    Coords      = vector4(453.855, -1305.459, 30.120, 229.838),
    Interaction = 'NPC_CHOPSHOP',
    Blip        = {
        Enable = true,
        Name   = '~r~Chop Shop',
        Color  = 6,
        Icon   = 849,
    }
}

Config.CanInvite = true
Config.ClearIfStarterDropped = true
Config.MissionLimit = 5
Config.MinutesBetweenGeneration = 5

Config.Delivery = {
    vector4(400.6250, 2590.8079, 43.5194, 105.5167),
    vector4(-2193.3118, 4243.5928, 48.0176, 39.2991),
    vector4(349.1683, 3406.9587, 36.4514, 24.9887),
    vector4(975.9569, 3616.3884, 32.6320, 273.3684),
    vector4(2483.1201, 4111.1504, 38.0647, 339.5246),
    vector4(1770.2189, 4585.8433, 37.7066, 246.0966),
    vector4(-170.7366, 6444.8672, 31.5149, 47.3494),
    vector4(184.6294, 6634.5713, 31.5401, 187.4902),
    vector4(1458.2036, 6347.6787, 23.8370, 21.6108),
    vector4(2934.2437, 4630.8838, 48.5426, 51.0063),
    vector4(1591.8646, 3619.1174, 35.1463, 301.2936),
}

Config.Missions = {
    {
        Class = 'D',
        Required    = { GCoin = 0, EXP = 100 },
        Rewards     = { GCoin = 5, EXP = 10 },
        Chance      = 50,
        FindVehicle = 3,
        Item        = {
            ['dirty_money'] = math.random(2800, 3100), -- 2800, 3100
        },
        Vehicles    = {
            { Model = 'Asea',       Hash = `Asea`       },
            { Model = 'Premier',    Hash = `Premier`    },
            { Model = 'Dilettante', Hash = `Dilettante` },
            { Model = 'Panto',      Hash = `Panto`      },
            { Model = 'Ingot',      Hash = `Ingot`      },
            { Model = 'Habanero',   Hash = `Habanero`   },
            { Model = 'Stanier',    Hash = `Stanier`    },
            { Model = 'Huntley',    Hash = `Huntley`    },
            { Model = 'Fusilade',   Hash = `Fusilade`   }, 

        }
    },
    {
        Class    = 'C',
        Required = { GCoin = 0, EXP = 100 },
        Rewards  = { GCoin = 10, EXP = 15 },
        Chance   = 25,
        FindVehicle = 3,
        Item     = {
            ['dirty_money'] = math.random(4800, 5100), -- 4800, 5100
        },
        Vehicles = {
            { Model = 'RAM 2021',   Hash = `theramtrx21` },
            { Model = 'Radi',       Hash = `radi`        },
            { Model = 'F620',       Hash = `f620`        },
            { Model = 'Rumpo 2',      Hash = `rumpo2`       },
            { Model = 'Gresley',    Hash = `gresley`     },
            { Model = 'Banshee',    Hash = `banshee`     },
            { Model = 'Regina',     Hash = `regina`      },
            { Model = 'Rancher XL', Hash = `rancherxl`   },
        }
    },
    {
        Class    = 'B',
        Required = { GCoin = 10, EXP = 100 },
        Rewards  = { GCoin = 25, EXP = 20 },
        Chance   = 5,
        FindVehicle = 2,
        Item     = {
            ['dirty_money'] = math.random(7750, 8150), -- 7750, 8150
        },
        Vehicles = {
            { Model = 'Bullet',     Hash = `bullet`     },
            { Model = 'Gresley',    Hash = `gresley`    },
            { Model = 'Infernus',   Hash = `infernus`   },
            { Model = 'Mesa',       Hash = `mesa`       },
            { Model = 'Ingot',      Hash = `ingot`      },
            { Model = 'Surano',     Hash = `surano`     },
            { Model = 'Schwarzer',  Hash = `schwarzer`  },
        }
    },
    {
        Class    = 'A',
        Required = { GCoin = 20, EXP = 100 },
        Rewards  = { GCoin = 35, EXP = 30 },
        Chance   = 3,
        FindVehicle = 1,
        Item     = {
            ['dirty_money'] = math.random(9500, 12000), -- 12000, 13500
        },
        Vehicles = {
            { Model = 'Elegy',       Hash = `elegy` },
            { Model = 'Porsche 911', Hash = `porsche911` },
            { Model = 'Surano',      Hash = `surano` },
            { Model = 'Pigalle',     Hash = `pigalle` },
            { Model = 'Carbonizzare',    Hash = `carbonizzare` },
            { Model = 'Buffalo 4x',  Hash = `buffalo4x` },
            { Model = 'RAM 2021',    Hash = `theramtrx21` },
            { Model = 'Sultan',      Hash = `sultan` },
            { Model = 'Jester',      Hash = `jester` },
        }
    },
    {
        Class    = 'S',
        Required = { GCoin = 50, EXP = 100 },
        Rewards  = { GCoin = 70, EXP = 50 },
        Chance   = 3,
        FindVehicle = 1,
        Item     = {
            ['dirty_money'] = math.random(12000, 13500), -- 12000, 13500
        },
        Vehicles = {
            { Model = 'Mercades AMG GT63S',         Hash = `gt63samg` },
            { Model = 'MCLauren P1',                Hash = `p1` },
            { Model = 'Porsche 911',                Hash = `porsche911` },
            { Model = 'Range Rover 14',             Hash = `rr14` },
            { Model = 'Honda Civic FK8',            Hash = `fk8` },
            { Model = 'Cadillac Escalade 2021 ',    Hash = `esc21` },
        }
    },
}
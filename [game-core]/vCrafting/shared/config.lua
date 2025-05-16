Config = {}

Config.Maintenance = false

Config.Lib = 'ox_lib' -- [[ Available: ox_lib, esx ]]

Config.Permission   = false
Config.Inventory   = 'ox_inventory'   -- [[ Available: ox_inventory ]] *(Current only ox_inventory)
Config.Interaction = 'is_interaction' -- [[ Available: is_interaction, 3dText (if u dont have is_interaction) ]]
Config.TriggerSecurity = 'fiveguard'  -- [[ Available: none, fiveguard ]] *(Current only fiveguard)

Config.LogsItems = {
    'silver_ring',
    'silver_chains',
    'silver_earring',
    'gold_ring',
    'gold_chains',
    'ruby_ring',
    'ruby_chains',
    'sapphire_chains',
    'emerald_ring',
    'emerald_chains',
    'emerald_earring',
    'diamond_ring',
    'diamond_chains',
    'diamond_earring',

    "ore",
    "coal",
    "charcoal",
    "bauxite",
    "bauxite_raw",
    "copper",
    "copper_raw",
    "iron",
    "iron_raw",
    "silver",
    "gold",
    "gold_raw",
    "diamond",
    "diamond_raw",
    "emerald",
    "emerald_raw",
    "ruby",
    "ruby_raw",
    "sapphire",
    "sapphire_raw",
}

Config.Level = {
    [1] = {
        Crafted = 0,
        CraftDurrantion = (3 * 60) * 1000,
        CraftedLimit = false,
        CanCraft = { 'Silver', 'Gold'}
    },
    [2] = {
        Crafted = 100,
        CraftDurrantion = (3 * 60) * 1000,
        CraftedLimit = 5,
        CanCraft = { 'Silver', 'Gold', 'Sapphire'}
    },
    [3] = {
        Crafted = 500,
        CraftDurrantion = (3 * 60) * 1000,
        CraftedLimit = 10,
        CanCraft = { 'Silver', 'Gold', 'Sapphire', 'Emerald', 'Diamond', 'Ruby'}
    },
}

Config.ListItem = {
    ['Craft'] = {
        Coords = vec4(1070.992, -2006.223, 32.083, 325.777),
        Crafting = {
            ['Silver'] = {
                ['silver_ring'] = {
                    RequiredItem = {
                        { Item = 'silver', Count = 3 },
                        { Item = 'copper', Count = 1 },
                    }
                },
                ['silver_chains'] = {
                    RequiredItem = {
                        { Item = 'silver', Count = 4 },
                        { Item = 'copper', Count = 2 },
                    }
                },
                ['silver_earring'] = {
                    RequiredItem = {
                        { Item = 'silver', Count = 2 },
                        { Item = 'copper', Count = 1 },
                    }
                },
            },
            ['Gold'] = {
                ['gold_ring'] = {
                    RequiredItem = {
                        { Item = 'silver', Count = 3 },
                        { Item =   'gold', Count = 2 },
                    }
                },
                ['gold_chains'] = {
                    RequiredItem = {
                        { Item = 'silver', Count = 4 },
                        { Item = 'copper', Count = 1 },
                        { Item =   'gold', Count = 3 },
                    }
                },
            },
            ['Sapphire'] = {
                ['sapphire_chains'] = {
                    RequiredItem = {
                        { Item =   'silver', Count = 4 },
                        { Item = 'sapphire', Count = 2 },
                    }
                },
            },
            ['Emerald'] = {
                ['emerald_ring'] = {
                    RequiredItem = {
                        { Item =  'silver', Count = 3 },
                        { Item =  'copper', Count = 1 },
                        { Item =    'gold', Count = 1 },
                        { Item = 'emerald', Count = 2 },
                    },
                },
                ['emerald_chains'] = {
                    RequiredItem = {
                        { Item =  'silver', Count = 4 },
                        { Item =  'copper', Count = 2 },
                        { Item =    'gold', Count = 2 },
                        { Item = 'emerald', Count = 3 },
                    },
                },
                ['emerald_earring'] = {
                    RequiredItem = {
                        { Item =  'silver', Count = 3 },
                        { Item =    'gold', Count = 3 },
                        { Item = 'emerald', Count = 2 },
                    },
                },
            },
            ['Diamond'] = {
                ['diamond_ring'] = {
                    RequiredItem = {
                        { Item =  'silver', Count = 4 },
                        { Item =  'copper', Count = 1 },
                        { Item =    'gold', Count = 1 },
                        { Item = 'diamond', Count = 2 },
                    },
                },
                ['diamond_chains'] = {
                    RequiredItem = {
                        { Item =  'silver', Count = 3 },
                        { Item =  'copper', Count = 2 },
                        { Item =    'gold', Count = 4 },
                        { Item = 'diamond', Count = 3 },
                    },
                },
                ['diamond_earring'] = {
                    RequiredItem = {
                        { Item =  'silver', Count = 2 },
                        { Item =    'gold', Count = 1 },
                        { Item = 'diamond', Count = 1 },
                    },
                },
            },
            ['Ruby'] = {
                ['ruby_ring'] = {
                    RequiredItem = {
                        { Item =   'gold', Count = 3 },
                        { Item = 'copper', Count = 1 },
                        { Item =   'ruby', Count = 2 },
                    }
                },
                ['ruby_chains'] = {
                    RequiredItem = {
                        { Item = 'silver', Count = 4 },
                        { Item = 'copper', Count = 2 },
                        { Item =   'ruby', Count = 3 },
                    }
                },
            },
        }
    }
}
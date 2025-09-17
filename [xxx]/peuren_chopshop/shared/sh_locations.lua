---Locations of where you can disassemble vehicle parts
Config.DropoffLocations = {
    {
        pos = vector3(604.6920, -418.3262, 24.7449),
        radius = 10
    },
    {
        pos = vector3(722.9381, -591.1066, 27.4062),
        radius = 8.0,
    },
    {
        pos = vector3(872.9791, -946.9094, 26.2812),
        radius = 8.0,
    },
    {
        pos = vector3(-556.9697, -1797.9022, 22.5923),
        radius = 8.0,
    },
       {
        pos = vector3(1564.26, -2166.71, 77.51),
        radius = 8.0,
    },

}

Config.RandomizeClassVehicles = true -- this will randomize all of the cars in the locations list based on their class and what is in the class list below.

-- you can also use 'random' in the Config.Locations settings for the model to have the scripting randomly select a class vehicle
Config.ClassList = {
    ['S'] = {
        {
            model = 'dominator',
            bones = { 
                'seat_dside_f', 'seat_pside_f', 'bonnet', 'boot', 'engine',
                "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
            },
        },
        {
            model = 'jester4',
            bones = { 
                'seat_dside_f', 'seat_pside_f', 'bonnet', 'boot', 'engine',
                "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
            },
        },
        {
            model = 'tempesta',
            bones = { 
                'seat_dside_f', 'seat_pside_f', 'bonnet', 'boot', 'engine',
                "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
            },
        },
        {
            model = 'italirsx',
            bones = { 
                'seat_dside_f', 'seat_pside_f', 'bonnet', 'boot', 'engine',
                "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
            },
        },
    },
    ['A'] = {
        {
            model = 'panthere',
            bones = {
                'seat_dside_f', 'seat_pside_f', 'bonnet', 'boot', 'engine',
                "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
            }, 
        },
        {
            model = 'stratum',
            bones = {
                'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
                "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
            }, 
        },
        {
            model = 'warrener2',
            bones = {
                'seat_dside_f', 'seat_pside_f', 'bonnet', 'boot', 'engine',
                "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
            }, 
        },
    },
    ['B'] = {
        {
            model = 'asea',
            bones = {
                'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
                "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
            }, 
        },
        {
            model = 'sultan',
            bones = {
                'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
                "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
            }, 
        },
        {
            model = 'sultan',
            bones = {
                'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
                "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
            }, 
        },
        {
            model = 'stratum',
            bones = {
                'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
                "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
            }, 
        },
        {
            model = 'warrener2',
            bones = {
                'seat_dside_f', 'seat_pside_f', 'bonnet', 'boot', 'engine',
                "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
            }, 
        },
    },
    --['C'] = {},
    --['D'] = {},
    --['F'] = {}

      ['F'] = {
        {
            model = 'asea',
            bones = {
                'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
                "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
            }, 
        },
        {
            model = 'asterope',
            bones = {
                'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
                "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
            }, 
        },
        {
            model = 'hardy',
            bones = {
                'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
                "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
            }, 
        },
        {
            model = 'emperor',
            bones = {
                'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
                "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
            }, 
        },
        {
            model = 'emperor2',
            bones = {
                'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
                "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
            }, 
        },
        {
            model = 'glendale2',
            bones = {
                'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
                "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
            }, 
        },
        {
            model = 'ingot',
            bones = {
                'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
                "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
            },
        },    
    }
}

---Locations of where mission vehicles will spawn
Config.Locations = {
    {
        class = 'S',--Vehicle class type aka rarity
        model = 'random',--Vehicle spawn name or set model = 'random', to generate a random model
        type = 'automobile', -- Type of the vehicle automobile/heli/motorcycle/boat
        guard = 'a_c_retriever', -- Guard Dogs Ped Model That Spawns After Sucessfully Hacking
        bones = {  -- Choppable bones
            'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
            "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
        },
        vehicle = {--Vehicle spawn position
            pos = vector3(-137.1963, 902.2413, 235.1098),
            heading = 313.2622
        },
        key = {--The zone radius of were to search for the vehicle key
            vector3(-147.4583, 908.7774, 235.6552),
            vector3(-169.2297, 914.6775, 235.6555),
            vector3(-168.3976, 897.2858, 233.4654),
        }
    },  
    {
        class = 'S',--Vehicle class type aka rarity
        model = 'random',--Vehicle spawn name or set model = 'random', to generate a random model
        type = 'automobile', -- Type of the vehicle automobile/heli/motorcycle/boat
        guard = 'a_c_rottweiler', -- Guard Dogs Ped Model That Spawns After Sucessfully Hacking
        bones = {  -- Choppable bones
            'seat_dside_f', 'seat_pside_f', 'bonnet', 'boot', 'engine',
            "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
        },
        vehicle = {--Vehicle spawn position
            pos = vector3(-352.6706, 474.9948, 112.3343),
            heading = 295.3983
        },
        key = {--The zone radius of were to search for the vehicle key
            vector3(-369.3871, 467.8803, 112.4625),
            vector3(-369.2901, 454.4717, 112.4624),
            vector3(-352.1225, 450.8434, 112.8845),
        }
    },  
    {
        class = 'S',--Vehicle class type aka rarity
        model = 'random',--Vehicle spawn name or set model = 'random', to generate a random model
        type = 'automobile', -- Type of the vehicle automobile/heli/motorcycle/boat
        guard = 'a_c_rottweiler', -- Guard Dogs Ped Model That Spawns After Sucessfully Hacking
        bones = { -- Choppable bones
            'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
            "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
        },
        vehicle = {--Vehicle spawn position
            pos = vector3(-318.2814, 431.7869, 109.3230),
            heading = 9.0176
        },
        key = {--The zone radius of were to search for the vehicle key
            vector3(-322.7722, 417.5675, 110.0796),
            vector3(-310.9042, 414.8888, 109.8765),
            vector3(-300.0561, 419.2068, 110.0742),
        }
    },  
    {
        class = 'S',--Vehicle class type aka rarity
        model = 'infernus',--Vehicle spawn name or set model = 'random', to generate a random model
        type = 'automobile', -- Type of the vehicle automobile/heli/motorcycle/boat
        guard = 'a_c_rottweiler', -- Guard Dogs Ped Model That Spawns After Sucessfully Hacking
        bones = { -- Choppable bones
            'seat_dside_f', 'seat_pside_f', 'bonnet', 'boot', 'engine',
            "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
        },
        vehicle = {--Vehicle spawn position
            pos = vector3(-318.2814, 431.7869, 109.3230),
            heading = 9.0176
        },
        key = {--The zone radius of were to search for the vehicle key
            vector3(-322.7722, 417.5675, 110.0796),
            vector3(-310.9042, 414.8888, 109.8765),
            vector3(-300.0561, 419.2068, 110.0742),
        }
    },  
    {
        class = 'S',--Vehicle class type aka rarity
        model = 'random',--Vehicle spawn name or set model = 'random', to generate a random model
        type = 'automobile', -- Type of the vehicle automobile/heli/motorcycle/boat
        guard = 'a_c_rottweiler', -- Guard Dogs Ped Model That Spawns After Sucessfully Hacking
        bones = { -- Choppable bones
            'seat_dside_f', 'seat_pside_f', 'bonnet', 'boot', 'engine',
            "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
        },
        vehicle = {--Vehicle spawn position
            pos = vector3(-917.6602, 111.9810, 54.6425),
            heading = 113.0406
        },
        key = {--The zone radius of were to search for the vehicle key
            vector3(-905.0910, 99.5264, 55.3672),
            vector3(-899.4509, 111.0383, 55.1055),
            vector3(-882.1627, 120.2124, 54.9149),
        }
    }, 
    {
        class = 'A',--Vehicle class type aka rarity
        model = 'random',--Vehicle spawn name or set model = 'random', to generate a random model
        type = 'automobile', -- Type of the vehicle automobile/heli/motorcycle/boat
        guard = 'a_c_rottweiler', -- Guard Dogs Ped Model That Spawns After Sucessfully Hacking
        bones = { -- Choppable bones
            'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
            "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
        },
        vehicle = {--Vehicle spawn position
            pos = vector3(-1586.1224, -86.1674, 53.6176),
            heading = 89.5853
        },
        key = {--The zone radius of were to search for the vehicle key
            vector3(-1566.9918, -99.3830, 54.5291),
            vector3(-1554.6422, -115.0714, 54.5185),
            vector3(-1534.2762, -97.6687, 54.5289),
        }
    }, 
    {
        class = 'A',--Vehicle class type aka rarity
        model = 'random',--Vehicle spawn name or set model = 'random', to generate a random model
        type = 'automobile', -- Type of the vehicle automobile/heli/motorcycle/boat
        guard = 'a_c_rottweiler', -- Guard Dogs Ped Model That Spawns After Sucessfully Hacking
        bones = { -- Choppable bones
            'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
            "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
        },
        vehicle = {--Vehicle spawn position
            pos = vector3(-1614.3000, -376.1572, 43.3554),
            heading = 44.1901
        },
        key = {--The zone radius of were to search for the vehicle key
            vector3(-1625.6898, -388.8753, 44.0231),
            vector3(-1635.7507, -379.4889, 43.3780),
            vector3(-1626.9749, -363.8654, 46.5650),
        }
    }, 
    {
        class = 'A',--Vehicle class type aka rarity
        model = 'random',--Vehicle spawn name or set model = 'random', to generate a random model
        type = 'automobile', -- Type of the vehicle automobile/heli/motorcycle/boat
        guard = 'a_c_rottweiler', -- Guard Dogs Ped Model That Spawns After Sucessfully Hacking
        bones = { -- Choppable bones
            'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
            "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
        },
        vehicle = {--Vehicle spawn position
            pos = vector3(-1678.5302, -445.6539, 39.6852),
            heading = 230.1332
        },
        key = {--The zone radius of were to search for the vehicle key
            vector3(-1662.1377, -434.3816, 39.7834),
            vector3(-1675.0049, -427.4439, 40.1854),
            vector3(-1680.6584, -437.5459, 39.9841),
        }
    }, 
    {
        class = 'F',--Vehicle class type aka rarity
        model = 'random',--Vehicle spawn name or set model = 'random', to generate a random model
        type = 'automobile', -- Type of the vehicle automobile/heli/motorcycle/boat
        guard = 'a_c_retriever', -- Guard Dogs Ped Model That Spawns After Sucessfully Hacking
        bones = {  -- Choppable bones
            'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
            "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
        },
            vehicle = { -- Vehicle spawn position
            pos = vector3(258.83, -1985.58, 20.77),
            heading = 295.3983
        },
        key = { -- The zone radius of where to search for the vehicle key
            vector3(269.28, -1985.16, 20.80),
        }
    },  
    {
        class = 'F',--Vehicle class type aka rarity
        model = 'random',--Vehicle spawn name or set model = 'random', to generate a random model
        type = 'automobile', -- Type of the vehicle automobile/heli/motorcycle/boat
        guard = 'a_c_rottweiler', -- Guard Dogs Ped Model That Spawns After Sucessfully Hacking
        bones = { -- Choppable bones
            'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
            "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
        },
        vehicle = {
            pos = vector3(269.94, -1927.12, 24.79),
            heading = 0.0
        },
        key = {
            vector3(279.18, -1919.34, 26.17),
        }
    },
    {
        class = 'F',--Vehicle class type aka rarity
        model = 'random',--Vehicle spawn name or set model = 'random', to generate a random model
        type = 'automobile', -- Type of the vehicle automobile/heli/motorcycle/boat
        guard = 'a_c_rottweiler', -- Guard Dogs Ped Model That Spawns After Sucessfully Hacking
        bones = { -- Choppable bones
            'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
            "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
        },
        vehicle = {
            pos = vector3(97.97, -1982.75, 20.13),
            heading = 0.0
        },
        key = {
            vector3(111.60, -1978.55, 20.98),
        }
    },
    {
        class = 'F',--Vehicle class type aka rarity
        model = 'random',--Vehicle spawn name or set model = 'random', to generate a random model
        type = 'automobile', -- Type of the vehicle automobile/heli/motorcycle/boat
        guard = 'a_c_rottweiler', -- Guard Dogs Ped Model That Spawns After Sucessfully Hacking
        bones = { -- Choppable bones
            'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
            "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
        },
        vehicle = {
            pos = vector3(118.20, -1899.12, 23.05),
            heading = 0.0
        },
        key = {
            vector3(128.24, -1906.35, 23.67),
        }
    },
    {
        class = 'F',--Vehicle class type aka rarity
        model = 'random',--Vehicle spawn name or set model = 'random', to generate a random model
        type = 'automobile', -- Type of the vehicle automobile/heli/motorcycle/boat
        guard = 'a_c_rottweiler', -- Guard Dogs Ped Model That Spawns After Sucessfully Hacking
        bones = { -- Choppable bones
            'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
            "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
        },
        vehicle = {
            pos = vector3(183.60, -1706.03, 28.88),
            heading = 0.0
        },
        key = {
            vector3(200.08, -1717.30, 29.47),
        }
    },
    {
        class = 'F',--Vehicle class type aka rarity
        model = 'random',--Vehicle spawn name or set model = 'random', to generate a random model
        type = 'automobile', -- Type of the vehicle automobile/heli/motorcycle/boat
        guard = 'a_c_rottweiler', -- Guard Dogs Ped Model That Spawns After Sucessfully Hacking
        bones = { -- Choppable bones
            'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
            "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
        },
        vehicle = {
            pos = vector3(326.69, -1872.54, 26.71),
            heading = 0.0
        },
        key = {
            vector3(320.28, -1854.06, 27.51),
        }
    },
    {
        class = 'F',--Vehicle class type aka rarity
        model = 'random',--Vehicle spawn name or set model = 'random', to generate a random model
        type = 'automobile', -- Type of the vehicle automobile/heli/motorcycle/boat
        guard = 'a_c_rottweiler', -- Guard Dogs Ped Model That Spawns After Sucessfully Hacking
        bones = { -- Choppable bones
            'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
            "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
        },
        vehicle = {
            pos = vector3(459.00, -1706.63, 29.04),
            heading = 0.0
        },
        key = {
            vector3(449.10, -1720.00, 29.71),
        }
    },
    {
        class = 'F',--Vehicle class type aka rarity
        model = 'random',--Vehicle spawn name or set model = 'random', to generate a random model
        type = 'automobile', -- Type of the vehicle automobile/heli/motorcycle/boat
        guard = 'a_c_rottweiler', -- Guard Dogs Ped Model That Spawns After Sucessfully Hacking
        bones = { -- Choppable bones
            'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
            "wheel_lf", "wheel_rf", "wheel_lr", "wheel_rr"
        },
        vehicle = {
            pos = vector3(425.38, -1760.71, 28.90),
            heading = 0.0
        },
        key = {
            vector3(416.24, -1759.93, 29.71),
        }
    }, 
        {
    class = 'F', -- Vehicle class type aka rarity
    model = 'random', -- Vehicle spawn name or set model = 'random', to generate a random model
    type = 'automobile', -- Type of the vehicle automobile/heli/motorcycle/boat
    guard = 'a_c_rottweiler', -- Guard Dogs Ped Model That Spawns After Sucessfully Hacking
    bones = { -- Choppable bones
        'seat_dside_f', 'seat_pside_f', 'seat_dside_r', 'seat_pside_r', 'bonnet', 'boot', 'engine',
        'wheel_lf', 'wheel_rf', 'wheel_lr', 'wheel_rr'
    },
    vehicle = {
        pos = vector3(-38.55, -1446.95, 31.49),
        heading = 180.03
    },
    key = {
        vector3(-32.05, -1432.94, 31.88)
    }
},
    {
        class = 'F',
        model = 'random',
        type = 'automobile',
        guard = 'a_c_rottweiler',
        bones = { 'seat_dside_f','seat_pside_f','seat_dside_r','seat_pside_r','bonnet','boot','engine','wheel_lf','wheel_rf','wheel_lr','wheel_rr' },
        vehicle = { pos = vector3(163.59, -1866.06, 24.06), heading = 151.55 },
        key = { vector3(176.41, -1857.21, 24.39) }
    },
    {
        class = 'F',
        model = 'random',
        type = 'automobile',
        guard = 'a_c_rottweiler',
        bones = { 'seat_dside_f','seat_pside_f','seat_dside_r','seat_pside_r','bonnet','boot','engine','wheel_lf','wheel_rf','wheel_lr','wheel_rr' },
        vehicle = { pos = vector3(128.66, -1880.26, 23.56), heading = 240.63 },
        key = { vector3(113.04, -1900.54, 23.93) }
    },
    {
        class = 'F',
        model = 'random',
        type = 'automobile',
        guard = 'a_c_rottweiler',
        bones = { 'seat_dside_f','seat_pside_f','seat_dside_r','seat_pside_r','bonnet','boot','engine','wheel_lf','wheel_rf','wheel_lr','wheel_rr' },
        vehicle = { pos = vector3(323.07, -2024.27, 20.87), heading = 315.83 },
        key = { vector3(335.85, -2010.75, 22.31) }
    },
    {
        class = 'F',
        model = 'random',
        type = 'automobile',
        guard = 'a_c_rottweiler',
        bones = { 'seat_dside_f','seat_pside_f','seat_dside_r','seat_pside_r','bonnet','boot','engine','wheel_lf','wheel_rf','wheel_lr','wheel_rr' },
        vehicle = { pos = vector3(6.22, -1864.03, 23.77), heading = 227.60 },
        key = { vector3(-17.53, -1878.42, 24.21) }
    },
    {
        class = 'F',
        model = 'random',
        type = 'automobile',
        guard = 'a_c_rottweiler',
        bones = { 'seat_dside_f','seat_pside_f','seat_dside_r','seat_pside_r','bonnet','boot','engine','wheel_lf','wheel_rf','wheel_lr','wheel_rr' },
        vehicle = { pos = vector3(243.38, -1672.91, 29.29), heading = 226.53 },
        key = { vector3(233.46, -1661.15, 29.29) }
    },
    {
        class = 'F',
        model = 'random',
        type = 'automobile',
        guard = 'a_c_rottweiler',
        bones = { 'seat_dside_f','seat_pside_f','seat_dside_r','seat_pside_r','bonnet','boot','engine','wheel_lf','wheel_rf','wheel_lr','wheel_rr' },
        vehicle = { pos = vector3(316.26, -1784.48, 28.16), heading = 134.14 },
        key = { vector3(295.75, -1766.59, 28.90) }
    },
    {
        class = 'F',
        model = 'random',
        type = 'automobile',
        guard = 'a_c_rottweiler',
        bones = { 'seat_dside_f','seat_pside_f','seat_dside_r','seat_pside_r','bonnet','boot','engine','wheel_lf','wheel_rf','wheel_lr','wheel_rr' },
        vehicle = { pos = vector3(414.17, -1928.43, 24.53), heading = 40.16 },
        key = { vector3(443.97, -1900.44, 31.73) }
    },
    {
        class = 'F',
        model = 'random',
        type = 'automobile',
        guard = 'a_c_rottweiler',
        bones = { 'seat_dside_f','seat_pside_f','seat_dside_r','seat_pside_r','bonnet','boot','engine','wheel_lf','wheel_rf','wheel_lr','wheel_rr' },
        vehicle = { pos = vector3(357.13, -1896.73, 24.80), heading = 226.71 },
        key = { vector3(350.77, -1887.63, 24.98) }
    },
    {
        class = 'F',
        model = 'random',
        type = 'automobile',
        guard = 'a_c_rottweiler',
        bones = { 'seat_dside_f','seat_pside_f','seat_dside_r','seat_pside_r','bonnet','boot','engine','wheel_lf','wheel_rf','wheel_lr','wheel_rr' },
        vehicle = { pos = vector3(167.19, -1926.64, 21.01), heading = 229.96 },
        key = { vector3(166.82, -1914.15, 21.03) }
    },
    {
        class = 'F',
        model = 'random',
        type = 'automobile',
        guard = 'a_c_rottweiler',
        bones = { 'seat_dside_f','seat_pside_f','seat_dside_r','seat_pside_r','bonnet','boot','engine','wheel_lf','wheel_rf','wheel_lr','wheel_rr' },
        vehicle = { pos = vector3(474.98, -1571.74, 29.12), heading = 43.85 },
        key = { vector3(430.31, -1559.28, 32.79) }
    },
    {
        class = 'F',
        model = 'random',
        type = 'automobile',
        guard = 'a_c_rottweiler',
        bones = { 'seat_dside_f','seat_pside_f','seat_dside_r','seat_pside_r','bonnet','boot','engine','wheel_lf','wheel_rf','wheel_lr','wheel_rr' },
        vehicle = { pos = vector3(-91.14, -1486.65, 32.69), heading = 139.10 },
        key = { vector3(-117.67, -1484.28, 33.82) }
    },   
     {
        class = 'F',
        model = 'random',
        type = 'automobile',
        guard = 'a_c_rottweiler',
        bones = { 'seat_dside_f','seat_pside_f','seat_dside_r','seat_pside_r','bonnet','boot','engine','wheel_lf','wheel_rf','wheel_lr','wheel_rr' },
        vehicle = { pos = vector3(-1025.14, -1249.80, 5.92), heading = 120.57 },
        key = { vector3(-1025.42, -1220.65, 5.78) }
    },
    {
        class = 'F',
        model = 'random',
        type = 'automobile',
        guard = 'a_c_rottweiler',
        bones = { 'seat_dside_f','seat_pside_f','seat_dside_r','seat_pside_r','bonnet','boot','engine','wheel_lf','wheel_rf','wheel_lr','wheel_rr' },
        vehicle = { pos = vector3(-1075.77, -1047.93, 2.15), heading = 29.54 },
        key = { vector3(-1063.70, -1059.06, 6.41) }
    },
    {
        class = 'F',
        model = 'random',
        type = 'automobile',
        guard = 'a_c_rottweiler',
        bones = { 'seat_dside_f','seat_pside_f','seat_dside_r','seat_pside_r','bonnet','boot','engine','wheel_lf','wheel_rf','wheel_lr','wheel_rr' },
        vehicle = { pos = vector3(-1345.32, -1209.25, 4.46), heading = 85.20 },
        key = { vector3(-1322.82, -1225.67, 7.15) }
    },
    {
        class = 'F',
        model = 'random',
        type = 'automobile',
        guard = 'a_c_rottweiler',
        bones = { 'seat_dside_f','seat_pside_f','seat_dside_r','seat_pside_r','bonnet','boot','engine','wheel_lf','wheel_rf','wheel_lr','wheel_rr' },
        vehicle = { pos = vector3(-1159.43, -1245.70, 6.75), heading = 282.69 },
        key = { vector3(-1172.11, -1244.60, 14.31) }
    },
    {
        class = 'F',
        model = 'random',
        type = 'automobile',
        guard = 'a_c_rottweiler',
        bones = { 'seat_dside_f','seat_pside_f','seat_dside_r','seat_pside_r','bonnet','boot','engine','wheel_lf','wheel_rf','wheel_lr','wheel_rr' },
        vehicle = { pos = vector3(-981.80, -1478.15, 5.01), heading = 119.07 },
        key = { vector3(-1018.63, -1496.96, 4.95) }
    },
    {
        class = 'F',
        model = 'random',
        type = 'automobile',
        guard = 'a_c_rottweiler',
        bones = { 'seat_dside_f','seat_pside_f','seat_dside_r','seat_pside_r','bonnet','boot','engine','wheel_lf','wheel_rf','wheel_lr','wheel_rr' },
        vehicle = { pos = vector3(357.13, -1896.73, 24.80), heading = 226.71 },
        key = { vector3(350.77, -1887.63, 24.98) }
    },
    {
        class = 'F',
        model = 'random',
        type = 'automobile',
        guard = 'a_c_rottweiler',
        bones = { 'seat_dside_f','seat_pside_f','seat_dside_r','seat_pside_r','bonnet','boot','engine','wheel_lf','wheel_rf','wheel_lr','wheel_rr' },
        vehicle = { pos = vector3(167.19, -1926.64, 21.01), heading = 229.96 },
        key = { vector3(166.82, -1914.15, 21.03) }
    },
    {
        class = 'F',
        model = 'random',
        type = 'automobile',
        guard = 'a_c_rottweiler',
        bones = { 'seat_dside_f','seat_pside_f','seat_dside_r','seat_pside_r','bonnet','boot','engine','wheel_lf','wheel_rf','wheel_lr','wheel_rr' },
        vehicle = { pos = vector3(474.98, -1571.74, 29.12), heading = 43.85 },
        key = { vector3(430.31, -1559.28, 32.79) }
    },
    {
        class = 'F',
        model = 'random',
        type = 'automobile',
        guard = 'a_c_rottweiler',
        bones = { 'seat_dside_f','seat_pside_f','seat_dside_r','seat_pside_r','bonnet','boot','engine','wheel_lf','wheel_rf','wheel_lr','wheel_rr' },
        vehicle = { pos = vector3(-91.14, -1486.65, 32.69), heading = 139.10 },
        key = { vector3(-117.67, -1484.28, 33.82) }
    },   
}
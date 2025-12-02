Config.HouseThemes = {

    ["ApartmentLoft"] = {
        Name = 'ApartmentLoft', -- House Data Name
        Label = 'Apartment Loft', -- House Label
        IPL = {'apa_v_mp_h_01_c' or 'default', nil},
        ExitCoord = vec4(-785.3522, 314.5748, 187.9134, 174.6017),
        Garage = false, -- Has Garage in Map
        EmptyIpl = false, -- Has Empty IPL And Full Item IPL
        ManageMenuItem = 'bkr_prop_clubhouse_laptop_01a',
        DefaultFurnitures = {
            s7iWtv = {
                rotation = {
                    x = 0.0,
                    z = 0.0,
                    y = -0.0
                },
                coord = {
                    x = -784.0406494140625,
                    w = 0.0,
                    z = 186.55410766601563,
                    y = 338.34747314453127
                },
                item = "bkr_prop_clubhouse_laptop_01a",
                placed = true
            }
        },

        MapHasTintColor = false,
        OnlyIPL = true,

        IPLS = {
            {Type = "ModernTheme", ID = 227841, ipl = "apa_v_mp_h_01_c", img = "ModernTheme_Apartment.png"},
            {Type = "MoodyTheme", ID = 228609, ipl = "apa_v_mp_h_02_c", img = "MoodyTheme_Apartment.png"},
            {Type = "VibrantTheme", ID = 229377, ipl = "apa_v_mp_h_03_c", img = "VibrantTheme_Apartment.png"},
            {Type = "SharpTheme", ID = 230145, ipl = "apa_v_mp_h_04_c", img = "SharpTheme_Apartment.png"},
            {Type = "MonochromeTheme", ID = 230913, ipl = "apa_v_mp_h_05_c", img = "MonochromeTheme_Apartment.png"},
            {Type = "SeductiveTheme", ID = 231681, ipl = "apa_v_mp_h_06_c", img = "SeductiveTheme_Apartment.png"},
            {Type = "RegalTheme", ID = 232449, ipl = "apa_v_mp_h_07_c", img = "RegalTheme_Apartment.png"},
            {Type = "AquaTheme", ID = 233217, ipl = "apa_v_mp_h_08_c", img = "AquaTheme_Apartment.png"}  
        },

        Image = 'apartmantloft.png', -- There are photos of home themes in the web/assets/ folder.
        stashes = {
            [1] = {
                name = 'Bedroom Stash',
                coord = vec3(-800.0999, 338.3359, 190.7158),
                stashWeight = 20, -- kg 
                Lock = true,
            },

            [2] = {
                name = 'Stash Naber',
                coord = vec3(-795.4417, 338.6237, 191.1759),
                stashWeight = 20, -- kg 
                Lock = true,
            },
        },

        wardrobes = {
            vec3(-797.9939, 328.8053, 190.7158)
        }
    },

    ["NewHouse"] = {
        Name = 'NewHouse', -- House Data Name
        Label = 'New House Loft', -- House Label
        IPL = {nil, nil},
        ExitCoord = vec4(-682.2869, 592.8275, 145.3799, 62.2496),
        Garage = false, -- Has Garage in Map
        EmptyIpl = false, -- Has Empty IPL And Full Item IPL
        ManageMenuItem = 'bkr_prop_clubhouse_laptop_01a',
        DefaultFurnitures = {},

        MapHasTintColor = false,
        OnlyIPL = true,

        IPLS = nil,

        Image = 'newloft.png', -- There are photos of home themes in the web/assets/ folder.
        stashes = {
            [1] = {
                name = 'Bedroom Stash',
                coord = vec3(-671.4804, 580.9301, 141.5699),
                stashWeight = 20, -- kg 
                Lock = true,
            },
        },

        wardrobes = {
            vec3(-671.5239, 587.0324, 141.5699)
        }
    },
}

if GetResourceState('hane_vespuccivillas12_tp') ~= 'missing' then
    Config.HouseThemes["VespucciHouse"] = {
        Name = 'VespucciHouse', -- House Data Name
        Label = 'Vespucci House', -- House Label
        IPL = {'default', nil},
        ExitCoord = vec4(-1023.5629, -997.4188, 2.1280, 219.5209),
        Garage = false, -- Has Garage in Map
        EmptyIpl = false, -- Has Empty IPL And Full Item IPL
        ManageMenuItem = 'hei_prop_hei_keypad_01', -- If You Are Using Target
        DefaultFurnitures = {},
        MapHasTintColor = true,
        OnlyIPL = false,
        IPLS = nil,
        Image = 'vespuccivilla.png', -- There are photos of home themes in the web/assets/ folder.
        stashes = {
            [1] = {
                name = 'Bedroom Stash',
                coord = vec3(-1025.8145, -994.0954, 7.0108),
                stashWeight = 20, -- kg 
                Lock = true,
            }
        },

        wardrobes = {
            vec3(-1023.4371, -992.6052, 7.0108)
        }
    }
end

if GetResourceState('qua_garagehouse') ~= 'missing' then
    Config.HouseThemes["GarageHouse"] = {
        Name = 'GarageHouse', -- House Data Name
        Label = 'Garage House', -- House Label
        IPL = {'qua_garagehouse_milo', -1670754251},
        ExitCoord = vec4(-13.1490, -677.2982, 265.4131, 96.4377),
        Garage = true, -- Has Garage in Map
        EmptyIpl = true, -- Has Empty IPL And Full Item IPL
        ManageMenuItem = 'bkr_prop_clubhouse_laptop_01a',
        DefaultFurnitures = { -- When you create the house, The furniture you want to be created inside.
            ["xHCaN3"] = { 
                placed = true,
                rotation = {
                    x = 0.0,
                    y = -0.0,
                    z = 90.33417510986328
                },
                coord = {
                    w = 90.33417510986328,
                    x = -12.77673053741455,
                    y = -701.8023681640625,
                    z = 265.3622741699219
                },
                item = "bkr_prop_clubhouse_laptop_01a"
            }     
        },

        MapHasTintColor = false, -- If you are changing Mlo's wall colors or any settings with SetInteriorEntitySetColor native, enable this.
        OnlyIPL = false, -- If it is an MLO that changes only with Ipl, not InteriorProp, activate this.
        IPLS = {
            {ipl = 'red', img = 'red_garagehouse.png'},
            {ipl = 'green', img = 'green_garagehouse.png'},
            {ipl = 'blue', img = 'blue_garagehouse.png'},
            {ipl = 'brick', img = 'brick_garagehouse.png'},
            {ipl = 'purple', img = 'purple_garagehouse.png'},
            {ipl = 'orange', img = 'orange_garagehouse.png'},
            {ipl = 'grey', img = 'grey_garagehouse.png'},
        },

        Image = 'garagehouse.png', -- There are photos of home themes in the web/assets/ folder.
        stashes = {
            [1] = {
                name = 'Bedroom Stash',
                coord = vec3(-7.9273, -720.4291, 265.4131),
                stashWeight = 20, -- kg 
                Lock = true,
            }
        },

        wardrobes = {
            vec3(-13.5050, -722.8225, 265.4131)
        }
    }
end

if GetResourceState('qua_nmotel') ~= 'missing' then
    Config.HouseThemes["MiniHouse"] = {
        Name = 'MiniHouse', -- House Data Name
        Label = 'Mini House', -- House Label
        IPL = {'qua_nmotel_milo' or 'default', -1595488007},
        ExitCoord = vec4(-361.0399, -846.0283, -163.8098, 352.1953),
        Garage = false, -- Has Garage in Map
        EmptyIpl = false, -- Has Empty IPL And Full Item IPL
        ManageMenuItem = 'hei_prop_hei_keypad_01', -- If You Are Using Target
        DefaultFurnitures = {},
        MapHasTintColor = true,
        OnlyIPL = false,
        IPLS = {
            {ipl = 1, img = '1_minihouse.png'}, -- White 
            {ipl = 2, img = '2_minihouse.png'}, -- Beige
            {ipl = 3, img = '3_minihouse.png'}, -- Light Black
            {ipl = 4, img = '4_minihouse.png'}, -- Purple
            {ipl = 5, img = '5_minihouse.png'}, -- Orange
            {ipl = 6, img = '6_minihouse.png'}, -- Yellow
            {ipl = 7, img = '7_minihouse.png'}, -- Blue
            {ipl = 8, img = '8_minihouse.png'}, -- Red
            {ipl = 9, img = '9_minihouse.png'}, -- Green
            {ipl = 10, img = '10_minihouse.png'}, -- Turquoise
            {ipl = 11, img = '11_minihouse.png'}, -- Light Red
            {ipl = 12, img = '12_minihouse.png'}, -- Light Green
            {ipl = 13, img = '13_minihouse.png'}, -- Red 
        },

        Image = 'minihouse.png', -- There are photos of home themes in the web/assets/ folder.
        stashes = {
            [1] = {
                name = 'Bedroom Stash',
                coord = vec3(-360.4320, -839.3621, -163.8099),
                stashWeight = 20, -- kg 
                Lock = true,
            }
        },

        wardrobes = {}
    }
end
-- This is default Gabz coords

return {
    PolyZone = {
        PolyZone = {
            -- vector2(-1800.6497802734, -1183.0856933594),
            -- vector2(-1833.7961425782, -1223.3018798828),
            -- vector2(-1865.5653076172, -1196.6588134766),
            -- vector2(-1832.2235107422, -1156.3699951172)

            vector2(-32.36, -208.52),
            vector2(-32.36, -157.19),
            vector2(16.18, -157.19),
            vector2(16.18, -208.52)
        },
        MinZ = 0.0,
        MaxZ = 60.0
    },
    
    ObjectSpawn = {
        -- Example
        --[[ {
            Prop = 'hei_prop_bank_alarm_01',
            Coords = vec3(-1191.354, -898.501, 14.246),
            Rotation = vec3(0.0, 0.0, -54.542),
        }, ]]
    
        -- Boss Menu
        -- {
        --     Prop = 'pearls_office_computer',
            
        --     Coords = vec3(10.22, -193.67, 55.83),
        --     Rotation = vec3(0.0, -0.0, 151.79524230957),
        -- },

        -- Alarms
        -- {
        --     Prop = 'hei_prop_bank_alarm_01',
            
        --     Coords = vec3(9.81, -168.68, 55.83),
        --     Rotation = vec3(0.0, -0.0, -0.0),
        -- },
        -- {
        --     Prop = 'hei_prop_bank_alarm_01',
            
        --     Coords = vec3(-1840.1881103516, -1194.8981933594, 14.405963897705),
        --     Rotation = vec3(0.0, -0.0, -119.79376983643),
        -- },
        -- {
        --     Prop = 'hei_prop_bank_alarm_01',
            
        --     Coords = vec3(-1844.2864990234, -1192.0711669922, 14.516330718994),
        --     Rotation = vec3(0.0, -0.0, 150.86845397949),
        -- },
        -- {
        --     Prop = 'hei_prop_bank_alarm_01',
            
        --     Coords = vec3(-1843.1187744141, -1186.0119628906, 14.50318813324),
        --     Rotation = vec3(0.0, -0.0, 148.65187072754),
        -- },
        -- {
        --     Prop = 'hei_prop_bank_alarm_01',
            
        --     Coords = vec3(-1840.6995849609, -1187.6480712891, 14.508658409119),
        --     Rotation = vec3(0.0, 0.0, 58.903999328613),
        -- },

        -- Billing Cashier
        -- {
        --     Prop = 'v_ret_gc_cashreg',
            
        --     Coords = vector3(12.62, -178.76, 55.83),
        --     Rotation = vec3(0.0, 0.0, -30.35064125061),
        -- },
        -- {
        --     Prop = 'v_ret_gc_cashreg',
            
        --     Coords = vector3(10.48, -178.04, 55.83),
        --     Rotation = vec3(0.0, 0.0, -30.35064125061),
        -- },

        -- Trashes
        -- {
        --     Prop = 'prop_food_bin_02',
            
        --     Coords = vector3(6.08, -178.39, 55.83),
        --     Rotation = vec3(0.0, 0.0, 59.772766113281),
        -- },
        -- {
        --     Prop = 'prop_food_bin_02',
            
        --     Coords = vector3(6.76, -186.69, 55.83),
        --     Rotation = vec3(0.0, -0.0, -119.1039276123),
        -- },

        -- Juice Machines
        -- {
        --     Prop = 'prop_juice_dispenser',
            
        --     Coords = vector3(8.76, -181.48, 56.81),
        --     Rotation = vec3(0.0, -0.0, -120.0),
        -- },
        -- {
        --     Prop = 'prop_juice_dispenser',
            
        --     Coords = vec3(-1840.0, -1191.0, 14.0),
        --     Rotation = vec3(0.0, 0.0, -30.0),
        -- },
        -- {
        --     Prop = 'prop_juice_dispenser',
            
        --     Coords = vec3(-1848.7294921875, -1196.4631347656, 14.190453529358),
        --     Rotation = vec3(0.0, 0.0, 60.357482910156),
        -- },
    },
    
    ObjectFrezzer = {
        -- Example
        --[[ {
            Object = '',
            Coords = vec3(0.0, 0.0, 0.0),
        }, ]]

        -- Chairs
        {
            Object = 'prop_table_01_chr_a',
            Coords = vector3(14.60, -184.28, 55.83),
        },
    },
    
    Doorlock = {
       --[[  -- Example Normal door
        [1] = {
            doors = {
                {
                    model = -1070102053,
                    coords = vector3(-1200.42, -885.96, 13.96),
                }
            },
            distance = 1.5,
            nuiCoords = vector3(-1200.38, -885.93, 13.98),
            holdOpen = false,
            locked = true,
            job = {
                enable = true,
                grades = {0, 1, 2, 3, 4}
            },
            lockSound = 'door-bolt',
            unlockSound = 'door-bolt',
            hideUi = false,
            -- doorRate = 1.0,  -- only for sliding doors (min >> 0.1 | max >> 1.0)
        },
        ]]
        
        --[[ -- Example double door
        [1] = {
            doors = {
                {
                    model = -778512609,
                    coords = vector3(-1198.27, -884.56, 13.89),
                },
                {
                    model = 808577486,
                    coords = vector3(-1197.1, -883.77, 14.16),
                }
            },
            distance = 2.0,
            nuiCoords = vector3(-1197.88, -884.22, 14.18),
            holdOpen = false,
            locked = true,
            job = {
                enable = true,
                grades = {0, 1, 2, 3, 4}
            },
            lockSound = 'door-bolt',
            unlockSound = 'door-bolt',
            hideUi = false,
            -- doorRate = 1.0,  -- only for sliding doors
        },
        ]]
        
        -- [1] = {
        --     doors = {
        --         {
        --             model = -1427501726,
        --             coords = vector3(-1816.01, -1194.86, 14.46),
        --         },
        --         {
        --             model = -689707675,
        --             coords = vector3(-1818.03, -1193.69, 14.46),
        --         }
        --     },
        --     distance = 1.5,
        --     nuiCoords = vector3(-1817.03, -1194.3, 14.47),
        --     holdOpen = false,
        --     locked = false,
        --     job = {
        --         enable = true,
        --         grades = {0, 1, 2, 3, 4, 5}
        --     },
        --     lockSound = 'door-bolt',
        --     unlockSound = 'door-bolt',
        --     hideUi = false,
        -- },
        -- [2] = {
        --     doors = {
        --         {
        --             model = -1427501726,
        --             coords = vector3(-1823.29, -1185.81, 14.46),
        --         },
        --         {
        --             model = -689707675,
        --             coords = vector3(-1825.31, -1184.65, 14.46),
        --         }
        --     },
        --     distance = 1.5,
        --     nuiCoords = vector3(-1824.28, -1185.21, 14.48),
        --     holdOpen = false,
        --     locked = false,
        --     job = {
        --         enable = true,
        --         grades = {0, 1, 2, 3, 4, 5}
        --     },
        --     lockSound = 'door-bolt',
        --     unlockSound = 'door-bolt',
        --     hideUi = false,
        -- },
        -- [3] = {
        --     doors = {
        --         {
        --             model = -1427501726,
        --             coords = vector3(-1834.73, -1200.96, 14.46),
        --         },
        --         {
        --             model = -689707675,
        --             coords = vector3(-1832.71, -1202.13, 14.46),
        --         }
        --     },
        --     distance = 1.5,
        --     nuiCoords = vector3(-1833.7, -1201.52, 14.47),
        --     holdOpen = false,
        --     locked = false,
        --     job = {
        --         enable = true,
        --         grades = {0, 1, 2, 3, 4, 5}
        --     },
        --     lockSound = 'door-bolt',
        --     unlockSound = 'door-bolt',
        --     hideUi = false,
        -- },
        -- [4] = {
        --     doors = {
        --         {
        --             model = -1262354275,
        --             coords = vector3(-1840.9, -1196.28, 14.45),
        --         },
        --     },
        --     distance = 1.5,
        --     nuiCoords = vector3(-1840.57, -1195.73, 14.48),
        --     holdOpen = false,
        --     locked = true,
        --     job = {
        --         enable = true,
        --         grades = {0, 1, 2, 3, 4, 5}
        --     },
        --     lockSound = 'door-bolt',
        --     unlockSound = 'door-bolt',
        --     hideUi = false,
        -- },
        -- [5] = {
        --     doors = {
        --         {
        --             model = 2009869895,
        --             coords = vector3(-1845.7, -1191.35, 14.45),
        --         },
        --     },
        --     distance = 1.5,
        --     nuiCoords = vector3(-1845.14, -1191.66, 14.53),
        --     holdOpen = false,
        --     locked = true,
        --     job = {
        --         enable = true,
        --         grades = {0, 1, 2, 3, 4, 5}
        --     },
        --     lockSound = 'door-bolt',
        --     unlockSound = 'door-bolt',
        --     hideUi = false,
        -- },
        -- [6] = {
        --     doors = {
        --         {
        --             model = 2009869895,
        --             coords = vector3(-1841.6, -1189.04, 14.45),
        --         },
        --     },
        --     distance = 1.5,
        --     nuiCoords = vector3(-1841.27, -1188.47, 14.53),
        --     holdOpen = false,
        --     locked = true,
        --     job = {
        --         enable = true,
        --         grades = {0, 1, 2, 3, 4, 5}
        --     },
        --     lockSound = 'door-bolt',
        --     unlockSound = 'door-bolt',
        --     hideUi = false,
        -- },
        -- [7] = {
        --     doors = {
        --         {
        --             model = -147325430,
        --             coords = vector3(-1847.24, -1190.09, 14.46),
        --         },
        --     },
        --     distance = 1.5,
        --     nuiCoords = vector3(-1846.69, -1190.37, 14.43),
        --     holdOpen = false,
        --     locked = true,
        --     job = {
        --         enable = true,
        --         grades = {0, 1, 2, 3, 4, 5}
        --     },
        --     lockSound = 'door-bolt',
        --     unlockSound = 'door-bolt',
        --     hideUi = false,
        -- },
        -- [8] = {   -- boss office
        --     doors = {
        --         {
        --             model = 1045259123,
        --             coords = vector3(-1844.5, -1185.31, 14.45),
        --         },
        --     },
        --     distance = 1.5,
        --     nuiCoords = vector3(-1843.95, -1185.64, 14.5),
        --     holdOpen = false,
        --     locked = true,
        --     job = {
        --         enable = true,
        --         grades = {5}
        --     },
        --     lockSound = 'door-bolt',
        --     unlockSound = 'door-bolt',
        --     hideUi = false,
        -- },
    },

    Blip = vector3(14.34, -170.61, 55.83),
    
    Duty = {
        Coords = vector4(4.16, -188.44, 55.83, 162.43),
    
        -- only for target eye
        Length = 1.55, Width = 0.2, MinZ = 14.26, MaxZ = 15.51
    },
    
    IngredientShop = {
        vector4(-1120.19, -1961.75, 13.16, 3.55),
        vector4(-815.93, -2729.86, 13.91, 331.31),
        vector4(505.63, -1968.51, 24.84, 127.73),
        vector4(718.1, -767.69, 24.85, 271.38),
    },
    
    BusinessShop = {
        vector4(9.63, -177.81, 55.83, 334.81),
    },
    
    Outfits = {
        Coords = vector4(-1837.82, -1187.62, 14.31, 330.0),
    
        -- only for target eye
        Length = 3.1, Width = 0.3, MinZ = 13.36, MaxZ = 15.41
    },
    
    Bossmenu = {
        vector3(10.22, -193.67, 55.83),
    },
    
    DJBooth = { 
        -- Example how you can add more location DJ booth
        --[[ 
    
        {
            DJCoords = vec3(0.0, 0.0, 0.0),        -- in target eye not used if the prop enable
            SoundLocation = vec3(0.0, 0.0, 0.0),
            Radius = 25, 
            DefaultVolume = 50,   -- 50% | Max 100%
            Prop = {
                Enable = false,
                Object = 'prop_boombox_01',
                Offset = vec3(0.0, 0.0, 0.0),
                Rot = vec3(0.0, 0.0, 0.0),
            }
        }, 
        
        ]]
  
        {
            DJCoords = vector3(19.42, -170.82, 55.83),
            SoundLocation = vector3(19.42, -170.82, 55.83),
            Radius = 23, 
            DefaultVolume = 50,   -- 50% | Max 100%
            Prop = {
                Enable = true,
                Object = 'prop_boombox_01',
                Offset = vector3(19.42, -170.82, 55.83),
                Rot = vec3(0.0, -0.0, 171.35336303711),
            }
        },
    },
    
    Laptops = {
        [1] = {
            Coords = vector4(4.82, -183.78, 55.83, 71.09),
            ForcePosition = {
                Enable = false,
                Coords = vector4(-1848.58, -1197.64, 14.31, 63.96)
            }
        },
        [2] = {
            Coords = vector4(-1841.09765625, -1183.57421875, 14.208423614502, -71.553749084473),
            ForcePosition = {
                Enable = true,
                Coords = vector4(-1841.7, -1183.82, 14.31, 291.7)
            }
        },
        [3] = {
            Coords = vector4(-1835.9566650391, -1184.2662353516, 14.075910568237, -29.633560180664),
            ForcePosition = {
                Enable = true,
                Coords = vector4(-1836.19, -1184.75, 14.31, 332.04)
            }
        },
        [4] = {
            Coords = vector4(-1833.8986816406, -1187.6832275391, 14.323293685913, -30.306873321533),
            ForcePosition = {
                Enable = true,
                Coords = vector4(-1834.17, -1188.14, 14.31, 330.22)
            }
        },
        [5] = {
            Coords = vector4(-1840.3732910156, -1197.2998046875, 14.346567153931, 150.32818603516),
            ForcePosition = {
                Enable = true,
                Coords = vector4(-1840.11, -1196.82, 14.31, 148.44)
            }
        },
    },
    
    EmergencyButton = {
        vector3(9.81, -168.68, 55.83),
        vector3(-1840.23, -1194.88, 14.41),
        vector3(-1844.27, -1192.03, 14.52),
        vector3(-1840.66, -1187.67, 14.51),
        vector3(-1843.1, -1185.98, 14.5),
    },
    
    Garage = vector4(6.20, -207.72, 52.86, 72.15),
    GarageSpawnVehicle = {
        vector4(8.55, -216.16, 52.13, 250.11),
        vector4(-32.55, -195.21, 51.83, 339.20),
    },
    
    Delivery = {
        {
            Coords = vector4(-699.75, 705.95, 158.21, 135.53),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(-664.55, 742.19, 174.28, 86.43),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(-579.68, 732.76, 184.21, 187.13),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(-564.42, 684.69, 146.63, 28.54),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(-568.59, 664.87, 145.48, 172.35),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(-606.21, 672.24, 151.6, 167.58),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(-536.81, 818.2, 197.51, 161.82),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(-494.0, 795.9, 184.34, 255.63),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(-495.72, 738.56, 163.03, 151.25),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(-596.02, 780.56, 189.31, 119.05),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(-655.28, 802.85, 198.99, 183.28),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(-747.34, 808.23, 215.15, 109.51),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(-658.52, 886.18, 229.3, 187.69),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(-596.88, 851.34, 211.49, 222.22),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(996.79, -729.61, 57.82, 130.73),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(979.13, -716.23, 58.22, 135.55),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(970.87, -701.48, 58.48, 169.35),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(959.99, -669.91, 58.45, 118.61),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(-533.41, 709.68, 153.15, 359.92),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(-476.76, 647.51, 144.39, 198.5),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(-446.09, 686.37, 153.12, 28.34),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(-400.17, 664.67, 163.83, 181.07),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(886.86, -608.16, 58.45, 136.19),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(861.67, -583.57, 58.16, 184.46),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(844.07, -562.56, 57.99, 11.67),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(861.54, -509.0, 57.72, 50.77),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(878.39, -497.93, 58.09, 45.8),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(943.36, -653.33, 58.43, 45.33),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(928.76, -639.78, 58.24, 138.08),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(902.96, -615.49, 58.45, 46.37),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(1028.76, -408.37, 66.34, 39.03),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(1060.48, -378.1, 68.23, 40.29),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(1114.41, -391.31, 68.95, 244.08),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(906.3, -489.46, 59.44, 24.16),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(921.91, -477.77, 61.08, 27.07),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(944.54, -463.16, 61.55, 306.62),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(967.14, -451.58, 62.79, 38.17),
            XPAdd = { Min = 1, Max = 2 }
        },
        {
            Coords = vector4(987.49, -432.87, 64.05, 34.17),
            XPAdd = { Min = 1, Max = 2 }
        },
    },
    
    KitchenCutting = {
        Locations = {
            {
                Coords = vector3(10.18, -186.76, 55.83),
                Distance = 1.5,
                ForcePosition = {
                    Enable = false,
                    Coords = vector4(-1836.55, -1189.29, 14.31-1, 66.08)
                },
                Target = {  -- only for eye target
                    Length = 1.2,
                    Width = 1.2,
                    Heading = 329.98,
                    MinZ = 54.83,
                    MaxZ = 56.83
                },
                Particle = {
                    Enable = false,
                    Coords = vector3(0.0, 0.0, 0.0),
                    Assest = '',
                    Particle = '',
                    Rotation = {x = 0.0, y = 0.0, z = 0.0}
                }         
            },
            {
                Coords = vector3(-1844.89, -1195.04, 14.31),
                Distance = 1.5,
                ForcePosition = {
                    Enable = true,
                    Coords = vector4(-1844.65, -1194.52, 14.31-1, 151.17)
                },
                Target = {  -- only for eye target
                    Length = 1.2,
                    Width = 1.2,
                    Heading = 330,
                    MinZ = 14.16,
                    MaxZ = 14.36
                },
                Particle = {
                    Enable = false,
                    Coords = vector3(0.0, 0.0, 0.0),
                    Assest = '',
                    Particle = '',
                    Rotation = {x = 0.0, y = 0.0, z = 0.0}
                }         
            },
            {
                Coords = vector3(-1847.21, -1199.62, 14.31),
                Distance = 1.5,
                ForcePosition = {
                    Enable = true,
                    Coords = vector4(-1846.91, -1199.1, 14.31-1, 148.52)
                },
                Target = {  -- only for eye target
                    Length = 1.2,
                    Width = 1.2,
                    Heading = 329,
                    MinZ = 14.16,
                    MaxZ = 14.36
                },
                Particle = {
                    Enable = false,
                    Coords = vector3(0.0, 0.0, 0.0),
                    Assest = '',
                    Particle = '',
                    Rotation = {x = 0.0, y = 0.0, z = 0.0}
                }         
            },
            {
                Coords = vector3(-1848.86, -1198.67, 14.31),
                Distance = 1.5,
                ForcePosition = {
                    Enable = true,
                    Coords = vector4(-1848.47, -1198.19, 14.31-1, 138.3)
                },
                Target = {  -- only for eye target
                    Length = 1.2,
                    Width = 1.2,
                    Heading = 321,
                    MinZ = 14.16,
                    MaxZ = 14.36
                },
                Particle = {
                    Enable = false,
                    Coords = vector3(0.0, 0.0, 0.0),
                    Assest = '',
                    Particle = '',
                    Rotation = {x = 0.0, y = 0.0, z = 0.0}
                }         
            },
        }     
    },
    
    KitchenDishsPreparing = {
        Locations = {
            {
                Coords = vector3(13.19, -185.98, 55.83),
                Distance = 1.5,
                ForcePosition = {
                    Enable = false,
                    Coords = vector4(-1846.88, -1194.78, 14.31-1, 62.39)
                },
                Target = { -- only for eye target
                    Length = 1.2,
                    Width = 1.2,
                    Heading = 240.62,
                    MinZ = 54.83,
                    MaxZ = 56.83
                },
                Particle = {
                    Enable = true,
                    Coords = vector3(13.19, -185.98, 55.83),
                    Assest = 'core',
                    Particle = 'ent_amb_torch_fire',
                    Rotation = {x = 0.0, y = 0.0, z = 0.0}
                }           
            },
            {
                Coords = vector3(-1846.98, -1193.57, 14.31),
                Distance = 1.5,
                ForcePosition = {
                    Enable = true,
                    Coords = vector4(-1846.35, -1193.91, 14.31-1, 60.93)
                },
                Target = { -- only for eye target
                    Length = 1.2,
                    Width = 1.2,
                    Heading = 330,
                    MinZ = 14.16,
                    MaxZ = 14.41
                },
                Particle = {
                    Enable = true,
                    Coords = vector3(-1846.98, -1193.57, 14.20),
                    Assest = 'core',
                    Particle = 'ent_amb_torch_fire',
                    Rotation = {x = 0.0, y = 0.0, z = 0.0}
                }           
            },
        } 
    },

    KitchenSandwichPreparing = {
        Locations = {
            {
                Coords = vector3(11.73, -184.89, 55.83),
                Distance = 1.5,
                ForcePosition = {
                    Enable = false,
                    Coords = vector4(-1844.09, -1193.14, 14.31-1, 331.04)
                },
                Target = { -- only for eye target
                    Length = 1.2,
                    Width = 1.2,
                    Heading = 156.3,
                    MinZ = 54.83,
                    MaxZ = 56.83
                },
                Particle = {
                    Enable = false,
                    Coords = vector3(-1843.93, -1192.77, 14.31),
                    Assest = 'core',
                    Particle = 'ent_amb_torch_fire',
                    Rotation = {x = 0.0, y = 0.0, z = 0.0}
                }           
            },
            {
                Coords = vector3(-1839.95, -1194.14, 14.32),
                Distance = 1.5,
                ForcePosition = {
                    Enable = true,
                    Coords = vector4(-1840.53, -1193.8, 14.32-1, 240.29)
                },
                Target = { -- only for eye target
                    Length = 1.2,
                    Width = 1.2,
                    Heading = 330,
                    MinZ = 14.22,
                    MaxZ = 14.72
                },
                Particle = {
                    Enable = false,
                    Coords = vector3(-1839.95, -1194.14, 14.32),
                    Assest = 'core',
                    Particle = 'ent_amb_torch_fire',
                    Rotation = {x = 0.0, y = 0.0, z = 0.0}
                }           
            },
            {
                Coords = vector3(-1839.54, -1193.49, 14.32),
                Distance = 1.5,
                ForcePosition = {
                    Enable = true,
                    Coords = vector4(-1840.15, -1193.17, 14.32-1, 237.33)
                },
                Target = { -- only for eye target
                    Length = 1.2,
                    Width = 1.2,
                    Heading = 330,
                    MinZ = 14.22,
                    MaxZ = 14.72
                },
                Particle = {
                    Enable = false,
                    Coords = vector3(-1839.54, -1193.49, 14.32),
                    Assest = 'core',
                    Particle = 'ent_amb_torch_fire',
                    Rotation = {x = 0.0, y = 0.0, z = 0.0}
                }           
            },
            {
                Coords = vector3(-1839.54, -1194.35, 14.31),
                Distance = 1.5,
                ForcePosition = {
                    Enable = true,
                    Coords = vector4(-1838.89, -1194.69, 14.31-1, 58.86)
                },
                Target = { -- only for eye target
                    Length = 1.2,
                    Width = 1.2,
                    Heading = 330,
                    MinZ = 14.22,
                    MaxZ = 14.72
                },
                Particle = {
                    Enable = false,
                    Coords = vector3(-1839.54, -1194.35, 14.31),
                    Assest = 'core',
                    Particle = 'ent_amb_torch_fire',
                    Rotation = {x = 0.0, y = 0.0, z = 0.0}
                }           
            },
            {
                Coords = vector3(-1839.15, -1193.71, 14.31),
                Distance = 1.5,
                ForcePosition = {
                    Enable = true,
                    Coords = vector4(-1838.54, -1194.03, 14.31, 58.86)
                },
                Target = { -- only for eye target
                    Length = 1.2,
                    Width = 1.2,
                    Heading = 330,
                    MinZ = 14.22,
                    MaxZ = 14.72
                },
                Particle = {
                    Enable = false,
                    Coords = vector3(-1839.15, -1193.71, 14.31),
                    Assest = 'core',
                    Particle = 'ent_amb_torch_fire',
                    Rotation = {x = 0.0, y = 0.0, z = 0.0}
                }           
            },
        } 
    },
    
    KitchenLemonadeMachine = {
        Locations = {
            [1] = {
                Coords = vector3(12.72, -187.01, 55.83),
                Distance = 1.5,
                ForcePosition = {
                    Enable = false,
                    Coords = vector4(809.89, -761.82, 26.78-1, 90.24)
                },
                Target = { -- only for eye target
                    Length = 1.2,
                    Width = 1.2,
                    Heading = 243.6,
                    MinZ = 54.83,
                    MaxZ = 56.83
                },
                Particle = {
                    Enable = false,
                    Coords = vector3(0.0, 0.0, 0.0),
                    Assest = '',
                    Particle = '',
                    Rotation = {x = 0.0, y = 0.0, z = 0.0}
                }           
            },
        }
    },
    
    KitchenDrinkMachine = { 
        Locations = {
            -- Please if you want to add a new location add it in below this table, so as not to lose the old beverage machines data, the data depends on the table number like ([1], [2]...)
            [1] = {
                Coords = vector3(11.16, -182.96, 55.83),
                Distance = 1.5,
                ForcePosition = {
                    Enable = false,
                    Coords = vector4(-1840.32, -1191.57, 14.31-1, 329.52)
                },
                Target = { -- only for eye target
                    Length = 1.2,
                    Width = 1.2,
                    Heading = 338.44,
                    MinZ = 54.83,
                    MaxZ = 56.83
                },
                Particle = {
                    Enable = false,
                    Coords = vector3(0.0, 0.0, 0.0),
                    Assest = '',
                    Particle = '',
                    Rotation = {x = 0.0, y = 0.0, z = 0.0}
                }           
            },
            [2] = {
                Coords = vector3(-1846.27, -1196.87, 14.31),
                Distance = 1.5,
                ForcePosition = {
                    Enable = true,
                    Coords = vector4(-1846.76, -1196.62, 14.31-1, 241.63)
                },
                Target = { -- only for eye target
                    Length = 1.2,
                    Width = 1.2,
                    Heading = 60,
                    MinZ = 14.26,
                    MaxZ = 15.01
                },
                Particle = {
                    Enable = false,
                    Coords = vector3(0.0, 0.0, 0.0),
                    Assest = '',
                    Particle = '',
                    Rotation = {x = 0.0, y = 0.0, z = 0.0}
                }           
            },
            [3] = {
                Coords = vector3(-1848.62, -1196.52, 14.31),
                Distance = 1.5,
                ForcePosition = {
                    Enable = true,
                    Coords = vector4(-1848.08, -1196.8, 14.31-1, 61.9)
                },
                Target = { -- only for eye target
                    Length = 1.2,
                    Width = 1.2,
                    Heading = 60,
                    MinZ = 14.26,
                    MaxZ = 15.01
                },
                Particle = {
                    Enable = false,
                    Coords = vector3(0.0, 0.0, 0.0),
                    Assest = '',
                    Particle = '',
                    Rotation = {x = 0.0, y = 0.0, z = 0.0}
                }           
            },
        } 
    },   
    
    KitchenIceMachine = {
        [1] = {
            Coords = vector3(8.98, -182.47, 55.83),
            Distance = 1.5,
            ForcePosition = {
                Enable = false,
                Coords = vector4(-1836.52, -1189.21, 14.31-1, 62.47)
            },
            Target = { -- only for eye target
                Length = 1.2,
                Width = 1.2,
                Heading = 56.6,
                MinZ = 54.83,
                MaxZ = 56.83
            }           
        }, 
    },
    
    Billing = {
         -- EXAMPLE HOW TO USE 
    
        -- For textui and drawtext
        --[[ [1] = {
            PlayerCoords = vector4(0.0, 0.0, 0.0, 0.0),
            Coords = vector3(0.0, 0.0, 0.0)
        } ]]
        
        -- for qb-target or ox-target (using box zone)
        --[[ [1] = {
            PlayerCoords = vector4(0.0, 0.0, 0.0, 0.0),
            Coords = vector3(0.0, 0.0, 0.0),
            Height = 0.0, 
            Width = 0.0,
            Heading = 0.0,
            MinZ = 0.0,
            MaxZ = 0.0,
        } ]]
    
        [1] = {
            PlayerCoords = vector4(12.65, -178.75, 55.83, 341.37),
            Coords = vector3(12.65, -178.75, 55.83),
            Length = 1.2, 
            Width = 1.2,
            Heading = 341,
            MinZ = 54.83,
            MaxZ = 56.83,
            Distance = 1.5
        },
        [2] = {
            PlayerCoords = vector4(10.42, -178.04, 55.83, 336.23),
            Coords = vector3(10.42, -178.04, 55.83),
            Length = 1.2, 
            Width = 1.2,
            Heading = 341,
            MinZ = 54.83,
            MaxZ = 56.83,
            Distance = 1.5
        },
        [3] = {
            PlayerCoords = vector4(-1819.13, -1199.21, 14.31, 331.84),
            Coords = vector3(-1818.83, -1198.68, 14.31),
            Length = 1.2, 
            Width = 1.2,
            Heading = 330,
            MinZ = 14.26,
            MaxZ = 14.76,
            Distance = 1.5
        },
    },
    
    Inventory = {
        JobStorages = {
            -- EXAMPLE HOW TO USE 
    
            -- For textui and drawtext
            --[[ 
            [1] = {
                Type = 'stash',     -- 'storage' / 'fridge' / 'stash'
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(0.0, 0.0, 0.0)
            }, 
            ]]
            
            -- for qb-target or ox-target (using box zone)
            --[[ 
            [1] = {
                Type = 'stash',     -- 'storage' / 'fridge' / 'stash'
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(0.0, 0.0, 0.0),
                TargetEye = {
                    Length = 1.2, 
                    Width = 1.2,
                    Heading = 0.0,
                    MinZ = 0.0,
                    MaxZ = 0.0,
                }    
            }, 
            ]]
    
            -- Stashes
            [1] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 1000, -- KG
                Coords = vector3(3.68, -186.32, 55.83),
                Distance = 1.5,
                TargetEye = {
                    Length = 1.2, 
                    Width = 1.2,
                    Heading = 60,
                    MinZ = 54.83,
                    MaxZ = 56.83,
                }    
            },
            [2] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1837.32, -1189.64, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.2, 
                    Width = 0.5,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.26,
                }    
            },
            [3] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1833.72, -1188.02, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.2, 
                    Width = 0.55,
                    Heading = 330,
                    MinZ = 13.41,
                    MaxZ = 14.06,
                }    
            },
            [4] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1833.59, -1188.56, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.15, 
                    Width = 0.55,
                    Heading = 59,
                    MinZ = 13.36,
                    MaxZ = 14.06,
                }    
            },
            [5] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1834.32, -1189.83, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.2, 
                    Width = 0.6,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.06,
                }    
            },
            [6] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1834.75, -1190.55, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.25, 
                    Width = 0.6,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.06,
                }    
            },
            [7] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1835.47, -1191.85, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.15, 
                    Width = 0.55,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.06,
                }    
            },
            [8] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1836.0, -1191.97, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.15, 
                    Width = 0.55,
                    Heading = 330,
                    MinZ = 13.36,
                    MaxZ = 14.06,
                }    
            },
            [9] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1838.01, -1192.59, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.1, 
                    Width = 0.45,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [10] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1838.28, -1192.99, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.1, 
                    Width = 0.45,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [11] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1838.98, -1194.23, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.1, 
                    Width = 0.45,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [12] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1839.23, -1194.66, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.1, 
                    Width = 0.45,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [13] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1818.94, -1198.89, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.2, 
                    Width = 0.6,
                    Heading = 330,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [14] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1818.51, -1199.86, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.45, 
                    Width = 0.85,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [15] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1818.95, -1200.65, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.45, 
                    Width = 0.85,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [16] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1822.98, -1200.99, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.4, 
                    Width = 0.85,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.11,
                }    
            },
            [17] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1823.46, -1201.77, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.4, 
                    Width = 0.85,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [18] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1840.33, -1194.04, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.2, 
                    Width = 0.45,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [19] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1840.08, -1193.61, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.2, 
                    Width = 0.45,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [20] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1839.39, -1192.36, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.15, 
                    Width = 0.4,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [21] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1839.14, -1191.93, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.15, 
                    Width = 0.45,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [22] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1843.24, -1193.17, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.35, 
                    Width = 0.85,
                    Heading = 330,
                    MinZ = 13.36,
                    MaxZ = 14.11,
                }    
            },
            [23] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1844.02, -1192.71, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.4, 
                    Width = 0.85,
                    Heading = 330,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [24] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1846.65, -1193.77, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.15, 
                    Width = 0.95,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.01,
                }    
            },
            [25] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1847.04, -1194.42, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.15, 
                    Width = 0.45,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 13.96,
                }    
            },
            [26] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1847.29, -1194.85, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.15, 
                    Width = 0.45,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 13.96,
                }    
            },
            [27] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1848.28, -1196.57, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.2, 
                    Width = 0.45,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [28] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1848.5, -1197.0, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.15, 
                    Width = 0.45,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [29] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1848.94, -1198.31, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.22, 
                    Width = 0.45,
                    Heading = 330,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [30] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1848.5, -1198.5, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.15, 
                    Width = 0.45,
                    Heading = 330,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [31] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1847.27, -1199.23, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.2, 
                    Width = 0.45,
                    Heading = 330,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [32] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1846.82, -1199.45, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.15, 
                    Width = 0.45,
                    Heading = 330,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [33] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1843.97, -1195.53, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.15, 
                    Width = 0.45,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [34] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1844.26, -1195.92, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.15, 
                    Width = 0.45,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.21,
                }    
            },
            [35] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1844.92, -1197.18, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.15, 
                    Width = 0.45,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [36] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1845.19, -1197.6, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.15, 
                    Width = 0.45,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [37] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1842.03, -1181.81, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.2, 
                    Width = 0.9,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [38] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1842.56, -1182.75, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.2, 
                    Width = 1.2,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.21,
                }    
            },
            [39] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1840.96, -1186.56, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.15, 
                    Width = 1.2,
                    Heading = 330,
                    MinZ = 13.36,
                    MaxZ = 14.21,
                }    
            },
            [40] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1842.01, -1185.93, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.2, 
                    Width = 1.2,
                    Heading = 330,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [41] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1846.35, -1196.65, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.95, 
                    Width = 0.2,
                    Heading = 330,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [42] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1845.48, -1195.2, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.45, 
                    Width = 0.2,
                    Heading = 330,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [43] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1845.28, -1194.76, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.45, 
                    Width = 0.15,
                    Heading = 330,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [44] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1828.26, -1193.27, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.15, 
                    Width = 0.9,
                    Heading = 330,
                    MinZ = 13.36,
                    MaxZ = 13.86,
                }    
            },
            [45] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1829.05, -1192.84, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.2, 
                    Width = 0.85,
                    Heading = 330,
                    MinZ = 13.36,
                    MaxZ = 13.86,
                }    
            },
            [46] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1826.67, -1195.3, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.2, 
                    Width = 0.85,
                    Heading = 330,
                    MinZ = 13.36,
                    MaxZ = 13.86,
                }    
            },
            [47] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1827.46, -1194.86, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.15, 
                    Width = 0.9,
                    Heading = 330,
                    MinZ = 13.36,
                    MaxZ = 13.86,
                }    
            },
    
            -- Storages
            [48] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1833.88, -1184.97, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.3, 
                    Width = 1.7,
                    Heading = 60,
                    MinZ = 14.51,
                    MaxZ = 15.86,
                }    
            },
            [49] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1833.86, -1184.96, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.3, 
                    Width = 1.7,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.11,
                }    
            },
            [50] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1836.12, -1187.16, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.45, 
                    Width = 1.2,
                    Heading = 59,
                    MinZ = 14.76,
                    MaxZ = 16.41,
                }    
            },
            [51] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1837.97, -1190.33, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.5, 
                    Width = 1.2,
                    Heading = 60,
                    MinZ = 14.76,
                    MaxZ = 16.46,
                }    
            },
            [52] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1818.07, -1191.32, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.3, 
                    Width = 1.8,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.11,
                }    
            },
            [53] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1818.02, -1191.34, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.3, 
                    Width = 1.75,
                    Heading = 60,
                    MinZ = 14.51,
                    MaxZ = 15.86,
                }    
            },
            [54] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1817.32, -1197.47, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.7, 
                    Width = 1.2,
                    Heading = 61,
                    MinZ = 13.36,
                    MaxZ = 13.96,
                }    
            },
            [55] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1825.67, -1204.48, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.3, 
                    Width = 1.75,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.11,
                }    
            },
            [56] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1825.64, -1204.51, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.3, 
                    Width = 1.75,
                    Heading = 60,
                    MinZ = 14.51,
                    MaxZ = 15.86,
                }    
            },
            [57] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1839.57, -1193.07, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.5, 
                    Width = 0.95,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [58] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1840.21, -1191.06, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.5, 
                    Width = 0.9,
                    Heading = 329,
                    MinZ = 13.46,
                    MaxZ = 14.16,
                }    
            },
            [59] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1841.83, -1191.01, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.5, 
                    Width = 1.0,
                    Heading = 60,
                    MinZ = 13.41,
                    MaxZ = 14.16,
                }    
            },
            [60] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1842.49, -1192.15, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.5, 
                    Width = 1.55,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 13.86,
                }    
            },
            [61] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1849.04, -1197.57, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.5, 
                    Width = 0.95,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [62] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1847.98, -1199.01, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.5, 
                    Width = 0.9,
                    Heading = 330,
                    MinZ = 13.31,
                    MaxZ = 14.16,
                }    
            },
            [63] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1845.94, -1200.06, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.5, 
                    Width = 1.55,
                    Heading = 330,
                    MinZ = 13.41,
                    MaxZ = 13.91,
                }    
            },
            [64] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1844.74, -1196.46, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.5, 
                    Width = 0.95,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [65] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1845.73, -1195.89, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.5, 
                    Width = 0.95,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            [66] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1842.68, -1197.24, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.9, 
                    Width = 1.1,
                    Heading = 340,
                    MinZ = 13.41,
                    MaxZ = 15.26,
                }    
            },
            [67] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1838.74, -1193.55, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.9, 
                    Width = 0.4,
                    Heading = 330,
                    MinZ = 13.36,
                    MaxZ = 14.16,
                }    
            },
            
    
            -- Fridges
            [68] = {
                Type = 'fridge',
                Slots = 100, -- slot
                Weight = 1000, -- KG
                Coords = vector3(-1835.96, -1187.26, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.2, 
                    Width = 1.2,
                    Heading = 60,
                    MinZ = 13.36,
                    MaxZ = 14.31,
                }   
            },
            [69] = {
                Type = 'fridge',
                Slots = 100, -- slot
                Weight = 1000, -- KG
                Coords = vector3(-1837.9, -1190.37, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.35, 
                    Width = 1.2,
                    Heading = 59,
                    MinZ = 13.36,
                    MaxZ = 14.31,
                }   
            },
            [70] = {
                Type = 'fridge',
                Slots = 100, -- slot
                Weight = 1000, -- KG
                Coords = vector3(-1843.55, -1198.23, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.2, 
                    Width = 1.45,
                    Heading = 60,
                    MinZ = 13.56,
                    MaxZ = 15.71,
                }   
            },
            [71] = {
                Type = 'fridge',
                Slots = 100, -- slot
                Weight = 1000, -- KG
                Coords = vector3(-1844.31, -1199.58, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.25, 
                    Width = 1.45,
                    Heading = 60,
                    MinZ = 13.61,
                    MaxZ = 15.71,
                }   
            },
        },
        Table_Trays = {
            -- EXAMPLE HOW TO USE 
    
            -- For textui and drawtext
            --[[ 
            [1] = {
                Type = 'stash',  -- 'storage' / 'fridge' / 'stash'
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(0.0, 0.0, 0.0)
            }, 
            ]]
            
            -- for qb-target or ox-target (using box zone)
            --[[ 
            [1] = {
                Type = 'stash',  -- 'tray' / 'table'
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(0.0, 0.0, 0.0),
                TargetEye = {
                    Length = 0.0, 
                    Width = 0.0,
                    Heading = 0.0,
                    MinZ = 0.0,
                    MaxZ = 0.0,
                }    
            }, 
            ]]
    
            
            -- Trays
            [1] = {
                Type = 'tray',
                Slots = 5, -- slot
                Weight = 20, -- KG
                Coords = vector3(-1834.63, -1190.83, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.45, 
                    Width = 0.2,
                    Heading = 331,
                    MinZ = 14.26,
                    MaxZ = 14.41,
                }    
            },
            [2] = {
                Type = 'tray',
                Slots = 5, -- slot
                Weight = 20, -- KG
                Coords = vector3(-1834.71, -1191.42, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.4, 
                    Width = 0.2,
                    Heading = 330,
                    MinZ = 14.31,
                    MaxZ = 14.76,
                }   
            },
            [3] = {
                Type = 'tray',
                Slots = 5, -- slot
                Weight = 20, -- KG
                Coords = vector3(-1834.19, -1190.51, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.4, 
                    Width = 0.2,
                    Heading = 330,
                    MinZ = 14.26,
                    MaxZ = 14.61,
                }   
            },
    
            -- Tables
            [4] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1814.77, -1185.12, 14.3),
                Distance = 1.5,
                TargetEye = {
                    Length = 1.15,
                    Width = 1.15,
                    Heading = 21,
                    MinZ = 13.95,
                    MaxZ = 14.15,
                }    
            },    
            [5] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1819.69, -1185.27, 14.3),
                Distance = 1.5,
                TargetEye = {
                    Length = 1.15,
                    Width = 1.15,
                    Heading = 21,
                    MinZ = 13.95,
                    MaxZ = 14.2,
                }    
            }, 
            [6] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1821.33, -1180.8, 14.3),
                Distance = 1.5,
                TargetEye = {
                    Length = 1.15,
                    Width = 1.15,
                    Heading = 21,
                    MinZ = 13.95,
                    MaxZ = 14.2,
                }    
            }, 
            [7] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1827.11, -1180.89, 14.3),
                Distance = 1.5,
                TargetEye = {
                    Length = 1.15,
                    Width = 1.15,
                    Heading = 16,
                    MinZ = 13.85,
                    MaxZ = 14.05,
                }    
            }, 
            [8] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1840.25, -1204.43, 14.3),
                Distance = 1.5,
                TargetEye = {
                    Length = 1.15,
                    Width = 1.15,
                    Heading = 21,
                    MinZ = 13.95,
                    MaxZ = 14.2,
                }    
            }, 
            [9] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1831.41, -1209.87, 14.3),
                Distance = 1.5,
                TargetEye = {
                    Length = 1.15,
                    Width = 1.15,
                    Heading = 21,
                    MinZ = 13.95,
                    MaxZ = 14.2,
                }    
            }, 
            [10] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1829.56, -1206.52, 14.3),
                Distance = 1.5,
                TargetEye = {
                    Length = 1.15,
                    Width = 1.15,
                    Heading = 21,
                    MinZ = 13.95,
                    MaxZ = 14.15,
                }    
            }, 
            [11] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1821.85, -1202.49, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.95,
                    Width = 0.95,
                    Heading = 335,
                    MinZ = 13.66,
                    MaxZ = 14.01,
                }    
            }, 
            [12] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1838.99, -1198.09, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.55,
                    Width = 1.8,
                    Heading = 330,
                    MinZ = 14.31,
                    MaxZ = 14.66,
                }    
            }, 
            [13] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1836.49, -1199.55, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.55,
                    Width = 2.75,
                    Heading = 330,
                    MinZ = 14.31,
                    MaxZ = 14.61,
                }    
            }, 
            [14] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1830.59, -1202.92, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.55,
                    Width = 2.75,
                    Heading = 330,
                    MinZ = 14.31,
                    MaxZ = 14.66,
                }    
            }, 
            [15] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1827.67, -1204.63, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.55,
                    Width = 2.75,
                    Heading = 330,
                    MinZ = 14.31,
                    MaxZ = 14.71,
                }    
            }, 
            [16] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1818.61, -1188.93, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.55,
                    Width = 2.75,
                    Heading = 330,
                    MinZ = 14.31,
                    MaxZ = 14.66,
                }    
            }, 
            [17] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1821.54, -1187.24, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.55,
                    Width = 2.75,
                    Heading = 330,
                    MinZ = 14.31,
                    MaxZ = 14.66,
                }    
            }, 
            [18] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1827.39, -1183.83, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.55,
                    Width = 2.7,
                    Heading = 330,
                    MinZ = 14.31,
                    MaxZ = 14.76,
                }    
            }, 
            [19] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1830.34, -1182.15, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.55,
                    Width = 2.75,
                    Heading = 330,
                    MinZ = 14.31,
                    MaxZ = 14.66,
                }    
            }, 
            [20] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1838.81, -1192.68, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 1.1,
                    Width = 1.35,
                    Heading = 60,
                    MinZ = 14.16,
                    MaxZ = 14.41,
                }    
            }, 
            [21] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1839.24, -1190.18, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.95,
                    Width = 0.95,
                    Heading = 330,
                    MinZ = 13.66,
                    MaxZ = 13.96,
                }    
            }, 
            [22] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1834.86, -1184.65, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.95,
                    Width = 0.95,
                    Heading = 330,
                    MinZ = 14.01,
                    MaxZ = 14.56,
                }    
            }, 
            [23] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1830.05, -1191.47, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.95,
                    Width = 0.95,
                    Heading = 330,
                    MinZ = 14.01,
                    MaxZ = 14.51,
                }    
            }, 
            [24] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1826.08, -1193.77, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.95,
                    Width = 0.95,
                    Heading = 330,
                    MinZ = 14.01,
                    MaxZ = 14.21,
                }    
            }, 
            [25] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1824.51, -1194.68, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.95,
                    Width = 0.95,
                    Heading = 330,
                    MinZ = 14.01,
                    MaxZ = 14.36,
                }    
            }, 
            [26] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1825.65, -1196.64, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.95,
                    Width = 0.95,
                    Heading = 330,
                    MinZ = 14.01,
                    MaxZ = 14.21,
                }    
            }, 
            [27] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1829.64, -1194.34, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.95,
                    Width = 0.95,
                    Heading = 330,
                    MinZ = 14.01,
                    MaxZ = 14.36,
                }    
            }, 
            [28] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1831.2, -1193.44, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.95,
                    Width = 0.95,
                    Heading = 330,
                    MinZ = 14.01,
                    MaxZ = 14.26,
                }    
            }, 
            [29] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1833.14, -1196.48, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.95,
                    Width = 1.9,
                    Heading = 60,
                    MinZ = 14.01,
                    MaxZ = 14.61,
                }    
            }, 
            [30] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1831.18, -1197.6, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.95,
                    Width = 1.9,
                    Heading = 60,
                    MinZ = 14.01,
                    MaxZ = 14.56,
                }    
            }, 
            [31] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1829.25, -1198.76, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.95,
                    Width = 1.9,
                    Heading = 60,
                    MinZ = 14.01,
                    MaxZ = 14.56,
                }    
            }, 
            [32] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1822.54, -1191.62, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.95,
                    Width = 1.9,
                    Heading = 60,
                    MinZ = 14.01,
                    MaxZ = 14.56,
                }    
            }, 
            [33] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1824.5, -1190.52, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.95,
                    Width = 1.9,
                    Heading = 60,
                    MinZ = 14.01,
                    MaxZ = 14.56,
                }    
            }, 
            [34] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1826.45, -1189.38, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.95,
                    Width = 1.9,
                    Heading = 60,
                    MinZ = 14.01,
                    MaxZ = 14.56,
                }     
            }, 
            [35] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1828.39, -1188.25, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.95,
                    Width = 1.9,
                    Heading = 60,
                    MinZ = 14.01,
                    MaxZ = 14.56,
                }    
            }, 
            [36] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1827.3, -1199.85, 14.31),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.95,
                    Width = 1.9,
                    Heading = 60,
                    MinZ = 14.01,
                    MaxZ = 14.56,
                }    
            }, 
        },-- HERE HERE HERE HERE 
        Trashes = {
            -- EXAMPLE HOW TO USE 
    
            -- For textui and drawtext
            --[[ 
            [1] = {
                {
                    Type = 'paper',  
                    Slots = 30, -- slot
                    Weight = 100, -- KG
                    Coords = vector3(0.0, 0.0, 0.0) 
                },  
                {
                    Type = 'plastic',
                    Slots = 30, -- slot
                    Weight = 100, -- KG
                    Coords = vector3(0.0, 0.0, 0.0)
                }
            }, 
            ]]
            
            -- for qb-target or ox-target (using box zone)
            --[[ 
            [1] = {
                {
                    Type = 'paper',  
                    Slots = 30, -- slot
                    Weight = 100, -- KG
                    Coords = vector3(0.0, 0.0, 0.0),
                    TargetEye = {
                        Length = 0.0,
                        Width = 0.0,
                        Heading = 0.0,
                        MinZ = 0.0,
                        MaxZ = 0.0,
                    } 
                },  
                {
                    Type = 'plastic',
                    Slots = 30, -- slot
                    Weight = 100, -- KG
                    Coords = vector3(0.0, 0.0, 0.0),
                    TargetEye = {
                        Length = 0.0,
                        Width = 0.0,
                        Heading = 0.0,
                        MinZ = 0.0,
                        MaxZ = 0.0,
                    } 
                }
            }, 
            ]]
    
            
            [1] = {
                {
                    Type = 'plastic',
                    Key = 'U',  -- only for drawtext and textui
                    Slots = 30, -- slot
                    Weight = 100, -- KG
                    Coords = vector3(-1823.45, -1196.6, 14.31),
                    Distance = 1.5,
                    TargetEye = {
                        Length = 0.6,
                        Width = 0.3,
                        Heading = 330,
                        MinZ = 14.11,
                        MaxZ = 14.56,
                    } 
                }
            },
            [2] = {
                {
                    Type = 'plastic',
                    Key = 'U',  -- only for drawtext and textui
                    Slots = 30, -- slot
                    Weight = 100, -- KG
                    Coords = vector3(-1832.29, -1191.55, 14.31),
                    Distance = 1.5,
                    TargetEye = {
                        Length = 0.6,
                        Width = 0.3,
                        Heading = 330,
                        MinZ = 14.11,
                        MaxZ = 14.56,
                    } 
                }
            },
            [3] = {
                {
                    Type = 'plastic',
                    Key = 'U',  -- only for drawtext and textui
                    Slots = 30, -- slot
                    Weight = 100, -- KG
                    Coords = vector3(-1834.91, -1191.22, 14.31),
                    Distance = 1.5,
                    TargetEye = {
                        Length = 0.65,
                        Width = 0.5,
                        Heading = 330,
                        MinZ = 13.61,
                        MaxZ = 14.06,
                    } 
                }
            },
            [4] = {
                {
                    Type = 'plastic',
                    Key = 'U',  -- only for drawtext and textui
                    Slots = 30, -- slot
                    Weight = 100, -- KG
                    Coords = vector3(-1842.57, -1189.72, 14.31),
                    Distance = 1.5,
                    TargetEye = {
                        Length = 0.8,
                        Width = 0.75,
                        Heading = 325,
                        MinZ = 13.76,
                        MaxZ = 14.46,
                    } 
                }
            },
            [5] = {
                {
                    Type = 'plastic',
                    Key = 'U',  -- only for drawtext and textui
                    Slots = 30, -- slot
                    Weight = 100, -- KG
                    Coords = vector3(-1842.9, -1185.87, 14.31),
                    Distance = 1.5,
                    TargetEye = {
                        Length = 0.4,
                        Width = 0.4,
                        Heading = 330,
                        MinZ = 13.26,
                        MaxZ = 13.86,
                    } 
                }
            },
            [6] = {
                {
                    Type = 'plastic',
                    Key = 'U',  -- only for drawtext and textui
                    Slots = 30, -- slot
                    Weight = 100, -- KG
                    Coords = vector3(-1838.65, -1189.72, 14.31),
                    Distance = 1.5,
                    TargetEye = {
                        Length = 0.4,
                        Width = 0.4,
                        Heading = 330,
                        MinZ = 13.26,
                        MaxZ = 13.86,
                    } 
                }
            },
            [7] = {
                {
                    Type = 'plastic',
                    Key = 'U',  -- only for drawtext and textui
                    Slots = 30, -- slot
                    Weight = 100, -- KG
                    Coords = vector3(-1834.43, -1177.94, 14.31),
                    Distance = 1.5,
                    TargetEye = {
                        Length = 0.4,
                        Width = 0.4,
                        Heading = 330,
                        MinZ = 13.26,
                        MaxZ = 13.91,
                    } 
                }
            },
            [8] = {
                {
                    Type = 'plastic',
                    Key = 'U',  -- only for drawtext and textui
                    Slots = 30, -- slot
                    Weight = 100, -- KG
                    Coords = vector3(-1836.02, -1177.03, 14.31),
                    Distance = 1.5,
                    TargetEye = {
                        Length = 0.4,
                        Width = 0.4,
                        Heading = 330,
                        MinZ = 13.26,
                        MaxZ = 13.91,
                    } 
                }
            },
        }
    },
    
    Sinks = {
        [1] = {
            Busy = false,
            Target = {
                Coords = vector3(-1836.82, -1188.09, 14.31),
                Length = 0.8,
                Width = 0.6,
                Heading = 330,
                MinZ = 13.91,
                MaxZ = 14.81,
                Distance = 1.0,
            },        
            ProgressBar = {
                Duration = 7000,
            }, 
            Anim = {
                ForcePosition = {
                    Enable = true,
                    Coords = vector4(-1836.24, -1188.38, 14.31-1, 61.58),
                    StopMove = true
                },
                Hands = {            
                    Dict = 'missheist_agency3aig_23',
                    Name = 'urinal_sink_loop'
                },
                Face = {
                    Dict = 'switch@michael@wash_face',
                    Name = 'loop_michael'
                },          
            },
            PropWaterWash = {
                Coords = vector3(-1836.94, -1188.21, 14.52),
                Assest = 'scr_carwash',
                Particle = 'ent_amb_car_wash_jet',
                Rotation = {x = 0.0, y = 180.0, z = 0.0}
            }
        },
        [2] = {
            Busy = false,
            Target = {
                Coords = vector3(-1846.11, -1200.22, 14.31),
                Length = 0.8,
                Width = 0.8,
                Heading = 330,
                MinZ = 13.96,
                MaxZ = 14.86,
                Distance = 1.0,
            },        
            ProgressBar = {
                Duration = 7000,
            }, 
            Anim = {
                ForcePosition = {
                    Enable = true,
                    Coords = vector4(-1845.72, -1199.59, 14.31-1, 149.36),
                    StopMove = true
                },
                Hands = {            
                    Dict = 'missheist_agency3aig_23',
                    Name = 'urinal_sink_loop'
                },
                Face = {
                    Dict = 'switch@michael@wash_face',
                    Name = 'loop_michael'
                },          
            },
            PropWaterWash = {
                Coords = vector3(-1846.04, -1200.33, 14.46),
                Assest = 'scr_carwash',
                Particle = 'ent_amb_car_wash_jet',
                Rotation = {x = 0.0, y = 180.0, z = 0.0}
            }
        },
        [3] = {
            Busy = false,
            Target = {
                Coords = vector3(-1836.33, -1182.76, 14.31),
                Length = 0.45,
                Width = 0.45,
                Heading = 330,
                MinZ = 14.01,
                MaxZ = 14.41,
                Distance = 1.0,
            },        
            ProgressBar = {
                Duration = 7000,
            }, 
            Anim = {
                ForcePosition = {
                    Enable = true,
                    Coords = vector4(-1836.1, -1182.28, 14.31-1, 153.82),
                    StopMove = true
                },
                Hands = {            
                    Dict = 'missheist_agency3aig_23',
                    Name = 'urinal_sink_loop'
                },
                Face = {
                    Dict = 'switch@michael@wash_face',
                    Name = 'loop_michael'
                },          
            },
            PropWaterWash = {
                Coords = vector3(-1836.41, -1182.79, 14.25),
                Assest = 'scr_carwash',
                Particle = 'ent_amb_car_wash_jet',
                Rotation = {x = 0.0, y = 180.0, z = 0.0}
            }
        },
        [4] = {
            Busy = false,
            Target = {
                Coords = vector3(-1837.19, -1182.26, 14.31),
                Length = 0.45,
                Width = 0.45,
                Heading = 330,
                MinZ = 14.01,
                MaxZ = 14.41,
                Distance = 1.0,
            },        
            ProgressBar = {
                Duration = 7000,
            }, 
            Anim = {
                ForcePosition = {
                    Enable = true,
                    Coords = vector4(-1836.99, -1181.8, 14.31-1, 147.78),
                    StopMove = true
                },
                Hands = {            
                    Dict = 'missheist_agency3aig_23',
                    Name = 'urinal_sink_loop'
                },
                Face = {
                    Dict = 'switch@michael@wash_face',
                    Name = 'loop_michael'
                },          
            },
            PropWaterWash = {
                Coords = vector3(-1837.27, -1182.27, 14.26),
                Assest = 'scr_carwash',
                Particle = 'ent_amb_car_wash_jet',
                Rotation = {x = 0.0, y = 180.0, z = 0.0}
            }
        },
        [5] = {
            Busy = false,
            Target = {
                Coords = vector3(-1838.06, -1181.76, 14.31),
                Length = 0.45,
                Width = 0.45,
                Heading = 330,
                MinZ = 14.01,
                MaxZ = 14.41,
                Distance = 1.0,
            },        
            ProgressBar = {
                Duration = 7000,
            }, 
            Anim = {
                ForcePosition = {
                    Enable = true,
                    Coords = vector4(-1837.84, -1181.27, 14.31-1, 150.42),
                    StopMove = true
                },
                Hands = {            
                    Dict = 'missheist_agency3aig_23',
                    Name = 'urinal_sink_loop'
                },
                Face = {
                    Dict = 'switch@michael@wash_face',
                    Name = 'loop_michael'
                },          
            },
            PropWaterWash = {
                Coords = vector3(-1838.15, -1181.78, 14.25),
                Assest = 'scr_carwash',
                Particle = 'ent_amb_car_wash_jet',
                Rotation = {x = 0.0, y = 180.0, z = 0.0}
            }
        },
        [6] = {
            Busy = false,
            Target = {
                Coords = vector3(-1842.66, -1191.95, 14.31),
                Length = 0.8,
                Width = 0.85,
                Heading = 330,
                MinZ = 13.91,
                MaxZ = 14.86,
                Distance = 1.0,
            },        
            ProgressBar = {
                Duration = 7000,
            }, 
            Anim = {
                ForcePosition = {
                    Enable = true,
                    Coords = vector4(-1842.09, -1192.41, 14.31-1, 54.93),
                    StopMove = true
                },
                Hands = {            
                    Dict = 'missheist_agency3aig_23',
                    Name = 'urinal_sink_loop'
                },
                Face = {
                    Dict = 'switch@michael@wash_face',
                    Name = 'loop_michael'
                },          
            },
            PropWaterWash = {
                Coords = vector3(-1842.76, -1192.04, 14.43),
                Assest = 'scr_carwash',
                Particle = 'ent_amb_car_wash_jet',
                Rotation = {x = 0.0, y = 180.0, z = 0.0}
            }
        },
    }, 
    
    
    Toilet = {
        --[[ [1] = {
            Busy = false,
            Target = {
                Coords = vector3(120.08, -1035.71, 29.28),
                Radius = 0.28,
                Distance = 1.0,
            },  
            ProgressBar = {
                Duration = 7000,
            },    
            Anim = {
                Pee = {
                    ForcePosition = {
                        Enable = true,
                        Coords = vector4(120.08, -1035.71, 29.28 - 1, 34.96)
                    },
                    Dict = 'misscarsteal2peeing',
                    Name = 'peeing_loop'  
                },
                SitPop = {
                    Position = {
                        Coords = vector3(120.08, -1035.71, 29.28),
                        Heading = 214.74,
                        OffSetZ = -0.10
                    },
                    Scenario = 'PROP_HUMAN_SEAT_CHAIR_UPRIGHT'
                }
            },
        }, ]]
        [1] = {
            Busy = false,
            Target = {
                Coords = vector3(-1839.46, -1180.47, 14.04),
                Radius = 0.28,
                Distance = 1.0,
            },  
            ProgressBar = {
                Duration = 7000,
            },    
            Anim = {
                Pee = {
                    ForcePosition = {
                        Enable = true,
                        Coords = vector4(-1839.06, -1180.63, 14.31-1, 59.0)
                    },
                    Dict = 'misscarsteal2peeing',
                    Name = 'peeing_loop'  
                },
            },
        },
        [2] = {
            Busy = false,
            Target = {
                Coords = vector3(-1838.95, -1179.61, 14.03),
                Radius = 0.28,
                Distance = 1.0,
            },  
            ProgressBar = {
                Duration = 7000,
            },    
            Anim = {
                Pee = {
                    ForcePosition = {
                        Enable = true,
                        Coords = vector4(-1838.54, -1179.8, 14.31-1, 61.46)
                    },
                    Dict = 'misscarsteal2peeing',
                    Name = 'peeing_loop'  
                },
            },
        },
        [3] = {
            Busy = false,
            Target = {
                Coords = vector3(-1838.45, -1178.74, 14.04),
                Radius = 0.28,
                Distance = 1.0,
            },  
            ProgressBar = {
                Duration = 7000,
            },    
            Anim = {
                Pee = {
                    ForcePosition = {
                        Enable = true,
                        Coords = vector4(-1838.06, -1178.9, 14.31-1, 59.4)
                    },
                    Dict = 'misscarsteal2peeing',
                    Name = 'peeing_loop'  
                },
            },
        },
        [4] = {
            Busy = false,
            Target = {
                Coords = vector3(-1835.51, -1177.58, 13.83),
                Radius = 0.28,
                Distance = 1.0,
            },  
            ProgressBar = {
                Duration = 7000,
            },    
            Anim = {
                Pee = {
                    ForcePosition = {
                        Enable = true,
                        Coords = vector4(-1835.75, -1178.04, 14.31-1, 327.73)
                    },
                    Dict = 'misscarsteal2peeing',
                    Name = 'peeing_loop'  
                },
                SitPop = {
                    Position = {
                        Coords = vector3(-1835.51, -1177.58, 13.95),
                        Heading = 151.17,
                        OffSetZ = -0.10
                    },
                    Scenario = 'PROP_HUMAN_SEAT_CHAIR_UPRIGHT'
                }
            },
        },
        [5] = {
            Busy = false,
            Target = {
                Coords = vector3(-1833.94, -1178.46, 13.83),
                Radius = 0.28,
                Distance = 1.0,
            },  
            ProgressBar = {
                Duration = 7000,
            },    
            Anim = {
                Pee = {
                    ForcePosition = {
                        Enable = true,
                        Coords = vector4(-1834.14, -1178.92, 14.31-1, 331.54)
                    },
                    Dict = 'misscarsteal2peeing',
                    Name = 'peeing_loop'  
                },
                SitPop = {
                    Position = {
                        Coords = vector3(-1833.94, -1178.46, 13.95),
                        Heading = 151.17,
                        OffSetZ = -0.10
                    },
                    Scenario = 'PROP_HUMAN_SEAT_CHAIR_UPRIGHT'
                }
            },
        },
    },
    
    SitChair = {
        -- EXAMPLE HOW TO USE 
    
        --[[ [1] = {
            Coords = vector3(0.0, 0.0, 0.0), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 0.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(0.0, 0.0, 0.0, 0.0)
        }, ]]
    
    
        [1] = {
            Coords = vector3(-1831.78, -1208.73, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 197.77, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1831.11, -1208.55, 14.3, 197.77)
        },
        [2] = {
            Coords = vector3(-1832.59, -1210.21, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 290.46, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1832.85, -1209.55, 14.3, 290.46)
        },
        [3] = {
            Coords = vector3(-1830.28, -1209.5, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 107.07, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1830.19, -1210.23, 14.3, 107.07)
        },
        [4] = {
            Coords = vector3(-1831.01, -1210.94, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 20.05, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1831.67, -1211.01, 14.3, 20.05)
        },
        [5] = {
            Coords = vector3(-1829.11, -1207.65, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 20.05, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1829.73, -1207.81, 14.3, 20.05)
        },
        [6] = {
            Coords = vector3(-1830.71, -1206.86, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 290.46, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1830.97, -1206.32, 14.3, 290.46)
        },
        [7] = {
            Coords = vector3(-1829.93, -1205.37, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 197.77, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1830.56, -1205.51, 14.3, 197.77)
        },
        [8] = {
            Coords = vector3(-1828.41, -1206.15, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 107.07, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1828.76, -1205.61, 14.3, 107.07)
        },
        [9] = {
            Coords = vector3(-1839.09, -1204.09, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 107.07, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1838.95, -1204.73, 14.3, 107.07)
        },
        [10] = {
            Coords = vector3(-1839.8, -1205.56, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 20.11, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1840.45, -1205.76, 14.3, 20.11)
        },
        [11] = {
            Coords = vector3(-1841.4, -1204.79, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 290.47, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1841.61, -1204.14, 14.3, 290.47)
        },
        [12] = {
            Coords = vector3(-1840.68, -1203.29, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 197.78, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1839.96, -1203.16, 14.3, 197.78)
        },
        [13] = {
            Coords = vector3(-1827.39, -1179.71, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 192.71, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1826.82, -1179.56, 14.3, 192.71)
        },
        [14] = {
            Coords = vector3(-1825.95, -1180.6, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 102.14, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1825.83, -1181.29, 14.3, 102.14)
        },
        [15] = {
            Coords = vector3(-1826.77, -1182.05, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 15.02, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1827.44, -1182.13, 14.3, 15.02)
        },
        [16] = {
            Coords = vector3(-1828.3, -1181.15, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 285.41, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1828.56, -1180.49, 14.3, 285.41)
        },
        [17] = {
            Coords = vector3(-1820.97, -1181.96, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 17.14, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1821.61, -1182.19, 14.3, 17.14)
        },
        [18] = {
            Coords = vector3(-1822.44, -1181.27, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 289.96, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1822.86, -1180.69, 14.3, 289.96)
        },
        [19] = {
            Coords = vector3(-1821.72, -1179.65, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 200.44, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1821.97, -1179.16, 14.3, 200.44)
        },
        [20] = {
            Coords = vector3(-1820.17, -1180.41, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 107.74, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1819.96, -1180.96, 14.3, 107.74)
        },
        [21] = {
            Coords = vector3(-1820.84, -1185.62, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 290.44, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1821.07, -1185.01, 14.3, 290.44)
        },
        [22] = {
            Coords = vector3(-1820.06, -1184.11, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 197.56, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1819.36, -1183.97, 14.3, 197.56)
        },
        [23] = {
            Coords = vector3(-1818.53, -1184.91, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 106.99, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1818.28, -1185.55, 14.3, 106.99)
        },
        [24] = {
            Coords = vector3(-1819.24, -1186.4, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 19.99, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1819.9, -1186.68, 14.3, 19.99)
        },
        [25] = {
            Coords = vector3(-1815.92, -1185.46, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 290.46, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1816.15, -1184.82, 14.3, 290.46)
        },
        [26] = {
            Coords = vector3(-1815.14, -1183.95, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 197.72, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1815.84, -1184.12, 14.3, 197.72)
        },
        [27] = {
            Coords = vector3(-1813.61, -1184.77, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 107.01, 
            Radius = 0.35, 
            Distance = 3.5,
            LeaveCoords = vector4(-1815.92, -1183.29, 14.3, 78.81)
        },
        [28] = {
            Coords = vector3(-1814.31, -1186.25, 13.92), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 20.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1814.89, -1186.46, 14.31, 20.0)
        },
        [29] = {
            Coords = vector3(-1818.4, -1189.92, 14.30), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 330.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1818.49, -1190.17, 14.31, 330.0)
        },
        [30] = {
            Coords = vector3(-1819.53, -1189.25, 14.30), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 330.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1819.67, -1189.5, 14.31, 330.0)
        },
        [31] = {
            Coords = vector3(-1821.26, -1188.26, 14.30), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 330.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1821.38, -1188.54, 14.31, 330.0)
        },
        [32] = {
            Coords = vector3(-1822.42, -1187.6, 14.30), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 330.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1822.53, -1187.84, 14.31, 330.0)
        },
        [33] = {
            Coords = vector3(-1827.24, -1184.81, 14.30), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 330.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1827.35, -1185.13, 14.31, 330.0)
        },
        [34] = {
            Coords = vector3(-1828.38, -1184.16, 14.30), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 330.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1828.51, -1184.43, 14.31, 330.0)
        },
        [35] = {
            Coords = vector3(-1830.07, -1183.18, 14.30), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 330.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1830.22, -1183.4, 14.31, 330.0)
        },
        [36] = {
            Coords = vector3(-1831.22, -1182.52, 14.30), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 330.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1831.34, -1182.76, 14.31, 330.0)
        },
        [37] = {
            Coords = vector3(-1838.49, -1197.5, 14.30), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 150.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1838.33, -1197.24, 14.31, 150.0)
        },
        [38] = {
            Coords = vector3(-1836.72, -1198.53, 14.30), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 150.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1836.57, -1198.27, 14.31, 150.0)
        },
        [39] = {
            Coords = vector3(-1835.56, -1199.19, 14.30), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 150.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1835.47, -1198.94, 14.31, 150.0)
        },
        [40] = {
            Coords = vector3(-1830.81, -1201.94, 14.30), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 150.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1830.65, -1201.71, 14.31, 150.0)
        },
        [41] = {
            Coords = vector3(-1829.67, -1202.6, 14.30), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 150.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1829.55, -1202.34, 14.31, 150.0)
        },
        [42] = {
            Coords = vector3(-1827.88, -1203.64, 14.30), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 150.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1827.73, -1203.37, 14.31, 150.0)
        },
        [43] = {
            Coords = vector3(-1826.73, -1204.3, 14.30), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 150.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1826.58, -1204.01, 14.31, 150.0)
        },
        [44] = {
            Coords = vector3(-1828.38, -1195.28, 14.30), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 250.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1827.87, -1195.56, 14.31, 250.0)
        },
        [45] = {
            Coords = vector3(-1841.35, -1184.61, 13.91), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 324.89, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1841.6, -1185.02, 14.31, 324.89)
        },
        [46] = {
            Coords = vector3(-1840.28, -1185.23, 13.91), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 336.29, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1840.48, -1185.74, 14.31, 336.29)
        },
        [47] = {
            Coords = vector3(-1839.55, -1183.1, 13.90), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 150.87, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1840.14, -1182.8, 14.31, 150.87)
        },
        [48] = {
            Coords = vector3(-1835.25, -1185.67, 13.91), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 45.7, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1835.79, -1185.25, 14.31, 45.7)
        },
        [49] = {
            Coords = vector3(-1836.4, -1183.48, 13.91), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 147.96, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1836.76, -1184.09, 14.31, 147.96)
        },
        [50] = {
            Coords = vector3(-1837.16, -1183.1, 13.91), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 160.36, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1837.36, -1183.7, 14.31, 160.36)
        },
        [51] = {
            Coords = vector3(-1839.1, -1185.29, 13.91), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 244.58, 
            Radius = 0.3, 
            Distance = 1.5,
            LeaveCoords = vector4(-1838.64, -1185.43, 14.31, 244.58)
        },
        [52] = {
            Coords = vector3(-1839.57, -1186.1, 13.91), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 244.58, 
            Radius = 0.3, 
            Distance = 1.5,
            LeaveCoords = vector4(-1839.12, -1186.25, 14.31, 244.58)
        },
        [53] = {
            Coords = vector3(-1840.06, -1186.96, 13.91), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 244.58, 
            Radius = 0.3, 
            Distance = 1.5,
            LeaveCoords = vector4(-1839.65, -1187.12, 14.31, 244.58)
        },
        [54] = {
            Coords = vector3(-1821.72, -1191.93, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1822.48, -1193.17, 14.31, 60.0)
        },
        [55] = {
            Coords = vector3(-1822.01, -1192.44, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1822.48, -1193.17, 14.31, 60.0)
        },
        [56] = {
            Coords = vector3(-1823.28, -1191.16, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1824.0, -1192.38, 14.31, 240.0)
        },
        [57] = {
            Coords = vector3(-1823.58, -1191.62, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1824.0, -1192.38, 14.31, 240.0)
        },
        [58] = {
            Coords = vector3(-1823.43, -1190.44, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 2.5,
            LeaveCoords = vector4(-1824.35, -1192.04, 14.31, 60.0)
        },
        [59] = {
            Coords = vector3(-1823.73, -1190.99, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1824.35, -1192.04, 14.31, 60.0)
        },
        [60] = {
            Coords = vector3(-1824.04, -1191.5, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1824.35, -1192.04, 14.31, 60.0)
        },
        [61] = {
            Coords = vector3(-1825.19, -1189.97, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1825.96, -1191.21, 14.31, 240.0)
        },
        [62] = {
            Coords = vector3(-1825.52, -1190.54, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1825.96, -1191.21, 14.31, 240.0)
        },
        [63] = {
            Coords = vector3(-1825.59, -1189.67, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1826.38, -1190.94, 14.31, 60.0)
        },
        [64] = {
            Coords = vector3(-1825.9, -1190.22, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1826.38, -1190.94, 14.31, 60.0)
        },
        [65] = {
            Coords = vector3(-1826.95, -1188.49, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 2.5,
            LeaveCoords = vector4(-1827.88, -1190.14, 14.31, 240.0)
        },
        [66] = {
            Coords = vector3(-1827.25, -1189.0, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1827.88, -1190.14, 14.31, 240.0)
        },
        [67] = {
            Coords = vector3(-1827.5, -1189.43, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1827.88, -1190.14, 14.31, 240.0)
        },
        [68] = {
            Coords = vector3(-1827.37, -1188.21, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 2.5,
            LeaveCoords = vector4(-1828.27, -1189.81, 14.31, 60.0)
        },
        [69] = {
            Coords = vector3(-1827.65, -1188.74, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1828.27, -1189.81, 14.31, 60.0)
        },
        [70] = {
            Coords = vector3(-1827.93, -1189.23, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1828.27, -1189.81, 14.31, 60.0)
        },
        [71] = {
            Coords = vector3(-1829.11, -1187.73, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1829.88, -1189.02, 14.31, 240.0)
        },
        [72] = {
            Coords = vector3(-1829.43, -1188.28, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1829.88, -1189.02, 14.31, 240.0)
        },
        [73] = {
            Coords = vector3(-1831.12, -1191.24, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1830.6, -1190.19, 14.31, 240.0)
        },
        [74] = {
            Coords = vector3(-1830.89, -1190.81, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1830.6, -1190.19, 14.31, 240.0)
        },
        [75] = {
            Coords = vector3(-1830.7, -1192.0, 13.9),
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 330.0, 
            Radius = 0.27, 
            Distance = 3.0,
            LeaveCoords = vector4(-1829.55, -1192.12, 14.31, 330.0)
        },
        [76] = {
            Coords = vector3(-1830.29, -1192.25, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 330.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1829.55, -1192.12, 14.31, 330.0)
        },
        [77] = {
            Coords = vector3(-1829.79, -1192.55, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 330.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1829.55, -1192.12, 14.31, 330.0)
        },
        [78] = {
            Coords = vector3(-1827.14, -1193.51, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1826.46, -1192.62, 14.31, 240.0)
        },
        [79] = {
            Coords = vector3(-1826.89, -1193.06, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1826.46, -1192.62, 14.31, 240.0)
        },
        [80] = {
            Coords = vector3(-1826.87, -1194.23, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 330.0, 
            Radius = 0.27, 
            Distance = 3.0,
            LeaveCoords = vector4(-1825.57, -1194.41, 14.31, 330.0)
        },
        [81] = {
            Coords = vector3(-1826.46, -1194.48, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 330.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1825.57, -1194.41, 14.31, 330.0)
        },
        [82] = {
            Coords = vector3(-1826.12, -1194.7, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 330.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1825.57, -1194.41, 14.31, 330.0)
        },
        [83] = {
            Coords = vector3(-1825.58, -1194.99, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 330.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1825.34, -1194.52, 14.31, 330.0)
        },
        [84] = {
            Coords = vector3(-1825.07, -1195.3, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 330.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1825.34, -1194.52, 14.31, 330.0)
        },
        [85] = {
            Coords = vector3(-1824.57, -1195.58, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 330.0, 
            Radius = 0.27, 
            Distance = 3.0,
            LeaveCoords = vector4(-1825.34, -1194.52, 14.31, 330.0)
        },
        [86] = {
            Coords = vector3(-1823.75, -1195.51, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1823.07, -1194.5, 14.31, 60.0)
        },
        [87] = {
            Coords = vector3(-1823.47, -1195.03, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1823.07, -1194.5, 14.31, 60.0)
        },
        [88] = {
            Coords = vector3(-1824.56, -1196.87, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1825.07, -1197.97, 14.31, 60.0)
        },
        [89] = {
            Coords = vector3(-1824.83, -1197.36, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1825.07, -1197.97, 14.31, 60.0)
        },
        [90] = {
            Coords = vector3(-1824.99, -1196.1, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 150.0, 
            Radius = 0.27, 
            Distance = 3.0,
            LeaveCoords = vector4(-1826.15, -1196.0, 14.31, 150.0)
        },
        [91] = {
            Coords = vector3(-1825.42, -1195.84, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 150.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1826.15, -1196.0, 14.31, 150.0)
        },
        [92] = {
            Coords = vector3(-1825.89, -1195.56, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 150.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1826.15, -1196.0, 14.31, 150.0)
        },
        [93] = {
            Coords = vector3(-1828.83, -1195.12, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1829.05, -1195.58, 14.31, 60.0)
        },
        [94] = {
            Coords = vector3(-1828.54, -1194.62, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1829.05, -1195.58, 14.31, 60.0)
        },
        [95] = {
            Coords = vector3(-1828.85, -1193.85, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 150.0, 
            Radius = 0.27, 
            Distance = 3.0,
            LeaveCoords = vector4(-1830.26, -1193.62, 14.31, 150.0)
        },
        [96] = {
            Coords = vector3(-1829.47, -1193.5, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 150.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1830.26, -1193.62, 14.31, 150.0)
        },
        [97] = {
            Coords = vector3(-1830.13, -1193.14, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 150.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1830.26, -1193.62, 14.31, 150.0)
        },
        [98] = {
            Coords = vector3(-1830.64, -1192.83, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 150.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1830.26, -1193.62, 14.31, 150.0)
        },
        [99] = {
            Coords = vector3(-1831.15, -1192.51, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 150.0, 
            Radius = 0.27, 
            Distance = 3.0,
            LeaveCoords = vector4(-1830.26, -1193.62, 14.31, 150.0)
        },
        [100] = {
            Coords = vector3(-1831.99, -1192.69, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1832.63, -1193.62, 14.31, 240.0)
        },
        [101] = {
            Coords = vector3(-1832.25, -1193.14, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1832.63, -1193.62, 14.31, 240.0)
        },
        [102] = {
            Coords = vector3(-1834.02, -1196.19, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 3.0,
            LeaveCoords = vector4(-1833.32, -1194.84, 14.31, 240.0)
        },
        [103] = {
            Coords = vector3(-1833.82, -1195.83, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1833.32, -1194.84, 14.31, 240.0)
        },
        [104] = {
            Coords = vector3(-1833.62, -1195.47, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1833.32, -1194.84, 14.31, 240.0)
        },
        [105] = {
            Coords = vector3(-1832.69, -1197.47, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 3.0,
            LeaveCoords = vector4(-1831.71, -1195.81, 14.31, 60.0)
        },
        [106] = {
            Coords = vector3(-1832.44, -1197.02, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 2.5,
            LeaveCoords = vector4(-1831.71, -1195.81, 14.31, 60.0)
        },
        [107] = {
            Coords = vector3(-1832.19, -1196.65, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1831.71, -1195.81, 14.31, 60.0)
        },
        [108] = {
            Coords = vector3(-1832.03, -1196.29, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1831.71, -1195.81, 14.31, 60.0)
        },
        [109] = {
            Coords = vector3(-1831.63, -1196.56, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1831.31, -1196.06, 14.31, 240.0)
        },
        [110] = {
            Coords = vector3(-1831.84, -1196.9, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1831.31, -1196.06, 14.31, 240.0)
        },
        [111] = {
            Coords = vector3(-1832.07, -1197.32, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 2.5,
            LeaveCoords = vector4(-1831.31, -1196.06, 14.31, 240.0)
        },
        [112] = {
            Coords = vector3(-1832.31, -1197.72, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 3.0,
            LeaveCoords = vector4(-1831.31, -1196.06, 14.31, 240.0)
        },
        [113] = {
            Coords = vector3(-1830.52, -1198.22, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 3.0,
            LeaveCoords = vector4(-1829.76, -1196.95, 14.31, 60.0)
        },
        [114] = {
            Coords = vector3(-1830.29, -1197.84, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1829.76, -1196.95, 14.31, 60.0)
        },
        [115] = {
            Coords = vector3(-1830.08, -1197.47, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1829.76, -1196.95, 14.31, 60.0)
        },
        [116] = {
            Coords = vector3(-1830.13, -1198.45, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 3.0,
            LeaveCoords = vector4(-1829.44, -1197.17, 14.31, 240.0)
        },
        [117] = {
            Coords = vector3(-1829.93, -1198.09, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 2.5,
            LeaveCoords = vector4(-1829.44, -1197.17, 14.31, 240.0)
        },
        [118] = {
            Coords = vector3(-1829.69, -1197.69, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1829.44, -1197.17, 14.31, 240.0)
        },
        [119] = {
            Coords = vector3(-1828.12, -1198.59, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1827.74, -1198.04, 14.31, 60.0)
        },
        [120] = {
            Coords = vector3(-1828.31, -1198.92, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1827.74, -1198.04, 14.31, 60.0)
        },
        [121] = {
            Coords = vector3(-1828.54, -1199.31, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 2.5,
            LeaveCoords = vector4(-1827.74, -1198.04, 14.31, 60.0)
        },
        [122] = {
            Coords = vector3(-1828.81, -1199.77, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 3.0,
            LeaveCoords = vector4(-1827.74, -1198.04, 14.31, 60.0)
        },
        [123] = {
            Coords = vector3(-1828.39, -1199.94, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 3.0,
            LeaveCoords = vector4(-1827.33, -1198.31, 14.31, 240.0)
        },
        [124] = {
            Coords = vector3(-1828.19, -1199.59, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 2.5,
            LeaveCoords = vector4(-1827.33, -1198.31, 14.31, 240.0)
        },
        [125] = {
            Coords = vector3(-1827.97, -1199.2, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 2.0,
            LeaveCoords = vector4(-1827.33, -1198.31, 14.31, 240.0)
        },
        [126] = {
            Coords = vector3(-1827.74, -1198.8, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 240.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1827.33, -1198.31, 14.31, 240.0)
        },
        [127] = {
            Coords = vector3(-1826.62, -1200.52, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 3.0,
            LeaveCoords = vector4(-1825.84, -1199.21, 14.31, 60.0)
        },
        [128] = {
            Coords = vector3(-1826.38, -1200.08, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 2.5,
            LeaveCoords = vector4(-1825.84, -1199.21, 14.31, 60.0)
        },
        [129] = {
            Coords = vector3(-1826.17, -1199.72, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.27, 
            Distance = 1.5,
            LeaveCoords = vector4(-1825.84, -1199.21, 14.31, 60.0)
        },
        --
        [130] = {
            Coords = vector3(-1819.92, -1202.28, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1820.34, -1202.03, 14.31, 60.0)
        },
        [131] = {
            Coords = vector3(-1820.11, -1202.59, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1820.58, -1202.44, 14.31, 60.0)
        },
        [132] = {
            Coords = vector3(-1820.37, -1203.04, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1820.81, -1202.81, 14.31, 60.0)
        },
        [133] = {
            Coords = vector3(-1820.6, -1203.46, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1821.03, -1203.22, 14.31, 60.0)
        },
        [134] = {
            Coords = vector3(-1822.0, -1204.29, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 330.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1821.77, -1203.84, 14.31, 330.0)
        },
        [135] = {
            Coords = vector3(-1822.42, -1203.99, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 330.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1822.2, -1203.59, 14.31, 330.0)
        },
        [136] = {
            Coords = vector3(-1822.87, -1203.79, 13.9), 
            OffSetZ = -0.10, 
            Busy = false, 
            Heading = 330.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1822.69, -1203.29, 14.31, 330.0)
        },
    }, 
}
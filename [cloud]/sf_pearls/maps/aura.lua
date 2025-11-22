-- Link Purchase: https://aurastudio.tebex.io/package/6680535
-- Coords: vector3(-1756.88, -1134.03, 12.97)
-- Showcase: https://youtu.be/VePVDBSCOkI

return {
    PolyZone = {
        PolyZone = {
            vector2(-1826.4396972656, -1271.5256347656),
            vector2(-1887.9914550782, -1220.6286621094),
            vector2(-1771.5860595704, -1076.6596679688),
            vector2(-1705.9068603516, -1129.7136230468)
        },
        MinZ = -8.0,
        MaxZ = 60.0
    },
     
    ObjectSpawn = {
        -- Example
        --[[ {
            Prop = 'hei_prop_bank_alarm_01',
            Coords = vec3(-1191.354, -898.501, 14.246),
            Rotation = vec3(0.0, 0.0, -54.542),
        }, ]]

        -- Duty
        {
            Prop = 'bkr_prop_fakeid_clipboard_01a',
            Coords = vec3(-1860.8051757812, -1195.3601074219, 14.431509017944),
            Rotation = vec3(90.393440246582, -6.6701062451102e-08, 50.208160400391),
        },

        -- Outfit Locker
        {
            Prop = 'ch_prop_ch_service_locker_01a',
            Coords = vec3(-1856.7891845703, -1190.5749511719, 12.944878578186),
            Rotation = vec3(0.0, 0.0, 49.741012573242),
        },

        -- Boss Menu Computer
        {
            Prop = 'pearls_office_computer',
            Coords = vec3(-1860.931640625, -1196.2954101562, 13.970565795898),
            Rotation = vec3(0.0, -0.0, 140.22337341309),
        },

        -- Boxes to fix colis dj location 
        {
            Prop = 'v_ret_ps_box_02',
            Coords = vec3(-1802.5545654297, -1209.4183349609, 14.098272323608),
            Rotation = vec3(0.0, 0.0, -39.928844451904),
        },
        {
            Prop = 'v_ret_ps_box_02',
            Coords = vec3(-1802.3325195312, -1209.6040039062, 14.098070144653),
            Rotation = vec3(0.0, 0.0, -39.928844451904),
        },
        {
            Prop = 'v_ret_ps_box_02',
            Coords = vec3(-1802.10546875, -1209.7930908203, 14.094610214233),
            Rotation = vec3(0.0, 0.0, -39.928844451904),
        },
        {
            Prop = 'v_ret_ps_box_02',
            Coords = vec3(-1802.349609375, -1209.2087402344, 14.098272323608),
            Rotation = vec3(0.0, 0.0, -39.928844451904),
        },
        {
            Prop = 'v_ret_ps_box_02',
            Coords = vec3(-1802.1304931641, -1209.3885498047, 14.099143028259),
            Rotation = vec3(0.0, 0.0, -39.928844451904),
        },
        {
            Prop = 'v_ret_ps_box_02',
            Coords = vec3(-1801.9213867188, -1209.5809326172, 14.098272323608),
            Rotation = vec3(0.0, 0.0, -39.928844451904),
        },

        -- Emergency Buttons
        {
            Prop = 'hei_prop_bank_alarm_01',
            Coords = vec3(-1828.1962890625, -1239.8271484375, 13.431798934937),
            Rotation = vec3(0.0, -0.0, 140.50439453125),
        },
        {
            Prop = 'hei_prop_bank_alarm_01',
            Coords = vec3(-1855.7482910156, -1196.8922119141, 13.748538970947),
            Rotation = vec3(0.0, 0.0, -40.223205566406),
        },

        -- Chop
        {
            Prop = 'v_res_mchopboard',
            Coords = vec3(-1856.4444580078, -1193.9774169922, 13.970875740051),
            Rotation = vec3(0.0, 0.0, 49.61697769165),
        },

        -- Kitchen
        {
            Prop = 'prop_ff_counter_01',
            Coords = vec3(-1859.2564697266, -1194.1561279297, 12.944623947144),
            Rotation = vec3(0.0, 0.0, 49.828433990479),
        },
        {
            Prop = 'prop_cooker_03',
            Coords = vec3(-1858.1494140625, -1192.9171142578, 12.956541061401),
            Rotation = vec3(0.0, 0.0, 49.532295227051),
        },
        {
            Prop = 'v_ret_fh_pot01',
            Coords = vec3(-1857.9934082031, -1192.3704833984, 13.994947433472),
            Rotation = vec3(0.0, -0.0, 0.0),
        },
        {
            Prop = 'prop_pot_04',
            Coords = vec3(-1858.4359130859, -1192.8930664062, 13.929274559021),
            Rotation = vec3(0.0, -0.0, -170.21971130371),
        },
        {
            Prop = 'prop_kitch_pot_fry',
            Coords = vec3(-1858.1182861328, -1193.1530761719, 13.903807640076),
            Rotation = vec3(0.0, 0.0, 28.744916915894),
        },
        {
            Prop = 'prop_kitch_pot_fry',
            Coords = vec3(-1858.6455078125, -1193.1845703125, 13.903807640076),
            Rotation = vec3(0.0, 0.0, -71.946723937988),
        },
        {
            Prop = 'prop_micro_04',
            Coords = vec3(-1859.4681396484, -1194.560546875, 13.913901329041),
            Rotation = vec3(0.0, 0.0, 49.896690368652),
        },
        {
            Prop = 'prop_micro_04',
            Coords = vec3(-1859.0454101562, -1194.0538330078, 13.913901329041),
            Rotation = vec3(0.0, 0.0, 49.896678924561),
        },

        -- Cashier
        {
            Prop = 'v_ret_gc_cashreg',
            Coords = vec3(-1828.6130371094, -1236.0852050781, 13.89434337616),
            Rotation = vec3(0.0, 0.0, 50.723125457764),
        },

        -- Fridges
        {
            Prop = 'ba_prop_battle_bar_fridge_02',
            Coords = vec3(-1853.9035644531, -1187.6966552734, 12.932663917542),
            Rotation = vec3(0.0, 0.0, 50.330467224121),
        },
        {
            Prop = 'prop_bar_fridge_03',
            Coords = vec3(-1853.2814941406, -1186.9476318359, 12.936670303345),
            Rotation = vec3(0.0, 0.0, 50.570251464844),
        },

        -- Trays
        {
            Prop = 'ch_prop_ch_tray_01a',
            Coords = vec3(-1856.8602294922, -1194.9675292969, 13.974946022034),
            Rotation = vec3(0.0, -0.0, 0.0),
        },
        {
            Prop = 'ch_prop_ch_tray_01a',
            Coords = vec3(-1854.4912109375, -1193.0062255859, 14.194890975952),
            Rotation = vec3(0.0, 0.0, -40.438941955566),
        },
        {
            Prop = 'ch_prop_ch_tray_01a',
            Coords = vec3(-1822.0411376953, -1214.1236572266, 13.078788757324),
            Rotation = vec3(0.0, 0.0, -39.847129821777),
        },
        {
            Prop = 'ch_prop_ch_tray_01a',
            Coords = vec3(-1824.9797363281, -1236.94921875, 14.025967597961),
            Rotation = vec3(0.0, 0.0, 49.52486038208),
        },
        {
            Prop = 'ch_prop_ch_tray_01a',
            Coords = vec3(-1829.7950439453, -1238.892578125, 13.694326400757),
            Rotation = vec3(0.0, 0.0, 49.684673309326),
        },
        {
            Prop = 'ch_prop_ch_tray_01a',
            Coords = vec3(-1824.9617919922, -1238.8553466797, 13.694326400757),
            Rotation = vec3(0.0, 0.0, -39.452705383301),
        },

        -- Trash bins
        {
            Prop = 'prop_food_bin_01',
            Coords = vec3(-1830.4677734375, -1231.64453125, 12.580410957336),
            Rotation = vec3(0.0, 0.0, 50.64624786377),
        },
        {
            Prop = 'prop_food_bin_01',
            Coords = vec3(-1785.1960449219, -1202.0943603516, 12.051670074463),
            Rotation = vec3(0.0, -0.0, -130.25735473633),
        },
        {
            Prop = 'prop_food_bin_01',
            Coords = vec3(-1868.8720703125, -1222.3498535156, 12.051670074463),
            Rotation = vec3(0.0, -0.0, 140.24621582031),
        },

        -- Sink
        {
            Prop = 'prop_sink_02',
            Coords = vec3(-1858.3956298828, -1198.7672119141, 13.815361022949),
            Rotation = vec3(0.0, -0.0, 140.12771606445),
        },
    },
    
    ObjectFrezzer = {
        -- Example 
        --[[ {
            Object = '',
            Coords = vec3(0.0, 0.0, 0.0),
        }, ]]

        -- Trash bin
        {
            Object = 'prop_bin_01a',
            Coords = vec3(-1859.91, -1238.75, 7.62),
        },
        {
            Object = 'prop_bin_01a',
            Coords = vec3(-1844.11, -1254.36, 7.62),
        },
        {
            Object = 'prop_bin_01a',
            Coords = vec3(-1828.66, -1267.86, 7.62),
        },
        {
            Object = 'prop_bin_01a',
            Coords = vec3(-1849.91, -1179.74, 12.02),
        },
        {
            Object = 'prop_bin_01a',
            Coords = vec3(-1834.68, -1162.44, 12.02),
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
        
        -- No doors in this map
    },

    Blip = vector3(-1800.44, -1185.64, 13.05),
    
    Duty = {
        Coords = vector4(-1860.81, -1195.36, 13.94, 320.0),
    
        -- only for target eye
        Length = 0.3, Width = 0.2, MinZ = 14.24, MaxZ = 14.64
    },
    
    IngredientShop = {
        vector4(-1120.19, -1961.75, 13.16, 3.55),
        vector4(-815.93, -2729.86, 13.91, 331.31),
        vector4(505.63, -1968.51, 24.84, 127.73),
        vector4(718.1, -767.69, 24.85, 271.38),
    },
    
    BusinessShop = {
        vector4(-1855.74, -1197.66, 13.94, 229.82),
        vector4(-1827.55, -1235.66, 13.58, 357.37),
        vector4(-1792.9, -1171.4, 13.07, 229.12),
    },
    
    Outfits = {
        Coords = vector4(-1856.4, -1190.89, 13.94, 320.0),
    
        -- only for target eye
        Length = 1.0, Width = 0.2, MinZ = 12.99, MaxZ = 15.04
    },
    
    Bossmenu = {
        vector3(-1860.77, -1196.12, 13.97),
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
            DJCoords = vector3(-1802.19, -1209.57, 14.13),
            SoundLocation = vec3(-1805.81, -1200.77, 13.1),
            Radius = 16.5, 
            DefaultVolume = 50,   -- 50% | Max 100%
            Prop = {
                Enable = false,
                Object = 'prop_boombox_01',
                Offset = vec3(0.0, 0.0, 0.0),
                Rot = vec3(0.0, 0.0, 0.0),
            }
        },
        {
            DJCoords = vector3(-1826.926, -1240.943, 13.926),
            SoundLocation = vec3(-1828.73, -1239.55, 13.58),
            Radius = 25.25, 
            DefaultVolume = 50,   -- 50% | Max 100%
            Prop = {
                Enable = true,
                Object = 'prop_boombox_01',
                Offset = vec3(-1826.9265136719, -1240.9438476562, 13.92636013031),
                Rot = vec3(0.0, -0.0, -177.73513793945),
            }
        },
        {
            DJCoords = vector3(-1861.186, -1217.449, 12.795),
            SoundLocation = vec3(-1862.93, -1218.3, 13.28),
            Radius = 11.7, 
            DefaultVolume = 50,   -- 50% | Max 100%
            Prop = {
                Enable = true,
                Object = 'prop_boombox_01',
                Offset = vec3(-1861.1866455078, -1217.4499511719, 12.795194625854),
                Rot = vec3(0.0, 0.0, 82.273658752441),
            }
        },
        {
            DJCoords = vector3(-1859.152, -1197.482, 14.206),
            SoundLocation = vec3(-1844.35, -1181.77, 13.94),
            Radius = 24.25, 
            DefaultVolume = 50,   -- 50% | Max 100%
            Prop = {
                Enable = true,
                Object = 'prop_boombox_01',
                Offset = vec3(-1859.1522216797, -1197.4825439453, 14.206979751587),
                Rot = vec3(0.0, -0.0, 140.96269226074),
            }
        },
    },
    
    Laptops = {
        [1] = {
            Coords = vector4(-1859.9204101562, -1196.8587646484, 13.969805717468, 139.46662902832),
            ForcePosition = {
                Enable = true,
                Coords = vector4(-1859.59, -1196.44, 13.94, 140.22)
            }
        },
        [2] = {
            Coords = vector4(-1826.3762207031, -1240.5460205078, 13.689186096191, -130.71347045898),
            ForcePosition = {
                Enable = true,
                Coords = vector4(-1826.81, -1240.16, 13.58, 227.57)
            }
        },
    },

    
    EmergencyButton = {
        vector3(-1855.78, -1196.92, 13.76),
        vector3(-1828.17, -1239.79, 13.43),
    },
    
    Garage = vector4(-1774.86, -1147.37, 13.31, 142.22),
    GarageSpawnVehicle = {
        vector4(-1767.17, -1151.58, 12.97, 50.69),
        vector4(-1763.77, -1147.66, 12.96, 49.92),
        vector4(-1760.84, -1143.56, 12.96, 50.25),
        vector4(-1757.6, -1139.94, 12.95, 49.94),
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
                Coords = vector3(-1856.44, -1193.98, 13.94),
                Distance = 1.5,
                ForcePosition = {
                    Enable = true,
                    Coords = vector4(-1856.85, -1193.63, 13.94-1, 227.25)
                },
                Target = {  -- only for eye target
                    Length = 0.55,
                    Width = 0.4,
                    Heading = 320,
                    MinZ = 13.94,
                    MaxZ = 14.14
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
                Coords = vector3(-1858.17, -1192.92, 13.94),
                Distance = 1.5,
                ForcePosition = {
                    Enable = true,
                    Coords = vector4(-1857.83, -1193.62, 13.94-1, 50.41)
                },
                Target = { -- only for eye target
                    Length = 1.4,
                    Width = 0.8,
                    Heading = 320,
                    MinZ = 13.79,
                    MaxZ = 14.24
                },
                Particle = {
                    Enable = true,
                    Coords = vector3(-1858.08, -1193.19, 13.78),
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
                Coords = vector3(-1859.45, -1194.57, 13.94),
                Distance = 1.5,
                ForcePosition = {
                    Enable = true,
                    Coords = vector4(-1859.01, -1194.89, 13.94-1, 50.0)
                },
                Target = { -- only for eye target
                    Length = 0.6,
                    Width = 0.4,
                    Heading = 320,
                    MinZ = 13.84,
                    MaxZ = 14.29
                },
                Particle = {
                    Enable = false,
                    Coords = vector3(0.0, 0.0, 0.0),
                    Assest = 'core',
                    Particle = 'ent_amb_torch_fire',
                    Rotation = {x = 0.0, y = 0.0, z = 0.0}
                }           
            },
            {
                Coords = vector3(-1859.01, -1194.07, 13.94),
                Distance = 1.5,
                ForcePosition = {
                    Enable = true,
                    Coords = vector4(-1858.61, -1194.41, 13.94-1, 50.0)
                },
                Target = { -- only for eye target
                    Length = 0.6,
                    Width = 0.4,
                    Heading = 320,
                    MinZ = 13.84,
                    MaxZ = 14.29
                },
                Particle = {
                    Enable = false,
                    Coords = vector3(0.0, 0.0, 0.0),
                    Assest = 'core',
                    Particle = 'ent_amb_torch_fire',
                    Rotation = {x = 0.0, y = 0.0, z = 0.0}
                }           
            },
        } 
    },
    
    KitchenDrinkMachine = { 
        Locations = {
            -- Please if you want to add a new location add it in below this table, so as not to lose the old beverage machines data, the data depends on the table number like ([1], [2]...)
            [1] = {
                Coords = vector3(-1856.36, -1199.95, 13.94),
                Distance = 1.5,
                ForcePosition = {
                    Enable = true,
                    Coords = vector4(-1855.99, -1199.47, 13.94-1, 140.0)
                },
                Target = { -- only for eye target
                    Length = 0.55,
                    Width = 0.35,
                    Heading = 50,
                    MinZ = 14.04,
                    MaxZ = 14.94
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
                Coords = vector3(-1856.83, -1199.64, 13.94),
                Distance = 1.5,
                ForcePosition = {
                    Enable = true,
                    Coords = vector4(-1856.41, -1199.12, 13.94-1, 140.0)
                },
                Target = { -- only for eye target
                    Length = 0.55,
                    Width = 0.4,
                    Heading = 50,
                    MinZ = 13.99,
                    MaxZ = 14.79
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
            Coords = vector3(-1856.34, -1196.43, 13.94),
            Distance = 1.5,
            ForcePosition = {
                Enable = true,
                Coords = vector4(-1856.56, -1196.81, 13.94-1, 321.57)
            },
            Target = { -- only for eye target
                Length = 0.8,
                Width = 0.4,
                Heading = 50,
                MinZ = 13.39,
                MaxZ = 13.94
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
            PlayerCoords = vector4(-1828.16, -1236.45, 13.58, 51.09),
            Coords = vector3(-1828.62, -1236.07, 13.58),
            Length = 0.55, 
            Width = 0.55,
            Heading = 320,
            MinZ = 13.58,
            MaxZ = 14.18,
            Distance = 1.5
        },
        [2] = {
            PlayerCoords = vector4(-1856.17, -1197.07, 13.94, 320.57),
            Coords = vector3(-1855.66, -1196.43, 13.94),
            Length = 0.55, 
            Width = 0.4,
            Heading = 50,
            MinZ = 13.89,
            MaxZ = 14.29,
            Distance = 1.5
        },
        [3] = {
            PlayerCoords = vector4(-1856.99, -1196.19, 13.94, 319.16),
            Coords = vector3(-1856.53, -1195.68, 13.94),
            Length = 0.55, 
            Width = 0.4,
            Heading = 50,
            MinZ = 13.89,
            MaxZ = 14.29,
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
                    Length = 0.0, 
                    Width = 0.0,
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
                Weight = 300, -- KG
                Coords = vector3(-1859.24, -1194.73, 13.94),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.8, 
                    Width = 0.2,
                    Heading = 320,
                    MinZ = 13.04,
                    MaxZ = 13.79,
                }    
            },
            [2] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1858.69, -1194.08, 13.94),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.8, 
                    Width = 0.2,
                    Heading = 320,
                    MinZ = 13.04,
                    MaxZ = 13.79,
                }    
            },
            [3] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1829.72, -1237.59, 13.58),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.8, 
                    Width = 0.45,
                    Heading = 320,
                    MinZ = 12.88,
                    MaxZ = 13.53,
                }    
            },
            [4] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1826.41, -1240.36, 13.58),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.8, 
                    Width = 0.45,
                    Heading = 320,
                    MinZ = 12.88,
                    MaxZ = 13.58,
                }    
            },
            [5] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1826.4, -1235.86, 13.58),
                Distance = 1.5,
                TargetEye = {
                    Length = 1.95, 
                    Width = 0.5,
                    Heading = 50,
                    MinZ = 12.88,
                    MaxZ = 13.58,
                }    
            },
            [6] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1825.3, -1239.01, 13.58),
                Distance = 1.5,
                TargetEye = {
                    Length = 2.4, 
                    Width = 0.45,
                    Heading = 320,
                    MinZ = 12.88,
                    MaxZ = 13.63,
                }    
            },
            [7] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1828.62, -1236.3, 13.58),
                Distance = 1.5,
                TargetEye = {
                    Length = 2.45, 
                    Width = 0.5,
                    Heading = 320,
                    MinZ = 12.88,
                    MaxZ = 13.58,
                }    
            },
            [8] = {
                Type = 'stash',
                Slots = 50, -- slot
                Weight = 300, -- KG
                Coords = vector3(-1829.21, -1239.21, 13.58),
                Distance = 1.5,
                TargetEye = {
                    Length = 1.95, 
                    Width = 0.5,
                    Heading = 50,
                    MinZ = 12.88,
                    MaxZ = 13.58,
                }    
            },
    
            -- Storages
            [9] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1858.58, -1193.39, 13.94),
                Distance = 1.5,
                TargetEye = {
                    Length = 3.75, 
                    Width = 0.3,
                    Heading = 320,
                    MinZ = 14.44,
                    MaxZ = 15.49,
                }   
            },
            [10] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1827.4, -1237.93, 13.58),
                Distance = 1.5,
                TargetEye = {
                    Length = 1.75, 
                    Width = 1.75,
                    Heading = 50,
                    MinZ = 14.18,
                    MaxZ = 15.63,
                }   
            },
            [11] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1825.08, -1237.05, 13.58),
                Distance = 1.5,
                TargetEye = {
                    Length = 1.15, 
                    Width = 0.35,
                    Heading = 50,
                    MinZ = 13.38,
                    MaxZ = 13.98,
                }   
            },
            [12] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1860.39, -1197.06, 13.94),
                Distance = 1.5,
                TargetEye = {
                    Length = 2.25, 
                    Width = 0.3,
                    Heading = 50,
                    MinZ = 14.44,
                    MaxZ = 15.49,
                }   
            },
            [13] = {
                Type = 'storage',
                Slots = 150, -- slot
                Weight = 2000, -- KG
                Coords = vector3(-1855.78, -1189.97, 13.94),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.8, 
                    Width = 0.4,
                    Heading = 320,
                    MinZ = 13.04,
                    MaxZ = 14.64,
                }   
            },
            
    
            -- Fridges
            [14] = {
                Type = 'fridge',
                Slots = 100, -- slot
                Weight = 1000, -- KG
                Coords = vector3(-1853.72, -1187.84, 13.94),
                Distance = 1.5,
                TargetEye = {
                    Length = 1.25, 
                    Width = 0.4,
                    Heading = 320,
                    MinZ = 12.99,
                    MaxZ = 13.94,
                }    
            },
            [15] = {
                Type = 'fridge',
                Slots = 100, -- slot
                Weight = 1000, -- KG
                Coords = vector3(-1853.16, -1187.03, 13.94),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.65, 
                    Width = 0.4,
                    Heading = 320,
                    MinZ = 12.99,
                    MaxZ = 13.94,
                }    
            },
            [16] = {
                Type = 'fridge',
                Slots = 100, -- slot
                Weight = 1000, -- KG
                Coords = vector3(-1820.75, -1212.74, 13.05),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.7, 
                    Width = 2.1,
                    Heading = 50,
                    MinZ = 12.9,
                    MaxZ = 13.35,
                }    
            },
            [17] = {
                Type = 'fridge',
                Slots = 15, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1844.14, -1249.48, 8.64),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.65, 
                    Width = 1.35,
                    Heading = 320,
                    MinZ = 8.24,
                    MaxZ = 8.74,
                }    
            },
            [18] = {
                Type = 'fridge',
                Slots = 15, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1845.26, -1248.52, 8.64),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.65, 
                    Width = 1.35,
                    Heading = 320,
                    MinZ = 8.24,
                    MaxZ = 8.74,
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
                Coords = vector3(-1856.86, -1194.96, 13.94),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.5, 
                    Width = 0.75,
                    Heading = 90,
                    MinZ = 13.89,
                    MaxZ = 14.09,
                }    
            },
            [2] = {
                Type = 'tray',
                Slots = 5, -- slot
                Weight = 20, -- KG
                Coords = vector3(-1854.5, -1193.02, 13.94),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.5, 
                    Width = 0.75,
                    Heading = 50,
                    MinZ = 14.14,
                    MaxZ = 14.29,
                }    
            },
            [3] = {
                Type = 'tray',
                Slots = 5, -- slot
                Weight = 20, -- KG
                Coords = vector3(-1829.8, -1238.9, 13.58),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.5, 
                    Width = 0.75,
                    Heading = 320,
                    MinZ = 13.53,
                    MaxZ = 13.83,
                }    
            },
            [4] = {
                Type = 'tray',
                Slots = 5, -- slot
                Weight = 20, -- KG
                Coords = vector3(-1822.03, -1214.12, 13.05),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.5, 
                    Width = 0.75,
                    Heading = 50,
                    MinZ = 13.0,
                    MaxZ = 13.2,
                }    
            },
            [5] = {
                Type = 'tray',
                Slots = 5, -- slot
                Weight = 20, -- KG
                Coords = vector3(-1824.97, -1238.85, 13.58),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.5, 
                    Width = 0.75,
                    Heading = 50,
                    MinZ = 13.53,
                    MaxZ = 13.83,
                }    
            },
            [6] = {
                Type = 'tray',
                Slots = 5, -- slot
                Weight = 20, -- KG
                Coords = vector3(-1824.98, -1236.96, 13.58),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.5, 
                    Width = 0.75,
                    Heading = 320,
                    MinZ = 13.98,
                    MaxZ = 14.13,
                }    
            },
            
            -- Tables
            [7] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1850.84, -1196.03, 13.94),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.8,
                    Width = 0.8,
                    Heading = 320,
                    MinZ = 13.54,
                    MaxZ = 13.84,
                }    
            },
            [8] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1849.62, -1194.58, 14.43),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.8,
                    Width = 0.8,
                    Heading = 345,
                    MinZ = 13.53,
                    MaxZ = 13.73,
                }    
            },
            [9] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1847.59, -1192.15, 14.39),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.8,
                    Width = 0.8,
                    Heading = 0,
                    MinZ = 13.54,
                    MaxZ = 13.84,
                }    
            },
            [10] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1846.18, -1190.47, 13.94),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.8,
                    Width = 0.8,
                    Heading = 0,
                    MinZ = 13.54,
                    MaxZ = 13.74,
                }    
            },
            [11] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1848.82, -1189.54, 13.94),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.8,
                    Width = 0.8,
                    Heading = 325,
                    MinZ = 13.54,
                    MaxZ = 13.79,
                }    
            },
            [12] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1847.51, -1185.08, 13.94),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.8,
                    Width = 0.8,
                    Heading = 0,
                    MinZ = 13.59,
                    MaxZ = 13.79,
                }    
            },
            [13] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1844.67, -1181.45, 13.94),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.8,
                    Width = 0.8,
                    Heading = 0,
                    MinZ = 13.54,
                    MaxZ = 13.84,
                }    
            },
            [14] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1846.26, -1180.11, 13.94),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.8,
                    Width = 0.8,
                    Heading = 0,
                    MinZ = 13.54,
                    MaxZ = 13.79,
                }    
            },
            [15] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1849.2, -1183.64, 13.94),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.8,
                    Width = 0.8,
                    Heading = 0,
                    MinZ = 13.54,
                    MaxZ = 13.74,
                }    
            },
            [16] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1839.13, -1180.94, 13.94),
                Distance = 1.5,
                TargetEye = {
                    Length = 3.6,
                    Width = 1.55,
                    Heading = 320,
                    MinZ = 13.69,
                    MaxZ = 14.09,
                }    
            },
            [17] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1838.01, -1171.86, 13.94),
                Distance = 1.5,
                TargetEye = {
                    Length = 1.35,
                    Width = 0.9,
                    Heading = 320,
                    MinZ = 13.29,
                    MaxZ = 13.69,
                }    
            },
            [18] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1833.48, -1175.67, 13.94),
                Distance = 1.5,
                TargetEye = {
                    Length = 1.35,
                    Width = 0.9,
                    Heading = 320,
                    MinZ = 13.29,
                    MaxZ = 13.59,
                }    
            },
            [19] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1845.63, -1196.84, 13.94),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.9,
                    Width = 1.35,
                    Heading = 320,
                    MinZ = 13.29,
                    MaxZ = 13.59,
                }    
            },
            [20] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1852.18, -1204.54, 13.94),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.95,
                    Width = 1.4,
                    Heading = 320,
                    MinZ = 13.29,
                    MaxZ = 13.54,
                }    
            },
            [21] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1858.12, -1220.69, 13.28),
                Distance = 1.5,
                TargetEye = {
                    Length = 1.2,
                    Width = 1.4,
                    Heading = 0,
                    MinZ = 12.63,
                    MaxZ = 12.88,
                }    
            },
            [22] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1849.61, -1207.23, 13.05),
                Distance = 1.5,
                TargetEye = {
                    Length = 1.4,
                    Width = 1.6,
                    Heading = 0,
                    MinZ = 12.25,
                    MaxZ = 12.6,
                }    
            },
            [23] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1845.66, -1211.21, 13.05),
                Distance = 1.5,
                TargetEye = {
                    Length = 1.5,
                    Width = 1.85,
                    Heading = 0,
                    MinZ = 12.35,
                    MaxZ = 12.75,
                }    
            },
            [24] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1826.05, -1184.79, 13.05),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.9,
                    Width = 0.95,
                    Heading = 320,
                    MinZ = 12.15,
                    MaxZ = 12.45,
                }    
            },
            [25] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1826.89, -1184.09, 13.05),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.95,
                    Width = 0.9,
                    Heading = 50,
                    MinZ = 12.2,
                    MaxZ = 12.45,
                }    
            },
            [26] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1827.41, -1189.95, 13.05),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.9,
                    Width = 0.95,
                    Heading = 320,
                    MinZ = 12.15,
                    MaxZ = 12.45,
                }    
            },
            [27] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1826.56, -1190.66, 13.05),
                Distance = 1.5,
                TargetEye = {
                    Length = 0.9,
                    Width = 0.95,
                    Heading = 320,
                    MinZ = 12.15,
                    MaxZ = 12.5,
                }    
            },
            [28] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1818.28, -1227.14, 13.62),
                Distance = 1.5,
                TargetEye = {
                    Length = 1.1,
                    Width = 0.9,
                    Heading = 320,
                    MinZ = 13.17,
                    MaxZ = 13.9,
                }    
            },
            [29] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1823.01, -1231.52, 13.63),
                Distance = 1.5,
                TargetEye = {
                    Length = 1.1,
                    Width = 0.95,
                    Heading = 320,
                    MinZ = 13.13,
                    MaxZ = 13.9,
                }    
            },
            [30] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1833.1, -1245.01, 13.63),
                Distance = 1.5,
                TargetEye = {
                    Length = 1.1,
                    Width = 0.95,
                    Heading = 320,
                    MinZ = 13.13,
                    MaxZ = 13.9,
                }    
            },
            [31] = {
                Type = 'table',
                Slots = 10, -- slot
                Weight = 50, -- KG
                Coords = vector3(-1839.09, -1252.63, 8.64),
                Distance = 1.5,
                TargetEye = {
                    Length = 2.2,
                    Width = 2.15,
                    Heading = 0,
                    MinZ = 8.29,
                    MaxZ = 8.79,
                }    
            },
        },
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
                    Coords = vector3(-1852.75, -1186.41, 13.94),
                    Distance = 1.5,
                    TargetEye = {
                        Length = 0.65,
                        Width = 0.6,
                        Heading = 320,
                        MinZ = 13.79,
                        MaxZ = 14.39,
                    } 
                }
            },
            [2] = {
                {
                    Type = 'plastic',
                    Key = 'U',  -- only for drawtext and textui
                    Slots = 30, -- slot
                    Weight = 100, -- KG
                    Coords = vector3(-1785.2, -1202.09, 13.05),
                    Distance = 1.5,
                    TargetEye = {
                        Length = 0.65,
                        Width = 0.6,
                        Heading = 320,
                        MinZ = 12.85,
                        MaxZ = 13.55,
                    } 
                }
            },
            [3] = {
                {
                    Type = 'plastic',
                    Key = 'U',  -- only for drawtext and textui
                    Slots = 30, -- slot
                    Weight = 100, -- KG
                    Coords = vector3(-1830.47, -1231.65, 13.58),
                    Distance = 1.5,
                    TargetEye = {
                        Length = 0.65,
                        Width = 0.6,
                        Heading = 320,
                        MinZ = 13.38,
                        MaxZ = 14.08,
                    } 
                }
            },
            [4] = {
                {
                    Type = 'plastic',
                    Key = 'U',  -- only for drawtext and textui
                    Slots = 30, -- slot
                    Weight = 100, -- KG
                    Coords = vector3(-1868.85, -1222.33, 13.05),
                    Distance = 1.5,
                    TargetEye = {
                        Length = 0.65,
                        Width = 0.6,
                        Heading = 50,
                        MinZ = 12.85,
                        MaxZ = 13.55,
                    } 
                }
            },
            [5] = {
                {
                    Type = 'plastic',
                    Key = 'U',  -- only for drawtext and textui
                    Slots = 30, -- slot
                    Weight = 100, -- KG
                    Coords = vector3(-1859.92, -1238.76, 8.64),
                    Distance = 1.5,
                    TargetEye = {
                        Length = 0.65,
                        Width = 0.65,
                        Heading = 315,
                        MinZ = 8.19,
                        MaxZ = 8.69,
                    } 
                }
            },
            [6] = {
                {
                    Type = 'plastic',
                    Key = 'U',  -- only for drawtext and textui
                    Slots = 30, -- slot
                    Weight = 100, -- KG
                    Coords = vector3(-1876.3, -1211.17, 13.05),
                    Distance = 1.5,
                    TargetEye = {
                        Length = 0.75,
                        Width = 0.75,
                        Heading = 320,
                        MinZ = 12.6,
                        MaxZ = 13.1,
                    } 
                }
            },
            [7] = {
                {
                    Type = 'plastic',
                    Key = 'U',  -- only for drawtext and textui
                    Slots = 30, -- slot
                    Weight = 100, -- KG
                    Coords = vector3(-1863.52, -1225.17, 13.05),
                    Distance = 1.5,
                    TargetEye = {
                        Length = 0.75,
                        Width = 0.75,
                        Heading = 0,
                        MinZ = 12.65,
                        MaxZ = 13.2,
                    } 
                }
            },
            [8] = {
                {
                    Type = 'plastic',
                    Key = 'U',  -- only for drawtext and textui
                    Slots = 30, -- slot
                    Weight = 100, -- KG
                    Coords = vector3(-1844.13, -1254.37, 8.64),
                    Distance = 1.5,
                    TargetEye = {
                        Length = 0.65,
                        Width = 0.65,
                        Heading = 0,
                        MinZ = 8.19,
                        MaxZ = 8.74,
                    } 
                }
            },
            [9] = {
                {
                    Type = 'plastic',
                    Key = 'U',  -- only for drawtext and textui
                    Slots = 30, -- slot
                    Weight = 100, -- KG
                    Coords = vector3(-1828.67, -1267.89, 8.64),
                    Distance = 1.5,
                    TargetEye = {
                        Length = 0.65,
                        Width = 0.65,
                        Heading = 0,
                        MinZ = 8.19,
                        MaxZ = 8.74,
                    } 
                }
            },
            [10] = {
                {
                    Type = 'plastic',
                    Key = 'U',  -- only for drawtext and textui
                    Slots = 30, -- slot
                    Weight = 100, -- KG
                    Coords = vector3(-1834.66, -1162.46, 13.29),
                    Distance = 1.5,
                    TargetEye = {
                        Length = 0.65,
                        Width = 0.65,
                        Heading = 0,
                        MinZ = 12.49,
                        MaxZ = 13.14,
                    } 
                }
            },
            [11] = {
                {
                    Type = 'plastic',
                    Key = 'U',  -- only for drawtext and textui
                    Slots = 30, -- slot
                    Weight = 100, -- KG
                    Coords = vector3(-1849.9, -1179.73, 13.05),
                    Distance = 1.5,
                    TargetEye = {
                        Length = 0.65,
                        Width = 0.65,
                        Heading = 0,
                        MinZ = 12.49,
                        MaxZ = 13.14,
                    } 
                }
            },
        }
    },
    Sinks = {
        [1] = {
            Busy = false,
            Target = {
                Coords = vector3(-1858.25, -1198.58, 13.94),
                Length = 0.65,
                Width = 0.65,
                Heading = 320,
                MinZ = 13.54,
                MaxZ = 14.24,
                Distance = 1.0,
            },        
            ProgressBar = {
                Duration = 7000,
            }, 
            Anim = {
                ForcePosition = {
                    Enable = true,
                    Coords = vector4(-1857.71, -1197.98, 13.94-1, 140.04),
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
                Coords = vector3(-1858.24, -1198.57, 14.06),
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

        -- no toilets in this map
    },
    
    SitChair = {
        -- EXAMPLE HOW TO USE 
    
        --[[ [1] = {
            Coords = vector3(0.0, 0.0, 0.0), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 0.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(0.0, 0.0, 0.0, 0.0)
        }, ]]
    
    
        [1] = {
            Coords = vector3(-1862.0, -1235.97, 8.07), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 50.0, 
            Radius = 0.5, 
            Distance = 1.5,
            LeaveCoords = vector4(-1862.46, -1235.69, 8.64, 50.0)
        },
        [2] = {
            Coords = vector3(-1861.08, -1234.88, 8.07), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 50.0, 
            Radius = 0.5, 
            Distance = 1.5,
            LeaveCoords = vector4(-1861.61, -1234.53, 8.64, 50.0)
        },
        [3] = {
            Coords = vector3(-1846.36, -1252.4, 8.07), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 140.0, 
            Radius = 0.5, 
            Distance = 1.5,
            LeaveCoords = vector4(-1846.7, -1252.87, 8.64, 140.0)
        },
        [4] = {
            Coords = vector3(-1845.26, -1253.32, 8.07), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 140.0, 
            Radius = 0.5, 
            Distance = 1.5,
            LeaveCoords = vector4(-1845.59, -1253.71, 8.64, 140.0)
        },
        [5] = {
            Coords = vector3(-1829.68, -1266.38, 8.07), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 140.0, 
            Radius = 0.5, 
            Distance = 1.5,
            LeaveCoords = vector4(-1830.0, -1266.9, 8.64, 140.0)
        },
        [6] = {
            Coords = vector3(-1830.8, -1265.46, 8.07), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 140.0, 
            Radius = 0.5, 
            Distance = 1.5,
            LeaveCoords = vector4(-1831.18, -1265.81, 8.63, 140.0)
        },
        [7] = {
            Coords = vector3(-1840.21, -1254.06, 8.12), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 320.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1840.64, -1254.64, 8.64, 320.0)
        },
        [8] = {
            Coords = vector3(-1837.86, -1253.8, 8.11), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 50.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1837.31, -1254.18, 8.64, 50.0)
        },
        [9] = {
            Coords = vector3(-1837.91, -1251.35, 8.11), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 140.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1837.59, -1250.87, 8.64, 140.0)
        },
        [10] = {
            Coords = vector3(-1840.42, -1251.55, 8.11), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1840.92, -1251.23, 8.64, 230.0)
        },
        [11] = {
            Coords = vector3(-1861.29, -1226.95, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 140.0, 
            Radius = 0.5, 
            Distance = 1.5,
            LeaveCoords = vector4(-1861.611, -1227.333, 12.48, 140.0)
        },
        [12] = {
            Coords = vector3(-1862.41, -1226.02, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 140.0, 
            Radius = 0.5, 
            Distance = 1.5,
            LeaveCoords = vector4(-1862.731, -1226.403, 12.48, 140.0)
        },
        [13] = {
            Coords = vector3(-1870.41, -1219.33, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 140.0, 
            Radius = 0.5, 
            Distance = 1.5,
            LeaveCoords = vector4(-1870.731, -1219.713, 12.48, 140.0)
        },
        [14] = {
            Coords = vector3(-1871.5, -1218.39, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 140.0, 
            Radius = 0.5, 
            Distance = 1.5,
            LeaveCoords = vector4(-1871.821, -1218.773, 12.48, 140.0)
        },
        [15] = {
            Coords = vector3(-1875.31, -1210.1, 12.46), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 50.0, 
            Radius = 0.5, 
            Distance = 1.5,
            LeaveCoords = vector4(-1875.693, -1209.779, 12.46, 50.0)
        },
        [16] = {
            Coords = vector3(-1874.37, -1208.95, 12.46), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 50.0, 
            Radius = 0.5, 
            Distance = 1.5,
            LeaveCoords = vector4(-1874.753, -1208.629, 12.46, 50.0)
        },
        [17] = {
            Coords = vector3(-1848.93, -1178.66, 12.46), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 50.0, 
            Radius = 0.5, 
            Distance = 1.5,
            LeaveCoords = vector4(-1849.313, -1178.339, 12.46, 50.0)
        },
        [18] = {
            Coords = vector3(-1848.01, -1177.56, 12.46), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 50.0, 
            Radius = 0.5, 
            Distance = 1.5,
            LeaveCoords = vector4(-1848.393, -1177.239, 12.46, 50.0)
        },
        [19] = {
            Coords = vector3(-1836.74, -1164.11, 12.46), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 50.0, 
            Radius = 0.5, 
            Distance = 1.5,
            LeaveCoords = vector4(-1837.123, -1163.789, 12.46, 50.0)
        },
        [20] = {
            Coords = vector3(-1835.78, -1162.99, 12.46), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 50.0, 
            Radius = 0.5, 
            Distance = 1.5,
            LeaveCoords = vector4(-1836.163, -1162.669, 12.46, 50.0)
        },
        [21] = {
            Coords = vector3(-1854.365, -1191.746, 13.74), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 140.0, 
            Radius = 0.3, 
            Distance = 1.5,
            LeaveCoords = vector4(-1854.11, -1191.43, 13.94, 140.0)
        },
        [22] = {
            Coords = vector3(-1854.021, -1193.839, 13.74), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 45.0, 
            Radius = 0.3, 
            Distance = 1.5,
            LeaveCoords = vector4(-1853.69, -1194.09, 13.94, 45.0)
        },
        [23] = {
            Coords = vector3(-1854.811, -1194.569, 13.73), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 45.0, 
            Radius = 0.3, 
            Distance = 1.5,
            LeaveCoords = vector4(-1854.49, -1194.86, 13.94, 45.0)
        },
        --
        [24] = {
            Coords = vector3(-1850.13, -1196.72, 13.44), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 50.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1850.52, -1197.14, 13.94, 50.0)
        },
        [25] = {
            Coords = vector3(-1848.95, -1195.28, 13.44), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 50.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1849.21, -1195.79, 13.94, 50.0)
        },
        [26] = {
            Coords = vector3(-1846.79, -1192.73, 13.44), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 50.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1847.11, -1193.17, 13.94, 50.0)
        },
        [27] = {
            Coords = vector3(-1845.42, -1191.06, 13.44), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 50.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1845.03, -1190.67, 13.94, 50.0)
        },
        [28] = {
            Coords = vector3(-1849.11, -1188.32, 13.45), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 200.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1848.59, -1188.14, 13.94, 200.0)
        },
        [29] = {
            Coords = vector3(-1850.18, -1189.73, 13.44), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 275.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1850.21, -1189.19, 13.94, 275.0)
        },
        [30] = {
            Coords = vector3(-1848.23, -1185.87, 13.47), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 320.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1847.53, -1186.13, 13.94, 320.0)
        },
        [31] = {
            Coords = vector3(-1846.76, -1184.1, 13.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 140.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1847.16, -1183.78, 13.94, 140.0)
        },
        [32] = {
            Coords = vector3(-1848.4, -1182.73, 13.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 140.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1847.9, -1183.15, 13.94, 140.0)
        },
        [33] = {
            Coords = vector3(-1849.86, -1184.46, 13.47), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 320.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1849.35, -1184.85, 13.94, 320.0)
        },
        [34] = {
            Coords = vector3(-1847.0, -1181.03, 13.45), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 320.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1846.51, -1181.41, 13.94, 320.0)
        },
        [35] = {
            Coords = vector3(-1845.46, -1179.17, 13.45), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 140.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1845.0, -1179.43, 13.94, 140.0)
        },
        [36] = {
            Coords = vector3(-1843.86, -1180.58, 13.45), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 140.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1843.41, -1180.86, 13.94, 140.0)
        },
        [37] = {
            Coords = vector3(-1845.38, -1182.43, 13.45), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 320.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1844.99, -1182.8, 13.94, 320.0)
        },
        [38] = {
            Coords = vector3(-1839.07, -1170.51, 13.39), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1838.45, -1170.9, 13.94, 230.0)
        },
        [39] = {
            Coords = vector3(-1839.67, -1171.21, 13.39), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1839.17, -1171.67, 13.94, 230.0)
        },
        [40] = {
            Coords = vector3(-1839.97, -1173.23, 13.39), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 320.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1839.57, -1172.75, 13.94, 320.0)
        },
        [41] = {
            Coords = vector3(-1839.21, -1173.82, 13.39), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 320.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1838.8, -1173.27, 13.94, 320.0)
        },
        [42] = {
            Coords = vector3(-1835.09, -1177.27, 13.39), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 320.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1834.79, -1176.76, 13.94, 320.0)
        },
        [43] = {
            Coords = vector3(-1834.35, -1177.87, 13.39), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 320.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1833.93, -1177.34, 13.94, 320.0)
        },
        [44] = {
            Coords = vector3(-1832.42, -1177.3, 13.39), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1832.92, -1176.96, 13.94, 60.0)
        },
        [45] = {
            Coords = vector3(-1831.77, -1176.59, 13.39), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 60.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1832.33, -1176.25, 13.94, 60.0)
        },
        [46] = {
            Coords = vector3(-1853.16, -1205.97, 13.42), 
            OffSetZ = 0.055, 
            Busy = false, 
            Heading = 320.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1852.81, -1205.46, 13.94, 320.0)
        },
        [47] = {
            Coords = vector3(-1850.92, -1203.33, 13.42), 
            OffSetZ = 0.055, 
            Busy = false, 
            Heading = 140.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1851.32, -1203.8, 13.94, 140.0)
        },
        [48] = {
            Coords = vector3(-1846.46, -1198.19, 13.42), 
            OffSetZ = 0.055, 
            Busy = false, 
            Heading = 320.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1846.05, -1197.71, 13.94, 320.0)
        },
        [49] = {
            Coords = vector3(-1844.31, -1195.63, 13.42), 
            OffSetZ = 0.055, 
            Busy = false, 
            Heading = 140.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1844.69, -1196.18, 13.94, 140.0)
        },
        [50] = {
            Coords = vector3(-1844.52, -1212.82, 12.5), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 50.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1844.94, -1212.35, 13.05, 50.0)
        },
        [51] = {
            Coords = vector3(-1843.84, -1212.03, 12.5), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 50.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1844.32, -1211.62, 13.05, 50.0)
        },
        [52] = {
            Coords = vector3(-1851.23, -1206.93, 12.49), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1850.82, -1207.33, 13.05, 230.0)
        },
        [53] = {
            Coords = vector3(-1850.65, -1206.23, 12.49), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1850.15, -1206.53, 13.05, 230.0)
        },
        [54] = {
            Coords = vector3(-1847.51, -1212.49, 12.54), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 305.0, 
            Radius = 0.45, 
            Distance = 1.5,
            LeaveCoords = vector4(-1846.97, -1212.16, 13.05, 305.0)
        },
        [55] = {
            Coords = vector3(-1844.51, -1209.23, 12.51), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 160.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1844.69, -1209.82, 13.05, 160.0)
        },
        [56] = {
            Coords = vector3(-1849.69, -1210.24, 12.51), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 355.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1849.68, -1209.59, 13.05, 360.0)
        },
        [57] = {
            Coords = vector3(-1848.26, -1205.98, 12.54), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 140.0, 
            Radius = 0.45, 
            Distance = 1.5,
            LeaveCoords = vector4(-1848.65, -1206.47, 13.05, 140.0)
        },
        [58] = {
            Coords = vector3(-1865.35, -1213.23, 12.77), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1864.84, -1213.67, 13.28, 230.0)
        },
        [59] = {
            Coords = vector3(-1865.87, -1213.79, 12.77), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1865.27, -1214.33, 13.28, 230.0)
        },
        [60] = {
            Coords = vector3(-1866.31, -1214.35, 12.77), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1865.83, -1214.83, 13.28, 230.0)
        },
        [61] = {
            Coords = vector3(-1866.76, -1214.87, 12.77), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1866.21, -1215.31, 13.28, 230.0)
        },
        [62] = {
            Coords = vector3(-1866.65, -1216.05, 12.77), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 320.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1866.21, -1215.51, 13.28, 320.0)
        },
        [63] = {
            Coords = vector3(-1865.88, -1216.64, 12.77), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 320.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1865.42, -1216.16, 13.28, 320.0)
        },
        [64] = {
            Coords = vector3(-1865.01, -1216.85, 12.77), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 5.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1865.02, -1216.18, 13.28, 5.0)
        },
        [65] = {
            Coords = vector3(-1862.09, -1214.0, 12.77), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 105.05, 
            Radius = 0.45, 
            Distance = 1.5,
            LeaveCoords = vector4(-1862.71, -1214.12, 13.28, 105.05)
        },
        [66] = {
            Coords = vector3(-1861.42, -1219.57, 12.75), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 2.36, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1861.45, -1218.92, 13.28, 2.36)
        },
        [67] = {
            Coords = vector3(-1860.09, -1218.43, 13.01), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 46.89, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1860.56, -1218.04, 13.28, 46.89)
        },
        [68] = {
            Coords = vector3(-1860.33, -1215.87, 12.99), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 136.06, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1860.79, -1216.38, 13.28, 136.06)
        },
        [69] = {
            Coords = vector3(-1862.8, -1219.0, 12.99), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 25.96, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1862.95, -1218.43, 13.28, 25.96)
        },
        --
        [70] = { 
            Coords = vector3(-1819.14, -1195.89, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5, 
            LeaveCoords = vector4(-1818.73, -1196.25, 13.05, 230.0) 
        },
        [71] = {
            Coords = vector3(-1818.69, -1195.34, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1818.230, -1195.726, 12.48, 230.0)
        },
        [72] = {
            Coords = vector3(-1818.21, -1194.79, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1817.750, -1195.176, 12.48, 230.0)
        },
        [73] = {
            Coords = vector3(-1817.73, -1194.25, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1817.270, -1194.636, 12.48, 230.0)
        },
        [74] = {
            Coords = vector3(-1817.29, -1193.68, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1816.830, -1194.066, 12.48, 230.0)
        },
        [75] = {
            Coords = vector3(-1816.82, -1193.13, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1816.360, -1193.516, 12.48, 230.0)
        },
        [76] = {
            Coords = vector3(-1814.72, -1190.64, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1814.260, -1191.026, 12.48, 230.0)
        },
        [77] = {
            Coords = vector3(-1814.25, -1190.07, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1813.790, -1190.456, 12.48, 230.0)
        },
        [78] = {
            Coords = vector3(-1813.79, -1189.53, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1813.330, -1189.916, 12.48, 230.0)
        },
        [79] = {
            Coords = vector3(-1813.3, -1189.0, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1812.840, -1189.386, 12.48, 230.0)
        },
        [80] = {
            Coords = vector3(-1812.85, -1188.44, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1812.390, -1188.826, 12.48, 230.0)
        },
        [81] = {
            Coords = vector3(-1812.4, -1187.88, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1811.940, -1188.266, 12.48, 230.0)
        },
        [82] = {
            Coords = vector3(-1817.72, -1197.1, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1817.260, -1197.486, 12.48, 230.0)
        },
        [83] = {
            Coords = vector3(-1817.25, -1196.54, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1816.790, -1196.926, 12.48, 230.0)
        },
        [84] = {
            Coords = vector3(-1816.79, -1195.98, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1816.330, -1196.366, 12.48, 230.0)
        },
        [85] = {
            Coords = vector3(-1816.32, -1195.42, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1815.860, -1195.806, 12.48, 230.0)
        },
        [86] = {
            Coords = vector3(-1815.87, -1194.87, 12.5), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1815.410, -1195.256, 12.50, 230.0)
        },
        [87] = {
            Coords = vector3(-1815.4, -1194.32, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1814.940, -1194.706, 12.48, 230.0)
        },
        [88] = {
            Coords = vector3(-1813.3, -1191.82, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1812.840, -1192.206, 12.48, 230.0)
        },
        [89] = {
            Coords = vector3(-1812.84, -1191.26, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1812.380, -1191.646, 12.48, 230.0)
        },
        [90] = {
            Coords = vector3(-1812.38, -1190.71, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1811.920, -1191.096, 12.48, 230.0)
        },
        [91] = {
            Coords = vector3(-1811.91, -1190.15, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1811.450, -1190.536, 12.48, 230.0)
        },
        [92] = {
            Coords = vector3(-1811.45, -1189.61, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1810.990, -1189.996, 12.48, 230.0)
        },
        [93] = {
            Coords = vector3(-1810.99, -1189.05, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1810.530, -1189.436, 12.48, 230.0)
        },
        [94] = {
            Coords = vector3(-1804.62, -1194.36, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1804.160, -1194.746, 12.48, 230.0)
        },
        [95] = {
            Coords = vector3(-1805.09, -1194.91, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1804.630, -1195.296, 12.48, 230.0)
        },
        [96] = {
            Coords = vector3(-1805.55, -1195.47, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1805.090, -1195.856, 12.48, 230.0)
        },
        [97] = {
            Coords = vector3(-1806.02, -1196.02, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1805.560, -1196.406, 12.48, 230.0)
        },
        [98] = {
            Coords = vector3(-1806.48, -1196.58, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1806.020, -1196.966, 12.48, 230.0)
        },
        [99] = {
            Coords = vector3(-1806.94, -1197.13, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1806.480, -1197.516, 12.48, 230.0)
        },
        [100] = {
            Coords = vector3(-1809.04, -1199.66, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1808.580, -1200.046, 12.48, 230.0)
        },
        [101] = {
            Coords = vector3(-1809.5, -1200.23, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1809.040, -1200.616, 12.48, 230.0)
        },
        [102] = {
            Coords = vector3(-1809.97, -1200.78, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1809.510, -1201.166, 12.48, 230.0)
        },
        [103] = {
            Coords = vector3(-1810.44, -1201.33, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1809.980, -1201.716, 12.48, 230.0)
        },
        [104] = {
            Coords = vector3(-1810.89, -1201.89, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1810.430, -1202.276, 12.48, 230.0)
        },
        [105] = {
            Coords = vector3(-1811.36, -1202.43, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1810.900, -1202.816, 12.48, 230.0)
        },
        [106] = {
            Coords = vector3(-1810.09, -1203.49, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1809.630, -1203.876, 12.48, 230.0)
        },
        [107] = {
            Coords = vector3(-1809.62, -1202.93, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1809.160, -1203.316, 12.48, 230.0)
        },
        [108] = {
            Coords = vector3(-1809.16, -1202.39, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1808.700, -1202.776, 12.48, 230.0)
        },
        [109] = {
            Coords = vector3(-1808.7, -1201.84, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1808.240, -1202.226, 12.48, 230.0)
        },
        [110] = {
            Coords = vector3(-1808.23, -1201.29, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1807.770, -1201.676, 12.48, 230.0)
        },
        [111] = {
            Coords = vector3(-1807.77, -1200.73, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1807.310, -1201.116, 12.48, 230.0)
        },
        [112] = {
            Coords = vector3(-1805.64, -1198.22, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1805.180, -1198.606, 12.48, 230.0)
        },
        [113] = {
            Coords = vector3(-1805.18, -1197.66, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1804.720, -1198.046, 12.48, 230.0)
        },
        [114] = {
            Coords = vector3(-1804.72, -1197.11, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1804.260, -1197.496, 12.48, 230.0)
        },
        [115] = {
            Coords = vector3(-1804.26, -1196.56, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1803.800, -1196.946, 12.48, 230.0)
        },
        [116] = {
            Coords = vector3(-1803.78, -1196.0, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1803.320, -1196.386, 12.48, 230.0)
        },
        [117] = {
            Coords = vector3(-1803.32, -1195.44, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1802.860, -1195.826, 12.48, 230.0)
        },
        [118] = {
            Coords = vector3(-1802.03, -1196.54, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1801.570, -1196.926, 12.48, 230.0)
        },
        [119] = {
            Coords = vector3(-1802.49, -1197.09, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1802.030, -1197.476, 12.48, 230.0)
        },
        [120] = {
            Coords = vector3(-1802.95, -1197.64, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1802.490, -1198.026, 12.48, 230.0)
        },
        [121] = {
            Coords = vector3(-1803.41, -1198.2, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1802.950, -1198.586, 12.48, 230.0)
        },
        [122] = {
            Coords = vector3(-1803.89, -1198.76, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1803.430, -1199.146, 12.48, 230.0)
        },
        [123] = {
            Coords = vector3(-1804.35, -1199.31, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1803.890, -1199.696, 12.48, 230.0)
        },
        [124] = {
            Coords = vector3(-1806.48, -1201.8, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1806.020, -1202.186, 12.48, 230.0)
        },
        [125] = {
            Coords = vector3(-1806.95, -1202.36, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1806.490, -1202.746, 12.48, 230.0)
        },
        [126] = {
            Coords = vector3(-1807.41, -1202.91, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1806.950, -1203.296, 12.48, 230.0)
        },
        [127] = {
            Coords = vector3(-1807.88, -1203.47, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1807.420, -1203.856, 12.48, 230.0)
        },
        [128] = {
            Coords = vector3(-1808.34, -1204.01, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1807.880, -1204.396, 12.48, 230.0)
        },
        [129] = {
            Coords = vector3(-1808.8, -1204.57, 12.48), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 230.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1808.340, -1204.956, 12.48, 230.0)
        },
        [130] = {
            Coords = vector3(-1835.16, -1246.19, 13.02), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 320.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1834.67, -1245.8, 13.63, 320.0)
        },
        [131] = {
            Coords = vector3(-1834.35, -1246.84, 13.02), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 320.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1834.04, -1246.35, 13.65, 320.0)
        },
        [132] = {
            Coords = vector3(-1831.86, -1246.46, 13.01), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 55.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1832.51, -1246.01, 13.63, 55.0)
        },
        [133] = {
            Coords = vector3(-1831.26, -1245.76, 13.01), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 55.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1831.71, -1245.34, 13.63, 55.0)
        },
        [134] = {
            Coords = vector3(-1831.34, -1243.21, 13.02), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 140.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1831.64, -1243.63, 13.69, 140.0)
        },
        [135] = {
            Coords = vector3(-1832.04, -1242.55, 13.02), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 140.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1832.45, -1243.04, 13.63, 140.0)
        },
        [136] = {
            Coords = vector3(-1826.04, -1230.86, 13.06), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 250.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1825.47, -1231.0, 13.63, 250.0)
        },
        [137] = {
            Coords = vector3(-1824.03, -1228.76, 13.31), 
            OffSetZ = -0.25, 
            Busy = false, 
            Heading = 205.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1823.77, -1229.47, 13.63, 205.0)
        },
        [138] = {
            Coords = vector3(-1820.02, -1224.94, 13.32), 
            OffSetZ = -0.25, 
            Busy = false, 
            Heading = 205.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1819.76, -1225.64, 13.62, 205.0)
        },
        [139] = {
            Coords = vector3(-1816.52, -1227.91, 13.01), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 55.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1816.99, -1227.54, 13.62, 55.0)
        },
        [140] = {
            Coords = vector3(-1817.13, -1228.58, 13.01), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 55.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1817.7, -1228.24, 13.62, 55.0)
        },
        [141] = {
            Coords = vector3(-1819.4, -1228.69, 13.01), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 320.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1818.93, -1228.19, 13.62, 320.0)
        },
        [142] = {
            Coords = vector3(-1820.13, -1228.08, 13.01), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 320.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1819.7, -1227.6, 13.62, 320.0)
        },
        [143] = {
            Coords = vector3(-1821.08, -1232.33, 13.01), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 55.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1821.47, -1231.98, 13.66, 55.0)
        },
        [144] = {
            Coords = vector3(-1821.74, -1233.13, 13.01), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 55.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1822.17, -1232.76, 13.63, 55.0)
        },
        [145] = {
            Coords = vector3(-1823.85, -1233.2, 13.01), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 320.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1823.52, -1232.75, 13.63, 320.0)
        },
        [146] = {
            Coords = vector3(-1824.62, -1232.63, 13.01), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 320.0, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1824.27, -1232.13, 13.63, 320.0)
        },
        [147] = {
            Coords = vector3(-1796.75, -1203.7, 13.7), 
            OffSetZ = 0.05, 
            Busy = false, 
            Heading = 14.66, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1796.6, -1204.0, 14.25, 14.66)
        },
        [148] = {
            Target = {
                Coords = vector3(-1826.68, -1249.07, 13.58),
                Length = 1.45,
                Width = 0.6,
                Heading = 55,
                MinZ = 12.58,
                MaxZ = 13.58,
            },
            CustomScenario = 'PROP_HUMAN_SEAT_SUNLOUNGER',
            Coords = vector3(-1826.86, -1248.93, 13.58),
            OffSetZ = -0.6,
            Busy = false,
            Heading = 235.0,
            Distance = 1.5,
            LeaveCoords = vector4(-1825.57, -1249.81, 13.58, 235.0)
        },
        [149] = {
            Target = {
                Coords = vector3(-1825.45, -1247.63, 13.58),
                Length = 1.45,
                Width = 0.6,
                Heading = 45,
                MinZ = 12.78,
                MaxZ = 13.58,
            },
            CustomScenario = 'PROP_HUMAN_SEAT_SUNLOUNGER',
            Coords = vector3(-1825.61, -1247.46, 13.58),
            OffSetZ = -0.6,
            Busy = false,
            Heading = 225.0,
            Distance = 1.5,
            LeaveCoords = vector4(-1824.47, -1248.6, 13.58, 225.0)
        },
        [150] = {
            Target = {
                Coords = vector3(-1823.52, -1245.33, 13.58),
                Length = 1.45,
                Width = 0.6,
                Heading = 55,
                MinZ = 12.78,
                MaxZ = 13.58,
            },
            CustomScenario = 'PROP_HUMAN_SEAT_SUNLOUNGER',
            Coords = vector3(-1823.7, -1245.18, 13.58),
            OffSetZ = -0.6,
            Busy = false,
            Heading = 235.0,
            Distance = 1.5,
            LeaveCoords = vector4(-1822.43, -1246.14, 13.58, 235.0)
        },
        [151] = {
            Target = {
                Coords = vector3(-1822.07, -1243.6, 13.58),
                Length = 1.45,
                Width = 0.6,
                Heading = 45,
                MinZ = 12.78,
                MaxZ = 13.58,
            },
            CustomScenario = 'PROP_HUMAN_SEAT_SUNLOUNGER',
            Coords = vector3(-1822.22, -1243.43, 13.58),
            OffSetZ = -0.6,
            Busy = false,
            Heading = 225.0,
            Distance = 1.5,
            LeaveCoords = vector4(-1821.24, -1244.32, 13.58, 225.0)
        },
        [152] = {
            Target = {
                Coords = vector3(-1816.51, -1240.39, 13.58),
                Length = 1.45,
                Width = 0.6,
                Heading = 320,
                MinZ = 12.78,
                MaxZ = 13.58,
            },
            CustomScenario = 'PROP_HUMAN_SEAT_SUNLOUNGER',
            Coords = vector3(-1816.37, -1240.23, 13.58),
            OffSetZ = -0.6,
            Busy = false,
            Heading = 140.0,
            Distance = 1.5,
            LeaveCoords = vector4(-1817.16, -1241.21, 13.58, 140.0)
        },
        [153] = {
            Anim = {
                Dict = 'anim@mp_bedmid@left_var_02',
                Name = 'f_sleep_l_loop_bighouse',
                Flag = 1,
                Delay = 200,  -- milisecond | important delay for animation set in exact coords
                RepeatCheck = 3, -- this only if delay on, my be some times the ped not set in exact location, that mean repeat set ped to coords 2 times
            },
            Target = {
                Coords = vector3(-1817.58, -1239.3, 13.58),
                Length = 1.8,
                Width = 0.6,
                Heading = 320,
                MinZ = 12.78,
                MaxZ = 13.18,
            },
            --CustomScenario = 'PROP_HUMAN_SEAT_SUNLOUNGER',
            Coords = vector3(-1817.58, -1239.3, 13.58),
            OffSetZ = -0.15,
            Busy = false,
            Heading = 140.0,
            Distance = 1.5,
            LeaveCoords = vector4(-1818.34, -1240.23, 13.58, 140.0)
        },
        [154] = {
            Anim = {
                Dict = 'anim@mp_bedmid@left_var_02',
                Name = 'f_sleep_l_loop_bighouse',
                Flag = 1,
                Delay = 200,  -- milisecond | important delay for animation set in exact coords
                RepeatCheck = 3, -- this only if delay on, my be some times the ped not set in exact location, that mean repeat set ped to coords 2 times
            },
            Target = {
                Coords = vector3(-1814.67, -1241.75, 13.58),
                Length = 1.8,
                Width = 0.6,
                Heading = 320,
                MinZ = 12.78,
                MaxZ = 13.18,
            },
            --CustomScenario = 'PROP_HUMAN_SEAT_SUNLOUNGER',
            Coords = vector3(-1814.67, -1241.75, 13.58),
            OffSetZ = -0.15,
            Busy = false,
            Heading = 140.0,
            Distance = 1.5,
            LeaveCoords = vector4(-1815.46, -1242.75, 13.58, 140.0)
        },
        [155] = {
            Anim = {
                Dict = 'anim@mp_bedmid@left_var_02',
                Name = 'f_sleep_l_loop_bighouse',
                Flag = 1,
                Delay = 200,  -- milisecond | important delay for animation set in exact coords
                RepeatCheck = 3, -- this only if delay on, my be some times the ped not set in exact location, that mean repeat set ped to coords 2 times
            },
            Target = {
                Coords = vector3(-1813.46, -1242.76, 13.58),
                Length = 1.8,
                Width = 0.6,
                Heading = 320,
                MinZ = 12.78,
                MaxZ = 13.18,
            },
            --CustomScenario = 'PROP_HUMAN_SEAT_SUNLOUNGER',
            Coords = vector3(-1813.46, -1242.76, 13.58),
            OffSetZ = -0.15,
            Busy = false,
            Heading = 140.0,
            Distance = 1.5,
            LeaveCoords = vector4(-1814.46, -1243.84, 13.58, 140.0)
        },
        --
        [156] = {
            Anim = {
                Dict = 'rcm_barry3',
                Name = 'barry_3_sit_loop',
                Flag = 1,
                Delay = 200,  -- milisecond | important delay for animation set in exact coords
                RepeatCheck = 3, -- this only if delay on, my be some times the ped not set in exact location, that mean repeat set ped to coords 2 times
            },
            Coords = vector3(-1829.61, -1185.18, 12.37), 
            OffSetZ = 0.9, 
            Busy = false, 
            Heading = 153.47, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1829.82, -1185.86, 13.05, 153.47)
        },
        [157] = {
            Anim = {
                Dict = 'rcm_barry3',
                Name = 'barry_3_sit_loop',
                Flag = 1,
                Delay = 200,  -- milisecond | important delay for animation set in exact coords
                RepeatCheck = 3, -- this only if delay on, my be some times the ped not set in exact location, that mean repeat set ped to coords 2 times
            },
            Coords = vector3(-1828.27, -1186.18, 12.38), 
            OffSetZ = 0.9, 
            Busy = false, 
            Heading = 113.9, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1828.69, -1186.58, 13.05, 113.9)
        },
        [158] = {
            Anim = {
                Dict = 'rcm_barry3',
                Name = 'barry_3_sit_loop',
                Flag = 1,
                Delay = 200,  -- milisecond | important delay for animation set in exact coords
                RepeatCheck = 3, -- this only if delay on, my be some times the ped not set in exact location, that mean repeat set ped to coords 2 times
            },
            Coords = vector3(-1825.66, -1188.49, 12.37), 
            OffSetZ = 0.9, 
            Busy = false, 
            Heading = 149.72, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1825.82, -1189.13, 13.05, 149.72)
        },
        [159] = {
            Anim = {
                Dict = 'rcm_barry3',
                Name = 'barry_3_sit_loop',
                Flag = 1,
                Delay = 200,  -- milisecond | important delay for animation set in exact coords
                RepeatCheck = 3, -- this only if delay on, my be some times the ped not set in exact location, that mean repeat set ped to coords 2 times
            },
            Coords = vector3(-1824.29, -1189.43, 12.38), 
            OffSetZ = 0.9, 
            Busy = false, 
            Heading = 114.27, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1824.8, -1190.02, 13.05, 114.27)
        },
        [160] = {
            Anim = {
                Dict = 'rcm_barry3',
                Name = 'barry_3_sit_loop',
                Flag = 1,
                Delay = 200,  -- milisecond | important delay for animation set in exact coords
                RepeatCheck = 3, -- this only if delay on, my be some times the ped not set in exact location, that mean repeat set ped to coords 2 times
            },
            Coords = vector3(-1820.79, -1185.54, 12.38), 
            OffSetZ = 0.9, 
            Busy = false, 
            Heading = 116.81, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1821.21, -1185.93, 13.05, 116.81)
        },
        [161] = {
            Anim = {
                Dict = 'rcm_barry3',
                Name = 'barry_3_sit_loop',
                Flag = 1,
                Delay = 200,  -- milisecond | important delay for animation set in exact coords
                RepeatCheck = 3, -- this only if delay on, my be some times the ped not set in exact location, that mean repeat set ped to coords 2 times
            },
            Coords = vector3(-1822.2, -1184.57, 12.37), 
            OffSetZ = 0.9, 
            Busy = false, 
            Heading = 150.59, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1822.31, -1185.26, 13.05, 150.59)
        },
        [162] = {
            Anim = {
                Dict = 'rcm_barry3',
                Name = 'barry_3_sit_loop',
                Flag = 1,
                Delay = 200,  -- milisecond | important delay for animation set in exact coords
                RepeatCheck = 3, -- this only if delay on, my be some times the ped not set in exact location, that mean repeat set ped to coords 2 times
            },
            Coords = vector3(-1825.01, -1182.22, 12.38), 
            OffSetZ = 0.9, 
            Busy = false, 
            Heading = 119.82, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1825.47, -1182.81, 13.05, 119.82)
        },
        [163] = {
            Anim = {
                Dict = 'rcm_barry3',
                Name = 'barry_3_sit_loop',
                Flag = 1,
                Delay = 200,  -- milisecond | important delay for animation set in exact coords
                RepeatCheck = 3, -- this only if delay on, my be some times the ped not set in exact location, that mean repeat set ped to coords 2 times
            },
            Coords = vector3(-1826.36, -1181.38, 12.37), 
            OffSetZ = 0.9, 
            Busy = false, 
            Heading = 154.65, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1826.47, -1182.0, 13.05, 154.65)
        },
        [164] = {
            Anim = {
                Dict = 'rcm_barry3',
                Name = 'barry_3_sit_loop',
                Flag = 1,
                Delay = 200,  -- milisecond | important delay for animation set in exact coords
                RepeatCheck = 3, -- this only if delay on, my be some times the ped not set in exact location, that mean repeat set ped to coords 2 times
            },
            Coords = vector3(-1819.25, -1181.51, 12.37), 
            OffSetZ = 0.9, 
            Busy = false, 
            Heading = 99.7, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1819.84, -1181.64, 13.05, 99.7)
        },
        [165] = {
            Anim = {
                Dict = 'rcm_barry3',
                Name = 'barry_3_sit_loop',
                Flag = 1,
                Delay = 200,  -- milisecond | important delay for animation set in exact coords
                RepeatCheck = 3, -- this only if delay on, my be some times the ped not set in exact location, that mean repeat set ped to coords 2 times
            },
            Coords = vector3(-1820.95, -1179.47, 12.37), 
            OffSetZ = 0.9, 
            Busy = false, 
            Heading = 147.9, 
            Radius = 0.35, 
            Distance = 1.5,
            LeaveCoords = vector4(-1821.11, -1180.04, 13.05, 147.9)
        },
    }, 
}


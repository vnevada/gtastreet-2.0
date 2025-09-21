Config = {}

Config.Framework = 'esx' -- [[ Available: esx, standalone ]
Config.Lib = 'ox_lib'    -- [[ Available: ox_lib, esx ]]

Config.Option = {
    Debug       = false,
    Bodydamages = true, -- [[ 
        -- True/False = Enable/Disable Bodydamages
        -- Config Link: Config.Bodypart, Config.WeaponDefault, Config.WeaponAddon, Config.WeaponDamages
    -- ]]
    HelpUp = true, -- [[ True/False -- HelpUp Features ]]
}

Config.HelpUp = {
    Enable  = Config.Option.HelpUp,
    Command = 'helpup',
}

Config.Bodydamages = {
    Enable  = Config.Option.Bodydamages,
    Command = 'damages',
}

Config.Bodypart = {
    ['head'] = {11816, 39317, 31086, 12844, 65068, 58331, 45750, 25260, 21550, 29868, 1356, 43536, 27474, 19336, 11174, 37193, 20178, 61839, 20279, 17719, 46240, 17188, 20623,
                47419, 49979, 47495, 35731},
    ['torso'] = {57597, 23553, 24816, 24817, 24818, 64729, 10706, 56604},
    ['hand']  = {45509, 61163, 18905, 26610, 4089, 4090, 26611, 4169, 4170, 26612, 4185, 4186, 26613, 4137, 4138, 26614, 4153, 4154, 60309, 36029, 61007, 5232, 22711,
                40269, 28252, 57005, 58866, 64016, 64017, 58867, 64096, 64097, 58868, 64112, 64113, 58869, 64064, 64065, 58870, 64080, 64081, 28422, 6286, 43810, 37119, 2992},
    ['leg']  = {58271, 63931, 14201, 2108, 65245, 57717, 46078, 51826, 36864, 52301, 20781, 35502, 24806, 16335, 23639, 6442}
}

Config.ExtendedBodypart = {
    ['xương quai xanh']     = 11816,
    ['đùi trái']            = 58271,
    ['bắp chân trái']       = 63931,
    ['chân trái']           = 14201,
    ['ngón chân trái']      = 2108,
    ['chân trái (IK)']      = 65245,
    ['chân trái (PH)']      = 57717,
    ['đấu gối trái (MH)']   = 46078,
    --------------------------------
    ['đùi phải']            = 51826,
    ['bắp chân phải']       = 36864,
    ['chân phải']           = 52301,
    ['ngón chân phải']      = 20781,
    ['chân phải (IK)']      = 35502,
    ['chân phải (PH)']      = 24806,
    ['đầu gối phải (MH)']   = 16335,
    --------------------------------
    ['phía sau đùi trái']   = 23639,
    ['phía sau đùi phải']   = 6442,
    ['cột sống']            = 57597,
    ['cột sống (#0)']       = 23553,
    ['thân (#1)']           = 24816,
    ['lưng']                = 24817,
    ['thân (#2)']           = 24818,
    --------------------------------
    ['xương quai xanh bên trái'] = 64729,
    ['bắp tay trái gần vai']     = 45509,
    ['cánh tay trái']            = 61163,
    ['tay trái']                 = 18905,
    ['ngón tay trái (#0)']       = 26610,
    ['ngón tay trái (#1)']       = 4089,
    ['ngón tay trái (#2)']       = 4090,
    ['ngón tay trái (#10)']      = 26611,
    ['ngón tay trái (#11)']      = 4169,
    ['ngón tay trái (#12)']      = 4170,
    ['ngón tay trái (#20)']      = 26612,
    ['ngón tay trái (#21)']      = 4185,
    ['ngón tay trái (#22)']      = 4186,
    ['ngón tay trái (#30)']      = 26613,
    ['ngón tay trái (#31)']      = 4137,
    ['ngón tay trái (#32)']      = 4138,
    ['ngón tay trái (#40)']      = 26614,
    ['ngón tay trái (#41)']      = 4153,
    ['ngón tay trái (#42)']      = 4154,
    ['tay trái (PH)']            = 60309,
    ['tay trái (IK)']            = 36029,
    ['mặt sau cánh tay trái']    = 61007,
    ['mặt sau tay trái']         = 5232,
    ['khuỷu tay trái']           = 22711,
    --------------------------------
    ['xương quai xanh bên phải'] = 10706,
    ['bắp tay phải gần vai']     = 40269,
    ['cánh tay phải']            = 28252,
    ['tay phải']                 = 57005,
    ['ngón']                     = 58866,
    ['ngón tay phải (#0)']       = 64016,
    ['ngón tay phải (#2)']       = 64017,
    ['ngón tay phải (#10)']      = 58867,
    ['ngón tay phải (#11)']      = 64096,
    ['ngón tay phải (#12)']      = 64097,
    ['ngón tay phải (#20)']      = 58868,
    ['ngón tay phải (#21)']      = 64112,
    ['ngón tay phải (#22)']      = 64113,
    ['ngón tay phải (#30)']      = 58869,
    ['ngón tay phải (#31)']      = 64064,
    ['ngón tay phải (#032)']     = 64065,
    ['ngón tay phải (#40)']      = 58870,
    ['ngón tay phải (#41)']      = 64080,
    ['ngón tay phải (#42)']      = 64081,
    ['tay phải (PH)']            = 28422,
    ['tay phải (IK)']            = 6286,
    ['mặt sau cánh tay phải']    = 43810,
    ['mặt sau tay phải']         = 37119,
    ['khuỷu tay phải']           = 2992,
    --------------------------------
    ['cổ']        = 39317,
    ['đầu']       = 31086,
    ['đầu (IK)']  = 12844,
    ['mặt']       = 65068,
    --------------------------------
    ['chân mày trái']   = 58331,
    ['mí mắt trái']     = 45750,
    ['mắt trái']        = 25260,
    ['má trái']         = 21550,
    ['mí môi trái']     = 29868,
    --------------------------------
    ['chân mày phải']   = 1356,
    ['mí mắt phải']     = 43536,
    ['mắt phải']        = 27474,
    ['má phải']         = 19336,
    ['mí môi phải']     = 11174,
    --------------------------------
    ['giữa chân mày']         = 37193,
    ['nhân trung (dưới mũi)'] = 20178,
    ['môi trên']              = 61839,
    ['môi trên bên trái']     = 20279,
    ['môi trên bên phải']     = 17719,
    ['hàm']                   = 46240,
    --------------------------------
    ['cầm']                 = 17188,
    ['môi dưới']            = 20623,
    ['môi dưới bên trái']   = 47419,
    ['môi dưới bên phải']   = 49979,
    ['lưỡi']                = 47495,
    ['gáy cổ']              = 35731,
    ['toàn thân']           = 56604,
}

Config.WeaponDefault = {
    ['WEAPON_UNARMED'] = 0.01,
    ['WEAPON_FLASHLIGHT'] = 0.01,
    ['WEAPON_KNIFE'] = 0.01,
    ['WEAPON_KNUCKLE'] = 0.01,
    ['WEAPON_NIGHTSTICK'] = 0.01,
    ['WEAPON_HAMMER'] = 0.01,
    ['WEAPON_BAT'] = 0.01,
    ['WEAPON_GOLFCLUB'] = 0.01,
    ['WEAPON_CROWBAR'] = 0.01,
    ['WEAPON_BOTTLE'] = 0.01,
    ['WEAPON_DAGGER'] = 0.01,
    ['WEAPON_HATCHET'] = 0.01,
    ['WEAPON_MACHETE'] = 0.01,
    ['WEAPON_SWITCHBLADE'] = 0.01,
    ['WEAPON_PROXMINE'] = 0.01,
    ['WEAPON_BZGAS'] = 0.01,
    ['WEAPON_SMOKEGRENADE'] = 0.01,
    ['WEAPON_MOLOTOV'] = 0.01,
    ['WEAPON_REVOLVER'] = 0.01,
    ['WEAPON_POOLCUE'] = 0.01,
    ['WEAPON_PIPEWRENCH'] = 0.01,
    ['WEAPON_PISTOL'] = 0.01,
    ['WEAPON_PISTOL_MK2'] = 0.01,
    ['WEAPON_COMBATPISTOL'] = 0.01,
    ['WEAPON_APPISTOL'] = 0.01,
    ['WEAPON_PISTOL50'] = 0.01,
    ['WEAPON_SNSPISTOL'] = 0.01,
    ['WEAPON_HEAVYPISTOL'] = 0.01,
    ['WEAPON_VINTAGEPISTOL'] = 0.01,
    ['WEAPON_FLAREGUN'] = 0.01,
    ['WEAPON_MARKSMANPISTOL'] = 0.01,
    ['WEAPON_MICROSMG'] = 0.01,
    ['WEAPON_MINISMG'] = 0.01,
    ['WEAPON_SMG'] = 0.01,
    ['WEAPON_SMG_MK2'] = 0.01,
    ['WEAPON_ASSAULTSMG'] = 0.01,
    ['WEAPON_MG'] = 0.01,
    ['WEAPON_COMBATMG'] = 0.01,
    ['WEAPON_COMBATMG_MK2'] = 0.01,
    ['WEAPON_COMBATPDW'] = 0.01,
    ['WEAPON_SAWNOFFSHOTGUN'] = 0.01,
    ['WEAPON_PUMPSHOTGUN'] = 0.01,
    ['WEAPON_TEC9'] = 0.01,

    ['WEAPON_SNOWBALL'] = 0.01,
}

Config.WeaponAddon = {
    ['WEAPON_GLOCK17'] = 0.01,
    ['WEAPON_GLOCK18C'] = 0.01,
    ['WEAPON_GLOCK19'] = 0.01,
    ['WEAPON_HK416A'] = 0.01,
    ['WEAPON_M16A2'] = 0.01,
    ['WEAPON_GLOCK20'] = 0.01,
    ['WEAPON_G2CTX'] = 0.01,
    ['WEAPON_SNUBNOSED'] = 0.01,

    ['WEAPON_GLOCK19G1'] = 0.01,
    ['WEAPON_FN509'] = 0.01,
    ['WEAPON_CLEAVER'] = 0.01,
    ['WEAPON_KITCHENKNIFE'] = 0.01,
    ['WEAPON_MACHETTE2'] = 0.01,
    ['WEAPON_BATON'] = 0.01,
    ['WEAPON_KATANA2'] = 0.01,

    ['WEAPON_GLOCK17G4T'] = 0.01,
    ['WEAPON_GLOCKSEMI'] = 0.01,
    ['WEAPON_J941PSL'] = 0.01,
    ['WEAPON_RENETTI'] = 0.01,
    ['WEAPON_B1911'] = 0.01,
    ['WEAPON_HKC45'] = 0.01,


    ['WEAPON_HKMP5K'] = 0.01,

    ['WEAPON_MB500'] = 0.01,
    ['WEAPON_MB590'] = 0.01,
    ['WEAPON_LESSLETHAL'] = 0.01,
    ['WEAPON_LESSLAUNCHER'] = 0.01,
    ['WEAPON_PBGUN'] = 0.01,
}

Config.WeaponDamages = {
    [`WEAPON_RAMMED_BY_CAR`]        = { ['name'] = 'xe tông'},
    [`WEAPON_FALL`]                 = { ['name'] = 'té/ngã'},
    [`WEAPON_ELECTRIC_FENCE`]       = { ['name'] = 'giật điện'},
    [`WEAPON_DROWNING_IN_VEHICLE`]  = { ['name'] = 'chết đuối'},
    [`WEAPON_DROWNING`]             = { ['name'] = 'chết đuối'},
    [`WEAPON_HIT_BY_WATER_CANNON`]  = { ['name'] = 'vòi rồng'},
    [`WEAPON_EXPLOSION`]            = { ['name'] = 'vụ nổ'},
    [`WEAPON_FIRE`]                 = { ['name'] = 'vụ cháy'},
    [`WEAPON_ANIMAL`]               = { ['name'] = 'cắn'},

    ---------------------------------------------------- Meele ----------------------------------------------------
    [`WEAPON_UNARMED`]      = { ['name'] = 'nấm đấm', ['head'] = 6, ['torso'] = 4, ['hand'] = 3, ['leg'] = 5 },
    [`WEAPON_FLASHLIGHT`]   = { ['name'] = 'cận chiến', ['head'] = 15, ['torso'] = 10, ['hand'] = 7, ['leg'] = 7 },
    [`WEAPON_KNIFE`]        = { ['name'] = 'cận chiến', ['head'] = 45, ['torso'] = 35, ['hand'] = 20, ['leg'] = 20 },
    [`WEAPON_KNUCKLE`]      = { ['name'] = 'nấm đấm',   ['head'] = 12, ['torso'] = 8, ['hand'] = 5, ['leg'] = 5 },
    [`WEAPON_NIGHTSTICK`]   = { ['name'] = 'cận chiến', ['head'] = 18, ['torso'] = 12, ['hand'] = 8, ['leg'] = 8 },
    [`WEAPON_HAMMER`]       = { ['name'] = 'cận chiến', ['head'] = 22, ['torso'] = 15, ['hand'] = 10, ['leg'] = 10 },
    [`WEAPON_BAT`]          = { ['name'] = 'cận chiến', ['head'] = 25, ['torso'] = 18, ['hand'] = 10, ['leg'] = 10 },
    [`WEAPON_GOLFCLUB`]     = { ['name'] = 'cận chiến', ['head'] = 20, ['torso'] = 14, ['hand'] = 8, ['leg'] = 8 },
    [`WEAPON_CROWBAR`]      = { ['name'] = 'cận chiến', ['head'] = 28, ['torso'] = 20, ['hand'] = 12, ['leg'] = 12 },
    [`WEAPON_BOTTLE`]       = { ['name'] = 'cận chiến', ['head'] = 35, ['torso'] = 25, ['hand'] = 15, ['leg'] = 15 },
    [`WEAPON_DAGGER`]       = { ['name'] = 'cận chiến', ['head'] = 45, ['torso'] = 35, ['hand'] = 20, ['leg'] = 20 },
    [`WEAPON_SWITCHBLADE`]  = { ['name'] = 'cận chiến', ['head'] = 45, ['torso'] = 40, ['hand'] = 40, ['leg'] = 10 },
    [`WEAPON_MACHETE`]     = { ['name'] = 'cận chiến', ['head'] = 55, ['torso'] = 40, ['hand'] = 20, ['leg'] = 20 },
    [`WEAPON_MACHETTE2`]    = { ['name'] = 'cận chiến', ['head'] = 25, ['torso'] = 15, ['hand'] = 10, ['leg'] = 10 },
    [`WEAPON_KITCHENKNIFE`] = { ['name'] = 'cận chiến', ['head'] = 25, ['torso'] = 15, ['hand'] = 10, ['leg'] = 10 },
    [`WEAPON_BATON`]        = { ['name'] = 'cận chiến', ['head'] = 18, ['torso'] = 12, ['hand'] = 8, ['leg'] = 8 },
    [`WEAPON_KATANA2`]      = { ['name'] = 'cận chiến', ['head'] = 25, ['torso'] = 15, ['hand'] = 10, ['leg'] = 10 },
    [`WEAPON_CLEAVER`]      = { ['name'] = 'cận chiến', ['head'] = 25, ['torso'] = 15, ['hand'] = 10, ['leg'] = 10 },

    ---------------------------------------------------- Handguns ----------------------------------------------------
    [`WEAPON_PBGUN`]        = { ['name'] = 'Ammo Paint', ['head'] = 30, ['torso'] = 15, ['hand'] = 15, ['leg'] = 15 },

    [`WEAPON_NOVESKEN4`]     = { ['name'] = 'Ammo Rifle',   ['head'] = 30, ['torso'] = 15, ['hand'] = 15, ['leg'] = 15 },
    [`WEAPON_59P`]           = { ['name'] = 'Ammo Pistol',  ['head'] = 51, ['torso'] = 25, ['hand'] = 21, ['leg'] = 21 },
    [`WEAPON_REMINGTON870`]  = { ['name'] = 'Ammo Shotgun', ['head'] = 60, ['torso'] = 45, ['hand'] = 30, ['leg'] = 30 },

    [`WEAPON_PISTOL`]        = { ['name'] = 'Ammo Pistol', ['head'] = 51, ['torso'] = 25, ['hand'] = 21, ['leg'] = 21 },
    [`WEAPON_GLOCK17`]       = { ['name'] = 'Ammo Pistol', ['head'] = 51, ['torso'] = 25, ['hand'] = 21, ['leg'] = 21 },
    [`WEAPON_GLOCK18C`]      = { ['name'] = 'Ammo Pistol', ['head'] = 51, ['torso'] = 25, ['hand'] = 21, ['leg'] = 21 },
    [`WEAPON_GLOCK19`]       = { ['name'] = 'Ammo Pistol', ['head'] = 51, ['torso'] = 25, ['hand'] = 21, ['leg'] = 21 },
    [`WEAPON_GLOCK19G1`]     = { ['name'] = 'Ammo Pistol', ['head'] = 51, ['torso'] = 25, ['hand'] = 21, ['leg'] = 21 },
    [`WEAPON_GLOCK20`]       = { ['name'] = 'Ammo Pistol', ['head'] = 51, ['torso'] = 25, ['hand'] = 21, ['leg'] = 21 },
    [`WEAPON_FN509`]         = { ['name'] = 'Ammo Pistol', ['head'] = 51, ['torso'] = 25, ['hand'] = 21, ['leg'] = 21 },
    [`WEAPON_G2CTX`]       = { ['name'] = 'Ammo Pistol', ['head'] = 51, ['torso'] = 25, ['hand'] = 21, ['leg'] = 21 },
    [`WEAPON_SNUBNOSED`]       = { ['name'] = 'Ammo Pistol', ['head'] = 51, ['torso'] = 34, ['hand'] = 21, ['leg'] = 21 },
    [`WEAPON_GLOCK20S`]       = { ['name'] = 'Ammo Pistol', ['head'] = 51, ['torso'] = 25, ['hand'] = 21, ['leg'] = 21 },


    [`WEAPON_GLOCK17G4T`]    = { ['name'] = 'Ammo Pistol', ['head'] = 51, ['torso'] = 25, ['hand'] = 21, ['leg'] = 21 },
    [`WEAPON_GLOCKSEMI`]     = { ['name'] = 'Ammo Pistol', ['head'] = 51, ['torso'] = 25, ['hand'] = 21, ['leg'] = 21 },
    [`WEAPON_J941PSL`]       = { ['name'] = 'Ammo Pistol', ['head'] = 51, ['torso'] = 25, ['hand'] = 21, ['leg'] = 21 },
    [`WEAPON_RENETTI`]       = { ['name'] = 'Ammo Pistol', ['head'] = 51, ['torso'] = 25, ['hand'] = 21, ['leg'] = 21 },
    [`WEAPON_B1911`]         = { ['name'] = 'Ammo Pistol', ['head'] = 51, ['torso'] = 25, ['hand'] = 21, ['leg'] = 21 },
    [`WEAPON_HKC45`]         = { ['name'] = 'Ammo Pistol', ['head'] = 56, ['torso'] = 30, ['hand'] = 26, ['leg'] = 26 },


    [`WEAPON_PISTOL_MK2`]    = { ['name'] = 'Ammo Pistol', ['head'] = 53, ['torso'] = 31, ['hand'] = 25, ['leg'] = 25 },
    [`WEAPON_COMBATPISTOL`]  = { ['name'] = 'Ammo Pistol', ['head'] = 50, ['torso'] = 27, ['hand'] = 22, ['leg'] = 22 },
    [`WEAPON_SNSPISTOL`]     = { ['name'] = 'Ammo Pistol', ['head'] = 45, ['torso'] = 22, ['hand'] = 20, ['leg'] = 20 },
    [`WEAPON_SNSPISTOL_MK2`] = { ['name'] = 'Ammo Pistol', ['head'] = 46, ['torso'] = 22, ['hand'] = 21, ['leg'] = 21 },
    [`WEAPON_VINTAGEPISTOL`] = { ['name'] = 'Ammo Pistol', ['head'] = 52, ['torso'] = 27, ['hand'] = 26, ['leg'] = 26 },
    [`WEAPON_HEAVYPISTOL`]   = { ['name'] = 'Ammo Pistol', ['head'] = 50, ['torso'] = 39, ['hand'] = 32, ['leg'] = 32 },
    [`WEAPON_PISTOL50`]      = { ['name'] = 'Ammo Pistol', ['head'] = 61, ['torso'] = 43, ['hand'] = 36, ['leg'] = 36 },
    [`WEAPON_APPISTOL`]      = { ['name'] = 'Ammo Pistol', ['head'] = 36, ['torso'] = 25, ['hand'] = 21, ['leg'] = 21 },
    [`WEAPON_REVOLVER`]      = { ['name'] = 'Ammo Pistol', ['head'] = 53, ['torso'] = 32, ['hand'] = 27, ['leg'] = 27 },
    [`WEAPON_REVOLVER_MK2`]  = { ['name'] = 'Ammo Pistol', ['head'] = 66, ['torso'] = 40, ['hand'] = 33, ['leg'] = 33 },
    [`WEAPON_DOUBLEACTION`]  = { ['name'] = 'Ammo Pistol', ['head'] = 51, ['torso'] = 25, ['hand'] = 21, ['leg'] = 21 },
    [`WEAPON_CERAMICPISTOL`] = { ['name'] = 'Ammo Pistol', ['head'] = 50, ['torso'] = 27, ['hand'] = 22, ['leg'] = 22 },

    [`WEAPON_TEC9`]          = { ['name'] = 'Ammo Pistol', ['head'] = 50, ['torso'] = 20, ['hand'] = 18, ['leg'] = 18 },

    [`WEAPON_HKMP5K`]        = { ['name'] = 'Ammo SMG', ['head'] = 28, ['torso'] = 18, ['hand'] = 18, ['leg'] = 18 },

    [`WEAPON_MICROSMG`]      = { ['name'] = 'Ammo SMG', ['head'] = 29, ['torso'] = 15, ['hand'] = 11, ['leg'] = 11 },
    [`WEAPON_MACHINEPISTOL`] = { ['name'] = 'Ammo SMG', ['head'] = 36, ['torso'] = 18, ['hand'] = 14, ['leg'] = 14 },
    [`WEAPON_MINISMG`]       = { ['name'] = 'Ammo SMG', ['head'] = 34, ['torso'] = 18, ['hand'] = 13, ['leg'] = 13 },
    [`WEAPON_SMG`]           = { ['name'] = 'Ammo SMG', ['head'] = 35, ['torso'] = 19, ['hand'] = 14, ['leg'] = 14 },
    [`WEAPON_SMG_MK2`]       = { ['name'] = 'Ammo SMG', ['head'] = 40, ['torso'] = 23, ['hand'] = 16, ['leg'] = 16 },
    [`WEAPON_ASSAULTSMG`]    = { ['name'] = 'Ammo SMG', ['head'] = 36, ['torso'] = 20, ['hand'] = 15, ['leg'] = 15 },
    [`WEAPON_COMBATPDW`]     = { ['name'] = 'Ammo SMG', ['head'] = 40, ['torso'] = 20, ['hand'] = 15, ['leg'] = 15 },

    


    ---------------------------------------------------- Rifles ----------------------------------------------------
    [`WEAPON_ASSAULTRIFLE`]       = { ['name'] = 'Ammo Rifle', ['head'] = 60, ['torso'] = 35, ['hand'] = 25, ['leg'] = 25 },
    [`WEAPON_ASSAULTRIFLE_MK2`]   = { ['name'] = 'Ammo Rifle', ['head'] = 84, ['torso'] = 49, ['hand'] = 35, ['leg'] = 35 },

    [`WEAPON_M16A2`]              = { ['name'] = 'Ammo Rifle', ['head'] = 40, ['torso'] = 25, ['hand'] = 25, ['leg'] = 25 },
    [`WEAPON_HK416A`]             = { ['name'] = 'Ammo Rifle', ['head'] = 40, ['torso'] = 25, ['hand'] = 25, ['leg'] = 25 },

    [`WEAPON_CARBINERIFLE`]       = { ['name'] = 'Ammo Rifle', ['head'] = 66, ['torso'] = 39, ['hand'] = 28, ['leg'] = 28 },
    [`WEAPON_CARBINERIFLE_MK2`]   = { ['name'] = 'Ammo Rifle', ['head'] = 68, ['torso'] = 40, ['hand'] = 29, ['leg'] = 29 },
    [`WEAPON_COMPACTRIFLE`]       = { ['name'] = 'Ammo Rifle', ['head'] = 72, ['torso'] = 42, ['hand'] = 30, ['leg'] = 30 },
    [`WEAPON_ADVANCEDRIFLE`]      = { ['name'] = 'Ammo Rifle', ['head'] = 72, ['torso'] = 42, ['hand'] = 30, ['leg'] = 30 },
    [`WEAPON_SPECIALCARBINE`]     = { ['name'] = 'Ammo Rifle', ['head'] = 66, ['torso'] = 39, ['hand'] = 28, ['leg'] = 28 },
    [`WEAPON_SPECIALCARBINE_MK2`] = { ['name'] = 'Ammo Rifle', ['head'] = 68, ['torso'] = 40, ['hand'] = 29, ['leg'] = 29 },
    [`WEAPON_BULLPUPRIFLE`]       = { ['name'] = 'Ammo Rifle', ['head'] = 68, ['torso'] = 40, ['hand'] = 29, ['leg'] = 29 },
    [`WEAPON_BULLPUPRIFLE_MK2`]   = { ['name'] = 'Ammo Rifle', ['head'] = 68, ['torso'] = 40, ['hand'] = 29, ['leg'] = 29 },
    [`WEAPON_SNIPERRIFLE`]        = { ['name'] = 'Ammo Rifle', ['head'] = 155, ['torso'] = 85, ['hand'] = 68, ['leg'] = 68 },
    [`WEAPON_HEAVYSNIPER`]        = { ['name'] = 'Ammo Rifle', ['head'] = 157, ['torso'] = 86, ['hand'] = 72, ['leg'] = 72 },
    [`WEAPON_HEAVYSNIPER_MK2`]    = { ['name'] = 'Ammo Rifle', ['head'] = 172, ['torso'] = 91, ['hand'] = 76, ['leg'] = 76 },
    [`WEAPON_MARKSMANRIFLE`]      = { ['name'] = 'Ammo Rifle', ['head'] = 118, ['torso'] = 55, ['hand'] = 44, ['leg'] = 44 },
    [`WEAPON_MARKSMANRIFLE_MK2`]  = { ['name'] = 'Ammo Rifle', ['head'] = 133, ['torso'] = 63, ['hand'] = 50, ['leg'] = 50 },

    ---------------------------------------------------- Shotguns ----------------------------------------------------
    [`WEAPON_MB500`]            = { ['name'] = 'Ammo Shotgun', ['head'] = 60, ['torso'] = 45, ['hand'] = 30, ['leg'] = 30 },
    [`WEAPON_MB590`]            = { ['name'] = 'Ammo Shotgun', ['head'] = 60, ['torso'] = 45, ['hand'] = 30, ['leg'] = 30 },

    [`WEAPON_PUMPSHOTGUN`]      = { ['name'] = 'Ammo Shotgun', ['head'] = 40, ['torso'] = 30, ['hand'] = 30, ['leg'] = 30 },

    [`WEAPON_PUMPSHOTGUN_MK2`]  = { ['name'] = 'Ammo Shotgun', ['head'] = 99, ['torso'] = 86, ['hand'] = 73, ['leg'] = 73 },
    [`WEAPON_SAWNOFFSHOTGUN`]   = { ['name'] = 'Ammo Shotgun', ['head'] = 1, ['torso'] = 1, ['hand'] = 1, ['leg'] = 1 },
    [`WEAPON_ASSAULTSHOTGUN`]   = { ['name'] = 'Ammo Shotgun', ['head'] = 85, ['torso'] = 76, ['hand'] = 61, ['leg'] = 61 },
    [`WEAPON_BULLPUPSHOTGUN`]   = { ['name'] = 'Ammo Shotgun', ['head'] = 85, ['torso'] = 76, ['hand'] = 61, ['leg'] = 61 },
    [`WEAPON_HEAVYSHOTGUN`]     = { ['name'] = 'Ammo Shotgun', ['head'] = 78, ['torso'] = 39, ['hand'] = 39, ['leg'] = 39 },
    [`WEAPON_AUTOSHOTGUN`]      = { ['name'] = 'Ammo Shotgun', ['head'] = 78, ['torso'] = 39, ['hand'] = 39, ['leg'] = 39 },
    [`WEAPON_DBSHOTGUN`]        = { ['name'] = 'Ammo Shotgun', ['head'] = 78, ['torso'] = 39, ['hand'] = 39, ['leg'] = 39 },
    [`WEAPON_MUSKET`]           = { ['name'] = 'Ammo Shotgun', ['head'] = 50, ['torso'] = 25, ['hand'] = 25, ['leg'] = 25 },
    [`WEAPON_LESSLAUNCHER`]          = { ['name'] = 'Ammo Stun Gun', ['head'] = 5, ['torso'] = 5, ['hand'] = 5, ['leg'] = 5 },

    ---------------------------------------------------- Machine Guns ----------------------------------------------------
    [`WEAPON_MG`]               = { ['name'] = 'Ammo Machine Guns', ['head'] = 60, ['torso'] = 35, ['hand'] = 25, ['leg'] = 25 },
    [`WEAPON_COMBATMG`]         = { ['name'] = 'Ammo Machine Guns', ['head'] = 60, ['torso'] = 35, ['hand'] = 25, ['leg'] = 25 },
    [`WEAPON_COMBATMG_MK2`]     = { ['name'] = 'Ammo Machine Guns', ['head'] = 60, ['torso'] = 35, ['hand'] = 25, ['leg'] = 25 },
    [`WEAPON_GUSENBERG`]        = { ['name'] = 'Ammo Machine Guns', ['head'] = 60, ['torso'] = 35, ['hand'] = 25, ['leg'] = 25 },
}
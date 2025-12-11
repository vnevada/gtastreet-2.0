Config = {}

-- Separate defaults for Male and Female
Config.Defaults = {
    ['mp_m_freemode_01'] = {
        [1]  = { drawable = 0,  texture = 0 }, -- Mask
        [3]  = { drawable = 15, texture = 0 }, -- Arms (Bare)
        [4]  = { drawable = 61, texture = 0 }, -- Legs (Boxers)
        [5]  = { drawable = 0,  texture = 0 }, -- Bags
        [6]  = { drawable = 34, texture = 0 }, -- Shoes (Bare feet)
        [7]  = { drawable = 0,  texture = 0 }, -- Chain
        [8]  = { drawable = 15, texture = 0 }, -- Undershirt (None)
        [9]  = { drawable = 0,  texture = 0 }, -- Vest (None)
        [10] = { drawable = 0,  texture = 0 }, -- Decals
        [11] = { drawable = 15, texture = 0 }, -- Torso/Jacket (Bare)
    },
    ['mp_f_freemode_01'] = {
        [1]  = { drawable = 0,  texture = 0 }, -- Mask
        [3]  = { drawable = 15, texture = 0 }, -- Arms (Bare)
        [4]  = { drawable = 15, texture = 0 }, -- Legs (Panties/Bikini Bottom)
        [5]  = { drawable = 0,  texture = 0 }, -- Bags
        [6]  = { drawable = 35, texture = 0 }, -- Shoes (Bare feet)
        [7]  = { drawable = 0,  texture = 0 }, -- Chain
        [8]  = { drawable = 14, texture = 0 }, -- Undershirt (Bikini Top/Bra) -- Adjust if needed
        [9]  = { drawable = 0,  texture = 0 }, -- Vest
        [10] = { drawable = 0,  texture = 0 }, -- Decals
        [11] = { drawable = 15, texture = 0 }, -- Torso/Jacket (Bare)
    }
}

Config.Presets = {
    ['bag'] = {
        label = "PD Backpack",
        description = "Tactical Backpack.",
        male = {
            [5] = { drawable = 112, texture = 0 }
        },
        female = {
            [5] = { drawable = 11, texture = 0 }
        }
    },

    ['police_vest'] = {
        label = "Police Vest",
        description = "Standard body armor.",
        male = {
            [9] = { drawable = 10, texture = 0 }
        },
        female = {
            [9] = { drawable = 10, texture = 0 }
        }
    },

    -- FULL OUTFIT (Multiple Components)
    ['swat_outfit'] = {
        label = "SWAT Gear",
        description = "Full tactical response suit.",
        male = {
            [11] = { drawable = 53, texture = 0 }, -- Jacket
            [8]  = { drawable = 15, texture = 0 }, -- Undershirt
            [4]  = { drawable = 31, texture = 0 }, -- Pants
            [6]  = { drawable = 25, texture = 0 }, -- Boots
            [9]  = { drawable = 16, texture = 0 }, -- Heavy Vest
        },
        female = {
            [11] = { drawable = 46, texture = 0 },
            [8]  = { drawable = 14, texture = 0 },
            [4]  = { drawable = 30, texture = 0 },
            [6]  = { drawable = 25, texture = 0 },
            [9]  = { drawable = 18, texture = 0 },
        }
    },
}
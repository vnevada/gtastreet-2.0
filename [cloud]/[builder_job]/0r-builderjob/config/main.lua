--[[
    All script settings are found and edited in this file.
    Make sure to configure everything properly before running the script.
]]

Config = {}

-- Default locale for the script.
Config.locale = "en"

-- Builder Menu Configuration
Config.BuilderMenu = {
    -- Command to open the menu.
    openWithCommand = {
        active = true,           -- Set to true to enable command-based menu opening.
        command = "buildermenu", -- The command used to open the menu.
    },
    -- Keybind to open the menu.
    openWithKey = {
        active = false, -- Set to true to enable keybind-based menu opening.
        key = "F8",    -- The key used to open the menu.
    },
    -- Item to open the menu.
    -- This allows players to open the menu by using a specific item.
    openWithItem = {
        active = true,               -- Set to true to enable item-based menu opening.
        itemName = "builder_tablet", -- The name of the item that opens the menu.
    },
    -- Jobs allowed to open the menu.
    -- If table is empty, all jobs can access the menu.
    -- If you want to restrict access, add specific job names.
    allowedJobs = {
        -- "job-name", -- Replace "job-name" with the actual job names that can access the menu.
    },

    -- Distance requirement to be near job-giving NPCs to open the menu. (optional) If 0, always accessible.
    requiredMinDistance = false,
}

-- Experience points required for each level.
Config.Levels = {
    0, 5000, 15000, 30000, 50000, 100000, 140000, 180000, 230000, 300000,
}

-- Info Box Configuration
Config.InfoBox = {
    align = "left",  -- Alignment of the task info box (left or right).
    toggleKey = "B", -- Key used to toggle additional tasks-related info (e.g., stats, details).
}

Config.ScoreBox = {
    ---@type "top"|"top-right"|"top-left"|"bottom"|"bottom-right"|"bottom-left"|"center-right"|"center-left"
    align = "bottom-right", -- Alignment of the score box (left or right).
}

-- Money Configuration
Config.CleanMoney = {
    isItem = false,        -- Set to true if money is represented as an item, false if it is an account.
    itemName = "cash",    -- Name of the money item if isItem is true.
    accountName = "bank", -- Name of the money account if isItem is false.
}

Config.JobClothing = {
    active = true, -- Enable or disable job-specific clothing.
    outfit = {
    [`mp_m_freemode_01`] = {--Male
        tshirt_1 = 181,
        tshirt_2 = 0,
        arms     = 0,
        torso_1  = 22,
        torso_2  = 0,
        pants_1  = 9,
        pants_2  = 4,
        shoes_1 = 27,
        shoes_2 = 0,
        chain_1 = 0,
        chain_2 = 0,
        glasses_1 = 0,
        glasses_2 = 0,
        ears_1 = 0,
        ears_2 = 0,
        helmet_1 = 146,
        helmet_2 = 3,
},
    [`mp_f_freemode_01`] = {--Female
        tshirt_1 = 256,
        tshirt_2 = 3,
        arms     = 231,
        torso_1  = 328,
        torso_2  = 0,
        pants_1  = 208,
        pants_2  = 0,
        shoes_1 = 29,
        shoes_2 = 0,
        chain_1 = 0,
        chain_2 = 0,
        glasses_1 = 0,
        glasses_2 = 0,
        ears_1 = 0,
        ears_2 = 0,
}
    },
}

-- Debug Mode
Config.debug = false -- Enable (true) or disable (false) debug mode for development/testing.

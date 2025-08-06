Config = {}

Config.Permission = false

Config.Framework = 'esx' -- [[ Available: esx, standalone ]
Config.Lib = 'ox_lib'    -- [[ Available: ox_lib, esx ]]
Config.Inventory = 'ox_inventory' -- [[ Available: ox_inventory ]]
Config.Interaction = 'tom_interaction' -- [[ Available: is_interaction, 3dtext ]]
Config.TriggerSecurity = 'fiveguard'  -- [[ Available: none, fiveguard ]] *(Current only fiveguard)

Config.InvestData = {
    ['Vespucci'] = {
        Name   = 'Vespucci Investment Services',
        Coords = vec4(-117.384, -604.510, 36.280, 67.381),
        Blips  = {
            Icon = 605,
            Color = 0,
        }
    }
}

Config.Limit = {
    Enable = false,
    Type   = 'New Class',
    Max    = 1,
}

Config.Logs = {
    Enable = true,
    Hook = 'https://discord.com/api/webhooks/1263789003178639391/ymJE3UT5k7F9e_2ISSMSwyirzyOdYL-NVfn9hpdM85c74dHhrLF7CvwUgg7hpGtSySgT'
}

Config.InvestType = {
    -- { status = true, icon = "fa-user", color = "#4E8A5E", title = "New Class", price = 50, profit = 150, hours = 1 },
    
    { status = true, limit = Config.Limit.Enable, icon = "fa-bolt", color = "#5492D1", title = "Đầu tư 1 giờ (#1)", price = 1000, profit = 1200, hours = 1 },
    { status = true, limit = Config.Limit.Enable, icon = "fa-sun", color = "#3a97a6", title = "Đầu tư 2 giờ (#1)", price = 2000, profit = 2600, hours = 2 },
    { status = true, limit = Config.Limit.Enable, icon = "fa-feather", color = "#7c943e", title = "Đầu tư 3 giờ (#1)", price = 2500, profit = 3400, hours = 3 },
    { status = true, limit = Config.Limit.Enable, icon = "fa-fire", color = "#d63113", title = "Đầu tư 4 giờ (#1)", price = 3000, profit = 4500, hours = 4 },
    { status = true, limit = Config.Limit.Enable, icon = "fa-star", color = "#fca242", title = "Đầu tư 5 giờ (#1)", price = 4000, profit = 6000, hours = 5 },
}

-- Config.InvestType = {
--     { status = true, icon = "fa-user", color = "#4E8A5E", title = "New Class", price = 50, profit = 150, hours = 1 },
    
--     { status = true, limit = Config.Limit.Enable, icon = "fa-bolt", color = "#5492D1", title = "Đầu tư 1 giờ (#1)", price = 500, profit = 1000, hours = 1 },
--     { status = true, limit = Config.Limit.Enable, icon = "fa-bolt", color = "#5492D1", title = "Đầu tư 1 giờ (#2)", price = 1000, profit = 2000, hours = 1 },
--     { status = true, limit = Config.Limit.Enable, icon = "fa-bolt", color = "#5492D1", title = "Đầu tư 1 giờ (#3)", price = 2000, profit = 3000, hours = 1 },

--     { status = true, limit = Config.Limit.Enable, icon = "fa-sun", color = "#3a97a6", title = "Đầu tư 2 giờ (#1)", price = 500, profit = 1500, hours = 2 },
--     { status = true, limit = Config.Limit.Enable, icon = "fa-sun", color = "#3a97a6", title = "Đầu tư 2 giờ (#2)", price = 1000, profit = 2500, hours = 2 },
--     { status = true, limit = Config.Limit.Enable, icon = "fa-sun", color = "#3a97a6", title = "Đầu tư 2 giờ (#3)", price = 2000, profit = 3500, hours = 2 },

--     { status = true, limit = Config.Limit.Enable, icon = "fa-feather", color = "#7c943e", title = "Đầu tư 3 giờ (#1)", price = 500, profit = 2000, hours = 3 },
--     { status = true, limit = Config.Limit.Enable, icon = "fa-feather", color = "#7c943e", title = "Đầu tư 3 giờ (#2)", price = 1000, profit = 3000, hours = 3 },
--     { status = true, limit = Config.Limit.Enable, icon = "fa-feather", color = "#7c943e", title = "Đầu tư 3 giờ (#3)", price = 2000, profit = 4000, hours = 3 },
--     { status = true, limit = Config.Limit.Enable, icon = "fa-feather", color = "#7c943e", title = "Đầu tư 3 giờ (#4)", price = 3000, profit = 5000, hours = 3 },

--     { status = true, limit = Config.Limit.Enable, icon = "fa-fire", color = "#d63113", title = "Đầu tư 6 giờ (#1)", price = 500, profit = 2500, hours = 6 },
--     { status = true, limit = Config.Limit.Enable, icon = "fa-fire", color = "#d63113", title = "Đầu tư 6 giờ (#2)", price = 1000, profit = 4000, hours = 6 },
--     { status = true, limit = Config.Limit.Enable, icon = "fa-fire", color = "#d63113", title = "Đầu tư 6 giờ (#3)", price = 2000, profit = 6000, hours = 6 },
--     { status = true, limit = Config.Limit.Enable, icon = "fa-fire", color = "#d63113", title = "Đầu tư 6 giờ (#4)", price = 5000, profit = 12000, hours = 6 },

--     { status = false, icon = "fa-star", color = "#FCA242", title = "Đầu tư 12 giờ (#1)", price = 50, profit = 500, hours = 12 },
--     { status = false, icon = "fa-star", color = "#FCA242", title = "Đầu tư 12 giờ (#2)", price = 500, profit = 5000, hours = 12 },
--     { status = false, icon = "fa-star", color = "#FCA242", title = "Đầu tư 12 giờ (#3)", price = 1000, profit = 10000, hours = 12 },
-- }
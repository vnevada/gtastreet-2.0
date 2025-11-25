Config = {}

-- ==========================================================
-- MODULE: PANIC BUTTON
-- ==========================================================
Config.Panic = {
    Enabled = true,
    CommandName = 'panic',
    CommandAlias = 'pb',
    
    AllowedJobs = {
        ['police'] = true,
        ['ambulance'] = true,
        ['gruppe6'] = true,
    },

    JobsToNotify = {
        ['police'] = true
    },

    SoundLink = 'https://www.youtube.com/watch?v=9qIKVurbjpA',
    Volume = 0.7,
}

-- ==========================================================
-- MODULE: SOMETHING (Future Expansion)
-- ==========================================================
Config.Something = {
    Enabled = false,
    SomeSetting = 123
}
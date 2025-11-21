Config = {}

Config.Debug = false

Config.Language = "en" -- locale to use, must be in locales.lua
Config.VoiceScript = "pma-voice" -- pma-voice or saltychat
Config.Framework = "auto" -- esx, qb, or standalone
Config.AutoInstall = true -- if true, the app will automatically be installed on your phone

Config.LockedChannels = {
    {
        range = { 0.0, 9999.9 },
        jobs = {
            ["police"] = true,
            ["sheriff"] = true,
            ["ambulance"] = true,
            ["dwcardealer"] = true,
            ["gruppe6"] = true,
        }
    },
}

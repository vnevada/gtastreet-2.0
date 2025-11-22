-- RECOMENDED TO JOIN DISCORD FOR SUPPORT
-- |||||||||||||||||||||||||||||||||||||||||||||
-- ||||||| https://discord.gg/dcm4TNtbGQ |||||||
-- |||||||||||||||||||||||||||||||||||||||||||||

Config = {}

-- AutoDetect (this can automatically detect your framework just make sure you core folder name not changed, if changed change to your real folder name in bottom this file in [Config.CoreNameFolders])
-- QBCore
-- Qbox
-- ESX
-- Custom (require to add you custom framework in [sf_lib/Bridge/Custom/*.lua])
Config.Framework = 'AutoDetect'

Config.CoreNameFolders = {
    qb = 'qb-core',
    esx = 'es_extended',
    qbox = 'qbx_core',
} 

-- if you want merge framework job system with restaurant job system as one
-- and you can give your self job normal (/setjob) and name jobs is bellow in Config.JobsInfo
Config.EnableRestaurantJobBridge = true

Config.JobsInfo = {
    burgershot = {
        Active = false,  -- dont touch this
        ResourceName = 'sf_burgershot',
        Label = 'BurgerShot',
    },
    beanmachine = {
        Active = false,  -- dont touch this
        ResourceName = 'sf_beanmachine',
        Label = 'Bean Machine',
    },
    pizzathis = {
        Active = false,  -- dont touch this
        ResourceName = 'sf_pizzathis',
        Label = 'Pizza This',
    },
    uwu = {
        Active = false,  -- dont touch this
        ResourceName = 'sf_uwucafe',
        Label = 'UwU Cat Cafe',
    },
    pearls = {
        Active = false,  -- dont touch this
        ResourceName = 'sf_pearls',
        Label = 'Pearls',
    },
    tacofarmer = {
        Active = false,  -- dont touch this
        ResourceName = 'sf_tacofarmer',
        Label = 'The Taco Farmer',
    },
}
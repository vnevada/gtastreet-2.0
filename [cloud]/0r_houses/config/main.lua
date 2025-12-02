Config.Houses = {}

Config.RealEstates = {}

Config.Locale = 'en' -- Script Locale

Config.Target = true
-- Only supports qb-target and ox_target

Config.HouseAdminMenuPermissionNames = {
    'admin',
    'god'
} -- Type the names of the authorizations you want to access the House Admin Admin menu.


Config.StashesNeverClear = true
-- Items in Stashes will not be deleted under any circumstances.

-- Document for FiveManage: https://docs.0resmon.org/0resmon/s4-resources/s4-adminmenu/video-recording-adaptation
Config.FiveManageApiKey = 'm0F4HRKqhL2l7ktoF6UW7IUB1i5S3OqN'
-- Due to the unavailability of Discord Webhook, we are now using Fivemanage Api systems. Register and place your token here. You can benefit up to 10gb for free.
-- https://fivemanage.com/ || If you want to use a different data storage, you can edit the client_editable.lua file.

Config.TargetSystem = 'ox_target' -- ox_target, qb-target

Config.GarageInteractionType = 'target' -- target or presskey

---@type "0r_lib" | "qb" | "esx" | "okok" | "ox_lib" | "codem-notify" | "custom"
-- You can edit from client_editable.lua
Config.Notify = 'ox_lib' 

---@type "0r_lib" | "qb" | "esx" | "okok" | "ox_lib" | "custom"
-- You can edit from client_editable.lua
Config.TextUI = '0r_lib' 

Config.RealEstate = true 

Config.DebugMode = true

Config.LockGarageVehicles = false

Config.ImUsingNewQBInventory = false
-- If you are using qb-inventory it is work

Config.PoliceNotify = true
-- When a thief breaks into the house, the alarm system, if there is one, determines whether or not to report it to the police.
-- If you are going to use it, you can look at the server_editable.lua file to integrate it into your own dispatch script.

Config.LockPickItem = 'houselockpick' -- Lock Pick Item Name
-- Lockpick System Settings in client_editable.lua

Config.RobberyErrorText = "This house has no owner. You can't rob."

Config.RentalControlSystem = false 
-- When a player wants to rent a house, the player cannot rent the house if the landlord is not nearby.

Config.LandLordIsNotHere = 'The landlord is nowhere near the house.'

Config.DeleteBlipTime = 180 -- second

Config.HouseRobberyPoliceNotificationJobs = {'police'}

Config.HouseAlarmSound = 'https://www.youtube.com/watch?v=rUkzZTGE6jI'

Config.AlarmTime = 10 -- second

Config.LockPickAnimTime = 10 -- second

Config.DontLoadAllDefaultHouses = false
-- If you set this to true, no houses are added by default.

Config.KeyMakerState = true -- If the value returns true, the unlocker is active.

Config.KeyMakerInfos = {
    {
        NPC = true, -- If you want it to be an NPC, check it as true.
        Coords = vec4(170.6065, -1798.8373, 29.2286, 352.8094),
        NPCHash = 'a_m_y_smartcaspat_01', -- https://docs.fivem.net/docs/game-references/ped-models/
        Text = 'Key Maker Alex',
        Control = 38, -- If You Can Not Use Target - https://docs.fivem.net/docs/game-references/controls/ 
        Blip = {
            Color = 2,
            Show = true,
            Id = 187,
            Scale = 0.7
        }
    }
}

Config.UseCustomBankScript = false
-- If you have a custom banking system, you can adapt it from the editable.lua file.

Config.TestServerMode = false

Config.GarageSystem = true

Config.PlayersHouseAvailablePurchase = true
-- Even though the real estate system is active, it allows players to buy houses.

Config.HousePurchaseLimit = 1
-- Number of houses available for purchase per player 

Config.HouseRentLimit = 1
-- Number of houses available for purchase per player 

Config.AccessMenuAnywhereInHomesTeleport = true 
-- Thanks to this feature, the player will be able to access the home management menu from anywhere in the house.

Config.OpenAdminMenuCommand = 'admin:house' -- The command name used to access the home's admin menu.

Config.HouseKeyItemName = 'housekey' -- You can only use this item if the metadatasystem is active.

Config.OpenRealEstatesMenu = 'realestates' -- Command name used to access the real estate menu. -- NOT READY

Config.AutoLock = true -- Allows MLO home locks to be on/off.

Config.CreateHouseCommandForRealEstate = 'addhouse'

Config.HouseKeyCopyPrice = 100 -- Only for MetadataSystem

Config.RealEstateDefaultLevel = 1 

Config.RealEstateBossLevel = 1

Config.PercentageReceivablebyRealEstateAgent = 25
-- percentage of the houses sold are delivered to real estate agents.

Config.HouseKeyChangePrice = 800 -- Only for MetadataSystem

Config.MetaDataSystem = true
-- In order to use the Metadata System, you must use one of the inventories supported by the script.
-- Inventories: qs-inventory - qb-inventory - ox_inventory - origen_inventory - codem_inventory - qs-inventory - lj-inventory - ls-inventory

Config.HouseBlipsDefault = true -- Enables home blips to be off/on by default when the player enters the server.

Config.HouseBlipsCanBeActivated = true -- It allows players to open and hide their home blips by using the command name below.

Config.HouseBlipsCanBeActivateCommand = 'houseblips' -- The command name to use to show and hide house blips on the map.

Config.PlayerHouseBlipsCanBeActivated = true -- It allows players to open and hide their home blips by using the command name below.

Config.PlayerHouseBlipsCanBeActivateCommand = 'showmyhouse' -- If players have houses, the map shows their houses to the players.

Config.HouseBlipSettings = {
    Scale = 0.6,
    Id = 40, -- https://docs.fivem.net/docs/game-references/blips/ You can check them all out at this address.
    DefaultColor = false -- https://docs.fivem.net/docs/game-references/blips/ You can check them all out at this address.
}

Config.DoorBellSound = 'https://www.youtube.com/watch?v=2_8ry0WSWLw'

Config.DoorBellSoundTime = 10 -- second

Config.UseVehicleKeys = true 
-- To customize, go to config_functions.lua file.

Config.UnkownVehicleAllowGarage = true -- Players can place and remove vehicles they do not own from garages.

Config.Features = {
    AlarmSystem = 10999, -- The price of installing an alarm in the house.
    SpareKey = 100, -- Price of spare keys when buying/renting the house.
    Furnitures = 100 -- Available setting if the house supports furnished/unfurnished
}

Config.TerminateAgreementPrice = 500000 
-- The amount of compensation the player will pay if you try to terminate the tenant of the house before the lease ends.

Config.DefaultStashLock = true 
-- Sets the status of the houses' stash locks when the stash is created.

Config.DefaultStashWeight = 50
-- Default weight of stashes created in homes

Config.StashPerKgPrice = 10 -- $

Lang = Config.Lang[Config.Locale]

Config.Admins = {}  

Config.Distance = 2.0 
-- House Area Distance

Config.GarageDistance = 4.0 

Config.Controls = {
    SetCoord = 191, -- ENTER
    BuyHouseMenu = {"[G]", 47},
    OpenHouseLock = {"[E]", 38},
    OpenStashLock = {"[E]", 38},
    OpenStash = {"[G]", 47},
    OpenWardrobe = {"[E]", 38},
    Accept = 47,
    EnterHouse = {"[ENTER]", 191},
    RemoveItem = {"[K]", 311},
    Reject = 311,
    LockSmith = {"[E]", 38},
    OpenGarage = {"[E]", 38},
    CloseHouseEditor = {"[C]", "c"},
    SelectFurniture = {"[G]", 47},
    LeaveGarage = {"[E]", 38},
    LeaveHouse = {"[G]", 47},
    OpenManagement = {"[INSERT]", 'insert'}
}


-- It only works for homes with MLO. The table below contains the integrated components for Hane Studio's Mirrorpark Houses.
Config.HousesFurnitureAssets = {
    [1111975822] = {
        'h9_livingroom',
        'h9_office',
        'h9_bar',
        'h9_bedroom1',
        'h9_bedroom2',
        'h9_kitchen',
        'h9_bathroom',
        'h9_stairs',
    },

    [-774633815] = {
        'h1_livingroom',
        'h1_office',
        'h1_bedroom1',
        'h1_bedroom2',
        'h1_pool',
        'h1_kitchen',
        'h1_2nd_flr',
    },

    [2048611853] = {
        'h13_mainroom',
        'h13_main_bedroom',
        'h13_guest_bedroom'
    }
}
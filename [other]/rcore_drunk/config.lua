Config = {}

--- will enable debug
Config.Debug = false

Config.FrameworkType = {
    -- 0 = standalone
    -- 1 = esx
    -- 2 = qbcore
    Active = 0,

    -- esx
    ESX_SHARED_OBJECT = "esx:getSharedObject",

    -- es_extended resource name
    ES_EXTENDED_NAME = "es_extended",

    -------

    -- qbcore
    QBCORE_SHARED_OBJECT = "QBCore:GetObject",

    -- qb-core resource name
    QB_CORE_NAME = "qb-core",

    -- enable framework detection?
    enableDetection = true,
}

-- disable death detection if player died (this will disable the player drunk effects)
Config.DisableDeathDetection = false

-- will disable mysql
Config.DisableMySQL = false

-- When you will drink from table it will show after 200ms the real position in world to your config.lua
-- set it to true to enable (dont run on server with players)
Config.ForceShowCoords = false

-- if you're using ox_inv for exports item
Config.ox_inv = false

Config.MaximumMilligramsInBlood = 6.09

-- will enable default hud
Config.EnableHud = true

-- key to sip from bottle
Config.BindToSip = "G"

-- key to throw away the bottle in hand
Config.BindToThrowAwayBind = "H"

-- when you're near table with drink on it
Config.BindToTakeBottleFromTable = "E"

-- exiting the animation from table
Config.BindToLeaveTable = "BACK"

-- en, cs
Config.Locale = "vi"

--- Who is allowed to give to the player the test machine for alcohol? Use command /givetest
Config.WhitelistedJobsToTestBreath = {
    "police",
    "lspd",
    "funkypolice",
    "president of Czechia"
}

Config.MakePlayerNPC = function(enable)
    local ped = PlayerPedId()

    SetBlockingOfNonTemporaryEvents(ped, enable)
    FreezeEntityPosition(ped, enable)

    -- disabled because it may have problem with anticheat
    --SetEntityInvincible(ped, enable)
end

-- (DO NOT CHANGE ANYTHING)
DefaultAttachmentPropertiesOfItem = {
    boneId = 18905,
    objectHash = GetHashKey("prop_amb_beer_bottle"),

    positionHoldOffset = vector3(0.1, -0.05, 0.05),
    positionDrinkOffset = vector3(0.1, -0.05, 0.05),

    rotationHoldOffset = vector3(-110.0, -20, 0),
    rotationDrinkoffset = vector3(-110.0, -90.0, 10.0),

    -- after finished drinking this will insta remove bottle he is holding
    removeBottle = false,
}

-- Configurable drunk list
-- here you can add your own item that can be drinkable
Config.DrunkList = {
    {
        name = "beer",
        numbersOfSips = 5, -- max 5 sips then the vodka bottle will be empty.
        eachSipGiveDrunk = 2, -- 2 * 5 = 10% drunk from one beer if he drink whole
        attachmentInfo = DefaultAttachmentPropertiesOfItem,

        -- this is optional if its commented out nothing will be given to player
        -- will not work on standalone
        --giveEmptyBottle = "bread",
    },
    {
        name = "vodka",
        numbersOfSips = 5,
        eachSipGiveDrunk = 3,
        attachmentInfo = DefaultAttachmentPropertiesOfItem,
        -- attachmentInfo = {
        --     boneId = 18905,
        --     objectHash = GetHashKey("prop_cs_shot_glass"),

        --     positionHoldOffset = vector3(0.1, 0.00, 0.02),
        --     positionDrinkOffset = vector3(0.1, -0.05, 0.05),

        --     rotationHoldOffset = vector3(-110.0, -20, 0),
        --     rotationDrinkoffset = vector3(-110.0, -90.0, 10.0),
        -- },
        -- this is optional if its commented out nothing will be given to player
        -- will not work on standalone
        --giveEmptyBottle = "bottle_of_beer",
    },
    {
        name = "whiskey",
        numbersOfSips = 1,
        eachSipGiveDrunk = 25,
        attachmentInfo = {
            boneId = 18905,
            objectHash = GetHashKey("prop_cs_shot_glass"),
            -- GetHashKey("p_whiskey_bottle_s"),

            positionHoldOffset = vector3(0.1, -0.05, 0.05),
            positionDrinkOffset = vector3(0.1, -0.05, 0.05),

            rotationHoldOffset = vector3(-110.0, -20, 0),
            rotationDrinkoffset = vector3(-110.0, -90.0, 10.0),
        },
        -- this is optional if its commented out nothing will be given to player
        -- will not work on standalone
        --giveEmptyBottle = "bottle_of_beer",
    },
    -- {
    --     name = "wine",
    --     numbersOfSips = 3,
    --     eachSipGiveDrunk = 6,
    --     attachmentInfo = {
    --         boneId = 18905,
    --         objectHash = GetHashKey("p_wine_glass_s"),

    --         simulateFall = true,

    --         positionHoldOffset = vector3(0.1, 0.00, 0.02),
    --         positionDrinkOffset = vector3(0.1, 0.00, 0.05),

    --         rotationHoldOffset = vector3(-110.0, -20, 0),
    --         rotationDrinkoffset = vector3(-110.0, -90.0, 10.0),
    --     },
    -- },

    {
        name = "b52-cocktail",
        numbersOfSips = 1,
        eachSipGiveDrunk = 35,
        attachmentInfo = {
            boneId = 18905,
            objectHash = GetHashKey("prop_cs_shot_glass"),

            simulateFall = true,

            positionHoldOffset = vector3(0.1, 0.00, 0.02),
            positionDrinkOffset = vector3(0.1, 0.00, 0.05),

            rotationHoldOffset = vector3(-110.0, -20, 0),
            rotationDrinkoffset = vector3(-110.0, -90.0, 10.0),
        },
    },

    {
        name = "jagerbomb-cocktail",
        numbersOfSips = 1,
        eachSipGiveDrunk = 35,
        attachmentInfo = {
            boneId = 18905,
            objectHash = GetHashKey("prop_cs_shot_glass"),

            simulateFall = true,

            positionHoldOffset = vector3(0.1, 0.00, 0.02),
            positionDrinkOffset = vector3(0.1, 0.00, 0.05),

            rotationHoldOffset = vector3(-110.0, -20, 0),
            rotationDrinkoffset = vector3(-110.0, -90.0, 10.0),
        },
    },

    {
        name = "jagermeister",
        numbersOfSips = 3,
        eachSipGiveDrunk = 10,
        attachmentInfo = {
            boneId = 18905,
            objectHash = GetHashKey("p_whiskey_bottle_s"),

            simulateFall = true,

            positionHoldOffset = vector3(0.1, 0.00, 0.02),
            positionDrinkOffset = vector3(0.1, 0.00, 0.05),

            rotationHoldOffset = vector3(-110.0, -20, 0),
            rotationDrinkoffset = vector3(-110.0, -90.0, 10.0),
        },
    },

    {
        name = "knockout-cocktail",
        numbersOfSips = 1,
        eachSipGiveDrunk = 35,
        attachmentInfo = {
            boneId = 18905,
            objectHash = GetHashKey("prop_cs_shot_glass"),

            simulateFall = true,

            positionHoldOffset = vector3(0.1, 0.00, 0.02),
            positionDrinkOffset = vector3(0.1, 0.00, 0.05),

            rotationHoldOffset = vector3(-110.0, -20, 0),
            rotationDrinkoffset = vector3(-110.0, -90.0, 10.0),
        },
    },
    {
        name = "macallan-1926",
        numbersOfSips = 3,
        eachSipGiveDrunk = 16,
        attachmentInfo = {
            boneId = 18905,
            objectHash = GetHashKey("p_whiskey_bottle_s"),

            simulateFall = true,

            positionHoldOffset = vector3(0.1, 0.00, 0.02),
            positionDrinkOffset = vector3(0.1, 0.00, 0.05),

            rotationHoldOffset = vector3(-110.0, -20, 0),
            rotationDrinkoffset = vector3(-110.0, -90.0, 10.0),
        },
    },
    {
        name = "vodkanga",
        numbersOfSips = 5,
        eachSipGiveDrunk = 25,
        attachmentInfo = DefaultAttachmentPropertiesOfItem,
        -- attachmentInfo = {
        --     boneId = 18905,
        --     objectHash = GetHashKey("prop_cs_shot_glass"),

        --     positionHoldOffset = vector3(0.1, 0.00, 0.02),
        --     positionDrinkOffset = vector3(0.1, -0.05, 0.05),

        --     rotationHoldOffset = vector3(-110.0, -20, 0),
        --     rotationDrinkoffset = vector3(-110.0, -90.0, 10.0),
        -- },
        -- this is optional if its commented out nothing will be given to player
        -- will not work on standalone
        --giveEmptyBottle = "bottle_of_beer",
    },

    {
        name = "rum",
        numbersOfSips = 10,
        eachSipGiveDrunk = 35,
        attachmentInfo = {
            boneId = 18905,
            objectHash = GetHashKey("p_whiskey_bottle_s"),

            simulateFall = true,

            positionHoldOffset = vector3(0.1, 0.00, 0.02),
            positionDrinkOffset = vector3(0.1, 0.00, 0.05),

            rotationHoldOffset = vector3(-110.0, -20, 0),
            rotationDrinkoffset = vector3(-110.0, -90.0, 10.0),
        },
    },
}

--- ESX Events
Config.ExtendedEvents = {
    PlayerLoaded = "esx:playerLoaded",
    SetJob = "esx:setJob",
}

--- QBCore
Config.QBCoreEvents = {
    OnPlayerLoaded = "QBCore:Client:OnPlayerLoaded",
    OnJobUpdate = "QBCore:Client:OnJobUpdate",
}

--- Enable 3D text above player with how drunk he is?
Config.EnablePlayer3DText = true

--- 10% will be removed from drunk level after player vomit
Config.RemoveDrunkAfterVomit = 10

--- Interval when we remove the % from drunk status?
Config.IntervalForRemoveStatus = 11000

--- how many percent in the interval we shall take from current drunk level?
Config.DrunkTakeAfterTime = 1.5 -- %

--- How many percent player need to be
--- drunk to random events in vehicle happens?
Config.MinimumDrunkPercentageForVehicle = 40.0

--- How many percent chance is there to vehicele random event? in %
Config.ChanceForVehicleEvent = 50.0

--- How many percent player need to be
--- drunk for falling to ground randomly?
Config.MinimumDrunkPercentageForFalling = 25.0

--- How many percent chance is there to fall? in %
Config.ChanceForFalling = 60.0

--- How much drunk player has to be for hearing echo?
Config.MinimumDrunkPercentageForEcho = 50.0

--- Maximum drunk level? if player hits this value he will fall to the ground
--- and be unconscious
Config.MaximumDrunkPercentage = 85.0

--- Vehicle random action
--- All ID's can be found here.
--- https://docs.fivem.net/natives/?_0xC429DCEEB339E129
Config.VehicleRandomAction = {
    { action = 1, time = 1500 }, -- brake
    { action = 6, time = 1500 }, -- brake strong (handbrake?) until time ends
    { action = 9, time = 1500 }, -- weak acceleration
    { action = 23, time = 1500 }, -- accelerate fast
    { action = 24, time = 1500 }, -- brake
    { action = 31, time = 1500 }, -- accelerate + handbrake
    { action = 32, time = 1500 }, -- accelerate very strong
}

-- Drunk level enum (DO NOT CHANGE ANYTHING)
DrunkLevel = {
    NONE = 0,
    LITTLE = 1,
    MODERATELY = 2,
    HIGH = 3,
    MAXIMUM = 4,
}

-- Drunker types (DO NOT CHANGE ANYTHING)
DrunkerType = {
    LIGHT = 0,
    NORMAL = 1,
    HEAVY = 2,
}

-- Drinkable types (DO NOT CHANGE ANYTHING)
DrinkableTypes = {
    WHISKEY = 1,
    WINE = 2,
    BEER = 3,
}

-- how many percent the drinking stations will give?
DrinkableTypesAlcoholPercentage = {
    [DrinkableTypes.WHISKEY] = 5.0,
    [DrinkableTypes.WINE] = 3.0,
    [DrinkableTypes.BEER] = 2.0,
}

-- if you want to have smooth camera moving to focus on player when drinking from table.
Config.SmoothCameraToFocusPlayer = false

-- for some reason... Some interiors ID do not want to have forced interior ID where they should render...
-- and if you do they will be invisible so if you find any that has this weird behaviour just put them in ignore list
-- you can view the ID when you enable debug it will say "creating local object in interior ID"
Config.IgnoredInterios = {
    -- michael house ID
    [166401] = true,
    -- parking place
    [137729] = true,
}

-- configurable drinking stations
-- you can find the list in folder "alcoholStations"
Config.DrinkTable = {
    {
        -- how far away the camera will be from player ?
        -- If the camera is behind wall it will disable interior so use this to fix the camera.
        ForwardMeters = 1.1,
        RotationOffSet = vector3(-15, 0, 0),
        FieldOfView = 85.0,

        -- Type of drink
        DrinkableType = DrinkableTypes.WHISKEY,

        --  For some reason there are not always correct props with the bottle whiskey. List where you can remove those
        HideProps = {
            1480049515,
        },

        -- Offset of height
        OffsetHeight = -0.015,

        -- player start position
        Position = vec3(-1385.781, -623.109, 36.075),

        -- glass & bottle position 
        Bottle = vec3(-1385.781, -623.109, 36.075),
        Glass = vec3(-1385.781, -623.109, 36.075),

        BottleRotation = 99.109252929688,
        GlassRotation = 190.0,

        -- Must face to the drink
        PlayerRotation = 71.0,
    },
    {
        -- how far away the camera will be from player ?
        -- If the camera is behind wall it will disable interior so use this to fix the camera.
        ForwardMeters = 1.1,
        RotationOffSet = vector3(-15, 0, 0),
        FieldOfView = 85.0,

        -- Type of drink
        DrinkableType = DrinkableTypes.WHISKEY,

        --  For some reason there are not always correct props with the bottle whiskey. List where you can remove those
        HideProps = {
            1480049515,
        },

        -- Offset of height
        OffsetHeight = -0.015,

        -- player start position
        Position = vec3(-1379.489, -623.537, 36.112),

        -- glass & bottle position 
        Bottle = vec3(-1379.489, -623.537, 36.112),
        Glass = vec3(-1379.489, -623.537, 36.112),

        BottleRotation = -40.181,
        GlassRotation = 190.0,

        -- Must face to the drink
        PlayerRotation = 120.0,
    },

    {
        -- how far away the camera will be from player ?
        -- If the camera is behind wall it will disable interior so use this to fix the camera.
        ForwardMeters = 1.1,
        RotationOffSet = vector3(-15, 0, 0),
        FieldOfView = 85.0,

        -- Type of drink
        DrinkableType = DrinkableTypes.WHISKEY,

        --  For some reason there are not always correct props with the bottle whiskey. List where you can remove those
        HideProps = {
            1480049515,
        },

        -- Offset of height
        OffsetHeight = -0.015,

        -- player start position
        Position = vec3(-1379.403, -624.019, 36.100),

        -- glass & bottle position 
        Bottle = vec3(-1379.403, -624.019, 36.100),
        Glass = vec3(-1379.403, -624.019, 36.100),

        BottleRotation = 99.109252929688,
        GlassRotation = 190.0,

        -- Must face to the drink
        PlayerRotation = 118.68,
    },
    -- JGM
    {
        ForwardMeters = 1.3,
        RotationOffSet = vector3(-15, 0, 0),
        FieldOfView = 85.0,

        -- Type of drink
        DrinkableType = DrinkableTypes.WINE,

        HideProps = {
            GetHashKey("p_pour_wine_s"),
        },

        -- Offset of height
        OffsetHeight = -1.035,

        -- player start position
        Position = vector3(-1383.196, -626.785, 35.76),

        -- glass & bottle position 
        Bottle = vector3(-1383.196, -626.785, 35.76),
        Glass = vector3(-1383.196, -626.785, 35.76),

        BottleRotation = 0.0,
        GlassRotation = 260.00451660156,


        -- Must face to the drink
        PlayerRotation = 119.51,
    },
    {
        ForwardMeters = 1.3,
        RotationOffSet = vector3(-15, 0, 0),
        FieldOfView = 85.0,

        -- Type of drink
        DrinkableType = DrinkableTypes.WINE,

        HideProps = {
            GetHashKey("p_pour_wine_s"),
        },

        -- Offset of height
        OffsetHeight = -1.035,

        -- player start position
        Position = vector3(-1384.528, -624.677, 35.921),

        -- glass & bottle position 
        Bottle = vector3(-1384.528, -624.677, 35.91),
        Glass = vector3(-1384.528, -624.677, 35.91),

        BottleRotation = 0.0,
        GlassRotation = 260.00451660156,


        -- Must face to the drink
        PlayerRotation = 119.51,
    },
}
-- settings for some effects
Config.SettingsForEffects = {
    Vomit = {
        MinimumLevel = DrunkLevel.HIGH,
        ChanceToTrigger = 20, -- 20 = 20%
        IntervalTimer = 30000,
    },
    RandomShoot = {
        MinimumLevel = DrunkLevel.HIGH,
        ChanceToTrigger = 30, -- 30 = 30%
        IntervalTimer = 30000,
    },
}

--- Player shake camera intensity for each drunk level
DrunkCameraIntensity = {
    [DrunkLevel.LITTLE] = 0.1,
    [DrunkLevel.MODERATELY] = 0.3,
    [DrunkLevel.HIGH] = 0.6,
    [DrunkLevel.MAXIMUM] = 1.0,
}

--- Player camera effect intesity level
DrunkEffectIntensity = {
    [DrunkLevel.LITTLE] = 0.1,
    [DrunkLevel.MODERATELY] = 0.45,
    [DrunkLevel.HIGH] = 0.8,
    [DrunkLevel.MAXIMUM] = 1.0,
}

--- Player walking style list for drunk levels
DrunkWalkList = {
    [DrunkLevel.MODERATELY] = "move_m@drunk@slightlydrunk",
    [DrunkLevel.HIGH] = "move_m@drunk@moderatedrunk",
    [DrunkLevel.MAXIMUM] = "move_m@drunk@verydrunk",
}
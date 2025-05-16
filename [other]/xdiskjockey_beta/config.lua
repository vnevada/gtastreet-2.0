Config = {}

Config.Debug = false

Config.Framework = {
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

    -- will not detect any supported framework if on true.
    DisableDetection = false,
}

-- this is domain name so allow anything that you would like to be allowed
Config.WhitelistedURL = {
    "youtube",
    "youtu",
    "discordapp",
}

-- if there is any error this will help us to know from where does the error come from
Config.GeneralDebug = false

-- can be left on nil value it will automatically detect your database.
-- but just in case you had more than one mysql framework on your server
-- you will need to choose the type manually

-- 0 = oxmysql
-- 1 = ghmattimysql
-- 2 = mysql-async
Config.MysqlType = nil

-- using ox inv?
Config.ox_inv = false

-- using codem-inv?
Config.codem_inventory = false

-- item called
Config.ItemName = "mixer"

-- if using standalone how many mixers player will be allowed to have / place
Config.MixerInventoryCount = 1

-- Key to open menu
Config.KeyToOpen = "E"

-- Locale for script
Config.Locale = "en"

-- default start volume
Config.DefaultMixerVolume = 0.5

-- mixer object player place on ground
Config.MixerPlaceObject = "sf_prop_sf_dj_desk_02a"

-- the red marker above the mixer player can spawn offset
Config.MarkerOffsetForObject = vector3(0.0, 0.0, 1.0)

-- the teleport player behind/infront depends if you have changed the mixer place object offset
Config.MixerObjectOffsetTeleport = vector3(0.0, -0.75, 1.0)

-- if you have changed the object in "MixerPlaceObject" the rotation of player might be wrong here just edit
-- the number to greater/lower to rotate the player to correct way
Config.OffsetHeadingForObjectTeleport = 0.0

-- personal mixer distance playing
Config.PersonalMixerDistance = 20.0

-- how close player have to be in order to see the object player spawned via item / command
Config.PersonalMixerObjectDistance = 30.0

-- idle animation
Config.AnimDictMixerIdle = "anim@amb@nightclub@djs@dixon@"
Config.AnimClipMixerIdle = "dixn_dance_cntr_open_dix"

-- DJ mixer list
Config.MixerList = {
    ["Bahama Mamas"] = {
        mixer = {
            {
                pos = vec3(-1391.193, -605.044, 31.518),
                distance = 5,

                -- this will teleport player infront of the mixer so he stands correctly
                teleportPlayer = {
                    pos = vector3(-1391.193, -605.044, 31.518),
                    heading = 356.735,

                    animDict = Config.AnimDictMixerIdle,
                    animClip = Config.AnimClipMixerIdle,
                },
            },
        },
        speaker = {
            {
                pos = vec3(-1391.193, -605.044, 31.518),
                distance = 30.0,
            },
        },

        -- if you want to hear muffled sound if outside interior then set the interior ID here
        -- you can check what interior ID you're in by enabling "Config.InteriorDebug" in this very config.lua
        interiorIdentifier = {
            [168961] = true
        },

        -- if you do not wish to have muffled sound effect then just uncomment this below.
        --interiorIdentifier = nil,

        -- max value is 1.0
        -- 1.0 = 100% volume
        defaultVolume = 1.5,
        --jobs = {"police","other job"}, -- if left nil everyone will be able to open it

        -- if this is set to true it will not try to disable music around you from in-game world
        skipEmitterForThis = false,
    },

    -- cfx-gabz-bahama
    --[[
    ["Bahama Mamas"] = {
        mixer = {
            {
                pos = vec3(-1376.87, -607.71, 31.32),
                distance = 5,

                -- this will teleport player infront of the mixer so he stands correctly
                teleportPlayer = {
                    pos = vec3(-1376.87, -607.71, 31.32),
                    heading = 126.27,

                    animDict = Config.AnimDictMixerIdle,
                    animClip = Config.AnimClipMixerIdle,
                },
            },
        },
        speaker = {
            {
                pos = vec3(-1390.41, -616.69, 31.32),
                distance = 30.0,
            },
        },

        -- if you want to hear muffled sound if outside interior then set the interior ID here
        -- you can check what interior ID you're in by enabling "Config.InteriorDebug" in this very config.lua
        interiorIdentifier = {
            [121090] = true
        },

        -- if you do not wish to have muffled sound effect then just uncomment this below.
        --interiorIdentifier = nil,

        -- max value is 1.0
        -- 1.0 = 100% volume
        defaultVolume = 0.5,
        --jobs = {"police","other job"}, -- if left nil everyone will be able to open it

        -- if this is set to true it will not try to disable music around you from in-game world
        skipEmitterForThis = false,
    },
    --]]
}

Config.SpawnMixerTable = {
    {
        model = "sf_prop_sf_dj_desk_02a",
        pos = vector3(683.8, 570.87, 129.46),
        heading = 161.39,
        renderDistance = 100.0,
    },

    {
        model = "sf_prop_sf_dj_desk_02a",
        pos = vector3(199.58, 1165.72, 226.01),
        heading = 105.42,
        renderDistance = 100.0,
    },

    {
        model = 1945457558,
        pos = vector3(-552.31, 278.56, 81.18),
        heading = -95.0,
        renderDistance = 100.0,
    },
}


-- This will disable all teleport markers on map (from this resource)
Config.EnableTeleportMarker = true

Config.TeleportMarker = {
    {
        entrance = {
            markerPosition = vector3(-577.01, 239.84, 81.8),

            markerStyle = {
                style = 27,
                rotation = true,
                faceCamera = false,

                scale = vector3(2, 2, 1),
                color = { r = 255, g = 255, b = 255, a = 125 },

                keysToOpen = { 38 },
            },

            destination = vector3(-1569.4, -3016.94, -74.41),
            heading = 358.87,
        },

        exit = {
            markerPosition = vector3(-1569.43, -3016.83, -75.3),

            markerStyle = {
                style = 27,
                rotation = true,
                faceCamera = false,

                scale = vector3(1, 1, 1),
                color = { r = 255, g = 255, b = 255, a = 125 },

                keysToOpen = { 38 },
            },

            destination = vector3(-577.01, 239.84, 82.65),
            heading = 352.87,
        },
    },
}

-- this will disable all blips on map (from this resource)
Config.EnableBlipsOnMap = true

Config.BlipList = {
    {
        Position = vector3(-1389.468, -605.335, 31.518),
        Sprite = 614,
        Options = {
            name = "Business: Bar/Club",
            type = 4,
            scale = 1.0,
            shortRange = true,
        },
    },
}

-- see in worldeffects/config/*.lua
Config.WorldEffects = {}

SoundsEffects = {
    {
        Name = "Countdown from 10 to 0 and hyping on end",
        URL = "https://www.youtube.com/watch?v=iwYDfyCABAc",
    },

    {
        Name = "Count down from 5 to 1 and hyping on end",
        URL = "https://www.youtube.com/watch?v=LZyIgCOeLLU",
    },
}

-- How much ofter the player position is updated ?
Config.RefreshTime = 300

-- how much close player has to be to the sound before starting updating position ?
Config.distanceBeforeUpdatingPos = 40

-- lowpass intensity the lower the number is the more hard it will be to hear the sound
-- like it is far away behind door
-- the higher the number will be the opposite will happen
Config.LowpassIntensity = 500

-- Message list
Config.Messages = {
    ["streamer_on"] = "Streamer mode is on. From now you will not hear any music/sound.",
    ["streamer_off"] = "Streamer mode is off. From now you will be able to listen to music that players might play.",
}

-- if set true you will see on your screen in what interior ID you're in
Config.InteriorDebug = false

-------------------------
-------------------------
-------------------------
-- if you're going to use external xsound alot of effects wont work from xdiskjockey_beta so I dont recommend switching anything to true from below.
-------------------------
-------------------------
-------------------------
-- external xsound?
Config.UseExternalxSound = false

-- if you want to use high_3dsounds
Config.UseHighSound = false

-- if you want to use mx-surround
Config.MXSurround = false

-- name of the lib
Config.xSoundName = "xsound"

if Config.MXSurround then
    Config.UseExternalxSound = true
    Config.xSoundName = "mx-surround"
end

if Config.UseHighSound then
    Config.xSoundName = "high_3dsounds"
    Config.UseExternalxSound = true
end
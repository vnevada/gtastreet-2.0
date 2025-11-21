Config = {}

Config.Keybinds = {
    placeBag = 73,--Keybind to place the bag on the ground
}

Config.PedRenderDistance = 20--The distance required to be to a gruppe 6 ped to be able to see it
Config.BagRenderDistance = 20--The distance required to be to a gruppe 6 vehicle to be able to see the bags inside of the vehicle
Config.JobXPQuitPenalty = 500--How much to remove rank XP points from group leader for not finishing the job, to disable this option set it to false
Config.GroupMemberLimit = 10 --How many players can be in a single group, to disable this option set it to false
Config.ApplyOutfit = true--Apply configured job uniform to player when he starts the work?
Config.TabletCommand = false--Tablet open command or just set it to false, example: Config.TabletCommand = 'tablet'
Config.RequiredJob = 'gruppesechs'--Required job to access the gruppe6 job, Config.RequiredJob = "your job name here"
Config.TabletItem = 'gruppe6_tablet'--If you want to disable this set it to Config.TabletItem = false

Config.JobTextUI = {
    enabled = true, --Enable the job text UI?
    position = 'middle-right', --Position of the text UI 
}


Config.Dispatch = {
    enabled = true, --Send alert to police
    dispatch_code = '10-90', -- Dispatch code added to the message.
    message = 'Bank truck robbery in progress', -- Dispatch message.
    color = 1, -- Blip Color, more info: https://docs.fivem.net/docs/game-references/blips/#blip-colors
    sprite = 229, -- Blip Sprite, more info: https://docs.fivem.net/docs/game-references/blips/#blips
    scale = 1.5, -- Blip Scale
    time = 500, -- Blip Seconds Visible in seconds.
    delay = 5, -- Dispatch delay after first interaction in seconds.
    police_jobs = { 'leo', 'police' }
}

Config.Robbery = {
    enabled = true,--Enable bank vehicle robbery?
    requiredWeapon = true,--Should the player have a weapon to start the robbery?
    robberyTime = 5000,--How long does the robbery take in ms?
    callPoliceChance = 50,--Chance to call police during robbery, 0-100%
    rewards = {
        type = 'item', --item, money,
        name  = 'dirty_money',--item or account name
        amount = { min = 5, max = 10 }--Amount you get per bag/crate in the vehicle
    }
}

Config.Blips = {
    center = {
        disable = false,--Disable this blip?
        sprite = 374,--Blip icon id
        color = 11,--Blip color id
        scale = 1.0,--Blip scale
        label = "Gruppe 6 headquarters",--Blip label
        radius = {
            enabled = false,--If radius is enabled, players will have to find the point in that radius, otherwise it will add a blip directly on the point
            sprite = 9,--Radius id
            color = 18,--Radius color id
            offsets = math.random(-170.0, 170.0),--Radius offset,
            radius = 250--Radius size,
        }
    },

    deliver = {
        disable = false,--Disable this blip?
        sprite = 374,--Blip icon id
        color = 11,--Blip color id
        scale = 1.0,--Blip scale
        label = "Deliver location",--Blip label
        route = true,
        radius = {
            enabled = false,--If radius is enabled, players will have to find the car in that radius, otherwise it will add a blip directly on the car
            sprite = 9,--Radius id
            color = 18,--Radius color id
            offsets = math.random(-170.0, 170.0),--Radius offset,
            radius = 250--Radius size,
        }
    },

    pickup = {
        disable = false,--Disable this blip?
        sprite = 374,--Blip icon id
        color = 11,--Blip color id
        scale = 1.0,--Blip scale
        label = "Pick up location",--Blip label
        route = true,
        radius = {
            enabled = false,--If radius is enabled, players will have to find the car in that radius, otherwise it will add a blip directly on the car
            sprite = 9,--Radius id
            color = 18,--Radius color id
            offsets = math.random(-170.0, 170.0),--Radius offset,
            radius = 250--Radius size,
        }
    },

    returnVehicle = {
        disable = false,--Disable this blip?
        sprite = 473,--Blip icon id
        color = 1,--Blip color id
        scale = 1.0,--Blip scale
        label = "Vehicle return point",--Blip label
        route = true,
        radius = {
            enabled = false,--If radius is enabled, players will have to find the car in that radius, otherwise it will add a blip directly on the car
            sprite = 9,--Radius id
            color = 18,--Radius color id
            offsets = math.random(-170.0, 170.0),--Radius offset,
            radius = 250--Radius size,
        }
    },
}

Config.Center = {
    Ped = {
        model = 'cs_casey',--Dealers ped model, model names can be found @ https://docs.fivem.net/docs/game-references/ped-models/
        pos = vector3(-602.19, -723.97, 36.29),--Dealers positions
        heading = 352.48,--Dealers heading
        animation = {--This controls dealer animation, if you don't want this, make it to: animation = false
            --Supported anim data format:
                -- anim = ''
                -- dict = ''
                -- scenario = ''
            --Examples:
                -- anim = 'missexile3'
                -- dict = 'ex03_dingy_search_case_base_michael'
            scenario = 'WORLD_HUMAN_CLIPBOARD'
        }
    },

    Territory = {
        pos = vector3(-589.68, -717.28, 36.28),
        radius = 50
    },

    Spawns = {
            { coords = vector3(-666.66, -743.44, 27.16), heading = 356.71 },
            { coords = vector3(-671.05, -743.02, 27.59), heading = 358.48 },
            { coords = vector3(-683.11, -742.98, 28.75), heading = 3.24 },
            { coords = vector3(-683.33, -733.79, 28.77), heading = 176.27 },
            { coords = vector3(-704.36, -743.62, 28.75), heading = 356.29 },
            { coords = vector3(-704.12, -733.72, 28.77), heading = 173.19 },

    },

    Return = vector3(-681.56, -738.87, 28.61)
}

Config.Ranks = {--Don't touch this
    Levels = {--Don't touch this
        [1] = {--Rank level id
            minXP = 0,--minimum needed xp to unlock this level
            job = 'atm'--When a player reaches this rank level he unlocks this job type
        },
        [2] = {--Rank level id
            minXP = 500000,--minimum needed xp to unlock this level
            job = 'bank'--When a player reaches this rank level he unlocks this job type
        },
        [8] = {--Rank level id
            minXP = 1000000,--minimum needed xp to unlock this level
            job = 'vault'--When a player reaches this rank level he unlocks this job type
        }
    }
}

Config.Outfits = {
    [`mp_m_freemode_01`] = {
        tshirt_1 = 58,
        tshirt_2 = 0,
        arms     = 37,
        torso_1  = 26,
        torso_2  = 1,
        pants_1  = 33,
        pants_2  = 0,
        shoes_1 = 24,
        shoes_2 = 0,
        chain_1 = 0,
        chain_2 = 0,
        glasses_1 = 0,
        glasses_2 = 0,
        ears_1 = 0,
        ears_2 = 0,
        vest_1 = 0,
        vest_2 = 0
    },
    [`mp_f_freemode_01`] = {
        tshirt_1 = 14,
        tshirt_2 = 0,
        arms     = 15,
        torso_1  = 173,
        torso_2  = 0,
        pants_1  = 78,
        pants_2  = 2,
        shoes_1 = 77,
        shoes_2 = 0,
        chain_1 = 0,
        chain_2 = 0,
        glasses_1 = 0,
        glasses_2 = 0,
        ears_1 = 0,
        ears_2 = 0,
        vest_1 = 0,
        vest_2 = 0
    },
}
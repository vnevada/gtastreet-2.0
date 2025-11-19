Config = {}

Config.DumpsterRenderDistance = 30 --The render distance in which the dumpsters are visible to players
Config.GroupMemberLimit = 4 --How many players can be in a single group, to disable this option set it to false
Config.ApplyOutfit = true --When starting a job apply job clothes to players
Config.RequiredJob = 'electricity' --Required job to access the electrician job, Config.RequiredJob = "you job name here"
Config.JobTaskMarkers = true--Enable/disable job task markers, if you want to disable this, set it to false
Config.TabletCommand = false--Tablet open command or just set it to false, example: Config.TabletCommand = 'tablet'
Config.TabletItem = 'electrician_tablet'--If you want to disable this set it to Config.TabletItem = false

Config.JobTextUI = {
    enabled = true, --Enable the job text UI?
    position = 'middle-right', --Position of the text UI 
}

Config.Blips = {
    center = {
        disable = false,--Disable this blip?
        sprite = 354,--Blip icon id
        color = 5,--Blip color id
        scale = 1.0,--Blip scale
        label = "Job Dien",--Blip label
    },

    workZone = {
        disable = false,--Disable this blip?
        sprite = 354,--Blip icon id
        color = 46,--Blip color id
        scale = 1.0,--Blip scale
        label = "Work zone radius",--Blip label
        radius = {
            enabled = true,--If radius is enabled, players will have to find the car in that radius, otherwise it will add a blip directly on the car
            sprite = 9,--Radius id
            color = 33,--Radius color id
            offsets = math.random(-170.0, 170.0),--Radius offset,
            radius = 250--Radius size,
        }
    },

    workTask = {
        disable = false,--Disable this blip?
        sprite = 544,--Blip icon id
        color = 1,--Blip color id
        scale = 1.0,--Blip scale
        label = "Electrical problem",--Blip label
    },

    returnVehicle = {
        disable = false,--Disable this blip?
        sprite = 473,--Blip icon id
        color = 1,--Blip color id
        scale = 1.0,--Blip scale
        route = true,
        label = "Vehicle return point",--Blip label
    },
}

Config.Center = {
    Ped = {
        model = 's_m_y_construct_01',--Dealers ped model, model names can be found @ https://docs.fivem.net/docs/game-references/ped-models/
        pos = vector3(-577.81, -716.06, 36.28),--Dealers positions
        heading = 94.27,--Dealers heading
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

    Vehicle = {
        model = 'nspeedo',
        livery = 10,
        mods = {
            --[mod id] = mod index
            [10] = 6,--Roof racks
        },
        extras = {
            --[extra id] = true/false
            -- [2] = true
        },
    },

    Spawns = {
        { pos = vector3(-578.68, -726.61, 26.73),  heading = 354.55 },
        { pos = vector3(-581.51, -726.82, 26.73),   heading = 2.72 },
        { pos = vector3(-586.83, -726.45, 26.73),  heading = 352.56 },
        { pos = vector3(-589.63, -726.50, 26.73),  heading = 1.42 },
        { pos = vector3(-594.92, -726.49, 26.73),  heading = 353.82 },
        { pos = vector3(-582.84, -720.21, 26.73),  heading = 84.98 },
    },

    Return = {--Vehicle return point
        pos = vector3(-586.22, -720.28, 26.73)
    },
}

Config.Outfits = {--Job outfits
    [`mp_m_freemode_01`] = {--Male
        tshirt_1 = 15,
        tshirt_2 = 0,
        arms     = 19,
        torso_1  = 22,
        torso_2  = 0,
        pants_1  = 90,
        pants_2  = 0,
        shoes_1 = 1,
        shoes_2 = 0,
        chain_1 = 0,
        chain_2 = 0,
        glasses_1 = 0,
        glasses_2 = 0,
        ears_1 = 0,
        ears_2 = 0,
    },
    [`mp_f_freemode_01`] = {--Female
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
    },
}
Config = {}--Don't touch this

Config.ApplyOutfit = false
Config.RequiredJob = false--Required job to access the delivery job, Config.RequiredJob = "you job name here"
Config.MailCollectingProgress = 5000--Progress bar when collecting mail
Config.RemovePenaltyXP = 200 --Remove rank XP from a player if he cancels a job
Config.MaxConcurrentStarts = 1 -- Maximum number of groups that can be starting jobs simultaneously
Config.GroupMemberLimit = 4 --How many players can be in a single group, to disable this option set it to false
Config.PedRenderDistance = 25--The distance required to be to a gruppe 6 ped to be able to see it
Config.DeletionTimeout = 20000--Time in milliseconds it takes to delete all tow job call entities like peds, mail boxes and etc.

Config.Markers = {
    enabled = true,--Enable markers?
    sprite = 0,--Marker sprite id
    move = true,--If true, the marker will move up and down
    size = vec3(0.5, 0.5, 0.5),--Marker size
    color = { r = 255, g = 255, b = 0, a = 250 }--Marker color in rgba format
}

Config.JobTextUI = {
    enabled = true, --Enable the job text UI?
    position = 'middle-right', --Position of the text UI 
}

Config.Blips = {
    deliver = {
        sprite = 280,--Blip icon id
        color = 21,--Blip color id
        scale = 1.0,--Blip scale
        label = "Khu vực giao hàng",--Blip label
        route = true,
        radius = {
            enabled = false,
            sprite = 9,--Radius id
            color = 18,--Radius color id
            offsets = math.random(-170.0, 170.0),--Radius offset,
            radius = 250--Radius size,
        }
    },
    pickup = {
        sprite = 568,--Blip icon id
        color = 21,--Blip color id
        scale = 1.0,--Blip scale
        label = "Khu vực nhận hàng",--Blip label
        route = true,
        radius = {
            enabled = false,
            sprite = 9,--Radius id
            color = 1,--Radius color id
            offsets = math.random(-170.0, 170.0),--Radius offset,
            radius = 250--Radius size,
        }
    },

    returnPoint = {
        disable = false,--Disable this blip?
        sprite = 473,--Blip icon id
        color = 1,--Blip color id
        scale = 1.0,--Blip scale
        route = true,
        label = "Trả xe về kho",--Blip label
        radius = {
            enabled = false,
            sprite = 9,--Radius id
            color = 1,--Radius color id
            offsets = math.random(-170.0, 170.0),--Radius offset,
            radius = 250--Radius size,
        }
    },

    vehicle = {
        disable = false,--Disable this blip?
        sprite = 326,--Blip icon id
        color = 2,--Blip color id
        scale = 1.0,--Blip scale
        route = false,
        label = "Xe giao hàng công ty",--Blip label
        radius = {
            enabled = false,
            sprite = 9,--Radius id
            color = 1,--Radius color id
            offsets = math.random(-170.0, 170.0),--Radius offset,
            radius = 250--Radius size,
        }
    },

    pallet = {
        disable = false,--Disable this blip?
        sprite = 478,--Blip icon id
        color = 2,--Blip color id
        scale = 1.0,--Blip scale
        route = false,
        label = "Packages",--Blip label
        radius = {
            enabled = false,
            sprite = 9,--Radius id
            color = 1,--Radius color id
            offsets = math.random(-170.0, 170.0),--Radius offset,
            radius = 250--Radius size,
        }
    },

    bag = {
        disable = false,--Disable this blip?
        sprite = 457,--Blip icon id
        color = 2,--Blip color id
        scale = 1.0,--Blip scale
        route = false,
        label = "Bag",--Blip label
        radius = {
            enabled = false,
            sprite = 9,--Radius id
            color = 1,--Radius color id
            offsets = math.random(-170.0, 170.0),--Radius offset,
            radius = 250--Radius size,
        }
    },
}

Config.Keybinds = {
    placePallet = 73,
    takeMail = 303,
    returnMail = 303,
}

Config.Center = {--Don't touch this
    Blip = {--Don't touch this 
        disable = false,--Disable this blip?
        sprite = 478,--Blip icon id
        color = 31,--Blip color id
        scale = 0.9,--Blip scale
    },

    Npc = {--Don't touch this 
        manager = {
            model = 's_m_m_ups_01',--Dealers ped model, model names can be found @ https://docs.fivem.net/docs/game-references/ped-models/
            pos = vector3(-424.06, -2789.73, 6.4),--Dealers positions
            heading = 318.68,--Dealers heading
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

        warehouse_manager = {--Don't touch this 
            model = 's_m_m_gardener_01',--Dealers ped model, model names can be found @ https://docs.fivem.net/docs/game-references/ped-models/
            pos = vector3(-439.47, -2796.06, 7.3),--Dealers positions
            heading = 46.43,--Dealers heading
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
        }
    },

    Spawns = {
        vehicle = {
            { pos = vector3(-445.52, -2790.08, 6.0),  heading = 44.35 },
            { pos = vector3(-450.58, -2794.5, 6.0),   heading = 48.52 },
            { pos = vector3(-455.62, -2798.35, 6.0),  heading = 43.95 },
            { pos = vector3(-459.38, -2803.29, 6.0),  heading = 47.37 },
            { pos = vector3(-464.3, -2807.36, 6.0),   heading = 48.98 },
            { pos = vector3(-468.32, -2812.75, 6.0),  heading = 45.98 },
            { pos = vector3(-478.3, -2820.9, 6.0),    heading = 46.92 },
            { pos = vector3(-482.63, -2825.11, 6.0),  heading = 45.58 },
            { pos = vector3(-486.98, -2829.82, 6.0),  heading = 47.66 },
        },

        package = {
            { pos = vector3(-439.43, -2787.75, 6.0), heading = 137.14 },
            { pos = vector3(-441.46, -2785.25, 6.0), heading = 131.58 },
            { pos = vector3(-438.61, -2782.29, 6.0), heading = 357.01 },
            { pos = vector3(-436.52, -2785.78, 6.0), heading = 223.18 },
        }
    },

    --Stock data for each package type 
    Stock = {
        -- stock type name = { label = label for the stock type, limit = the stock limit amount },

        mail = { label = 'Mail stock', limit = 100 },
        small = { label = 'Small package stock', limit = 80 },
        medium = { label = 'Medium package stock', limit = 70 },
        large = { label = 'Large package stock', limit = 60 },
    },
}

Config.Jobs = {--Don't touch this
    ['mailboy'] = {--job rank name
        name = 'mailboy',
        icon = "mailboy",
        label = 'Nhân viên phát thư',--job rank type label name 
        description = 'Giao thư và hóa đơn quanh khu dân cư. Phù hợp cho người mới vào công ty',
        stock = 'mail', --what type of stock inventory to use        
        multiplayer = true, --Mail boy is always singleplayer
        packages = {min = 6, max = 8 },--Packages amount
        stops = {min = 6, max = 8},--Delivery location amount
        level = 1,
        rewards = {
            account = 'bank', --Account to send money to, cash or bank
            perStop = 20, --How much is paid for one single successful pickup/delivery job
            groupMultiplier = false, --Multiply this number by the group count
            rankXp = 50 --Add rank xp after finished delivery
        },

        cargo = {
            package = {
                model = 'tr_prop_tr_bag_flipjam_01a',
                clothing = {
                    male = { id = 5, drawable = 82, texture = 1 },
                    female = { id = 5, drawable = 82, texture = 1 }
                },
            },
            pallet = false
        },
        vehicle = {--Don't touch this
            model = 'bmx',--Vehicle spawn name
            extras = {
                -- [extra id] = true or false, enabled?
            },
            livery = 1,--Livery id
            cargo = {
                areaSize = vec3(0.8, 3.0, 8.0),
                spacing = vec3(0.29, 0.29, 0.17),
                offsetPos = vec3(0.3, 3, -0.19),      
                trunkBones = false
            },
        }
    },
    ['small_value'] = {--job rank name
        name = 'small_value',
        icon = "packagedelivery",
        label = 'Nhân viên giao hàng nhỏ',--job rank type label name 
        description = 'Bạn sẽ lái xe và thu thập hoặc giao các gói hàng có giá trị nhỏ',
        stock = 'small', --what type of stock inventory to use
        multiplayer = true, --Is this job multiplayer? (true/false)
        packages = {min = 12, max = 20 },--Packages amount
        stops = {min = 12, max = 20},--Delivery location amount
        level = 2,
        rewards = {
            account = 'bank', --Account to send money to, cash or bank
            perStop = 80, --How much is paid for one single successful pickup/delivery job
            groupMultiplier = false, --Multiply this number by the group count
            rankXp = 70 --Add rank xp after finished delivery
        },

        cargo = {
            package = {
                model = 'smalldelivery_box',
                clothing = false,
                carrying = {
                    offset = vec3(0.025, -0.05, -0.10),
                    bone = 28422
                },
            },

            pallet = {
                model = 'prop_pallettruck_02',
                areaSize = vec3(1.3, 1.2, 30.0),
                spacing = vec3(0.29, 0.29, 0.17),
                offsetPos = vec3(0.6, 0.95, 0.33),
                carrying = {
                    offset = vec3(-0.075, 1.5, -1.0),
                    bone = "SKEL_Pelvis"
                },
            }
        },
        vehicle = {--Don't touch this
            model = 'jetburrito',--Vehicle spawn name
            extras = {
                -- [extra id] = true or false, enabled?
            },
            livery = 1,--Livery id
            cargo = {
                areaSize = vec3(0.8, 3.0, 8.0),
                spacing = vec3(0.29, 0.29, 0.17),
                offsetPos = vec3(0.3, 2, -0.19),      
                trunkBones = {
                    -- [door id, rage is 0 - 5] = bone name
                    [2] = 'seat_dside_r',
                    [3] = 'seat_pside_r'
                }
            },
        }
    },
    ['medium_value'] = {--job rank name
        name = "medium_value",
        icon = "mediumvalue",
        label = 'Nhân viên giao hàng trung bình',--job rank type label name 
        description = 'Bạn sẽ lái xe và nhận hoặc giao các gói hàng có giá trị trung bình',
        stock = 'medium', --what type of stock inventory to use
        multiplayer = true, --Is this job multiplayer? (true/false)
        packages = {min = 15, max = 20 },--Packages amount
        stops = {min = 15, max = 20},
        level = 3,
        rewards = {
            account = 'bank', --Account to send money to, cash or bank
            perStop = 100, --How much is paid for one single successful pickup/delivery job
            groupMultiplier = false, --Multiply this number by the group count
            rankXp = 80 --Add rank xp after finished delivery
        },

        cargo = {
            package = {
                model = 'mediumdelivery_box',            
                clothing = false,
                carrying = {
                    offset = vec3(0.025, -0.05, -0.10),
                    bone = 28422
                },
            },

            pallet = {
                model = 'prop_pallettruck_02',
                areaSize = vec3(1.3, 1.0, 30.0),
                spacing = vec3(0.45, 0.40, 0.35),
                offsetPos = vec3(0.6, 0.8, 0.43),
                carrying = {
                    offset = vec3(-0.075, 1.5, -1.0),
                    bone = "SKEL_Pelvis"
                },
            }
        },
        vehicle = {--Don't touch this
            model = 'jetboxville',--Vehicle spawn name
            extras = {
                -- [extra id] = true or false, enabled?
            },
            livery = 1,--Livery id
            cargo = {
                areaSize = vec3(0.8, 3.0, 8.0),
                spacing = vec3(0.45, 0.40, 0.17),
                offsetPos = vec3(0.2, 3, -0.19),      
                trunkBones = {
                    -- [door id, rage is 0 - 5] = bone name
                    [2] = 'seat_dside_r',
                    [3] = 'seat_pside_r'
                }
            },
        }
    },
    ['high_value'] = {--job rank name
        name = "high_value",
        icon = "businessdeliveries",
        label = 'Nhân viên vận chuyển cao cấp',--job rank type label name 
        description = 'Bạn sẽ lái xe và nhận hoặc giao các gói hàng có giá trị cao',
        stock = 'large', --what type of stock inventory to use
        multiplayer = true, --Is this job multiplayer? (true/false)
        packages = {min = 15, max = 20 },--Packages amount
        stops = {min = 15, max = 20},
        level = 4,
        rewards = {
            account = 'bank', --Account to send money to, cash or bank
            perStop = 150, --How much is paid for one single successful pickup/delivery job
            groupMultiplier = false, --Multiply this number by the group count
            rankXp = 120 --Add rank xp after finished delivery
        },

        cargo = {
            package = {
                model = 'largedelivery_box2',         
                clothing = false,
                carrying = {
                    offset = vec3(0.025, -0.05, -0.10),
                    bone = 28422
                },
            },

            pallet = {
                model = 'prop_pallettruck_02',
                areaSize = vec3(1.3, 1.3, 30.0),
                spacing = vec3(0.45, 0.5, 0.70),
                offsetPos = vec3(0.6, 0.8, 0.20),
                carrying = {
                    offset = vec3(-0.075, 1.5, -1.0),
                    bone = "SKEL_Pelvis"
                },
            }
        },
        vehicle = {--Don't touch this
            model = 'jetmule',--Vehicle spawn name
            extras = {
                -- [extra id] = true or false, enabled?
            },
            livery = 1,--Livery id
            cargo = {
                areaSize = vec3(0.9, 3.0, 8.0),
                spacing = vec3(0.45, 0.5, 0.17),
                offsetPos = vec3(0.4, 3, -0.19),      
                trunkBones = {
                    -- [door id, rage is 0 - 5] = bone name
                    [2] = 'seat_dside_r',
                    [3] = 'seat_pside_r'
                }
            },
        }
    },   
}

Config.Ranks = {--Don't touch this
    Levels = {--Don't touch this
        [1] = {--Rank level id
            minXP = 0,--minimum needed xp to unlock this level
            job = 'mailboy'--When a player reaches this rank level he unlocks this job type
        },
        [2] = {--Rank level id
            minXP = 5000,--minimum needed xp to unlock this level
            job = 'small_value'--When a player reaches this rank level he unlocks this job type
        },
        [3] = {--Rank level id
            minXP = 20000,--minimum needed xp to unlock this level
            job = 'medium_value'--When a player reaches this rank level he unlocks this job type
        },
        [4] = {--Rank level id
            minXP = 40000,--minimum needed xp to unlock this level
            job = 'high_value'--When a player reaches this rank level he unlocks this job type
        },
    }
}

Config.Outfits = {
    [`mp_m_freemode_01`] = {
        tshirt_1 = 241,
        tshirt_2 = 0,
        arms     = 0,
        torso_1  = 15,
        torso_2  = 0,
        pants_1  = 8,
        pants_2  = 0,
        shoes_1 = 3,
        shoes_2 = 0,
        chain_1 = 0,
        chain_2 = 0,
        glasses_1 = 0,
        glasses_2 = 0,
        ears_1 = 0,
        ears_2 = 0,
    },
    [`mp_f_freemode_01`] = {
        tshirt_1 = 249,
        tshirt_2 = 0,
        arms     = 15,
        torso_1  = 173,
        torso_2  = 0,
        pants_1  = 47,
        pants_2  = 2,
        shoes_1 = 3,
        shoes_2 = 0,
        chain_1 = 0,
        chain_2 = 0,
        glasses_1 = 0,
        glasses_2 = 0,
        ears_1 = 0,
        ears_2 = 0,
    },
}
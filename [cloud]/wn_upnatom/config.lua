Config = {}
Config.Locale = 'en'

Config.Framework = "ESX" -- ESX or qbcore

Config.JobName = "upnatom" -- Name of the job for script
Config.EnableDebug = false -- Enable/Disable prints and showing box of ox_target 
Config.MoneyToPlayer = true -- Money to player or to society
Config.MoneyType = "money" -- Type of that player gets (money,bank)
Config.Inventory = "ox_inventory" -- ox_inventory, qb-inventory
Config.Target = "ox_target" -- ox_target, qb-target
Config.Notify = "ox_lib" -- ox_lib, qbcore or ESX


Config.EnableBossMenu = true
Config.BossMenu = vector3(81.2303, 297.5403, 110.0000)

Config.CashRegisters = {
    registerone = {
        name = "Register one",
        coords = vector3(89.1013, 288.7926, 110.209),
        radius = 0.3
    },
    registertwo = {
        name = "Register two",
        coords = vector3(89.6977, 287.5588, 110.209),
        radius = 0.3
    },
    registerthree = {
        name = "Register three",
        coords = vector3(90.2006, 286.4326, 110.209),
        radius = 0.3
    },
    registerfour = {
        name = "Register four",
        coords = vector3(94.4032, 284.4569, 109.6094),
        radius = 2
    },
}

Config.RestaurantMenu = {

    Base = {
        prop = "bzzz_prop_restaurant_menu_c",
        image = "https://cdn.discordapp.com/attachments/1096842238199341176/1198411261302558751/upnatom_menu.png?ex=65bece76&is=65ac5976&hm=53aa8797566f6e7bec4e7874ce72ae7a283e12716308cbfcd76cc5be7368e882&" -- Image in WEB folder if you want to change prices or smth
    },

    Menu = {
        menuone = {
            coords = vector4(88.803, 289.110, 110.127, -36.205),
            radius = 0.3,
        },
        menutwo = {
            coords = vector4(90.549, 285.349, 110.124, -96.867),
            radius = 0.3,
        },
    }
}

Config.EmployeeShop = {
    Ped = {
        { model = "mp_m_shopkeep_01", coords = vector4(-1320.9181, -594.8862, 27.5936, 315.3703), scenario = "WORLD_HUMAN_SMOKING" },
    },
}

Config.CloakroomCoords = vector3(84.1585, 293.7143, 110.2095)
Config.SkinMenu = "illenium-appearance" --  illeium for illenium-appearance, fivem-appearance for fivem-appearance and esx_skin for esx_skin
Config.Outfits = {
    [`mp_m_freemode_01`] = { -- Skin model
        {
            label = "Manager",
            outfitData = {
                tshirt_1 = 21,
                tshirt_2 = 0,
                arms     = 4,
                torso_1  = 4,
                torso_2  = 0,
                pants_1  = 24,
                pants_2  = 0,
                shoes_1 = 10,
                shoes_2 = 0,
            }
        },
        {
            label = "Employee",
            outfitData = {
                tshirt_1 = 15,
                tshirt_2 = 0,
                arms     = 0,
                torso_1  = 495,
                torso_2  = 10,
                pants_1  = 10,
                pants_2  = 0,
                shoes_1 = 7,
                shoes_2 = 0,
            }
        }
    },
    [`mp_f_freemode_01`] = { -- Skin model
        {
            label = "Manager",
            outfitData = {
                tshirt_1 = 14,
                tshirt_2 = 0,
                arms     = 15,
                torso_1  = 22,
                torso_2  = 1,
                pants_1  = 20,
                pants_2  = 1,
                shoes_1 = 20,
                shoes_2 = 4,
            }
        },
        {
            label = "Employee",
            outfitData = {
                tshirt_1 = 14,
                tshirt_2 = 0,
                arms     = 15,
                torso_1  = 173,
                torso_2  = 0,
                pants_1  = 78,
                pants_2  = 2,
                shoes_1 = 77,
                shoes_2 = 0,
            }
        }
    },
}

Config.Blips = {
    ShopBlip = { -- Need to be diffrent value every time !
        BlipCoords = vector3(81.0704, 297.2901, 110.2495), -- Blip coords
        Sprite = 76, -- Blip Icon
        Display = 4, -- Need to be 4 !
        Scale = 1.0, -- Size of blip
        Color = 1, -- Color
        Name = "Up-N-Atom" -- Blip name
    },
}

Config.JobBlips = {
    EmployeeShop = { -- Need to be diffrent value every time !
        BlipCoords = vector3(-1320.9181, -594.8862, 27.5936), -- Blip coords
        Sprite = 59, -- Blip Icon
        Display = 4, -- Need to be 4 !
        Scale = 1.0, -- Size of blip
        Color = 5, -- Color
        Name = "Up-N-Atom - Employee Shop" -- Blip name
    },
}

Config.ShopItems = {
    {
        Title = "Patty",
        Description = "Price: 50",
        Image = "https://cdn.discordapp.com/attachments/906936491740106794/1200499557952389161/buns.png?ex=65c66756&is=65b3f256&hm=980a36fcd015b6359c935640d7a3d909eff093db076c2b13b7e5bbbf41fd7a55&",
        Item = {
            { item = "buns", price = 50},
        },
    },

    {
        Title = "Bacon",
        Description = "Price: 25",
        Image = "https://cdn.discordapp.com/attachments/906936491740106794/1200500162263535766/bacon.png?ex=65c667e6&is=65b3f2e6&hm=89470b2013e34e354fd4f63384951dca1e7933ca821ea7c6010dfca9cdc53ac4&",
        Item = {
            { item = "bacon", price = 25},
        },
    },

    {
        Title = "Fish Fillet",
        Description = "Price: 30",
        Image = "https://cdn.discordapp.com/attachments/906936491740106794/1200500349887324170/fish_fillet.png?ex=65c66813&is=65b3f313&hm=6d8b72bf4a31e9c1f78d4373741db87cc4fd7ff21fbcb0584cbc85dd80a503bb&",
        Item = {
            { item = "fish_fillet", price = 30},
        },
    },

    {
        Title = "Fries Pack",
        Description = "Price: 30",
        Image = "https://cdn.discordapp.com/attachments/906936491740106794/1200500462542143570/fries_pack.png?ex=65c6682e&is=65b3f32e&hm=cb9cf7bf59c7f31e6247d701aa572354e35e430aafa3428b6ec5dc1b832711de&",
        Item = {
            { item = "fries_pack", price = 30},
        },
    },

    {
        Title = "Nugets Pack",
        Description = "Price: 250",
        Image = "https://cdn.discordapp.com/attachments/906936491740106794/1200500540476497990/nugets_pack.png?ex=65c66841&is=65b3f341&hm=a5c758924719ad045ddd2f7df38bc7a92ad24656be82ab7d043b09f60913c4d1&",
        Item = {
            { item = "nugets_pack", price = 250},
        },
    },

    {
        Title = "Cheese",
        Description = "Price: 250",
        Image = "https://cdn.discordapp.com/attachments/906936491740106794/1200500617370664960/cheese.png?ex=65c66853&is=65b3f353&hm=178e7f6d329b9baa9e2734a0a977ebbc9d127babd49f513f940dcd4d12fa504a&",
        Item = {
            { item = "cheese", price = 250},
        },
    },

    {
        Title = "Pickle",
        Description = "Price: 25",
        Image = "https://cdn.discordapp.com/attachments/906936491740106794/1200500680922767462/pickle.png?ex=65c66862&is=65b3f362&hm=1d0d7c6228d4a1b7622aa6a07950a15bec65709ddb727f26dcdb5bf85ec65330&",
        Item = {
            { item = "pickle", price = 25},
        },
    },

    {
        Title = "Onion",
        Description = "Price: 25",
        Image = "https://cdn.discordapp.com/attachments/906936491740106794/1200500754436333648/onion.png?ex=65c66874&is=65b3f374&hm=91c08fae6679fe6d0501a4933b9616d46313aeb995f5cf0509acee70317dc189&",
        Item = {
            { item = "onion", price = 25},
        },
    },

    {
        Title = "Meet",
        Description = "Price: 50",
        Image = "https://cdn.discordapp.com/attachments/906936491740106794/1200500797184675890/meet.png?ex=65c6687e&is=65b3f37e&hm=6e217a5616ba406d0273b8abbd80e19fd0fc720b0905bd40c95a9d3a896c312c&",
        Item = {
            { item = "meet", price = 50},
        },
    },

    {
        Title = "Tomato",
        Description = "Price: 25",
        Image = "https://cdn.discordapp.com/attachments/906936491740106794/1200500851324756071/tomato.png?ex=65c6688b&is=65b3f38b&hm=64d7f0ff493eb61cd6163354760a060cccd5739bee180b487b5239e3df940c3d&",
        Item = {
            { item = "tomato", price = 25},
        },
    },

    {
        Title = "Lettuce",
        Description = "Price: 25",
        Image = "https://cdn.discordapp.com/attachments/906936491740106794/1200500930831994880/lettuce.png?ex=65c6689e&is=65b3f39e&hm=12cf823a9d881e3c96be3d2f4a5501a62cf8fb60f2f2bb70ca59e7d897cf2860&",
        Item = {
            { item = "lettuce", price = 25},
        },
    },

    {
        Title = "Cup",
        Description = "Price: 5",
        Image = "https://cdn.discordapp.com/attachments/906936491740106794/1200503533405995008/upnatom_cup.png?ex=65c66b0a&is=65b3f60a&hm=e955fcc747048f5ee639b5a50c399a59eb74b6f935561462e31195b56978f2e1&",
        Item = {
            { item = "upnatom_cup", price = 5},
        },
    },
}

Config.Grill = {

    Base = {
        coords = vector3(93.8590, 291.8387, 110.2094),
        radius = 0.2,
        targetIcon = "fas fa-box",
        scenario = 'PROP_HUMAN_BBQ',
        anim = nil,
        clip = nil,
        duration = 5000,
    },

    Crafting = {
        {
            title = "Grill Bacon",
            description = "Make a krunčy bacon",
            progressbar = "Grilling bacon",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200500984284184737/baked_bacon.png?ex=65c668aa&is=65b3f3aa&hm=5c4afa59d5737fca30d6d15a7ab6689ad739acf9753b8e4be02dda431764469f&",
            duration = 1000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "bacon", amount = 1},
            },
            additems = { -- Items that will be given after craft is done
                {name = "baked_bacon", amount = 1},
            },
        },
        {
            title = "Grill Meet",
            description = "Do some juicy meet",
            progressbar = "Grilling meet",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200501064990986311/baked_meet.png?ex=65c668be&is=65b3f3be&hm=43e4108d6baf1192a97cc263d0e41bc31ab0c94b01b9f2554aed89830b8c164d&",
            duration = 5000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "meet", amount = 1},
            },
            additems = { -- Items that will be given after craft is done
                {name = "baked_meet", amount = 1},
            },
        },
    },
}

Config.Slicing = {

    Base = {
        coords = vector3(96.9690, 293.3385, 110.2094),
        radius = 0.2,
        targetIcon = "fas fa-box",
        scenario = nil,
        anim = 'mini@repair',
        clip = 'fixing_a_ped',
        duration = 5000,
    },

    Crafting = {
        {
            title = "Slice Tomato",
            description = "Slice a tomato",
            progressbar = "Slicing tomato",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200501133794361344/slice_tomato.png?ex=65c668ce&is=65b3f3ce&hm=c793142ea1d843fbc9c1a7f739c22d08b5dc9d83ed1a1449445519b5146e40f4&",
            duration = 1000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "tomato", amount = 1},
            },
            additems = { -- Items that will be given after craft is done
                {name = "slice_tomato", amount = 5},
            },
        },
        {
            title = "Slice Onion",
            description = "Slice a onion",
            progressbar = "Slicing onion",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200501155508277308/slice_onion.png?ex=65c668d3&is=65b3f3d3&hm=b06dbc40638344b0b65e03e92a4f7aef3e96e0c21b6db55dd603b6c84ddb3af0&",
            duration = 5000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "onion", amount = 1},
            },
            additems = { -- Items that will be given after craft is done
                {name = "slice_onion", amount = 5},
            },
        },
        {
            title = "Slice Lettuce",
            description = "Slice a lettuce",
            progressbar = "Slicing lettuce",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200501161531285585/slice_lettuse.png?ex=65c668d5&is=65b3f3d5&hm=92203d1c56ed710ed09dbc1651493b6fae21c54b9593c65471f16f9451a8981c&",
            duration = 5000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "lettuce", amount = 1},
            },
            additems = { -- Items that will be given after craft is done
                {name = "slice_lettuse", amount = 5},
            },
        },
        {
            title = "Slice Pickle",
            description = "Slice a pickle",
            progressbar = "Slicing pickle",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200501192304890076/slice_pickle.png?ex=65c668dc&is=65b3f3dc&hm=3141bdb2a39ed1b538159f81893ff998c8369a010019b8ba720577c71d3d8397&",
            duration = 5000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "pickle", amount = 1},
            },
            additems = { -- Items that will be given after craft is done
                {name = "slice_pickle", amount = 5},
            },
        },
    },
}

Config.Frying = {

    Base = {
        coords = vector3(93.1635, 292.1926, 110.2094),
        radius = 0.5,
        targetIcon = "fas fa-box",
        scenario = nil,
        anim = 'anim@amb@nightclub@peds@',
        clip = 'rcmme_amanda1_stand_loop_cop',
        duration = 5000,
    },

    Crafting = {
        {
            title = "Fry Onion Rings",
            description = "Make some real good rings",
            progressbar = "Frying onion rings",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200501493552402605/fried_onion.png?ex=65c66924&is=65b3f424&hm=c5474568106f67d7cf376fdeab46dd402a869e06a63a238987aa9a049ed9c58f&",
            duration = 1000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "onion", amount = 1},
            },
            additems = { -- Items that will be given after craft is done
                {name = "fried_onion", amount = 1},
            },
        },
        {
            title = "Fry Fries",
            description = "Make some real good fries",
            progressbar = "Frying fries",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200501616881713332/fried_fries.png?ex=65c66941&is=65b3f441&hm=b73ab2d32ee6a8ef4f9e2353433b95eabb71f5e85e174599f625a8afe43dc621&",
            duration = 5000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "fries_pack", amount = 1},
            },
            additems = { -- Items that will be given after craft is done
                {name = "fried_fries", amount = 20},
            },
        },
        {
            title = "Fry Nugets",
            description = "Fry juicy nugets",
            progressbar = "Frying nugets",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200501505879462023/fried_nugets.png?ex=65c66927&is=65b3f427&hm=e07a6b63e2c2fcb0517fd86efbbaeb9cbb013ead4228ec035416dc22d06a7a3e&",
            duration = 5000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "nugets_pack", amount = 1},
            },
            additems = { -- Items that will be given after craft is done
                {name = "fried_nugets", amount = 20},
            },
        },
        {
            title = "Fry Fish Fillet",
            description = "Well, I need to do it...",
            progressbar = "Frying fish fillet",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200501534568493066/fried_fillet.png?ex=65c6692e&is=65b3f42e&hm=1d708043145c761f9c1fe26c3625a98a54753558f5b7428845b56abe474f00d7&",
            duration = 5000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "fish_fillet", amount = 1},
            },
            additems = { -- Items that will be given after craft is done
                {name = "fried_fillet", amount = 1},
            },
        },
    },
}

Config.Packing = {
    
    Base = {
        coords = vector3(93.1406, 291.0171, 110.2094),
        radius = 0.5,
        targetIcon = "fas fa-box",
        scenario = nil,
        anim = 'mini@repair',
        clip = 'fixing_a_ped',
        duration = 5000,
    },

    Crafting = {
        {
            title = "Quantum Swine Supreme",
            description = "1x Patty, 1x Grilled Bacon, 1x Grilled Meet, 1x Slice Onion, 2x Slice Lettuse, 2x Clise Tomato, 2x Slice Pickle, 2x Cheese",
            progressbar = "Making a burger",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200502184190672946/quantum_swine_supreme.png?ex=65c669c8&is=65b3f4c8&hm=8557e48a782eabd3ad0db72426081ba533e1295b94eeab2dad317e371dc3a80a&",
            duration = 1000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "buns", amount = 1},
                {name = "baked_meet", amount = 1},
                {name = "baked_bacon", amount = 1},
                {name = "slice_onion", amount = 1},
                {name = "slice_lettuse", amount = 2},
                {name = "slice_tomato", amount = 2},
                {name = "slice_pickle", amount = 2},
                {name = "cheese", amount = 2},
            },
            additems = { -- Items that will be given after craft is done
                {name = "quantum_swine_supreme", amount = 1},
            },
        },
        {
            title = "Blend Classic",
            description = "1x Patty, 1x Grilled Meet, 2x Slice Onion, 2x Slice Lettuse",
            progressbar = "Making a burger",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200502471026557108/blend_classic.png?ex=65c66a0d&is=65b3f50d&hm=8df943ab5bc33b11d005ff1a7a8963d45575bd78f0f7a73490c3b5307f9d51e0&",
            duration = 1000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "buns", amount = 1},
                {name = "baked_meet", amount = 1},
                {name = "slice_onion", amount = 2},
                {name = "slice_lettuse", amount = 2},        
            },
            additems = { -- Items that will be given after craft is done
                {name = "blend_lassic", amount = 1},
            },
        },
        {
            title = "Galactic Crusher Deluxe",
            description = "2x Patty, 5x Grilled Bacon, 5x Grilled Meet, 5x Slice Onion, 5x Slice Lettuse, 10x Clise Tomato, 10x Slice Pickle, 10x Cheese",
            progressbar = "Making a burger",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200502524466180257/galactic_crusher_deluxe.png?ex=65c66a1a&is=65b3f51a&hm=c8214cd5ec434f02e5508e885ca865faf1aa297ac85677db3bc76f0a93b9e3f7&",
            duration = 1000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "buns", amount = 2},
                {name = "baked_meet", amount = 5},
                {name = "slice_onion", amount = 5},
                {name = "slice_lettuse", amount = 5},  
                {name = "baked_bacon", amount = 5},
                {name = "slice_tomato", amount = 10},
                {name = "slice_pickle", amount = 10},
                {name = "cheese", amount = 10},     
            },
            additems = { -- Items that will be given after craft is done
                {name = "galactic_crusher_deluxe", amount = 1},
            },
        },
        {
            title = "Fisherman's Catch",
            description = "1x Patty, 1x Fried Fillet, 2x Slice Lettuse, 2x Slice Tomato",
            progressbar = "Who would eat this ?",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200502854453039255/fishermans_catch.png?ex=65c66a68&is=65b3f568&hm=624ed8b99a48f02f33516655da41b9db1d740e768ec26781195538fc291cbff0&",
            duration = 1000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "buns", amount = 1},
                {name = "fried_fillet", amount = 1},
                {name = "slice_lettuse", amount = 2},
                {name = "slice_tomato", amount = 2},  
            },
            additems = { -- Items that will be given after craft is done
                {name = "fishermans_catch", amount = 1},
            },
        },
        {
            title = "Mega Atom Stack",
            description = "2x Patty, 2x Grilled Meet, 2x Slice Onion, 2x Slice Lettuse, 2x Clise Tomato, 2x Slice Pickle, 1x Cheese",
            progressbar = "Making a burger",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200502878515761282/mega_atom_stack.png?ex=65c66a6e&is=65b3f56e&hm=5570ac0fd2f45250f82b5f0ae3d33c18f75582232ae3b20454f568792c9c5915&",
            duration = 1000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "buns", amount = 1},
                {name = "baked_meet", amount = 2},
                {name = "slice_onion", amount = 2},
                {name = "slice_lettuse", amount = 2},  
                {name = "slice_tomato", amount = 2},
                {name = "slice_pickle", amount = 2},
                {name = "cheese", amount = 2},   
            },
            additems = { -- Items that will be given after craft is done
                {name = "mega_atom_stack", amount = 1},
            },
        },
        {
            title = "Onion Rings",
            description = "5x Onion Ring",
            progressbar = "Making a burger",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200503085076844554/onion_rings.png?ex=65c66a9f&is=65b3f59f&hm=0deb0a01aa28645c925c7915662cbcf43317f89154d2aa1d72bf8e5958df8f2b&",
            duration = 1000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "fried_onion", amount = 5},
            },
            additems = { -- Items that will be given after craft is done
                {name = "onion_rings", amount = 1},
            },
        },
        {
            title = "Small Fries",
            description = "5x Fries",
            progressbar = "Making small fries",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200503145533542530/sfries.png?ex=65c66aae&is=65b3f5ae&hm=bdacf3d055b41a1420f1f925f6afb479fe67b92e096c0d66ed4d03cc074ca319&",
            duration = 1000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "fried_fries", amount = 10},
            },
            additems = { -- Items that will be given after craft is done
                {name = "sfries", amount = 1},
            },
        },
        {
            title = "Bif Fries",
            description = "10x Fries",
            progressbar = "Making big fries",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200503198125916211/bfries.png?ex=65c66aba&is=65b3f5ba&hm=ae599a584db5248f90c8da1e2f3aef6741e039ded2bc144b8069ad947a2d1ace&",
            duration = 1000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "fried_fries", amount = 20},
            },
            additems = { -- Items that will be given after craft is done
                {name = "bfries", amount = 1},
            },
        },
        {
            title = "Nugget box",
            description = "10x Fried Nuggets",
            progressbar = "Making nuggets",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200503198125916211/bfries.png?ex=65c66aba&is=65b3f5ba&hm=ae599a584db5248f90c8da1e2f3aef6741e039ded2bc144b8069ad947a2d1ace&",
            duration = 1000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "fried_nugets", amount = 10},
            },
            additems = { -- Items that will be given after craft is done
                {name = "nuggets_box", amount = 1},
            },
        },
    },
}

Config.SlushMachine = {
    
    Base = {
        coords = vector3(92.3338, 287.7467, 110.7094),
        radius = 0.5,
        targetIcon = "fas fa-box",
        scenario = nil,
        anim = 'mini@repair',
        clip = 'fixing_a_ped',
        duration = 5000,
    },

    Crafting = {
        {
            title = "Blue Burst",
            description = "1x Cup",
            progressbar = "Making Slush",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200503333979422770/blueslush.png?ex=65c66adb&is=65b3f5db&hm=49924985515fc49444a7397f8f5d4716f0f854e2e17000a4dfe646777952bc76&",
            duration = 1000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "upnatom_cup", amount = 1},
            },
            additems = { -- Items that will be given after craft is done
                {name = "blueslush", amount = 1},
            },
        },
        {
            title = "Green Fizz",
            description = "1x Cup",
            progressbar = "Making Slush",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200503387528114226/greenlush.png?ex=65c66ae7&is=65b3f5e7&hm=a02c47420774d9aab7ab23dcf8eefc12f0811f935a25ad26bc43b8d2d945ac94&",
            duration = 1000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "upnatom_cup", amount = 1},
            },
            additems = { -- Items that will be given after craft is done
                {name = "greenslush", amount = 1},
            },
        },
        {
            title = "Yellow Splash",
            description = "1x Cup",
            progressbar = "Making Slush",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200503354250498110/yellowslush.png?ex=65c66adf&is=65b3f5df&hm=f965d8e3a31edd12569ee1e940b999ca14755cc9ef4b31f6d5f8a83a01a3ceff&",
            duration = 1000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "upnatom_cup", amount = 1},
            },
            additems = { -- Items that will be given after craft is done
                {name = "yellowslush", amount = 1},
            },
        },
    },
}

Config.Drinks = {
    
    Base = {
        coords = vector3(93.4792, 287.2223, 110.7094),
        radius = 0.5,
        targetIcon = "fas fa-box",
        scenario = nil,
        anim = 'mini@repair',
        clip = 'fixing_a_ped',
        duration = 5000,
    },

    Crafting = {
        {
            title = "Water",
            description = "1x Cup",
            progressbar = "Preparing",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200503605766139964/sprunk_cup.png?ex=65c66b1b&is=65b3f61b&hm=68a0431ac73cce92bc6cc282450e475e5ded3c10c6073ae2336fb03e8545d05a&",
            duration = 1000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "upnatom_cup", amount = 1},
            },
            additems = { -- Items that will be given after craft is done
                {name = "water_cup", amount = 1},
            },
        },
        {
            title = "Cola",
            description = "1x Cup",
            progressbar = "Preparing",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200503605766139964/sprunk_cup.png?ex=65c66b1b&is=65b3f61b&hm=68a0431ac73cce92bc6cc282450e475e5ded3c10c6073ae2336fb03e8545d05a&",
            duration = 1000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "upnatom_cup", amount = 1},
            },
            additems = { -- Items that will be given after craft is done
                {name = "cola_cup", amount = 1},
            },
        },
        {
            title = "Sprunk",
            description = "1x Cup",
            progressbar = "Preparing",
            image = "https://cdn.discordapp.com/attachments/906936491740106794/1200503605766139964/sprunk_cup.png?ex=65c66b1b&is=65b3f61b&hm=68a0431ac73cce92bc6cc282450e475e5ded3c10c6073ae2336fb03e8545d05a&",
            duration = 1000, -- duration to craft the item after action is complete.
            requireditems = { -- Items required to craft.
                {name = "upnatom_cup", amount = 1},
            },
            additems = { -- Items that will be given after craft is done
                {name = "sprunk_cup", amount = 1},
            },
        },
    },
}

--------- Stashes and tables ---------

Config.Stashes = {
    Stash = {
        name = "upnatom_stash",
        label = "Up-N-Atom Stash",
        TargetIcon = "fas fa-box",
        TargetLabel = "Stash",
        Slots = 20,
        Weight = 50000, -- 50 KG
        coords = vector3(88.6816, 291.9182, 110.2095),
        radius = 0.5,
        job = "upnatom"
    },

    Stash2 = {
        name = "upnatom_stash2",
        label = "Up-N-Atom Stash 2",
        TargetIcon = "fas fa-box",
        TargetLabel = "Stash",
        Slots = 20,
        Weight = 50000, -- 50 KG
        coords = vector3(89.5695, 294.3047, 110.2095),
        radius = 0.5,
        job = "upnatom"
    },

    Stash3 = {
        name = "upnatom_stash3",
        label = "Up-N-Atom Stash 3",
        TargetIcon = "fas fa-box",
        TargetLabel = "Stash",
        Slots = 20,
        Weight = 50000, -- 50 KG
        coords = vector3(91.5795, 288.7015, 110.5095),
        radius = 0.5,
        job = "upnatom"
    },

    Table1 = {
        name = "upnatomtable_1",
        label = "Table 1",
        TargetIcon = "fas fa-box",
        TargetLabel = "Table",
        Slots = 20,
        Weight = 50000, -- 50 KG
        coords = vector3(86.4516, 285.9545, 109.6994),
        radius = 0.3,
        job = nil
    },

    Table2 = {
        name = "upnatomtable_2",
        label = "Table 2",
        TargetIcon = "fas fa-box",
        TargetLabel = "Table",
        Slots = 20,
        Weight = 50000, -- 50 KG
        coords = vector3(87.2023, 284.3218, 109.6994),
        radius = 0.3,
        job = nil
    },

    Table3 = {
        name = "upnatomtable_3",
        label = "Table 3",
        TargetIcon = "fas fa-box",
        TargetLabel = "Table",
        Slots = 20,
        Weight = 50000, -- 50 KG
        coords = vector3(90.7260, 277.5681, 109.9994),
        radius = 0.3,
        job = nil
    },

    Table4 = {
        name = "upnatomtable_4",
        label = "Table 4",
        TargetIcon = "fas fa-box",
        TargetLabel = "Table",
        Slots = 20,
        Weight = 50000, -- 50 KG
        coords = vector3(89.9947, 275.5998, 109.9994),
        radius = 0.3,
        job = nil
    },

    Table5 = {
        name = "upnatomtable_5",
        label = "Table 5",
        TargetIcon = "fas fa-box",
        TargetLabel = "Table",
        Slots = 20,
        Weight = 50000, -- 50 KG
        coords = vector3(87.6138, 274.5070, 109.9994),
        radius = 0.3,
        job = nil
    },

    Table6 = {
        name = "upnatomtable_6",
        label = "Table 6",
        TargetIcon = "fas fa-box",
        TargetLabel = "Table",
        Slots = 20,
        Weight = 50000, -- 50 KG
        coords = vector3(85.5961, 275.0720, 109.9994),
        radius = 0.3,
        job = nil
    },

    Table7 = {
        name = "upnatomtable_7",
        label = "Table 7",
        TargetIcon = "fas fa-box",
        TargetLabel = "Table",
        Slots = 20,
        Weight = 50000, -- 50 KG
        coords = vector3(87.3738, 278.2565, 109.9994),
        radius = 0.3,
        job = nil
    },

    Table8 = {
        name = "upnatomtable_8",
        label = "Table 8",
        TargetIcon = "fas fa-box",
        TargetLabel = "Table",
        Slots = 20,
        Weight = 50000, -- 50 KG
        coords = vector3(84.5518, 282.9900, 109.9994),
        radius = 0.3,
        job = nil
    },

    Table9 = {
        name = "upnatomtable_9",
        label = "Table 9",
        TargetIcon = "fas fa-box",
        TargetLabel = "Table",
        Slots = 20,
        Weight = 50000, -- 50 KG
        coords = vector3(83.6943, 285.0243, 109.9994),
        radius = 0.3,
        job = nil
    },

    Table10 = {
        name = "upnatomtable_10",
        label = "Table 10",
        TargetIcon = "fas fa-box",
        TargetLabel = "Table",
        Slots = 20,
        Weight = 50000, -- 50 KG
        coords = vector3(82.3814, 292.3089, 109.9994),
        radius = 0.3,
        job = nil
    },

    Table11 = {
        name = "upnatomtable_11",
        label = "Table 11",
        TargetIcon = "fas fa-box",
        TargetLabel = "Table",
        Slots = 20,
        Weight = 50000, -- 50 KG
        coords = vector3(84.2966, 291.4845, 109.9994),
        radius = 0.3,
        job = nil
    },

    Table12 = {
        name = "upnatomtable_12",
        label = "Table 12",
        TargetIcon = "fas fa-box",
        TargetLabel = "Table",
        Slots = 20,
        Weight = 50000, -- 50 KG
        coords = vector3(86.2738, 290.7809, 109.9994),
        radius = 0.3,
        job = nil
    },

    Tray1 = {
        name = "upnatomtray_1",
        label = "Tray 1",
        TargetIcon = "fas fa-box",
        TargetLabel = "Tray",
        Slots = 20,
        Weight = 50000, -- 50 KG
        coords = vector3(89.1917, 288.1156, 110.1300),
        radius = 0.3,
        job = nil
    },

    Tray2 = {
        name = "upnatomtray_2",
        label = "Tray 2",
        TargetIcon = "fas fa-box",
        TargetLabel = "Tray",
        Slots = 20,
        Weight = 50000, -- 50 KG
        coords = vector3(89.7545, 286.8954, 110.1300),
        radius = 0.3,
        job = nil
    },

    Tray3 = {
        name = "upnatomtray_3",
        label = "Tray 3",
        TargetIcon = "fas fa-box",
        TargetLabel = "Tray",
        Slots = 20,
        Weight = 50000, -- 50 KG
        coords = vector3(90.1535, 285.8441, 110.1300),
        radius = 0.3,
        job = nil
    },
}

--------- Selling ---------

Config.PedModel = {
    'a_f_m_beach_01',
    'a_f_m_fatcult_01',
    'a_f_m_soucent_01',
    'a_f_y_beach_01',
    'a_f_y_business_01',
    'a_f_y_eastsa_03',
    'a_f_y_yoga_01',
    'a_m_m_afriamer_01',
    'a_m_m_beach_01',
    'a_m_m_business_01',
    'a_m_m_prolhost_01',
    'a_m_m_soucent_01',
    'a_m_m_tennis_01',
    'a_m_m_tranvest_01',
    'a_m_y_beachvesp_01',
}

Config.CarModel = {
    'asbo',
    'cheburek',
    'vigero',
    'kanjo',
    'tailgater2',
    'superd',
    'primo2',
    'rebla',
    'xls',
    'seminole',
    'windsor',
    'chino2',
    'coquette3',
    'deviant',
    'faction3',
    'vamos',
    'voodoo',
    'jester3',
    'mamba',
    'buffalo2',
    'comet2',
    'comet5',
    'drafter',
    'elegy2',
    'adder',
    'nero',
    'nero2',
    't20',
    'turismor',
    'akuma',
    'brawler',
    'kalahari',
}

Config.SellStuff = {
    bfries = {
        Title = "Big Fries",
        ItemPrice = {
            { item = "bfries", price = 50, min = 2, max = 5 },
        }
    },

    sfries = {
        Title = "Small Fries",
        ItemPrice = {
            { item = "sfries", price = 25, min = 2, max = 5 },
        }
    },

    blend_classic = {
        Title = "Blend Classic",
        ItemPrice = {
            { item = "blend_classic", price = 125, min = 1, max = 5 },
        }
    },

    fishermans_catch = {
        Title = "Fisherman´s Catch",
        ItemPrice = {
            { item = "fishermans_catch", price = 170, min = 1, max = 5 },
        }
    },

    galactic_crusher_deluxe = {
        Title = "Galactic Crusher Deluxe",
        ItemPrice = {
            { item = "galactic_crusher_deluxe", price = 300, min = 2, max = 5 },
        }
    },

    mega_atom_stack = {
        Title = "Mega Atom Stack",
        ItemPrice = {
            { item = "mega_atom_stack", price = 200, min = 2, max = 5 },
        }
    },

    onion_rings = {
        Title = "Onion Rings",
        ItemPrice = {
            { item = "onion_rings", price = 75, min = 2, max = 5 },
        }
    },

    quantum_swine_supreme = {
        Title = "Quantum Swine Supreme",
        ItemPrice = {
            { item = "quantum_swine_supreme", price = 250, min = 2, max = 5 },
        }
    },
}

Config.Food = {
    blend_classic = { -- Item name
       
        Remove = true, -- Remove item
        RemoveItem = "blend_classic", -- Remove Item name
        RemoveItemCount = 1, -- Remove Item Count
        Text = "Eating...",
        Duration = 5000,
        Status = { status = "hunger", add = 500000 },
        Animation = {
            Emote = {
                Enabled = true,
                Anim = {
                    Dict = 'mp_player_inteat@burger',
                    Clip = 'mp_player_int_eat_burger'
                },
                Prop = {
                    Model = 'prop_cs_burger_01',
                    Bone = 18905,
                    Pos = vec3(0.11, 0.04, 0.03),
                    Rot = vec3(0.0, 0.0, 0.0)
                },
            },
            Scenario = {
                Enabled = false,
                Anim = {
                    Scenario = "WORLD_HUMAN_SMOKING_POT"
                },
            },
        }
    },
    fishermans_catch = { -- Item name
       
        Remove = true, -- Remove item
        RemoveItem = "fishermans_catch", -- Remove Item name
        RemoveItemCount = 1, -- Remove Item Count
        Text = "Eating...",
        Duration = 5000,
        Status = { status = "hunger", add = 200000 },
        Animation = {
            Emote = {
                Enabled = true,
                Anim = {
                    Dict = 'mp_player_inteat@burger',
                    Clip = 'mp_player_int_eat_burger'
                },
                Prop = {
                    Model = 'prop_cs_burger_01',
                    Bone = 18905,
                    Pos = vec3(0.11, 0.04, 0.03),
                    Rot = vec3(0.0, 0.0, 0.0)
                },
            },
            Scenario = {
                Enabled = false,
                Anim = {
                    Scenario = "WORLD_HUMAN_SMOKING_POT"
                },
            },
        }
    },
    galactic_crusher_deluxe = { -- Item name
       
        Remove = true, -- Remove item
        RemoveItem = "galactic_crusher_deluxe", -- Remove Item name
        RemoveItemCount = 1, -- Remove Item Count
        Text = "Eating...",
        Duration = 5000,
        Status = { status = "hunger", add = 380000 },
        Animation = {
            Emote = {
                Enabled = true,
                Anim = {
                    Dict = 'mp_player_inteat@burger',
                    Clip = 'mp_player_int_eat_burger'
                },
                Prop = {
                    Model = 'prop_cs_burger_01',
                    Bone = 18905,
                    Pos = vec3(0.11, 0.04, 0.03),
                    Rot = vec3(0.0, 0.0, 0.0)
                },
            },
            Scenario = {
                Enabled = false,
                Anim = {
                    Scenario = "WORLD_HUMAN_SMOKING_POT"
                },
            },
        }
    },
    mega_atom_stack = { -- Item name
       
        Remove = true, -- Remove item
        RemoveItem = "mega_atom_stack", -- Remove Item name
        RemoveItemCount = 1, -- Remove Item Count
        Text = "Eating...",
        Duration = 5000,
        Status = { status = "hunger", add = 330000 },
        Animation = {
            Emote = {
                Enabled = true,
                Anim = {
                    Dict = 'mp_player_inteat@burger',
                    Clip = 'mp_player_int_eat_burger'
                },
                Prop = {
                    Model = 'prop_cs_burger_01',
                    Bone = 18905,
                    Pos = vec3(0.11, 0.04, 0.03),
                    Rot = vec3(0.0, 0.0, 0.0)
                },
            },
            Scenario = {
                Enabled = false,
                Anim = {
                    Scenario = "WORLD_HUMAN_SMOKING_POT"
                },
            },
        }
    },
    quantum_swine_supreme = { -- Item name
       
        Remove = true, -- Remove item
        RemoveItem = "quantum_swine_supreme", -- Remove Item name
        RemoveItemCount = 1, -- Remove Item Count
        Text = "Eating...",
        Duration = 5000,
        Status = { status = "hunger", add = 350000 },
        Animation = {
            Emote = {
                Enabled = true,
                Anim = {
                    Dict = 'mp_player_inteat@burger',
                    Clip = 'mp_player_int_eat_burger'
                },
                Prop = {
                    Model = 'prop_cs_burger_01',
                    Bone = 18905,
                    Pos = vec3(0.11, 0.04, 0.03),
                    Rot = vec3(0.0, 0.0, 0.0)
                },
            },
            Scenario = {
                Enabled = false,
                Anim = {
                    Scenario = "WORLD_HUMAN_SMOKING_POT"
                },
            },
        }
    },
    onion_rings = { -- Item name
       
        Remove = true, -- Remove item
        RemoveItem = "onion_rings", -- Remove Item name
        RemoveItemCount = 1, -- Remove Item Count
        Text = "Eating...",
        Duration = 5000,
        Status = { status = "hunger", add = 100000 },
        Animation = {
            Emote = {
                Enabled = true,
                Anim = {
                    Dict = 'mp_player_inteat@burger',
                    Clip = 'mp_player_int_eat_burger'
                },
                Prop = {
                    Model = 'prop_food_chips',
                    Bone = 18905,
                    Pos = vec3(0.11, 0.04, 0.03),
                    Rot = vec3(0.0, 0.0, 0.0)
                },
            },
            Scenario = {
                Enabled = false,
                Anim = {
                    Scenario = "WORLD_HUMAN_SMOKING_POT"
                },
            },
        }
    },
    nuggets_box = { -- Item name
        
        Remove = true, -- Remove item
        RemoveItem = "nuggets_box", -- Remove Item name
        RemoveItemCount = 1, -- Remove Item Count
        Text = "Eating...",
        Duration = 5000,
        Status = { status = "hunger", add = 100000 },
        Animation = {
            Emote = {
                Enabled = true,
                Anim = {
                    Dict = 'mp_player_inteat@burger',
                    Clip = 'mp_player_int_eat_burger'
                },
                Prop = {
                    Model = 'prop_food_chips',
                    Bone = 18905,
                    Pos = vec3(0.11, 0.04, 0.03),
                    Rot = vec3(0.0, 0.0, 0.0)
                },
            },
            Scenario = {
                Enabled = false,
                Anim = {
                    Scenario = "WORLD_HUMAN_SMOKING_POT"
                },
            },
        }
    },
    bfries = { -- Item name
       
        Remove = true, -- Remove item
        RemoveItem = "bfries", -- Remove Item name
        RemoveItemCount = 1, -- Remove Item Count
        Text = "Eating...",
        Duration = 5000,
        Status = { status = "hunger", add = 80000 },
        Animation = {
            Emote = {
                Enabled = true,
                Anim = {
                    Dict = 'mp_player_inteat@burger',
                    Clip = 'mp_player_int_eat_burger'
                },
                Prop = {
                    Model = 'prop_food_chips',
                    Bone = 18905,
                    Pos = vec3(0.11, 0.04, 0.03),
                    Rot = vec3(0.0, 0.0, 0.0)
                },
            },
            Scenario = {
                Enabled = false,
                Anim = {
                    Scenario = "WORLD_HUMAN_SMOKING_POT"
                },
            },
        }
    },
    sfries = { -- Item name
       
        Remove = true, -- Remove item
        RemoveItem = "sfries", -- Remove Item name
        RemoveItemCount = 1, -- Remove Item Count
        Text = "Eating...",
        Duration = 5000,
        Status = { status = "hunger", add = 60000 },
        Animation = {
            Emote = {
                Enabled = true,
                Anim = {
                    Dict = 'mp_player_inteat@burger',
                    Clip = 'mp_player_int_eat_burger'
                },
                Prop = {
                    Model = 'prop_food_chips',
                    Bone = 18905,
                    Pos = vec3(0.11, 0.04, 0.03),
                    Rot = vec3(0.0, 0.0, 0.0)
                },
            },
            Scenario = {
                Enabled = false,
                Anim = {
                    Scenario = "WORLD_HUMAN_SMOKING_POT"
                },
            },
        }
    },
    blueslush = { -- Item name
        Remove = true, -- Remove item
        RemoveItem = "blueslush", -- Remove Item name
        RemoveItemCount = 1, -- Remove Item Count
        Text = "Drinking...",
        Duration = 5000,
        Status = { status = "thirst", add = 500000 },
        Animation = {
            Emote = {
                Enabled = true,
                Anim = {
                    Dict = 'amb@world_human_drinking@coffee@male@idle_a',
                    Clip = 'idle_c'
                },
                Prop = {
                    Model = 'prop_cs_bs_cup',
                    Bone = 57005,
                    Pos = vec3(0.15, 0.02, -0.03),
                    Rot = vec3(-70.0, 30.0, 10.0)
                },
            },
            Scenario = {
                Enabled = false,
                Anim = {
                    Scenario = "WORLD_HUMAN_SMOKING_POT"
                },
            },
        }
    },
    yellowslush = { -- Item name
        Remove = true, -- Remove item
        RemoveItem = "yellowslush", -- Remove Item name
        RemoveItemCount = 1, -- Remove Item Count
        Text = "Drinking...",
        Duration = 5000,
        Status = { status = "thirst", add = 500000 },
        Animation = {
            Emote = {
                Enabled = true,
                Anim = {
                    Dict = 'amb@world_human_drinking@coffee@male@idle_a',
                    Clip = 'idle_c'
                },
                Prop = {
                    Model = 'prop_cs_bs_cup',
                    Bone = 57005,
                    Pos = vec3(0.15, 0.02, -0.03),
                    Rot = vec3(-70.0, 30.0, 10.0)
                },
            },
            Scenario = {
                Enabled = false,
                Anim = {
                    Scenario = "WORLD_HUMAN_SMOKING_POT"
                },
            },
        }
    },
    greenlush = { -- Item name
        Remove = true, -- Remove item
        RemoveItem = "greenlush", -- Remove Item name
        RemoveItemCount = 1, -- Remove Item Count
        Text = "Drinking...",
        Duration = 5000,
        Status = { status = "thirst", add = 500000 },
        Animation = {
            Emote = {
                Enabled = true,
                Anim = {
                    Dict = 'amb@world_human_drinking@coffee@male@idle_a',
                    Clip = 'idle_c'
                },
                Prop = {
                    Model = 'prop_cs_bs_cup',
                    Bone = 57005,
                    Pos = vec3(0.15, 0.02, -0.03),
                    Rot = vec3(-70.0, 30.0, 10.0)
                },
            },
            Scenario = {
                Enabled = false,
                Anim = {
                    Scenario = "WORLD_HUMAN_SMOKING_POT"
                },
            },
        }
    },
    water_cup = { -- Item name
        Remove = true, -- Remove item
        RemoveItem = "water_cup", -- Remove Item name
        RemoveItemCount = 1, -- Remove Item Count
        Text = "Drinking...",
        Duration = 5000,
        Status = { status = "thirst", add = 500000 },
        Animation = {
            Emote = {
                Enabled = true,
                Anim = {
                    Dict = 'amb@world_human_drinking@coffee@male@idle_a',
                    Clip = 'idle_c'
                },
                Prop = {
                    Model = 'prop_cs_bs_cup',
                    Bone = 57005,
                    Pos = vec3(0.15, 0.02, -0.03),
                    Rot = vec3(-70.0, 30.0, 10.0)
                },
            },
            Scenario = {
                Enabled = false,
                Anim = {
                    Scenario = "WORLD_HUMAN_SMOKING_POT"
                },
            },
        }
    },
    sprunk_cup = { -- Item name
        Remove = true, -- Remove item
        RemoveItem = "sprunk_cup", -- Remove Item name
        RemoveItemCount = 1, -- Remove Item Count
        Text = "Drinking...",
        Duration = 5000,
        Status = { status = "thirst", add = 500000 },
        Animation = {
            Emote = {
                Enabled = true,
                Anim = {
                    Dict = 'amb@world_human_drinking@coffee@male@idle_a',
                    Clip = 'idle_c'
                },
                Prop = {
                    Model = 'prop_cs_bs_cup',
                    Bone = 57005,
                    Pos = vec3(0.15, 0.02, -0.03),
                    Rot = vec3(-70.0, 30.0, 10.0)
                },
            },
            Scenario = {
                Enabled = false,
                Anim = {
                    Scenario = "WORLD_HUMAN_SMOKING_POT"
                },
            },
        }
    },
    cola_cup = { -- Item name
        Remove = true, -- Remove item
        RemoveItem = "cola_cup", -- Remove Item name
        RemoveItemCount = 1, -- Remove Item Count
        Text = "Drinking...",
        Duration = 5000,
        Status = { status = "thirst", add = 500000 },
        Animation = {
            Emote = {
                Enabled = true,
                Anim = {
                    Dict = 'amb@world_human_drinking@coffee@male@idle_a',
                    Clip = 'idle_c'
                },
                Prop = {
                    Model = 'prop_cs_bs_cup',
                    Bone = 57005,
                    Pos = vec3(0.15, 0.02, -0.03),
                    Rot = vec3(-70.0, 30.0, 10.0)
                },
            },
            Scenario = {
                Enabled = false,
                Anim = {
                    Scenario = "WORLD_HUMAN_SMOKING_POT"
                },
            },
        }
    },
}

Config.ChairsDebug = true
Config.Chairs = {
    {
        coords = vector4(85.6006, 286.6853, 109.6094, 207.3454), 
        leaveCoords = vector4(85.6006, 286.6853, 109.6094, 212.1101),
        radius = 0.3,
    },
    {
        coords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(86.2442, 283.8973, 109.6094, 294.0529),
        leaveCoords = vector4(86.6310, 284.1262, 109.6094, 303.1591),
        radius = 0.3,
    },
    {
        coords = vector4(87.1777, 283.2309, 109.6094, 26.8538),
        leaveCoords = vector4(86.9902, 283.8008, 109.6094, 18.6285),
        radius = 0.3,
    },
    {
        coords = vector4(91.1878, 278.0806, 109.6094, 163.6646),
        leaveCoords = vector4(89.7109, 277.8712, 109.6094, 60.4978),
        radius = 0.3,
    },
    {
        coords = vector4(90.6298, 278.3012, 109.6094, 169.1136),
        leaveCoords = vector4(89.7109, 277.8712, 109.6094, 60.4978),
        radius = 0.3,
    },
    {
        coords = vector4(90.2095, 277.0180, 109.6094, 349.8320),
        leaveCoords = vector4(89.7109, 277.8712, 109.6094, 60.4978),
        radius = 0.3,
    },
    {
        coords = vector4(90.9152, 276.7644, 109.6094, 349.8322),
        leaveCoords = vector4(89.7109, 277.8712, 109.6094, 60.4978),
        radius = 0.3,
    },
    {
        coords = vector4(90.5857, 276.1043, 109.6094, 166.7622),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(89.8822, 276.3641, 109.6094, 159.4977),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(90.2290, 274.7186, 109.6094, 340.3969),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(89.4386, 275.0303, 109.6094, 349.8200),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(88.0621, 273.8279, 109.6094, 67.1896),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(88.3247, 274.4594, 109.6094, 71.1984),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(87.0770, 274.9716, 109.6094, 254.4992),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(86.7968, 274.2769, 109.6094, 260.1433),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(86.0893, 274.5244, 109.6094, 78.0318),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(86.3454, 275.2293, 109.6094, 77.6663),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(85.0077, 275.5107, 109.6094, 254.9033),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(84.7605, 274.9643, 109.6094, 252.9226),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(87.3624, 277.4893, 109.6094, 30.9976),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(87.9137, 277.7190, 109.6094, 28.0553),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(87.3175, 278.9382, 109.6094, 224.2645),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(86.7617, 278.7181, 109.6094, 207.8102),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },

    {
        coords = vector4(84.6945, 282.2013, 109.6094, 24.8174),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(85.2392, 282.4529, 109.6094, 30.1013),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(83.9620, 283.4583, 109.6094, 212.7826),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(84.6513, 283.7528, 109.6094, 206.6753),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },

    {
        coords = vector4(83.6695, 284.1954, 109.6094, 28.6321),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(84.3575, 284.4941, 109.6094, 26.4707),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(83.7687, 285.7089, 109.6094, 205.3882),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(83.0504, 285.4932, 109.6094, 210.3712),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },

    {
        coords = vector4(81.6131, 292.0892, 109.6094, 257.0129),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(81.8592, 292.7960, 109.6094, 250.6487),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(83.2110, 292.3066, 109.6094, 72.8081),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(82.8804, 291.6359, 109.6094, 69.2053),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(83.5803, 291.3671, 109.6094, 256.2935),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(83.8367, 292.0703, 109.6094, 253.9523),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(85.1150, 291.6356, 109.6094, 75.3351),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(84.8962, 290.9880, 109.6094, 77.7364),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(85.5779, 290.6714, 109.6094, 256.7755),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(85.7508, 291.2462, 109.6094, 260.1374),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(86.9272, 290.9954, 109.6094, 68.7309),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
    {
        coords = vector4(86.7862, 290.2573, 109.6094, 68.0104),
        leaveCoords = vector4(85.5963, 285.4165, 109.6094, 295.4441),
        radius = 0.3,
    },
}
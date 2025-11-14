Config = {}
Config.Locale = 'en'

Config.JobName = "polarice" -- Name of the job for script
Config.EnableDebug = false -- Enable/Disable prints and showing box of ox_target 
Config.MoneyToPlayer = true -- Money to player or to society
Config.MoneyType = "money" -- Type of that player gets (money,bank)

Config.EnableBossMenu = true
Config.IceCreamBossmenu = vector3(271.1127, 126.3248, 104.4438)

Config.PolarIceCoords = vector3(276.9431, 132.3048, 104.9438)

Config.SwitchForSign = vector3(276.9431, 132.3048, 104.9438)

Config.WashCoords = vector3(270.7994, 128.0598, 104.4437)
Config.WashingDuration = 2000

Config.ShopName = "Polarice supply shop"
Config.IceCreamShop = vector3(-565.7463, -1052.0028, 22.3296)
Config.ShopItems = {
    { name = 'milk', price = 10 },
    { name = 'whipping_cream', price = 10 },
    { name = 'sugar', price = 10 },
    { name = 'icecream_cone', price = 10 },
    { name = 'icecream_scoop', price = 10 },
    { name = 'wstick', price = 10 },
    { name = 'vanilla_flavor', price = 10 },
    { name = 'cherry_flavor', price = 10 },
    { name = 'chocolate_flavor', price = 10 },
    { name = 'lemon_flavor', price = 10 },
    { name = 'pistachio_flavor', price = 10 },
    { name = 'raspberry_flavor', price = 10 },
    { name = 'stracciatella_flavor', price = 10 },
    { name = 'strawberry_flavor', price = 10 },
    { name = 'walnut_flavor', price = 10 },
}

Config.CloakroomCoords = vector3(278.9762, 129.4718, 104.4429)

Config.Uniforms = {
	male = {
		tshirt_1 = 15,  tshirt_2 = 0,
		torso_1 = 424,   torso_2 = 0,
		decals_1 = 0,   decals_2 = 0,
		arms = 85,
		pants_1 = 10,   pants_2 = 0,
		shoes_1 = 24,   shoes_2 = 0,
		helmet_1 = -1,  helmet_2 = 0,
		chain_1 = -1,    chain_2 = 0,
		ears_1 = -1,     ears_2 = 0
	},
	female = {
		tshirt_1 = 15,  tshirt_2 = 1,
		torso_1 = 9,   torso_2 = 2,
		decals_1 = 0,   decals_2 = 0,
		arms = 106,
		pants_1 = 6,   pants_2 = 0,
		shoes_1 = 13,   shoes_2 = 0,
		helmet_1 = -1,  helmet_2 = 0,
		chain_1 = -1,    chain_2 = 0,
		ears_1 = -1,     ears_2 = 0
	}
}

Config.SkinMenu = "esx_skin" --  illeium for illenium-appearance, fivem-appearance for fivem-appearance and esx_skin for esx_skin

Config.Blips = {
    PolarIce = { -- Need to be diffrent value every time !
        BlipCoords = vec3(277.0349, 138.6589, 104.4437), -- Blip coords
        Sprite = 621, -- Blip Icon
        Display = 4, -- Need to be 4 !
        Scale = 0.8, -- Size of blip
        Color = 27, -- Color
        Name = "Polar Ice" -- Blip name
    },
}

Config.JobBlips = {
    EmployeeShop = { -- Need to be diffrent value every time !
        BlipCoords = vec3(-565.7463, -1052.0028, 22.3296), -- Blip coords
        Sprite = 59, -- Blip Icon
        Display = 4, -- Need to be 4 !
        Scale = 0.8, -- Size of blip
        Color = 5, -- Color
        Name = "Employee Shop" -- Blip name
    },
}

--------- Icecreams ---------

Config.IceCreamsCoords = vector3(273.9522, 125.6405, 104.4430)
Config.CookingDuration = 20000

Config.IceCreams = {
    VanillaIceCreamBucket = {
        Title = "Vanilla Icecream Bucket",
        Description = "Requirements: 4x Milk, 3x Heavy whipping cream, 6x Sugar, 2x Vanilla Flavor",
        Image = "https://cdn.discordapp.com/attachments/1164637444352770169/1164998601043365978/vanilla_icecream_bucket.png?ex=6545407f&is=6532cb7f&hm=90219ecfb0a79e9618346965ef2a6c5f6293c75b40b479a033cb9a59b797fb6e&",
        RequiredItems = {
            { item = "milk", count = 4},
            { item = "whipping_cream", count = 3},
            { item = "sugar", count = 6},
            { item = "vanilla_flavor", count = 2},
        },
        AddItems = {
            { item = "vanilla_icecream_bucket", count = 1 },
        }
    },

    CherryIceCreamBucket = {
        Title = "Cherry Icecream Bucket",
        Description = "Requirements: 4x Milk, 3x Heavy whipping cream, 6x Sugar, 2x Cherry Flavor",
        Image = "https://cdn.discordapp.com/attachments/1164637444352770169/1164998674867298385/cherry_icecream_bucket.png?ex=65454090&is=6532cb90&hm=1d3d5e6b320d61cebc90ae24def9bd7f0f0fc0c413cdf7859127989bc23af8ea&",
        RequiredItems = {
            { item = "milk", count = 4},
            { item = "whipping_cream", count = 3},
            { item = "sugar", count = 6},
            { item = "cherry_flavor", count = 2},
        },
        AddItems = {
            { item = "cherry_icecream_bucket", count = 1 },
        }
    },

    ChocolateIceCreamBucket = {
        Title = "Chocolate Icecream Bucket",
        Description = "Requirements: 4x Milk, 3x Heavy whipping cream, 6x Sugar, 2x Chocolate Flavor",
        Image = "https://cdn.discordapp.com/attachments/1164637444352770169/1165009981628747827/chocolate_icecream_bucket.png?ex=65454b18&is=6532d618&hm=132890ddffd46b92dac476f27350e91fb4574e43a53e45f6df37bc34b94f61d4&",
        RequiredItems = {
            { item = "milk", count = 4},
            { item = "whipping_cream", count = 3},
            { item = "sugar", count = 6},
            { item = "chocolate_flavor", count = 2},
        },
        AddItems = {
            { item = "chocolate_icecream_bucket", count = 1 },
        }
    },

    LemonIceCreamBucket = {
        Title = "Lemon Icecream Bucket",
        Description = "Requirements: 4x Milk, 3x Heavy whipping cream, 6x Sugar, 2x Icecream Flavor",
        Image = "https://cdn.discordapp.com/attachments/1164637444352770169/1164998985124151397/lemon_icecream_bucket.png?ex=654540da&is=6532cbda&hm=23e0c5b6e9cb962ebd9b88db98effcab3543b8d0c2762ec0adf9b26f2076c45e&",
        RequiredItems = {
            { item = "milk", count = 4},
            { item = "whipping_cream", count = 3},
            { item = "sugar", count = 6},
            { item = "lemon_flavor", count = 2},
        },
        AddItems = {
            { item = "lemon_icecream_bucket", count = 1 },
        }
    },

    PistachioIceCreamBucket = {
        Title = "Pistachio Icecream Bucket",
        Description = "Requirements: 4x Milk, 3x Heavy whipping cream, 6x Sugar, 2x Pistachio Flavor",
        Image = "https://cdn.discordapp.com/attachments/1164637444352770169/1164999038031110154/pistachio_icecream_bucket.png?ex=654540e7&is=6532cbe7&hm=6a82ed39da2d66715d24e912f238a335fa514ba04acbe46d5c1dc3b402fb00e0&",
        RequiredItems = {
            { item = "milk", count = 4},
            { item = "whipping_cream", count = 3},
            { item = "sugar", count = 6},
            { item = "pistachio_flavor", count = 2},
        },
        AddItems = {
            { item = "pistachio_icecream_bucket", count = 1 },
        }
    },


    RaspberryIceCreamBucket = {
        Title = "Raspberry Icecream Bucket",
        Description = "Requirements: 4x Milk, 3x Heavy whipping cream, 6x Sugar, 2x Raspberry Flavor",
        Image = "https://cdn.discordapp.com/attachments/1164637444352770169/1164999101805506580/raspberry_icecream_bucket.png?ex=654540f6&is=6532cbf6&hm=4beb6f176c0632e7277ec1325238beb5dad67f621886c372d1830885b1b800e8&",
        RequiredItems = {
            { item = "milk", count = 4},
            { item = "whipping_cream", count = 3},
            { item = "sugar", count = 6},
            { item = "raspberry_flavor", count = 2},
        },
        AddItems = {
            { item = "raspberry_icecream_bucket", count = 1 },
        }
    },

    StracciatellaIceCreamBucket = {
        Title = "Stracciatella Icecream Bucket",
        Description = "Requirements: 4x Milk, 3x Heavy whipping cream, 6x Sugar, 2x Stracciatella Flavor",
        Image = "https://cdn.discordapp.com/attachments/1164637444352770169/1164999151247949875/stracciatella_icecream_bucket.png?ex=65454102&is=6532cc02&hm=5f1bed2b8b73ce7436ced61759fac4dfe0682029e1e1d76cc204cb05a620bc5b&",
        RequiredItems = {
            { item = "milk", count = 4},
            { item = "whipping_cream", count = 3},
            { item = "sugar", count = 6},
            { item = "stracciatella_flavor", count = 2},
        },
        AddItems = {
            { item = "stracciatella_icecream_bucket", count = 1 },
        }
    },

    StrawberryIceCreamBucket = {
        Title = "Strawberry Icecream Bucket",
        Description = "Requirements: 4x Milk, 3x Heavy whipping cream, 6x Sugar, 2x Strawberry Flavor",
        Image = "https://cdn.discordapp.com/attachments/1164637444352770169/1164999206751174688/strawberry_icecream_bucket.png?ex=6545410f&is=6532cc0f&hm=6bc02e96f7435c7fc6d10c38c405fdcd2047591841c0e8f4199a3eb7dd317596&",
        RequiredItems = {
            { item = "milk", count = 4},
            { item = "whipping_cream", count = 3},
            { item = "sugar", count = 6},
            { item = "strawberry_flavor", count = 2},
        },
        AddItems = {
            { item = "strawberry_icecream_bucket", count = 1 },
        }
    },

    WalnutIceCreamBucket = {
        Title = "Walnut Icecream Bucket",
        Description = "Requirements: 4x Milk, 3x Heavy whipping cream, 6x Sugar, 2x Walnut Flavor",
        Image = "https://cdn.discordapp.com/attachments/1164637444352770169/1164999253698031657/walnut_icecream_bucket.png?ex=6545411a&is=6532cc1a&hm=2c72272b3e51d104ba467529de36863f38597a41537436ae1e9cf84198bfbc0a&",
        RequiredItems = {
            { item = "milk", count = 4},
            { item = "whipping_cream", count = 3},
            { item = "sugar", count = 6},
            { item = "walnut_flavor", count = 2},
        },
        AddItems = {
            { item = "walnut_icecream_bucket", count = 1 },
        }
    }
}

--------- Popsicle ---------

Config.PopsicleCoords = vector3(276.4944, 124.6040, 104.4436)

Config.FreezingDuration = 20000

Config.Popsicle = {
    VanillaPopsicle = {
        Title = "Vanilla Popsicle",
        Description = "Requirements: 4x Milk, 3x Heavy whipping cream, 6x Sugar, 2x Vanilla Flavor, Wooden stick",
        Image = "https://cdn.discordapp.com/attachments/1164637444352770169/1164999339425411153/vanilla_popsicle.png?ex=6545412f&is=6532cc2f&hm=cb446747540ae39a292eb2b60a2b32cdd73961c6b8eae355d6180ad7c53d5c17&",
        RequiredItems = {
            { item = "milk", count = 4},
            { item = "whipping_cream", count = 3},
            { item = "sugar", count = 6},
            { item = "wstick", count = 1},
            { item = "vanilla_icecream_bucket", count = 1},
        },
        AddItems = {
            { item = "vanilla_popsicle", count = 4 },
        }
    },

    ChocolatePopsicle = {
        Title = "Chocolate Popsicle",
        Description = "Requirements: 4x Milk, 3x Heavy whipping cream, 6x Sugar, 2x Chocolate Flavor, Wooden stick",
        Image = "https://cdn.discordapp.com/attachments/1164637444352770169/1164999331091325068/chocolate_popsicle.png?ex=6545412d&is=6532cc2d&hm=96858eb4c119cad63d5689634cccd7e3677002d05b7d3b340119d9d0d28652a8&",
        RequiredItems = {
            { item = "milk", count = 4},
            { item = "whipping_cream", count = 3},
            { item = "sugar", count = 6},
            { item = "wstick", count = 1},
            { item = "chocolate_icecream_bucket", count = 1},
        },
        AddItems = {
            { item = "chocolate_popsicle", count = 4 },
        }
    },

    PistachioPopsicle = {
        Title = "Pistachio Popsicle",
        Description = "Requirements: 4x Milk, 3x Heavy whipping cream, 6x Sugar, 2x Pistachio Flavor, Wooden stick",
        Image = "https://cdn.discordapp.com/attachments/1164637444352770169/1164999325437395004/pistachio_popsicle.png?ex=6545412b&is=6532cc2b&hm=d44e8652dcb8df53e438f19b17787d28580be18504c7df801fb4b80aad2abbb4&",
        RequiredItems = {
            { item = "milk", count = 4},
            { item = "whipping_cream", count = 3},
            { item = "sugar", count = 6},
            { item = "wstick", count = 1},
            { item = "pistachio_icecream_bucket", count = 1},
        },
        AddItems = {
            { item = "pistachio_popsicle", count = 4 },
        }
    },

    StrawberryPopsicle = {
        Title = "Strawberry Popsicle",
        Description = "Requirements: 4x Milk, 3x Heavy whipping cream, 6x Sugar, 2x Strawberry Flavor, Wooden stick",
        Image = "https://cdn.discordapp.com/attachments/1164637444352770169/1164999328721535026/strawberry_popsicle.png?ex=6545412c&is=6532cc2c&hm=3680df4aa2f2435ead82c96e90591495ec8013430fcb2c5352eb96903041e1d0&",
        RequiredItems = {
            { item = "milk", count = 4},
            { item = "whipping_cream", count = 3},
            { item = "sugar", count = 6},
            { item = "wstick", count = 1},
            { item = "strawberry_icecream_bucket", count = 1},
        },
        AddItems = {
            { item = "strawberry_popsicle", count = 4 },
        }
    },
}

--------- Scooping icecream ---------

Config.ScoopIceCreamsCoords = vector3(276.6853, 135.8194, 104.2933)

Config.ScoopingDuration = 20000

Config.ScoopIceCreams = {
    VanillaIceCream = {
        Title = "Vanilla Icecream",
        Description = "Icecream cone, Icecream scoop, Vanilla icecream bucket",
        Image = "https://cdn.discordapp.com/attachments/1164637444352770169/1164999679218565162/vanilla_icecream.png?ex=65454180&is=6532cc80&hm=3bd5625b8d117b81739ba81a6b3e3b6a62c87d82dabd9743610be84505fcb551&",
        RequiredItems = {
            { item = "icecream_cone", count = 1},
            { item = "icecream_scoop", count = 1},
            { item = "vanilla_icecream_bucket", count = 1},
        },
        AddItems = {
            { item = "vanilla_icecream", count = 4 },
            { item = "dirty_icecream_scoop", count = 1 },
        }
    },

    CherryIceCream = {
        Title = "Cherry Icecream",
        Description = "Icecream cone, Icecream scoop, Cherry icecream bucket",
        Image = "https://cdn.discordapp.com/attachments/1164637444352770169/1164999739880771634/cherry_icecream.png?ex=6545418e&is=6532cc8e&hm=29736dd949fb93f03139facdce2947ecb117549788d7c229eeaf486b99e3321c&",
        RequiredItems = {
            { item = "icecream_cone", count = 1},
            { item = "icecream_scoop", count = 1},
            { item = "cherry_icecream_bucket", count = 1},
        },
        AddItems = {
            { item = "cherry_icecream", count = 4 },
            { item = "dirty_icecream_scoop", count = 1 },
        }
    },

    ChocolateIceCream = {
        Title = "Chocolate Icecream",
        Description = "Icecream cone, Icecream scoop, Chocolate icecream bucket",
        Image = "https://cdn.discordapp.com/attachments/1164637444352770169/1164999783371505695/chocolate_icecream.png?ex=65454199&is=6532cc99&hm=aad4af564d1e25c547eda165724eb23d01da2d070bd43c01a2914fb1a98a7204&",
        RequiredItems = {
            { item = "icecream_cone", count = 1},
            { item = "icecream_scoop", count = 1},
            { item = "chocolate_icecream_bucket", count = 1},
        },
        AddItems = {
            { item = "chocolate_icecream", count = 4 },
            { item = "dirty_icecream_scoop", count = 1 },
        }
    },

    LemonIceCream = {
        Title = "Lemon Icecream",
        Description = "Icecream cone, Icecream scoop, Lemon icecream bucket",
        Image = "https://cdn.discordapp.com/attachments/1164637444352770169/1164999840623755335/lemon_icecream.png?ex=654541a6&is=6532cca6&hm=82363c29bc4f30028c19818ee0575a65b35bfa84ed5a55450a49bce1f11c1222&",
        RequiredItems = {
            { item = "icecream_cone", count = 1},
            { item = "icecream_scoop", count = 1},
            { item = "lemon_icecream_bucket", count = 1},
        },
        AddItems = {
            { item = "lemon_icecream", count = 4 },
            { item = "dirty_icecream_scoop", count = 1 },
        }
    },

    PistachioIceCream = {
        Title = "Pistachio Icecream",
        Description = "Icecream cone, Icecream scoop, Pistachio icecream bucket",
        Image = "https://cdn.discordapp.com/attachments/1164637444352770169/1164999896269598720/pistachio_icecream.png?ex=654541b3&is=6532ccb3&hm=2dc2b913431a7035baaae8846215f38f03685ebcc122306ee1562f41c79783f0&",
        RequiredItems = {
            { item = "icecream_cone", count = 1},
            { item = "icecream_scoop", count = 1},
            { item = "pistachio_icecream_bucket", count = 1},
        },
        AddItems = {
            { item = "pistachio_icecream", count = 4 },
            { item = "dirty_icecream_scoop", count = 1 },
        }
    },


    RaspberryIceCream = {
        Title = "Raspberry Icecream",
        Description = "Icecream cone, Icecream scoop, Pistachio icecream bucket",
        Image = "https://cdn.discordapp.com/attachments/1164637444352770169/1164999952213217341/raspberry_icecream.png?ex=654541c1&is=6532ccc1&hm=0bbad3d15e23308017eb6560d443c605dffabdd2ef61eda91de84f462c83dd3f&",
        RequiredItems = {
            { item = "icecream_cone", count = 1},
            { item = "icecream_scoop", count = 1},
            { item = "raspberry_icecream_bucket", count = 1},
        },
        AddItems = {
            { item = "raspberry_icecream", count = 4 },
            { item = "dirty_icecream_scoop", count = 1 },
        }
    },

    StracciatellaIceCream = {
        Title = "Stracciatella Icecream",
        Description = "Icecream cone, Icecream scoop, Stracciatella icecream bucket",
        Image = "https://cdn.discordapp.com/attachments/1164637444352770169/1165000354551832757/stracciatella_icecream.png?ex=65454221&is=6532cd21&hm=2041a6dae9cd33c2aaf05784a623119c73318cd3e0732b389c0708753f74ba73&",
        RequiredItems = {
            { item = "icecream_cone", count = 2},
            { item = "icecream_scoop", count = 1},
            { item = "stracciatella_icecream_bucket", count = 1},
        },
        AddItems = {
            { item = "stracciatella_icecream", count = 4 },
            { item = "dirty_icecream_scoop", count = 1 },
        }
    },

    StrawberryIceCream = {
        Title = "Strawberry Icecream",
        Description = "Icecream cone, Icecream scoop, Strawberry icecream bucket",
        Image = "https://cdn.discordapp.com/attachments/1164637444352770169/1165000426647715920/strawberry_icecream.png?ex=65454232&is=6532cd32&hm=fe017611c682214dd89c0fb2477f44207b04c3f8b439d0c3f38b99d144dcd57d&",
        RequiredItems = {
            { item = "icecream_cone", count = 1},
            { item = "icecream_scoop", count = 1},
            { item = "strawberry_icecream_bucket", count = 1},
        },
        AddItems = {
            { item = "strawberry_icecream", count = 4 },
            { item = "dirty_icecream_scoop", count = 1 },
        }
    },

    WalnutIceCream = {
        Title = "Walnut Icecream",
        Description = "Icecream cone, Icecream scoop, Walnut icecream bucket",
        Image = "https://cdn.discordapp.com/attachments/1164637444352770169/1165000469576421458/walnut_icecream.png?ex=6545423c&is=6532cd3c&hm=f9f6f90afc76374cbf4e2a05de3b758b548d2d1e29e8f0b0a76135f2e4b8879e&",
        RequiredItems = {
            { item = "icecream_cone", count = 1},
            { item = "icecream_scoop", count = 1},
            { item = "walnut_icecream_bucket", count = 1},
        },
        AddItems = {
            { item = "walnut_icecream", count = 4 },
            { item = "dirty_icecream_scoop", count = 1 },
        }
    }
}

--------- Selling Icecream ---------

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

Config.PedSpawnCoords = vector4(285.3647, 144.7377, 104.1825, 70.2671)
Config.SellTargetCoords = vector3(276.8025, 136.7938, 104.4436)
Config.StartSellingIcecream = vector3(275.0321, 136.4501, 104.4437)

Config.IceCreamsSell = {
    VanillaIceCream = {
        Title = "Vanilla Icecream",
        ItemPrice = {
            { item = "vanilla_icecream", price = 100 },
        }
    },

    CherryIceCream = {
        Title = "Cherry Icecream",
        ItemPrice = {
            { item = "cherry_icecream", price = 100 },
        }
    },

    ChocolateIceCream = {
        Title = "Chocolate Icecream",
        ItemPrice = {
            { item = "chocolate_icecream", price = 100 },
        }
    },

    LemonIceCream = {
        Title = "Lemon Icecream",
        ItemPrice = {
            { item = "lemon_icecream", price = 100 },
        }
    },

    PistachioIceCream = {
        Title = "Pistachio Icecream",
        ItemPrice = {
            { item = "pistachio_icecream", price = 100 },
        }
    },


    RaspberryIceCream = {
        Title = "Raspberry Icecream",
        ItemPrice = {
            { item = "raspberry_icecream", price = 100 },
        }
    },

    StracciatellaIceCream = {
        Title = "Stracciatella Icecream",
        ItemPrice = {
            { item = "stracciatella_icecream", price = 100 },
        }
    },

    StrawberryIceCream = {
        Title = "Strawberry Icecream",
        ItemPrice = {
            { item = "strawberry_icecream", price = 100 },
        }
    },

    WalnutIceCream = {
        Title = "Walnut Icecream",
        ItemPrice = {
            { item = "walnut_icecream", price = 100 },
        }
    },

    VanillaPopsicle = {
        Title = "Vanilla Popsicle",
        ItemPrice = {
            { item = "vanilla_popsicle", price = 150 },
        }
    },

    ChocolatePopsicle = {
        Title = "Chocolate Popsicle",
        ItemPrice = {
            { item = "chocolate_popsicle", price = 150 },
        }
    },

    PistachioPopsicle = {
        Title = "Pistachio Popsicle",
        ItemPrice = {
            { item = "pistachio_popsicle", price = 150 },
        }
    },

    StrawberryPopsicle = {
        Title = "Strawberry Popsicle",
        ItemPrice = {
            { item = "strawberry_popsicle", price = 150 },
        }
    },
}
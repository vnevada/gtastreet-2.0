Config = {}

Config['ShopRobbery'] = {
    ['framework'] = {
        name = 'ESX', -- Only ESX or QB.
        scriptName = 'esx:getSharedObject', -- Only for QB users.
        eventName = 'esx:getSharedObject', -- Only for ESX users.
    },
    ['setjobForPolice'] = 'police', -- Setjob for check police count and police alert
    ['requiredPoliceCount'] = 0, -- Required police count for start heist
    ['cooldown'] = { -- If you set globalCooldown to true, players can rob one shop in same time. Cooldown time is the time it takes to each shop or global.
        globalCooldown = false,
        time = 20,
    },
    ['rewardItems'] = { -- Add this items to database or shared. Don't change the order, you can change the item names.
        {itemName = 'lockpick', count = math.random(5, 10)}, -- For safecrack reward
        {itemName = 'diamond', count = math.random(5, 10)}, -- For safecrack reward
    },
    ['rewardMoneys'] = {
        ['safecrack'] = function()
            return math.random(50000, 75000) -- For safecrack money reward
        end,
        ['till'] = function() -- For till money reward
            return math.random(5000, 7500)
        end,
    },
    ['tillGrabTime'] = 10000, -- For grab till time (miliseconds)
    ['clerkWeaponChance'] = 100, -- Chance that the clerk will get scared or pull a gun
    ['clerkWeapon'] = GetHashKey('WEAPON_PISTOL'), -- Clerk weapon
    ['black_money'] = {  -- If change true, all moneys will convert to black. QBCore players can change itemName
        status = false,
        itemName = 'black_money'
    },
}

Config['ShopRobberySetup'] = {
    [1] = {
        pedSetup = {model = 'mp_m_shopkeep_01', coords = vector3(377.5737, 331.1600, 102.56), heading = 166.0}, -- vector4(377.5737, 331.1600, 103.56, 166.0)
        safecrackSetup = {coords = vector3(374.0246, 333.1202, 102.56), heading = 255.47}, -- vector4(374.0246, 333.1202, 103.56, 263.0)
        lixeiroCharmoso = {marketId = "market_6", tillAmount = 2, remainingTill = 2} -- For lixeiroCharmoso stores script: Market Id from his config file and the amount of tills
    },
    [2] = {
        pedSetup = {model = 'mp_m_shopkeep_01', coords = vector3(1391.73, 3606.31, 33.9808), heading = 200.0},
        safecrackSetup = {coords = vector3(1394.57, 3608.57, 33.9808), heading = 200.47},
        lixeiroCharmoso = {marketId = "market_14", tillAmount = 1, remainingTill = 1}
    },
    [3] = {
        pedSetup = {model = 'mp_m_shopkeep_01', coords = vector3(-46.675, -1758.3, 28.4210), heading = 50.0},
        safecrackSetup = {coords = vector3(-41.688, -1749.3, 28.4210), heading = 320.47},
        lixeiroCharmoso = {marketId = "market_13", tillAmount = 2, remainingTill = 2}
    },
    [4] = {
        pedSetup = {model = 'mp_m_shopkeep_01', coords = vector3(1165.26, -322.95, 68.2050), heading = 100.0},
        safecrackSetup = {coords = vector3(1161.55, -313.43, 68.2050), heading = 10.47},
        lixeiroCharmoso = {marketId = "market_4", tillAmount = 2, remainingTill = 2}
    },
    [5] = {
        pedSetup = {model = 'mp_m_shopkeep_01', coords = vector3(-705.62, -913.89, 18.2155), heading = 90.0},
        safecrackSetup = {coords = vector3(-707.70, -904.08, 18.2155), heading = 0.47},
        lixeiroCharmoso = {marketId = "market_1", tillAmount = 2, remainingTill = 2}
    },
    [6] = {
        pedSetup = {model = 'mp_m_shopkeep_01', coords = vector3(28.22484, -1341.56, 28.494), heading = 181.0},             
        safecrackSetup = {coords = vector3(24.22545, -1340.42, 28.494), heading = 273.0},                                  
        lixeiroCharmoso = {marketId = "market_2", tillAmount = 2, remainingTill = 2}
    },
    [7] = {
        pedSetup = {model = 'mp_m_shopkeep_01', coords = vector3(1733.794, 6418.691, 35.034), heading = 154.0},          
        safecrackSetup = {coords = vector3(1730.492, 6421.424, 35.034), heading = 245.0},                  
        lixeiroCharmoso = {marketId = "market_8", tillAmount = 2, remainingTill = 2}
    },
    [8] = {
        pedSetup = {model = 'mp_m_shopkeep_01', coords = vector3(546.1992, 2665.193, 41.153), heading = 13.0},           
        safecrackSetup = {coords = vector3(550.2225, 2664.586, 41.153), heading = 97.0},                                 
        lixeiroCharmoso = {marketId = "market_9", tillAmount = 2, remainingTill = 2} 
    },
    [9] = {
        pedSetup = {model = 'mp_m_shopkeep_01', coords = vector3(-3247.70, 1004.268, 11.827), heading = 265.0},         
        safecrackSetup = {coords = vector3(-3249.16, 1000.390, 11.827), heading = 352.0},                             
        lixeiroCharmoso = {marketId = "market_7", tillAmount = 2, remainingTill = 2}
    },
    [10] = {
        pedSetup = {model = 'mp_m_shopkeep_01', coords = vector3(-1819.5, 794.251, 137.079), heading = 140.0},
        safecrackSetup = {coords = vector3(-1828.23, 799.83, 137.1), heading = 44.47},
        lixeiroCharmoso = {marketId = "market_5", tillAmount = 2, remainingTill = 2}
    },
    [11] = {
        pedSetup = {model = 'mp_m_shopkeep_01', coords = vector3(1697.57, 4922.87, 41.0636), heading = 320.0},
        safecrackSetup = {coords = vector3(1706.87, 4919.76, 41.0636), heading = 237.47},
        lixeiroCharmoso = {marketId = "market_12", tillAmount = 2, remainingTill = 2}
    },
    [12] = {
        pedSetup = {model = 'mp_m_shopkeep_01', coords = vector3(1960.485, 3746.754, 31.340), heading = 209.0},      
        safecrackSetup = {coords = vector3(1956.621, 3745.763, 31.340), heading = 298.0},                              
        lixeiroCharmoso = {marketId = "market_10", tillAmount = 2, remainingTill = 2}
    },
    [13] = {
        pedSetup = {model = 'mp_m_shopkeep_01', coords = vector3(2674.863, 3285.468, 54.238), heading = 235.0},       
        safecrackSetup = {coords = vector3(2671.966, 3282.504, 54.238), heading = 330.0},                       
        lixeiroCharmoso = {marketId = "market_11", tillAmount = 2, remainingTill = 2}
    },
    [14] = {
        pedSetup = {model = 'mp_m_shopkeep_01', coords = vector3(2551.615, 384.7050, 107.62), heading = 266.0},         
        safecrackSetup = {coords = vector3(2550.433, 380.9049, 107.61), heading = 359.0},                             
        lixeiroCharmoso = {marketId = "market_3", tillAmount = 2, remainingTill = 2}
    },
    [15] = {
        pedSetup = {model = 'mp_m_shopkeep_01', coords = vector3(-3045.65, 586.4801, 6.9062), heading = 287.0},        
        safecrackSetup = {coords = vector3(-3045.54, 582.4490, 6.9059), heading = 17.0},                              
        lixeiroCharmoso = {marketId = "market_15", tillAmount = 2, remainingTill = 2}
    },
    [16] = {
        pedSetup = {model = 'mp_m_shopkeep_01', coords = vector3(1166.06, 2710.83, 37.16), heading = 178.0},
        safecrackSetup = {coords = vector3(1169.0, 2719.89, 36.16), heading = 350.8},
        lixeiroCharmoso = {marketId = "market_16", tillAmount = 1, remainingTill = 1}
    },
}

Strings = {
    ['grab_till'] = 'Press ~INPUT_CONTEXT~ to grab till',
    ['safecrack'] = 'Press ~INPUT_CONTEXT~ to start safecrack',
    ['pickup'] = 'Press ~INPUT_CONTEXT~ to pickup bag',
    ['wait_nextrob'] = 'You have to wait this long to undress again',
    ['minute'] = 'minute.',
    ['need_this'] = 'You need this: ',
    ['need_police'] = 'Not enough police in the city.',
    ['total_money'] = 'You got this: ',
    ['police_alert'] = 'Shop robbery alert! Check your gps.',
    ['not_cop'] = 'You are not cop!',
    ['not_near'] = 'There is no shop nearby',
    ['safecrack_help'] = '~INPUT_FRONTEND_LEFT~ ~INPUT_FRONTEND_RIGHT~ Rotate\n~INPUT_FRONTEND_RDOWN~ Check',
    ['charmoso_log_title'] = 'Money stolen',
    ['charmoso_store_being_robbed'] = 'Your store is being robbed!',
    ['charmoso_no_owner_online'] = 'This store is closed!',
}

-- Set this as true if you're using the "Stores" script from LixeiroCharmoso (https://discord.gg/U5YDgbh). 
-- When enabled, the reward items and the money will be got from stores stocks and stores money. If the stores does not have owner, it wil be the values you configured in rewardMoneys and rewardItems
-- ATTENTION: remove the -- from this line "@mysql-async/lib/MySQL.lua" inside the server_scripts on fxmanifest.lua
-- If you need any support related to this, send a DM on discord: Lixeiro Charmoso#1104
Config['enableLixeiroCharmosoMarkets'] = false
Config['LixeiroCharmosoMarketsSettings'] = {
    money_percentage_earned = 0.7, -- Amount of money that will be taken from store bank in %
    items_percentage_earned = 0.7, -- Amount of items that will be taken from store stock in %
	require_owner_be_online = true -- true: the store can only be robbed if the owner is online | false: the store can be robbed at any time
}
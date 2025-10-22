Config = {}

Config.ServerCallbacks = {}

function OpenMenuExport()
    --Here you can write down what you want to do when the menus open. Like closing Hud
    --example
    --exports["0r-hud"]:ToggleVisible(false)
end

function CloseMenuExport()
    --Here you can write down what you want to do when the menus close. Like opening Hud
    --example
    --exports["0r-hud"]:ToggleVisible(true)
end

Config.BokToken = "DynxXigNDtV00B-R-NaMus_-Ai9YyNToLnfGGCYFn-tUj7jZcvYbSrFc5p_-LR_LVcHg"

Config.ElectricChargerDistance = 2.0
Config.FuelChargerDistance = 4.0
Config.BuyFuelDistance = 4.5
Config.TankerFillDistance = 2.0
Config.GlobalVehicleDistance = 2.0


Config.Blip = {
    name = false, --if true, the blips are sorted by station name on the map, if false, they appear as a single name
    sprite = 361,
    scale = 0.6,
    color = 4,
    display = 4,
    text = "Gas Station",
}

Config.Jerry = {
    jerryItem = "WEAPON_PETROLCAN", -- item name for jerry can
    chargeItem = "garbage",-- item name for charger
    basic = 10,--price for jerry can
    premium = 15,--price for premium petrol
    electric = 100,--price for charger
    basicDesc = "With this gas can you can refuel your basic car anywhere you want.",--description for jerry can
    premiumDesc = "With this gas can you can refuel your premium car anywhere you want.",--description for premium petrol 
    electricDesc = "With this charger you can charge your electric car anywhere you want.",--description for charger
}

Config.TankerHash = "tanker" -- tanker model name
Config.TrailerHash = "hauler" -- trailer model name

Config.AutoDatabaseCreator = false

Config.NitroKey = 'LEFTSHIFT'

Config.ElectricChargerModel = true --if this is true, electric props are created. true is recommended.

Config.PriceType = "cash" -- bank or cash
Config.CarBreakdownValue = 200.0 --https://docs.fivem.net/natives/?_0x45F6D8EEF34ABEF1 You can adjust the distortion or burst value by controlling the numbers here.
Config.CarBroken = true --If true, if you buy premium petrol for a basic vehicle or basic petrol for a premium vehicle, the vehicle will break down within 5 to 10 minutes.
Config.ReFuelTime = 5000 --petrol filling time

--FUEL DECOR DONT CHANGE
Config.FuelDecor = "_FUEL_LEVEL"

Config.Interaction = {
    UseTarget = true,
    Target = "ox_target",
}

--NOZZLE 
Config.props = {"prop_gas_pump_1d","prop_gas_pump_1a","prop_gas_pump_1b","prop_gas_pump_1c","prop_vintage_pump","prop_gas_pump_old2","prop_gas_pump_old3","prop_ind_deiseltank"}


Config.PumpHose = true
Config.NozzLength = 20.0
Config.RopeType = { -- Options: 1-2-3-4-5; 1: Khaki Color, Kind of Thick, 2: Very Thick Khaki Rope, 3: Very Thick Black Rope, 4: Very Thin Black Rope, 5: Same as 3
    ['fuel'] = 3
}
Config.RefuelAnimation = "gar_ig_5_filling_can" -- This is for refueling and charging.
Config.RefuelAnimationDictionary = "timetable@gardener@filling_can" -- This is for refueling and charging.
Config.FuelNozzleExplosion = true
Config.TankerFillingCoords = vector3(849.64,2420.72,54.72)

Config.FuelReplacementValue = 20  --gasoline in the tanker will be replaced when gasoline drops below this amount
Config.MaxValueMultipler = 1.0 --the value at which it will hit top speed when nitro is running

Config.CarControl = true --dont change

Config.ElectricCars = {
    ["surge"] = "electric",
    ["iwagen"] = "electric",
    ["voltic"] = "electric",
    ["voltic2"] = "electric",
    ["raiden"] = "electric",
    ["cyclone"] = "electric",
    ["tezeract"] = "electric",
    ["neon"] = "electric",
    ["omnisegt"] = "electric",
    ["caddy"] = "electric",
    ["caddy2"] = "electric",
    ["caddy3"] = "electric",
    ["airtug"] = "electric",
    ["rcbandito"] = "electric",
    ["imorgon"] = "electric",
    ["dilettante"] = "electric",
    ["khamelion"] = "electric",
}

Config.Notify = {
    ["noemployee"] = "You don't work at a petrol station.",
    ["noboss"] = "You don't have a petrol station.",
    ["nofuelarea"] = "You need to be in the petrol station to open the boss menu.",
    ["electric"] = "This vehicle is not an electric vehicle.",
    ["electric2"] = "This vehicle is an electric vehicle.",
    ["wrongFuel"] = "The type of gasoline of the car with this jerrycan is different",
    ["noJerry"] = "You don't have a jerry can",
    ["fullTank"] = "The car is already full of gasoline",
    ["itemError"] = "You don't have the required item"
}

Config.TankerProp = {
    [1] = {
        ["prop"] = 1890640474,
        ["img"] = "../images/tank1.png",
        ["left"] = "",
        ["name"] = "prop_storagetank_02b",
        ["id"] = 1,
        ["liter"] = 100,
        ["price"] = 200,
        ["star"] = 1.0,
        ["info"] = 'Thanks to this petrol tanker, your tank will be 100lt. Thanks to its small size, it will fit everywhere.'
    },
    [2] = {
        ["prop"] = -2129526670,
        ["img"] = "../images/tank2.png",
        ["left"] = "",
        ["name"] = "prop_gas_tank_01a",
        ["id"] = 2,
        ["liter"] = 200,
        ["price"] = 400,
        ["star"] = 2.0,
        ["info"] = 'Thanks to this petrol tanker, your tank will be 200lt. Thanks to its small size, it will fit everywhere.'
    },
    [3] = {
        ["prop"] = 1747145311,
        ["img"] = "../images/tank3.png",
        ["left"] = "",
        ["name"] = "prop_storagetank_03b",
        ["id"] = 3,
        ["liter"] = 300,
        ["price"] = 600,
        ["star"] = 3.0,
        ["info"] = 'Thanks to this petrol tanker, your tank will be 300lt. Thanks to its small size, it will fit everywhere.'
    },
    [4] = {
        ["prop"] = 1977052615,
        ["img"] = "../images/tank4.png",
        ["left"] = "left: 7rem;",
        ["name"] = "prop_storagetank_03a",
        ["id"] = 4,
        ["liter"] = 400,
        ["price"] = 800,
        ["star"] = 4.0,
        ["info"] = 'Thanks to this petrol tanker, your tank will be 400lt. Thanks to its small size, it will fit everywhere.'
    },
    [5] = {
        ["prop"] = 416210422,
        ["img"] = "../images/tank5.png",
        ["left"] = "left: 8rem;",
        ["name"] = "",
        ["id"] = 5,
        ["liter"] = 500,
        ["price"] = 1000,
        ["star"] = 5.0,
        ["info"] = 'Thanks to this petrol tanker, your tank will be 500lt. Thanks to its small size, it will fit everywhere.'
    },
    [6] = {
        ["prop"] = -353447166,
        ["img"] = "../images/tank6.png",
        ["left"] = "",
        ["name"] = "prop_storagetank_03",
        ["id"] = 6,
        ["liter"] = 600,
        ["price"] = 1200,
        ["star"] = 5.0,
        ["info"] = 'Thanks to this petrol tanker, your tank will be 600lt. Thanks to its small size, it will fit everywhere.'
    },
    [7] = {
        ["prop"] = -46303329,
        ["img"] = "../images/tank7.png",
        ["left"] = "",
        ["name"] = "prop_gas_tank_02a",
        ["id"] = 7,
        ["liter"] = 700,
        ["price"] = 1400,
        ["star"] = 5.0,
        ["info"] = 'Thanks to this petrol tanker, your tank will be 700lt. Thanks to its small size, it will fit everywhere.'
    },
    [8] = {
        ["prop"] = -9837968,
        ["img"] = "../images/tank8.png",
        ["left"] = "",
        ["name"] = "prop_gas_tank_04a",
        ["id"] = 8,
        ["liter"] = 800,
        ["price"] = 1600,
        ["star"] = 5.0,
        ["info"] = 'Thanks to this petrol tanker, your tank will be 800lt. Thanks to its small size, it will fit everywhere.'
    },
    [9] = {
        ["prop"] = 1754255748,
        ["img"] = "../images/tank9.png",
        ["left"] = "left: 7rem;",
        ["name"] = "prop_rail_tankcar3",
        ["id"] = 9,
        ["liter"] = 900,
        ["price"] = 1800,
        ["star"] = 5.0,
        ["info"] = 'Thanks to this petrol tanker, your tank will be 900lt. Thanks to its small size, it will fit everywhere'
    },
    [10] = {
        ["prop"] = 1518155103,
        ["img"] = "../images/tank10.png",
        ["left"] = "left: 8rem;",
        ["name"] = "prop_rail_tankcar2",
        ["id"] = 10,
        ["liter"] = 1000,
        ["price"] = 2000,
        ["star"] = 5.0,
        ["info"] = 'Thanks to this petrol tanker, your tank will be 1000lt. Thanks to its small size, it will fit everywhere'
    },
}


Config.handling = {
    ["basic"] = {
        ["downshift"] = 2.0,
        ["upshift"] = 2.0,
        ["tractionloss"] = 2.0,
        ["tractionlateral"] = 0.5,
        ["brakeforce"] = 2.0,
        ["tractionmax"] = 0.5,
        ["tractionmin"] = 0.5,
        ["driveinteria"] = 1.2,
    }, 
    ["electric"] = {
        ["downshift"] = 0.0,
        ["upshift"] = 0.0,
        ["tractionloss"] = 0.0,
        ["tractionlateral"] = 0.0,
        ["brakeforce"] = 3.0,
        ["tractionmax"] = 0.0,
        ["tractionmin"] = 0.0,
        ["driveinteria"] = 1.5,
    },
    ["premium"] = {
        ["downshift"] = 3.0,
        ["upshift"] = 3.0,
        ["tractionloss"] = 3.0,
        ["tractionlateral"] = 0.7,
        ["brakeforce"] = 0.7,
        ["tractionmax"] = 0.7,
        ["tractionmin"] = 0.7,
        ["driveinteria"] = 2.0,
    },
}

-- Class multipliers. If you want SUVs to use less fuel, you can change it to anything under 1.0, and vise versa.
Config.Classes = {
	[0] = 1.0, -- Compacts
	[1] = 1.0, -- Sedans
	[2] = 1.0, -- SUVs
	[3] = 1.0, -- Coupes
	[4] = 1.0, -- Muscle
	[5] = 1.0, -- Sports Classics
	[6] = 1.0, -- Sports
	[7] = 1.0, -- Super
	[8] = 1.0, -- Motorcycles
	[9] = 1.0, -- Off-road
	[10] = 1.0, -- Industrial
	[11] = 1.0, -- Utility
	[12] = 50.0, -- Vans
	[13] = 0.0, -- Cycles
	[14] = 1.0, -- Boats
	[15] = 1.0, -- Helicopters
	[16] = 1.0, -- Planes
	[17] = 1.0, -- Service
	[18] = 1.0, -- Emergency
	[19] = 1.0, -- Military
	[20] = 1.0, -- Commercial
	[21] = 1.0, -- Trains
}

-- The left part is at percentage RPM, and the right is how much fuel (divided by 10) you want to remove from the tank every second
Config.FuelUsage = {
	[1.0] = 0.9,
	[0.9] = 0.8,
	[0.8] = 0.7,
	[0.7] = 0.6,
	[0.6] = 0.5,
	[0.5] = 0.4,
	[0.4] = 0.3,
	[0.3] = 0.2,
	[0.2] = 0.1,
	[0.1] = 0.1,
	[0.0] = 0.0,
}



Config.MyStation = {
    ["fillPrice"] = {
        ["electric"] = 20,
        ["basic"] = 15,
        ["premium"] = 35,
        ["nitro"] = 50
    },

    ["defaultGasPrice"] = {
        ["electric"] = 8,
        ["basic"] = 5,
        ["premium"] = 15,
        ["nitro"] = 50
    },

    ["changNamePrice"] = 1000,

    ["tax"] = 3,

    ["level"] = {
        [1] = 100, --level 1 tanker capacity 100
        [2] = 200, --level 2 tanker capacity 200
        [3] = 300, 
        [4] = 400,
        [5] = 500,
        [6] = 600,
        [7] = 700,
        [8] = 800,
        [9] = 900,
        [10] = 1000,
    },

    ["levelXp"] = {
        [1] = 100, --level 1 required xp 100
        [2] = 200, --level 2 required xp 200
        [3] = 300, 
        [4] = 400,
        [5] = 500,
        [6] = 600,
        [7] = 700,
        [8] = 800,
        [9] = 900,
        [10] = 1000,
    },

    ["tankerFillPriceForLiter"] = {
        ["basic"] = 10,
        ["premium"] = 20,
        ["electric"] = 15,
        ["nitro"] = 35,
    }
}


Config.NotifyMenu = {
    ["station"] = {
        ["success"] = {
            ["status"] = true,
            ["message"] = "You have successfully purchased the gas station. You can go to the region and examine your station. Do not forget to review your gas station boss menu."
        },
        ["error"] = {
            ["status"] = false,
            ["message"] = "You don't have enough money to buy this gas station. Check and complete your money and then come to buy it again."
        },
        ["already"] = {
            ["status"] = false,
            ["message"] = "You already have one gas station, you can't buy another one. If you want to buy a new one, you must first transfer your own gas station to someone."
        }
    },
    ["name"] = {
        ["success"] = {
            ["status"] = true,
            ["message"] = "You have successfully changed the name of the gas station.From now on, people will see this name when they buy petrol from your petrol station."
        },
        ["error"] = {
            ["status"] = false,
            ["message"] = "You don't have enough money to change the name of the gas station. Check and complete your money and then come to change it again."
        }
    },
    ["fill"] = {
        ["success"] = {
            ["status"] = true,
            ["message"] = "The tanker filling process has been successfully started. Go to the area marked on your map and fill your tanker, then come back here and empty your tanker."
        },
        ["error"] = {
            ["status"] = false,
            ["message"] = "You don't have enough money to fill the tanker. Check and top up your money and then fill the tanker again."
        },
        ["full"] = {
            ["status"] = false,
            ["message"] = "Your tanker will be full and overflowing, so you cannot load so much petrol. Please check the tanker tank and load petrol accordingly."
        }
    },
    ["price"] = {
        ["success"] = {
            ["status"] = true,
            ["message"] = "You have successfully changed your petrol price and now when you buy petrol, users will buy at the price you have updated. Also remember that if you increase the price too much, no one will buy petrol from you."
        },
    },
    ["gas"] = {
        ["success"] = {
            ["status"] = true,
            ["message"] = "You have successfully purchased petrol. Remember, there will be changes in many features of your vehicle according to the petrol you buy, make sure you buy the right petrol."
        },
        ["error"] = {
            ["status"] = false,
            ["message"] = "You couldn't buy petrol because you didn't have enough money. Please come back to buy petrol when you have enough money. You can look at other petrol stations, maybe you will find cheaper petrol."
        },
        ["electric"] = {
            ["status"] = false,
            ["message"] = "Your vehicle is not an electric vehicle, so you cannot install electricity on this vehicle. If you want to use electricity, you can do this by purchasing an electric vehicle."
        },
        ["electric2"] = {
            ["status"] = false,
            ["message"] = "This vehicle is an electric vehicle, so you cannot load anything other than electricity into this vehicle. Please select the correct type and load it into the vehicle."
        },
        ["tanker"] = {
            ["status"] = false,
            ["message"] = "Unfortunately, the petrol you have selected is not available at this petrol station. You can contact the owner of the petrol station and ask him to fill his tanker or you can go to another petrol station and look for petrol there."
        },
        ["nostation"] = {
            ["status"] = false,
            ["message"] = "The station where you buy petrol does not have an owner, so you will pay double the price when you buy petrol here.If you find a place with an owner, you can get cheaper petrol."
        },
        ["othergas"] = {
            ["status"] = false,
            ["message"] = "There is another petrol in the petrol tank of your car at the moment. You cannot put different different petrols in the petrol tank. Please choose the correct type of petrol."
        },
        ["full"] = {
            ["status"] = false,
            ["message"] = "Your car tank is already full, so you cannot buy more gasoline. Please check your tank and buy gasoline accordingly."
        }
    },
    ["hire"] = {
        ["error"] = {
            ["status"] = false,
            ["message"] = "You can't hire yourself. You're already the owner of the petrol station. If you want to employ people, you may need to hire others."
        }
    },
    ["level"] = {
        ["success"] = {
            ["status"] = true,
            ["message"] = "You have successfully raised your level, now your station has a much higher petrol capacity, so you will fill less tanker and you will be able to use the tanker for longer."
        },
        ["error"] = {
            ["status"] = false,
            ["message"] = "Unfortunately, you have not increased the level of your station, you do not have enough money to do this. Buy more petrol, save money and try to upgrade again."
        }
    },
    ["withdraw"] = {
        ["success"] = {
            ["status"] = true,
            ["message"] = "After you have successfully withdrawn the amount you wanted to withdraw, don't forget to share it with your employees. If you give them too little money, they may stop working with you."
        },
        ["error"] = {
            ["status"] = false,
            ["message"] = "The money you're trying to withdraw isn't in your safe. Work a little harder. Let them buy more petrol from you, save the amount you want and you can withdraw it later."
        }
    },
    ["jerry"] = {
        ["success"] = {
            ["status"] = true,
            ["message"] = "You have successfully purchased a jerry can. You can use this jerry can to refuel your car anywhere you want."
        },
        ["error"] = {
            ["status"] = false,
            ["message"] = "You don't have enough money to buy a jerry can. You can buy a jerry can when you have enough money."
        }
    },
    ["charge"] = {
        ["success"] = {
            ["status"] = true,
            ["message"] = "You have successfully purchased a charger. You can use this charger to charge your electric car anywhere you want."
        },
        ["error"] = {
            ["status"] = false,
            ["message"] = "You don't have enough money to buy a charger. You can buy a charger when you have enough money."
        }
    },
}


Config.Text = {
    ["fuelText"] =  "Refuel",
    ["jerry"] = "Fill up with gas now",
    ["buyGas"] = "Buy Gas",
    ["refuelText"] =  "Take the pump",
    ["ropeDeleteText"] =  "Remove the pump",
    ["electricText"] = "Charge Electric Car",
    ["returnRope"] = "Return Fill Rope",
    ["fillTanker"] = "Fill the Tanker",
    ["buyFuel"] = "Buy Fuel",
    ["takeHose"] = "Take the hose",
    ["jerryCan"] = "Purcahse jerry can",
    ["charger"] = "Purchase Charger"
}



Config.GasStationsBlips = { -- gas station blips
    vector3(49.4187, 2778.793, 58.043), vector3(263.894, 2606.463, 44.983),
    vector3(1039.958, 2671.134, 39.550), vector3(1207.260, 2660.175, 37.899),
    vector3(2539.685, 2594.192, 37.944), vector3(2679.858, 3263.946, 55.240),
    vector3(2005.055, 3773.887, 32.403), vector3(1687.156, 4929.392, 42.078),
    vector3(1701.314, 6416.028, 32.763), vector3(179.857, 6602.839, 31.868),
    vector3(-94.4619, 6419.594, 31.489), vector3(-2554.996, 2334.40, 33.078),
    vector3(-1800.375, 803.661, 138.651), vector3(-1437.622, -276.747, 46.207),
    vector3(-2096.243, -320.286, 13.168), vector3(-724.619, -935.1631, 19.213),
    vector3(-526.019, -1211.003, 18.184), vector3(-70.2148, -1761.792, 29.534),
    vector3(265.648, -1261.309, 29.292), vector3(819.653, -1028.846, 26.403),
    vector3(1208.951, -1402.567, 35.224), vector3(1181.381, -330.847, 69.316),
    vector3(620.843, 269.100, 103.089), vector3(2581.321, 362.039, 108.468),
    vector3(176.631, -1562.025, 29.263), vector3(176.631, -1562.025, 29.263),
    vector3(-319.292, -1471.715, 30.549), vector3(1784.324, 3330.55, 41.253)
}

Config.BuyCoord = vector3(1161.17, -3197.55, -39.01)


Config.GasStations = { -- gas station polyzones
    [1] = {
        zones = {
            vector2(176.89, -1538.26),
            vector2(151.52, -1560.98),
            vector2(168.56, -1577.65),
            vector2(196.97, -1563.64)
        },
        min = 28.2,
        max = 30.3,
        electriccharger = nil,
        electricchargercoords = vector4(175.9, -1546.65, 28.26, 224.29),
    },
    [2] = {
        zones = {
            vector2(-53.03, -1737.50),
            vector2(-92.80, -1751.89),
            vector2(-91.29, -1759.09),
            vector2(-65.53, -1782.58),
            vector2(-36.36, -1751.52)
        },
        min = 28.2,
        max = 30.4,
        electriccharger = nil,
        electricchargercoords = vector4(-51.09, -1767.02, 28.26, 47.16),
    },
    [3] = {
        zones = {
            vector2(-543.94, -1218.18),
            vector2(-533.71, -1191.67),
            vector2(-500.00, -1204.55),
            vector2(-521.97, -1232.58)
        },
        min = 17.4,
        max = 21.04,
        electriccharger = nil,
        electricchargercoords = vector4(-514.06, -1216.25, 17.46, 66.29),
    },
    [4] = {
        zones = { 
            vector2(-696.77, -948.94),
            vector2(-739.47, -951.07),
            vector2(-734.73, -906.5),
            vector2(-711.0, -906.76),
            vector2(-710.65, -903.27),
            vector2(-696.82, -903.21),
        },
        min = 18.0,
        max = 20.4,
        electriccharger = nil,
        electricchargercoords = vector4(-704.64, -935.71, 18.21, 90.02),
    },
    [5] = {
        zones = {
            vector2(243.18, -1281.82),
            vector2(243.94, -1228.41),
            vector2(299.62, -1228.03),
            vector2(300.76, -1286.36)
        },
        min = 28.1,
        max = 31.3,
        electriccharger = nil,
        electricchargercoords = vector4(279.79, -1237.35, 28.35, 181.07),    
    },
    [6] = {
        zones = {
            vector2(798.48, -1017.05),
            vector2(801.89, -1061.74),
            vector2(847.73, -1063.26),
            vector2(845.08, -1015.91)
        },
        min = 25.1,
        max = 28.1,
        electriccharger = nil,
        electricchargercoords = vector4(834.27, -1028.7, 26.16, 88.39),
    },
    [7] = {
        zones = {
            vector2(1212.12, -1381.44),
            vector2(1221.21, -1395.08),
            vector2(1219.70, -1403.41),
            vector2(1207.58, -1417.05),
            vector2(1194.70, -1418.94),
            vector2(1192.80, -1389.02)
        },
        min = 34.1,
        max = 36.3,
        electriccharger = nil,
        electricchargercoords = vector4(1194.41, -1394.44, 34.37, 270.3),
    },
    [8] = {
        zones = {
            vector2(1188.28, -306.38),
            vector2(1145.24, -314.19),
            vector2(1150.81, -346.52),
            vector2(1195.44, -353.92),
            vector2(1197.01, -340.55),
        },
        min = 67.1,
        max = 70.7,
        electriccharger = nil,
        electricchargercoords = vector4(1168.38, -323.56, 68.3, 280.22),
    },
    [9] = {
        zones = {
            vector2(650.76, 229.92),
            vector2(599.24, 256.44),
            vector2(598.48, 271.21),
            vector2(610.61, 287.88),
            vector2(634.85, 289.39),
            vector2(664.77, 271.21)
        },
        min = 101.9,
        max = 104.8,
        electriccharger = nil,
        electricchargercoords = vector4(633.64, 247.22, 102.3, 60.29),
    },
    [10] = {
        zones = {
            vector2(-1460.98, -276.89),
            vector2(-1419.32, -237.12),
            vector2(-1390.91, -270.45),
            vector2(-1435.23, -305.68)
        },
        min = 45.0,
        max = 47.3,
        electriccharger = nil,
        electricchargercoords = vector4(-1420.51, -278.76, 45.26, 137.35),
    },
    [11] = {
        zones = {
            vector2(-2135.61, -327.27),
            vector2(-2134.85, -286.36),
            vector2(-2051.52, -300.00),
            vector2(-2054.55, -345.45),
            vector2(-2081.82, -347.73),
            vector2(-2113.64, -343.18)
        },
        min = 12.0,
        max = 14.3,
        electriccharger = nil,
        electricchargercoords = vector4(-2080.61, -338.52, 12.26, 352.21),
    },
    [12] = {
        zones = {
            vector2(-91.5, 6431.47),
            vector2(-77.83, 6419.75),
            vector2(-101.06, 6397.01),
            vector2(-113.59, 6409.91)
        },
        min = 30.34,
        max = 33.5,
        pumpheightadd = 1.5, 
        electriccharger = nil,
        electricchargercoords =vector4(-98.12, 6403.39, 30.64, 141.49),
    },
    [13] = {
        zones = {
            vector2(167.08, 6631.73),
            vector2(176.47, 6640.66),
            vector2(199.71, 6632.08),
            vector2(202.3, 6597.25),
            vector2(162.95, 6590.22),
            vector2(158.64, 6610.64),
        },
        min = 30.7,
        max = 33.4,
        electriccharger = nil,
        electricchargercoords = vector4(181.14, 6636.17, 30.61, 179.96),
    },
    [14] = {
        zones = {
            vector2(1684.5, 6413.73),
            vector2(1693.67, 6431.38),
            vector2(1721.72, 6428.14),
            vector2(1710.47, 6402.65)
        },
        min = 31.4,
        max = 34.2,
        electriccharger = nil,
        electricchargercoords = vector4(1714.14, 6425.44, 31.79, 155.94),
    },
    [15] = {
        zones = {
            vector2(1696.59, 4939.02),
            vector2(1723.48, 4920.08),
            vector2(1698.11, 4886.74),
            vector2(1669.70, 4907.20),
            vector2(1678.41, 4929.17)
        },
        min = 41.05,
        max = 43.17,
        pumpheightadd = 1.5,
        electriccharger = nil,
        electricchargercoords = vector4(1703.57, 4937.23, 41.08, 55.74),
    },
    [16] = {
        zones = {
            vector2(1972.35, 3777.27),
            vector2(1989.02, 3748.11),
            vector2(2018.18, 3762.12),
            vector2(2001.52, 3790.91)
        },
        min = 31.18,
        max = 33.60, 
        pumpheightadd = 1.5, 
        electriccharger = nil,
        electricchargercoords = vector4(1994.54, 3778.44, 31.18, 215.25),
    },
    [17] = {
        zones = {
            vector2(1774.24, 3308.71),
            vector2(1752.65, 3345.83),
            vector2(1784.47, 3357.95),
            vector2(1808.71, 3321.21)
        },
        min = 39.0,
        max = 44.6,
        pumpheightadd = 1.5, 
        electriccharger = nil,
        electricchargercoords = vector4(1770.86, 3337.97, 40.43, 301.1),
    },
    [18] = {
        zones = {
            vector2(2671.21, 3290.53),
            vector2(2649.62, 3254.55),
            vector2(2682.95, 3237.50),
            vector2(2703.79, 3275.38)
        },
        min = 54.24,
        max = 56.4,
        pumpheightadd = 1.5, 
        electriccharger = nil,
        electricchargercoords = vector4(2690.25, 3265.62, 54.24, 58.98),
    },
    [19] = {
        zones = {
            vector2(1188.64, 2651.89),
            vector2(1202.27, 2663.64),
            vector2(1212.50, 2661.74),
            vector2(1217.05, 2651.52),
            vector2(1210.61, 2633.33),
            vector2(1201.52, 2638.26)
        },
        min = 36.7,
        max = 38.85,
        pumpheightadd = 1.5,
        electriccharger = nil,
        electricchargercoords  = vector4(1208.26, 2649.46, 36.85, 222.32),
    },
    [20] = {
        zones = {
            vector2(1026.14, 2669.70),
            vector2(1028.03, 2640.91),
            vector2(1058.33, 2640.53),
            vector2(1055.30, 2668.94)
        },
        min = 38.24,
        max = 40.55,
        pumpheightadd = 1.5, 
        electriccharger = nil,
        electricchargercoords = vector4(1033.32, 2662.91, 38.55, 95.38),
    },
    [21] = {
        zones = {
            vector2(269.70, 2606.44),
            vector2(275.38, 2585.23),
            vector2(241.29, 2576.52),
            vector2(235.23, 2609.09),
            vector2(268.56, 2617.05)
        },
        min = 43.60,
        max = 45.95,
        pumpheightadd = 1.5, 
        electriccharger = nil,
        electricchargercoords = vector4(267.96, 2599.47, 43.69, 5.8),
    },
    [22] = {
        zones = {
            vector2(46.59, 2795.45),
            vector2(27.65, 2775.76),
            vector2(49.24, 2754.55),
            vector2(68.56, 2778.03)
        },
        min = 56.8,
        max = 58.9,
        pumpheightadd = 1.5,
        electriccharger = nil,
        electricchargercoords = vector4(50.21, 2787.38, 56.88, 147.2),
    },
    [23] = {
        zones = {
            vector2(-2562.12, 2340.53),
            vector2(-2560.98, 2299.62),
            vector2(-2514.39, 2300.76),
            vector2(-2516.29, 2314.02),
            vector2(-2523.86, 2344.70)
        },
        min = 32.05,
        max = 34.08,
        electriccharger = nil,
        electricchargercoords = vector4(-2570.04, 2317.1, 32.22, 21.29),
    },
    [24] = {
        zones = {
            vector2(2545.08, 2601.14),
            vector2(2556.06, 2573.11),
            vector2(2545.83, 2568.56),
            vector2(2531.06, 2601.14),
            vector2(2540.91, 2599.24)
        },
        min = 36.94,
        max = 38.94,
        pumpheightadd = 1.5,
        electriccharger = nil,
        electricchargercoords = vector4(2545.81, 2586.18, 36.94, 83.74),
    },
    [25] = {
        zones = {
            vector2(2540.15, 373.86),
            vector2(2538.26, 345.83),
            vector2(2592.80, 343.56),
            vector2(2594.70, 369.70),
            vector2(2557.58, 384.85)
        },
        min = 107.4,
        max = 109.4,
        electriccharger = nil,
        electricchargercoords = vector4(2561.24, 357.3, 107.62, 266.65),
    },
    [26] = {
        zones = {
            vector2(-1820.41, 767.31),
            vector2(-1775.49, 802.95),
            vector2(-1798.5, 828.42),
            vector2(-1841.71, 791.66)
        },
        min = 136.64,
        max = 139.9,
        electriccharger = nil,
        electricchargercoords = vector4(-1819.22, 798.51, 137.16, 315.13),
    },
    [27] = {
        zones = {
            vector2(-354.55, -1452.65),
            vector2(-354.17, -1499.62),
            vector2(-301.52, -1497.73),
            vector2(-296.59, -1453.03)
        },
        min = 29.5,
        max = 31.9,
        electriccharger = nil,
        electricchargercoords = vector4(-341.63, -1459.39, 29.76, 271.73),
    },
}

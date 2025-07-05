return {
	['testburger'] = {
		label = 'Test Burger',
		weight = 220,
		degrade = 60,
		client = {
			status = { hunger = 200000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			export = 'ox_inventory_examples.testburger'
		},
		server = {
			export = 'ox_inventory_examples.testburger',
			test = 'what an amazingly delicious burger, amirite?'
		},
		buttons = {
			{
				label = 'Lick it',
				action = function(slot)
					print('You licked the burger')
				end
			},
			{
				label = 'Squeeze it',
				action = function(slot)
					print('You squeezed the burger :(')
				end
			},
			{
				label = 'What do you call a vegan burger?',
				group = 'Hamburger Puns',
				action = function(slot)
					print('A misteak.')
				end
			},
			{
				label = 'What do frogs like to eat with their hamburgers?',
				group = 'Hamburger Puns',
				action = function(slot)
					print('French flies.')
				end
			},
			{
				label = 'Why were the burger and fries running?',
				group = 'Hamburger Puns',
				action = function(slot)
					print('Because they\'re fast food.')
				end
			}
		},
		consume = 0.3
	},

	['bandage'] = {
		label = 'Bandage',
		weight = 115,
		client = {
			anim = { dict = 'missheistdockssetup1clipboard@idle_a', clip = 'idle_a', flag = 49 },
			prop = { model = `prop_rolled_sock_02`, pos = vec3(-0.14, -0.14, -0.08), rot = vec3(-50.0, -50.0, 0.0) },
			disable = { move = true, car = true, combat = true },
			usetime = 2500,
		}
	},

	['dirty_money'] = {
		label = 'Dirty Money',
	},

	['burger'] = {
		label = 'Burger',
		weight = 25,
		degrade = 4320, -- Food
		client = {
			export = 'player-status.usingBurger',
		},
	},

	['hotdog'] = {
		label = 'Hotdog',
		weight = 45,
		degrade = 4320, -- Food
		client = {
			export = 'player-status.hotdog',
		},
		close = true,
	},

	['banhcuon_leningrad'] = {
		label = 'Bánh cuộn Leningrad',
		weight = 45,
		degrade = 4320, -- Food
		client = {
			export = 'player-status.usingLeningrad',
		},
		close = true,
	},

	['cahoikemtrung'] = {
		label = 'Cá hồi Kem Trứng',
		weight = 30,
		degrade = 4320, -- Food
		client = {
			export = 'player-status.usingCahoikemtrung',
		},
		close = true,
	},

	['hacao'] = {
		label = 'Há cảo',
		weight = 45,
		degrade = 4320, -- Food
		client = {
			export = 'player-status.hacao',
		},
		close = true,
	},

	['tieulongbao'] = {
		label = 'Tiểu Long Bao',
		weight = 45,
		degrade = 4320, -- Food
		client = {
			export = 'player-status.tieulongbao',
		},
		close = true,
	},

	['suicao'] = {
		label = 'Sủi cảo',
		weight = 45,
		degrade = 4320, -- Food
		client = {
			export = 'player-status.suicao',
		},
		close = true,
	},

	['mily'] = {
		label = 'Mì ly',
		weight = 45,
		degrade = 4320, -- Food
		client = {
			export = 'player-status.mily',
		},
		close = true,
	},

	['onigiri'] = {
		label = 'Cơm nắm',
		weight = 80,
		degrade = 4320, -- Food
		client = {
			export = 'player-status.onigiri',
		},
		close = true,
	},

	['bread'] = {
		label = 'Bánh mì không',
		weight = 50,
		degrade = 4320, -- Food
		client = {
			export = 'player-status.bread',
		},
		close = true,
	},

	['breadmeat'] = {
		label = 'Bánh mì thịt',
		weight = 30,
		degrade = 4320, -- Food
		client = {
			export = 'player-status.breadmeat',
		},
		close = true,
	},

	['sandwich'] = {
		label = 'Sandwich',
		weight = 30,
		degrade = 4320, -- Food
		client = {
			export = 'player-status.sandwich',
		},
		close = true,
	},
	
	['milkbox'] = {
		label = 'Sữa hộp (180ml)',
		weight = 18,
		degrade = 4320, -- Food
		client = {
			export = 'player-status.milkbox',
		},
		close = true,
	},

	['dabao-xoai'] = {
		label = 'Đá bào Xoài',
		weight = 18,
		degrade = 4320, -- Food
		client = {
			export = 'player-status.dabao',
		},
		close = true,
	},

	['dabao-duahau'] = {
		label = 'Đá bào Dưa hấu',
		weight = 18,
		degrade = 4320, -- Food
		client = {
			export = 'player-status.dabao',
		},
		close = true,
	},

	['dabao-kiwi'] = {
		label = 'Đá bào Kiwi',
		weight = 18,
		degrade = 4320, -- Food
		client = {
			export = 'player-status.dabao',
		},
		close = true,
	},


	['cola'] = {
		label = 'eCola',
		weight = 15,
		degrade = 4320, -- Food
		client = {
			export = 'player-status.usingCola',
		}
	},

	['pd_coffee'] = {
		label = 'Coffee Cup',
		weight = 15,
		degrade = 4320, -- Food
		client = {
			export = 'player-status.usingCoffee',
		}
	},

	['pd_donus'] = {
		label = 'Donus Socola',
		weight = 25,
		degrade = 4320, -- Food
		client = {
			export = 'player-status.usingDonus',
		}
	},

	['tie'] = {
		label = 'Hair Tie',
		weight = 25,
		consume = 0.005,
		client = {
			export = 'vHairTie.Tie',
		}
	},

	['parachute'] = {
		label = 'Parachute',
		weight = 8000,
		stack = false,
		client = {
			anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
			usetime = 1500
		}
	},

	['garbage'] = {
		label = 'Garbage',
	},

	['paperbag'] = {
		label = 'Paper Bag',
		weight = 1,
		stack = false,
		close = false,
		consume = 0
	},

	['identification'] = {
		label = 'Identification',
	},

	['panties'] = {
		label = 'Knickers',
		weight = 10,
		consume = 0,
		client = {
			status = { thirst = -100000, stress = -25000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_cs_panties_02`, pos = vec3(0.03, 0.0, 0.02), rot = vec3(0.0, -13.5, -1.5) },
			usetime = 2500,
		}
	},

	['lockpick'] = {
		label = 'Lockpick',
		weight = 160,
		durability = 100,
		client = {
			export = 'vContainerRobbery.lockpick'
		},
		consume = 0.1,
		close = true,
	},	

	['money'] = {
		label = 'Money',
	},

	['mustard'] = {
		label = 'Mustard',
		weight = 500,
		client = {
			status = { hunger = 25000, thirst = 25000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_food_mustard`, pos = vec3(0.01, 0.0, -0.07), rot = vec3(1.0, 1.0, -1.5) },
			usetime = 2500,
			notification = 'You.. drank mustard'
		}
	},

	['water'] = {
		label = 'Water',
		weight = 10,
		client = {
			export = 'player-status.usingWater'
		}
	},

	['radio'] = {
		label = 'Radio',
		weight = 1000,
		stack = false,
		allowArmed = true
	},

	['armour'] = {
		label = 'Bulletproof Vest',
		weight = 3000,
		stack = false,
		client = {
			disable = {
				sprint = true
			},
			anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
			usetime = 10000
		}
	},

	['clothing'] = {
		label = 'Clothing',
		consume = 0,
	},

	['mastercard'] = {
		label = 'Mastercard',
		stack = false,
		weight = 10,
	},

	["alive_chicken"] = {
		label = "Living chicken",
		weight = 1,
		stack = true,
		close = true,
	},

	["blowpipe"] = {
		label = "Blowtorch",
		weight = 2,
		stack = true,
		close = true,
	},

	["cannabis"] = {
		label = "Cannabis",
		weight = 3,
		stack = true,
		close = true,
	},

	["carokit"] = {
		label = "Body Kit",
		weight = 3,
		stack = true,
		close = true,
	},

	["carotool"] = {
		label = "Tools",
		weight = 2,
		stack = true,
		close = true,
	},

	["clothe"] = {
		label = "Cloth",
		weight = 1,
		stack = true,
		close = true,
	},

	["cutted_wood"] = {
		label = "Cut wood",
		weight = 1,
		stack = true,
		close = true,
	},

	["essence"] = {
		label = "Gas",
		weight = 1,
		stack = true,
		close = true,
	},

	["fabric"] = {
		label = "Fabric",
		weight = 1,
		stack = true,
		close = true,
	},

	["fish"] = {
		label = "Fish",
		weight = 1,
		stack = true,
		close = true,
	},

	["fixkit"] = {
		label = "Repair Kit",
		weight = 3,
		stack = true,
		close = true,
	},

	["fixtool"] = {
		label = "Repair Tools",
		weight = 2,
		stack = true,
		close = true,
	},

	["gazbottle"] = {
		label = "Gas Bottle",
		weight = 2,
		stack = true,
		close = true,
	},

	["marijuana"] = {
		label = "Marijuana",
		weight = 2,
		stack = true,
		close = true,
	},

	["medikit"] = {
		label = "Medikit",
		weight = 2,
		stack = true,
		close = true,
	},

	["packaged_chicken"] = {
		label = "Chicken fillet",
		weight = 1,
		stack = true,
		close = true,
	},

	["packaged_plank"] = {
		label = "Packaged wood",
		weight = 1,
		stack = true,
		close = true,
	},

	["petrol"] = {
		label = "Oil",
		weight = 1,
		stack = true,
		close = true,
	},

	["petrol_raffin"] = {
		label = "Processed oil",
		weight = 1,
		stack = true,
		close = true,
	},

	["slaughtered_chicken"] = {
		label = "Slaughtered chicken",
		weight = 1,
		stack = true,
		close = true,
	},

	["stone"] = {
		label = "Stone",
		weight = 1,
		stack = true,
		close = true,
	},

	["washed_stone"] = {
		label = "Washed stone",
		weight = 1,
		stack = true,
		close = true,
	},

	["wood"] = {
		label = "Wood",
		weight = 1,
		stack = true,
		close = true,
	},

	["wool"] = {
		label = "Wool",
		weight = 1,
		stack = true,
		close = true,
	},

	-- Weapon Components by Jonhien (v.cartier) --

	["suppressor"] = {
		label = "Standard Suppressor",
		weight = 1,
		stack = false,
		close = true,
	},
	["flashlight"] = {
		label = "Standard Flashlight",
		weight = 1,
		stack = false,
		close = true,
	},
	["grip"] = {
		label = "Standard Grip",
		weight = 1,
		stack = false,
		close = true,
	},
	["skin"] = {
		label = "Standard Skin",
		weight = 1,
		stack = false,
		close = true,
	},

	------------------------------------------ FISHING ------------------------------------------
	['casualfishingrod'] = {
		label = 'Cần câu Casual',
		weight = 107,
		stack = false,
		durability = 100,
		client = {
			export = 'vFishing.UseCasualRod'
		},
		consume = 0.02,
	},
	['midfishingrod'] = {
		label = 'Cần câu Mid',
		weight = 258,
		stack = false,
		durability = 100,
		client = {
			export = 'vFishing.UseMidRod'
		},
		consume = 0.01,
	},
	['topfishingrod'] = {
		label = 'Cần câu Top',
		weight = 514,
		stack = false,
		durability = 100,
		client = {
			export = 'vFishing.UseTopRod'
		},
		consume = 0.005,
	},

	['baitlura'] = {
		label = 'Mồi câu cá',
		degrade = 2880,
		weight = 2,
		stack = true,
		close = true,
	},
	
	['fish_bluegill'] = {
        label = 'Cá mang xanh',
        weight = 100,
        stack = true,
    },
    ['fish_pinksalmon'] = {
        label = 'Cá hồi hồng',
        weight = 200,
        stack = true,
    },
    ['fish_americanshad'] = {
        label = 'Cá trích Mỹ',
        weight = 100,
        stack = true,
    },
    ['fish_brooktrout'] = {
        label = 'Cá hồi suối',
        weight = 200,
        stack = true,
    },
    ['fish_steelhead'] = {
        label = 'Cá hồi vân',
        weight = 100,
        stack = true,
    },
    ['fish_salmon'] = {
        label = 'Cá hồi',
        weight = 400,
        stack = true,
    },
    ['fish_largemouthbass'] = {
        label = 'Cá vược miệng rộng',
        weight = 250,
        stack = true,
    },
    ['fish_calicobass'] = {
        label = 'Cá chẽm',
        weight = 300,
        stack = true,
    },
    ['fish_stripedbass'] = {
        label = 'Cá vược vằn',
        weight = 300,
        stack = true,
    },
    ['fish_chinooksalmon'] = {
        label = 'Cá hồi Chinook',
        weight = 300,
        stack = true,
    },
    ['fish_pufferfish'] = {
        label = 'Cá Nóc',
        weight = 200,
        stack = true,
    },


	['evidence_bag'] = {
		label = 'Filled Evidence Bag',
		weight = 100,
		stack = false,
	},
	
	['empty_evidence_bag'] = {
		label = 'Empty Evidence Bag',
		weight = 100,
		stack = true,
	},
	
	['bullet_case'] = {
		label = 'Vỏ đạn',
		weight = 3,
		stack = true,
	},

	['pizza_box'] = {
		label = 'Pizza Box',
		weight = 90,
		degrade = 10080,
		client = {
			export = 'vPizzaDelivery.PizzaBox',
		},
	},

    ['fish_yellowtailamberjack'] = {
        label = 'Cá cam',
        weight = 1800,
        stack = true,
    },
    ['fish_lingcod'] = {
        label = 'Cá mú bông',
        weight = 3100,
        stack = true,
    },
    ['fish_whiteseabass'] = {
        label = 'Cá đù',
        weight = 4300,
        stack = true,
    },


    ['fish_shark'] = {
        label = 'Cá mập con',
        weight = 6000,
        stack = true,
    },
    ['fish_tuna'] = {
        label = 'Cá ngừ đại dương',
        weight = 5000,
        stack = true,
    },
	

	["phone"] = {
		label = "Phone",
		weight = 190,
		stack = false,
		consume = 0,
		client = {
			export = "lb-phone.UsePhoneItem",
			remove = function()
				TriggerEvent("lb-phone:itemRemoved")
			end,
			add = function()
				TriggerEvent("lb-phone:itemAdded")
			end
		}
	},

	 ['simcard'] = {
        label = 'Sim Card',
        weight = 50,
        stack = false,
        close = true,
        consume = 0,
        server = { export = "lb-phone-simcards.simcard" },
    },

	['handcuff'] = {
		label = 'Hand-Cuff',
		weight = 425 ,
		stack = true,
		close = true,
	},

	['spike'] = {
		label = 'Spikes Short',
		weight = 3050,
		stack = true,
		client = {
			export = 'vSpikes.PlaceSpike',
		},
		close = true,
	},
	['spike2'] = {
		label = 'Spikes Long',
		weight = 6100,
		stack = true,
		client = {
			export = 'vSpikes.PlaceSpikeLong',
		},
		close = true,
	},

	['policeshield'] = {
		label = 'Riot Shield',
		weight = 6500,
		stack = false,
		close = true,
	},

	["vehiclekey"] = {
		label = "Vehicle Keys",
		weight = 10,
		stack = false
	},

	["access_card"] = {
		label = "Access Card",
		weight = 10,
		stack = false
	},

	["key"] = {
		label = "Chìa khóa",
		weight = 10,
		stack = true,
	},

	["housekey"] = {
		label = "House Keys",
		weight = 10,
		stack = false
	},

	["weed"] = {
		label = "Búp cần sa (OG)",
		description = 'Bạn có thể dùng nó với Giấy cuốn cần sa',
		weight = 1,
		degrade = 7200,
		stack = true,
		client = {
			export = 'if-drugs.weed',
		},
	},

	["indoor_weed"] = {
		label = "Búp cần sa (Indoor)",
		description = 'Bạn có thể dùng nó với Giấy cuốn cần sa',
		weight = 1,
		degrade = 7200,
		stack = true,
		client = {
			export = 'if-drugs.indoor_weed',
		},
	},

	-- ["vaccine"] = {
	-- 	label = "Vaccine",
	-- 	description = 'Bạn có thể dùng để điều trị nhiễm bệnh từ đại dịch.',
	-- 	weight = 10,
	-- 	client = {
	-- 		export = 'vHalloween.usingVaccine',
	-- 	},
	-- 	consume = 0.5,
	-- },


	["vrow"] = {
		label = "Giấy cuốn cần sa",
		description = 'Dùng để cuốn Búp cần sa thành 1 điếu cần',
		weight = 13,
		stack = true
	},

	["joint"] = {
		label = "Điếu cần sa",
		description = 'Tác dụng: Hồi lại 1 lương máu tương ứng với độ nghiện của nhân vật trong 1 khoảng thời gian',
		weight = 14,
		stack = true,
		client = {
			export = 'if-drugs.joint',
		},
	},

	["cocaine"] = {
		label = "Á phiện trắng",
		description = 'Tác dụng: Giảm các sát thương từ các loại vũ khí trong 1 khoảng thời gian, thời gian tương ứng vói độ nghiện của nhân vật',
		weight = 10,
		stack = true,
		client = {
			export = 'if-drugs.cocaine',
		},
	},

	["heroine"] = {
		label = "Bạch phiến",
		description = 'Tác dụng: Không còn thấy đói/khát trong 1 khoảng thời gian, thời gian tương ứng vói độ nghiện của nhân vật',
		weight = 10,
		stack = true,
		client = {
			export = 'if-drugs.heroine',
		},
	},

	["meth"] = {
		label = "Methamphetamine",
		description = 'Tác dụng: Tăng 1 lượng giáp tối đa (dưới 50 giáp) tương ứng với độ nghiện của nhân vật trong 1 khoảng thời gian',
		weight = 10,
		stack = true,
		client = {
			export = 'if-drugs.meth',
		},
	},

	["methadone"] = {
		label = "Methadone",
		description = 'Tác dụng: Giảm độ nghiện của nhân vật',
		weight = 10,
		stack = true
	},

	["spraycan"] = {
		label = "Spray Can",
		weight = 40,
		stack = false,
		close = true,
	},

	["spray_graffiti"] = {
		label = "Spray Can",
		weight = 40,
		stack = false,
		close = true,
		client = {
			export = 'vGraffiti.graffiti'
		},
		consume = 0.05,
	},

	["idcard"] = {
		label = "Identity Card",
		weight = 100,
		stack = false,
	},

	["licenses"] = {
		label = "Licenses Card",
		weight = 100,
		stack = false,
	},

	["dice"] = {
		label = "Xúc xắc",
		weight = 480,
		consume = 0.01,
		client = {
			export = 'gamble_dice.dice',
		},
	},


	['materials'] = {
		label = 'Materials',
		weight = 80,
		stack = true,
	},
	['scrap_metal'] = {
		label = 'Scrap Metal (2)',
		weight = 80,
		stack = true,
	},

	['scrapmetal'] = {
		label = 'Scrap Metal',
		weight = 80,
		stack = true,
	},

	["steel"] = {
		label = "Steel",
		weight = 1,
		stack = true,
	},

	["aluminum"] = {
		label = "Aluminum",
		weight = 1,
		stack = true,
	},

	["copper"] = {
		label = "Đồng",
		weight = 1,
		stack = true,
	},

	["plastic"] = {
		label = "Plastic",
		weight = 1,
		stack = true,
	},

	["rubber"] = {
		label = "Rubber",
		weight = 1,
		stack = true,
	},

	["gunpowder"] = {
		label = "Gunpowder",
		weight = 1,
		stack = true,
	},

	['backpack'] = {
		label = 'Backpack',
		weight = 220,
		stack = false,
		consume = 0,
		client = {
			export = 'advanced_backpack.openBackpack'
		}
	},

	["binoculars"] = {
		label = "Ống nhòm",
		weight = 655,
		stack = false,
	},

	["toolkit"] = {
		label = "Toolkit",
		weight = 1000,
		stack = false,
		consume = 0,
		durability = 100,
		client = {
			export = 'vehicleToolkit.toolkit'
		}
	},

	-- ['toolbox'] = {
	-- 	label = 'Toolbox',
	-- 	description = "Usefull for working on vehicles",
	-- 	weight = 500,
	-- 	stack = true
	-- },

	['bonnet'] = {
		label = 'Bonnet',
		description = "A bonnet from a vehicle",
		weight = 500,
		stack = true
	},

	['boot'] = {
		label = 'Trunk',
		description = "A trunk from a vehicle",
		weight = 500,
		stack = true
	},

	['door'] = {
		label = 'Door',
		description = "A door from a vehicle",
		weight = 500,
		stack = true
	},

	['engine'] = {
		label = 'Engine',
		description = "A engine from a vehicle",
		weight = 500,
		stack = true
	},

	['wheel'] = {
		label = 'Wheel',
		description = "A wheel from a vehicle",
		weight = 500,
		stack = true
	},


	['breath_alcohol_tester'] = {
		label = 'Alcohol Test',
		description = "Máy đo nòng độ cồn",
		weight = 500,
		stack = true
	},

	['vodka'] = {
		label = 'Vodka',
		weight = 100,
		stack = true,
	},

	['whiskey'] = {
		label = 'Whiskey',
		weight = 100,
		stack = true,
	},

	['b52-cocktail'] = {
		label = 'B52 Cocktail',
		weight = 100,
		stack = true,
	},

	['jagerbomb-cocktail'] = {
		label = 'JagerBomb Cocktail',
		weight = 100,
		stack = true,
	},

	['jagermeister'] = {
		label = 'Jagermeister',
		weight = 100,
		stack = true,
	},

	['knockout-cocktail'] = {
		label = 'Knockout Cocktail',
		weight = 100,
		stack = true,
	},

	['macallan-1926'] = {
		label = 'Macallan 1926',
		weight = 100,
		stack = true,
	},

	['rum'] = {
		label = 'Rượu Rum',
		weight = 100,
		stack = true,
	},

	['vodkanga'] = {
		label = 'Vodka Nga',
		weight = 100,
		stack = true,
	},

	['medkit'] = {
		label = 'Medkit',
		weight = 1000,
		stack = false,
	},

	['ventilation'] = {
		label = 'Ventilation',
		weight = 1000,
		stack = false,
	},

	['ventilation_plus'] = {
		label = 'Ventilation Plus',
		weight = 1000,
		stack = false,
	},

	['heater'] = {
		label = 'Heater',
		weight = 1000,
		stack = false,
	},

	['heater_plus'] = {
		label = 'Heater Plus',
		weight = 1000,
		stack = false,
	},

	["pot"] = {
		label = 'Pot',
		weight = 1,
		stack = false,
	},

	["pot_plus"] = {
		label = 'Pot Plus',
		weight = 5,
		stack = false,
	},


	["water_tank"] = {
		label = 'Water Tank',
		weight = 100,
		stack = false,
	},


	["water_bottle_big"] = {
		label = 'Water Bottle Big',
		weight = 200,
		stack = false,
	},


	["watering_can"] = {
		label = 'Watering Can',
		weight = 500,
		stack = false,
	},
	
	["weed_indoor_seed"] = {
		label = 'In-door Seed',
		weight = 3,
		stack = false,
	},

	["weed_white_widow_seed"] = {
		label = 'White Widow Seed',
		weight = 3,
		stack = false,
	},

	["weed_og_kush_seed"] = {
		label = 'OG Kush Seed',
		weight = 3,
		stack = false,
	},

	["weed_purple_haze_seed"] = {
		label = 'Purple Haze Seed',
		weight = 4,
		stack = false,
	},

	["weed_gorilla_glue_seed"] = {
		label = 'Gorilla Glue Seed',
		weight = 5,
		stack = false,
	},

	["spray"] = {
		label = "Spray",
		weight = 1,
		stack = true,
		close = true,
	},

	["spray_remover"] = {
		label = "Spray Remover",
		weight = 1,
		stack = true,
		close = true,
	},

	['wrench'] = {
		label = 'Wrench',
		weight = 160,
	},
	['broom'] = {
		label = 'Broom',
		weight = 160,
	},
	['katana'] = {
		label = 'Katana',
		weight = 160,
	},
	['dildo'] = {
		label = 'Dildo',
		weight = 160,
	},
	['cleaver'] = {
		label = 'Cleaver',
		weight = 160,
	},
	['screwdvr'] = {
		label = 'Screwdvr',
		weight = 160,
	},
	['racket'] = {
		label = 'Racket',
		weight = 160,
	},
	['hammer'] = {
		label = 'Hammer',
		weight = 160,
	},
	['fireaxe'] = {
		label = 'Fireaxe',
		weight = 160,
	},

	['weapon_book'] = {
		label = 'Weapon Book',
		weight = 160,
	},
	['laser_sight'] = {
		label = 'Laser Sight',
		weight = 160,
	},
	
	["white_spray"] = {
		label = "White Spray",
		weight = 40,
		stack = false,
		close = true,
	},

	["scraper"] = {
		label = "Scraper",
		weight = 40,
		stack = false,
		close = true,
	},

	["paint_spray"] = {
		label = "Paint Spray",
		weight = 40,
		stack = false,
		close = true,
	},

	['bodycam'] = {
		label = 'Bodycam',
		weight = 160,
	},

	['dashcam'] = {
		label = 'Dashcam',
		weight = 160,
	},

	["v-vape"] = {
		label = "Vape I",
		description = 'Đây là cây Vape loại 1 do công ty V sản xuất vào tháng 6, 2024',
		stack = true,
		client = {
			export = 'vVape.vape',
		},
		weight = 160,
		durability = 100,
		consume = 0.1,
		close = true,
	},

	["purple-lean"] = {
		label = "Purple Lean",
		description = 'Purple Lean, Mã: FuckFakeG, được thiết kế bởi Dasion Tran vào ngày 2 tháng 6 năm 2024.',
		stack = true,
		weight = 160,
		durability = 100,
		consume = 0.2,
		close = true,

		client = {
			export = 'vLean.purple-lean',
		},
	},

	["cigarettes_pack"] = {
		label = "Gói thuốc",
		stack = true,
		weight = 160,
		durability = 100,
		consume = 0.1,
		close = true,

		client = {
			export = 'vSmoke.OpenCigarettesPack',
		},
	},


	["bbdc_chains"] = {
		label = "BBDC Chain",
		description = 'BBDC Chains là phần quà tri ân từ nhà thiết kế hdothowl gửi đến BBDC Gang.',
		stack = false,
		weight = 160,
		close = true,
		consume = 0.0001,
		client = {
			export = 'vChains.bbdc_chains',
		},
	},

	["crips_chains"] = {
		label = "Crips Chain",
		stack = false,
		weight = 160,
		close = true,
		consume = 0.0001,
		client = {
			export = 'vChains.crips_chains',
		},
	},

	["umbrella"] = {
		label = "Umbrella",
		stack = false,
		weight = 160,
		close = true,
		consume = 0.03,
		decay = true,
		client = {
			export = 'advanced_umbrella.umbrella',
		},
	},

	["caralarm"] = {
		label = "Standard Alarm",
		stack = true,
		weight = 350,
		client = {
			export = 'vAlarm.Standard',
		},
	},
	["caralarm2"] = {
		label = "Advanced Alarm",
		stack = true,
		weight = 350,
		close = true,
		client = {
			export = 'vAlarm.Advanced',
		},
	},
	["caralarm3"] = {
		label = "High-class Alarm",
		stack = true,
		weight = 350,
		client = {
			export = 'vAlarm.HighClass',
		},
	},

	["carlock"] = {
		label = "Standard Lock",
		stack = true,
		weight = 350,
		client = {
			export = 'vAlarm.StandardLock',
		},
	},
	["carlock2"] = {
		label = "Advanced Lock",
		stack = true,
		weight = 350,
		close = true,
		client = {
			export = 'vAlarm.AdvancedLock',
		},
	},
	["carlock3"] = {
		label = "High-class Lock",
		stack = true,
		weight = 350,
		client = {
			export = 'vAlarm.HighClassLock',
		},
	},


	["carplay"] = {
		label = "Car Play",
		stack = false,
		weight = 45,
		close = true,
	},

	["radioinstallar"] = {
		label = "Bộ cài đặt Car Play",
		stack = false,
		weight = 45,
		close = true,
	},

	['tablet'] = {
		label = 'Tablet',
		weight = 500,
		description = 'Tablet được sản xuất bởi Tunershop từ nhà phát triển DJs.',
		stack = false,
		client = {
			export = 'rahe-racing.racingtablet',
		}
	},

	['chip'] = {
		label = 'Chip',
		description = 'Chip được sử dụng để chơi Poker tại Casino.',
	},

	['black_chip'] = {
		label = 'Chip (Black)',
		description = 'Chip được sử dụng để chơi các trò chơi tại Casino.',
	},

	['lucky_ticket'] = {
		label = 'Lucky Wheel Ticket',
		description = 'Lucky Wheel Ticket dùng để quay vòng quay may mắn tại Casino.',
	},

	-- ['test_chip'] = {
	-- 	label = 'Chip',
	-- 	description = 'Chip được sử dụng để Test.',
	-- },

	['plate'] = {
		label = 'Biển số xe',
		weight = 500,
		description = 'Có thể dùng để thay đổi biển số xe.',
		stack = false,
		client = {
			export = 'vFakePlate.PlacePlate',
		}
	},

	['blueprint_glock19'] = {
		label = 'Bản vẽ Glock-19',
		weight = 5,
		stack = true,
	},

	['blueprint_glock19g1'] = {
		label = 'Bản vẽ Glock-19 G1',
		weight = 5,
		stack = true,
	},
	
	['blueprint_tec9'] = {
		label = 'Bản vẽ TEC-9',
		weight = 5,
		stack = true,
	},

	['blueprint_b1911'] = {
		label = 'Bản vẽ Beretta 1911',
		weight = 5,
		stack = true,
	},

	['blueprint_drako'] = {
		label = 'Bản vẽ Drako',
		weight = 5,
		stack = true,
	},

	['blueprint_g17g4t'] = {
		label = 'Bản vẽ Glock-17 G4T',
		weight = 5,
		stack = true,
	},

	['blueprint_glocksemi'] = {
		label = 'Bản vẽ Glock-Semi',
		weight = 5,
		stack = true,
	},

	['blueprint_hkc45'] = {
		label = 'Bản vẽ HKC-45',
		weight = 5,
		stack = true,
	},

	['blueprint_hkmp5k'] = {
		label = 'Bản vẽ H&K MP5K',
		weight = 5,
		stack = true,
	},

	['blueprint_j941psl'] = {
		label = 'Bản vẽ J941PSL',
		weight = 5,
		stack = true,
	},

	['blueprint_kscmp9t'] = {
		label = 'Bản vẽ KSC MP9 TAN',
		weight = 5,
		stack = true,
	},

	['blueprint_mb500'] = {
		label = 'Bản vẽ Mossberg 500',
		weight = 5,
		stack = true,
	},

	['blueprint_renetti'] = {
		label = 'Bản vẽ Renetti',
		weight = 5,
		stack = true,
	},
	
	['glock19_frame'] = {
		label = 'Khung Glock-19',
		weight = 2380,
		stack = true,
	},

	['glock19g1_frame'] = {
		label = 'Khung Glock-19 G1',
		weight = 2380,
		stack = true,
	},

	['tec9_frame'] = {
		label = 'Khung TEC-9',
		weight = 2380,
		stack = true,
	},

	['drako_frame'] = {
		label = 'Khung Drako',
		weight = 2380,
		stack = true,
	},

	['b1911_frame'] = {
		label = 'Khung B1911',
		weight = 2380,
		stack = true,
	},

	['glocksemi_frame'] = {
		label = 'Khung Glock-Semi',
		weight = 2380,
		stack = true,
	},

	['glock17g4t_frame'] = {
		label = 'Khung Glock-17 G4T',
		weight = 2380,
		stack = true,
	},

	['hkc45_frame'] = {
		label = 'Khung HK Compact 45',
		weight = 2380,
		stack = true,
	},

	['hkmp5k_frame'] = {
		label = 'Khung H&K MP5K',
		weight = 2380,
		stack = true,
	},

	['j941psl_frame'] = {
		label = 'Khung J941PSL',
		weight = 2380,
		stack = true,
	},

	['kscmp9t_frame'] = {
		label = 'Khung KSC MP9 TAN',
		weight = 2380,
		stack = true,
	},

	['mb500_frame'] = {
		label = 'Khung Mossberg-500',
		weight = 2380,
		stack = true,
	},

	['renetti_frame'] = {
		label = 'Khung Renetti Pistol',
		weight = 2380,
		stack = true,
	},


	['boombox_1'] = {
		label = 'Simple Boombox',
		weight = 1288,
		stack = false,
		client = {
			export = 'simple_boombox.use'
		}
	},

	-- Health Parts | T1GER Mechanic System

    ["radiator"] = {
		label = "Radiator",
		weight = 1,
		stack = true,
		close = true,
	},
    ["fuel_pump"] = {
		label = "Fuel Pump",
		weight = 1,
		stack = true,
		close = true,
	},
    ["brakes"] = {
		label = "Brakes",
		weight = 1,
		stack = true,
		close = true,
	},
    ["drive_shaft"] = {
		label = "Drive Shaft",
		weight = 1,
		stack = true,
		close = true,
	},
    ["alternator"] = {
		label = "Alternator",
		weight = 1,
		stack = true,
		close = true,
	},
    ["clutch"] = {
		label = "Clutch",
		weight = 1,
		stack = true,
		close = true,
	},

-- Service Parts | T1GER Mechanic System

    ["oil_filter"] = {
		label = "Oil & Filter",
		weight = 1,
		stack = true,
		close = true,
	},
    ["air_filter"] = {
		label = "Air Filter",
		weight = 1,
		stack = true,
		close = true,
	},
    ["fuel_filter"] = {
		label = "Fuel Filter",
		weight = 1,
		stack = true,
		close = true,
	},
    ["coolant"] = {
		label = "Coolant",
		weight = 1,
		stack = true,
		close = true,
	},
	["brake_fluid"] = {
		label = "Brake Fluid",
		weight = 1,
		stack = true,
		close = true,
	},
    ["steering_fluid"] = {
		label = "Power Steering Fluid",
		weight = 1,
		stack = true,
		close = true,
	},
    ["transmission_fluid"] = {
		label = "Transmission Fluid",
		weight = 1,
		stack = true,
		close = true,
	},
    ["spark_plugs"] = {
		label = "Spark Plugs",
		weight = 1,
		stack = true,
		close = true,
	},
    ["drive_belt"] = {
		label = "Drive Belt",
		weight = 1,
		stack = true,
		close = true,
	},
    ["flywheel"] = {
		label = "Flywheel",
		weight = 1,
		stack = true,
		close = true,
	},
    ["tires"] = {
		label = "Tires",
		weight = 1,
		stack = true,
		close = true,
	},

-- Body Parts | T1GER Mechanic System

    ["part_door"] = {
		label = "Door",
		weight = 1,
		stack = true,
		close = true,
	},

	["part_hood"] = {
		label = "Hood",
		weight = 1,
		stack = true,
		close = true,
	},

	["part_trunk"] = {
		label = "Trunk",
		weight = 1,
		stack = true,
		close = true,
	},

	["part_wheel"] = {
		label = "Wheel",
		weight = 1,
		stack = true,
		close = true,
	},

	["part_window"] = {
		label = "Window",
		weight = 1,
		stack = true,
		close = true,
	},

-- Kits | T1GER Mechanic System

    ["repairkit"] = {
		label = "Repair Kit",
		weight = 1,
		stack = true,
		close = true,
	},
	["repairkit_adv"] = {
		label = "Repair Kit Advanced",
		weight = 1,
		stack = true,
		close = true,
	},
    ["patchkit"] = {
		label = "Patch Kit",
		weight = 1,
		stack = true,
		close = true,
	},
    ["carjack"] = {
		label = "Car Jack",
		weight = 1,
		stack = true,
		close = true,
	},
    ["fuel_can"] = {
		label = "Fuel Can",
		weight = 1,
		stack = true,
		close = true,
	},
    ["jump_starter"] = {
		label = "Jump Starter",
		weight = 1,
		stack = true,
		close = true,
	},
    ["tire_repairkit"] = {
		label = "Tire Repair Kit",
		weight = 1,
		stack = true,
		close = true,
	},

-- Prop Emotes | T1GER Mechanic System

    ["roadcone"] = {
		label = "Road Cone",
		weight = 1,
		stack = true,
		close = true,
	},
    ["toolstrolley"] = {
		label = "Tools Trolley",
		weight = 1,
		stack = true,
		close = true,
	},
	["toolbox"] = {
		label = "Tool Box",
		weight = 1,
		stack = true,
		close = true,
	},
    ["enginehoist"] = {
		label = "Engine Hoist",
		weight = 1,
		stack = true,
		close = true,
	},
    ["consign"] = {
		label = "Con Sign",
		weight = 1,
		stack = true,
		close = true,
	},
    ["roadbarrier"] = {
		label = "Road Barrier",
		weight = 1,
		stack = true,
		close = true,
	},

-- Materials | T1GER Mechanic System


    ["aluminium"] = {
		label = "Aluminium",
		weight = 1,
		stack = true,
		close = true,
	},

    ["electric_scrap"] = {
		label = "Electric Scrap",
		weight = 1,
		stack = true,
		close = true,
	},
    ["glass"] = {
		label = "Glass",
		weight = 1,
		stack = true,
		close = true,
	},

    ["carbon_fiber"] = {
		label = "Carbon Fiber",
		weight = 1,
		stack = true,
		close = true,
	},
    ["brass"] = {
		label = "Brass",
		weight = 1,
		stack = true,
		close = true,
	},
    ["synthetic_oil"] = {
		label = "Synthetic Oil",
		weight = 1,
		stack = true,
		close = true,
	},
    ["acid"] = {
		label = "Synthetic Acid",
		weight = 1,
		stack = true,
		close = true,
	},


	['blue_keycard'] = {
		label = 'Blue Keycard',
		weight = 100,
		stack = true
	},
	['purple_keycard'] = {
		label = 'Purple Keycard',
		weight = 100,
		stack = true
	},
	['hack_usb'] = {
		label = 'Phantom USB',
		weight = 100,
		stack = true
	},
	['hack_card'] = {
		label = 'Spoofing Card',
		weight = 100,
		stack = false
	},
	['coins'] = {
		label = 'Coins',
		weight = 10,
	},
	['painting'] = {
		label = 'Painting',
		weight = 100,
	},
	['bomb_c4'] = {
		label = 'C4 Explosive',
		weight = 3000,
	},
	['angle_grinder'] = {
		label = 'Angle Grinder',
		weight = 1500,
	},
	['contracts_tablet'] = {
		label = 'Contract Tablet',
		weight = 200,
	},
	['classified_docs'] = {
		label = 'Classified Documents',
		weight = 100,
	},
	['diamond_necklace'] = {
		label = 'Diamond Necklace',
		weight = 100,
	},
	['diamonds_box'] = {
		label = 'Diamonds Box',
		weight = 200,
	},
	['luxurious_watch'] = {
		label = 'Luxurious Watch',
		weight = 200,
	},

	['rare_coins'] = {
		label = 'Rare Coins',
		weight = 500,
	},

	['gold_bar'] = {
		label = 'Gold Bar',
		weight = 500,
	},

	['thermite'] = {
		label = 'Thermite',
		weight = 500,
	},

	["large_drill"] = {
		label = "Large Drill",
		weight = 12500,
		stack = true,
		close = true,
	},

	['pickaxe'] = {
		label = 'Pickaxe',
		weight = 1000,
		durability = 100,
		client = {
			export = 'vMiner.Pickaxe'
		},
		consume = 0.02,
		close = true,
	},

	["ore"] = {
		label = "Quặng",
		weight = 2000,
		description = 'Có thể làm sạch để nhận được khoáng sản.',
		stack = true,
		client = {
			export = 'vMiner.Cleaning',
		},
	},
	["coal"] = {
		label = "Than đá",
		weight = 10,
		stack = true,
	},

	["charcoal"] = {
		label = "Than",
		weight = 1,
		stack = true,
	},
	["bauxite"] = {
		label = "Bauxite",
		weight = 1,
		stack = true,
	},
	["bauxite_raw"] = {
		label = "Bauxite thô",
		weight = 20,
		stack = true,
	},
	["copper_raw"] = {
		label = "Đồng thô",
		weight = 20,
		stack = true,
	},
	["iron"] = {
		label = "Sắt",
		weight = 60,
		stack = true,
	},
	["iron_raw"] = {
		label = "Sắt thô",
		weight = 20,
		stack = true,
	},
	["silver"] = {
		label = "Bạc",
		weight = 130,
		stack = true,
		close = true,
	},
	["gold"] = {
		label = "Vàng",
		weight = 130,
		stack = true,
		close = true,
	},
	["gold_raw"] = {
		label = "Vàng thô",
		weight = 15,
		stack = true,
	},
	["diamond"] = {
		label = "Kim Cương",
		weight = 70,
		stack = true,
	},
	["diamond_raw"] = {
		label = "Kim cương thô",
		weight = 20,
		stack = true,
	},
	["emerald"] = {
		label = "Lục bảo",
		weight = 1,
		stack = true,
	},
	["emerald_raw"] = {
		label = "Lục bảo thô",
		weight = 20,
		stack = true,
	},
	["ruby"] = {
		label = "Ruby",
		weight = 1,
		stack = true,
	},
	["ruby_raw"] = {
		label = "Ruby thô",
		weight = 20,
		stack = true,
	},
	["sapphire"] = {
		label = "Sapphire",
		weight = 1,
		stack = true,
	},
	["sapphire_raw"] = {
		label = "Sapphire thô",
		weight = 1,
		stack = true,
	},

	["silver_ring"] = {
		label = "Nhẫn Bạc",
		weight = 500,
		stack = true,
	},
	["silver_chains"] = {
		label = "Dây chuyền Bạc",
		weight = 800,
		stack = true,
	},
	["silver_earring"] = {
		label = "Bông tai Bạc",
		weight = 600,
		stack = true,
	},
	["gold_ring"] = {
		label = "Nhẫn Vàng",
		weight = 500,
		stack = true,
	},
	["gold_chains"] = {
		label = "Dây chuyền Vàng",
		weight = 800,
		stack = true,
	},
	["gold_earring"] = {
		label = "Bông tai Vàng",
		weight = 600,
		stack = true,
	},
	["ruby_ring"] = {
		label = "Nhẫn Ruby",
		weight = 500,
		stack = true,
	},
	["ruby_chains"] = {
		label = "Dây chuyền Ruby",
		weight = 800,
		stack = true,
	},
	["sapphire_chains"] = {
		label = "Dây chuyền Sapphire",
		weight = 800,
		stack = true,
	},
	["emerald_ring"] = {
		label = "Nhẫn Lục bảo",
		weight = 500,
		stack = true,
	},
	["emerald_chains"] = {
		label = "Dây chuyền Lục bảo",
		weight = 800,
		stack = true,
	},
	["emerald_earring"] = {
		label = "Bông tai Lục bảo",
		weight = 600,
		stack = true,
	},
	["diamond_ring"] = {
		label = "Nhẫn Kim Cương",
		weight = 500,
		stack = true,
	},
	["diamond_chains"] = {
		label = "Dây chuyền Kim Cương",
		weight = 800,
		stack = true,
	},
	["diamond_earring"] = {
		label = "Bông tai Kim Cương",
		weight = 600,
		stack = true,
	},


	["ammonia"] = {
        label = "Ammonia",
        weight = 1,
		stack = true,
    },
    ["sacid"] = {
        label = "Sacid",
        weight = 1,
		stack = true,
    },
    ["breaked_meth"] = {
        label = "Breaked Meth",
        weight = 1,
		stack = true,
    },
    ["cooked_meth"] = {
        label = "Cooked Meth",
        weight = 1,
		stack = true,
    },
    ["packed_meth"] = {
        label = "Packed Meth",
        weight = 1,
		stack = true,
    },
    ["powdered_milk"] = {
        label = "Powdered Milk",
        weight = 1,
		stack = true,
    },
    ["unpacked_coke"] = {
        label = "Unpacked Coke",
        weight = 1,
		stack = true,
    },
    ["cutted_coke"] = {
        label = "Cutted Coke",
        weight = 1,
		stack = true,
    },
    ["packed_coke"] = {
        label = "Packed Coke",
		weight = 1,
		stack = true,
    },
    ["plant_spray"] = {
        label = "Plant Spray",
		weight = 100,
		stack = true,
    },
    ["unpacking_weed"] = {
        label = "Unpacked Weed",
        weight = 10,
		stack = true,
    },
    ["packed_weed"] = {
        label = "Packed Weed",
        weight = 20,
		stack = true,
    },
    	["boombox"] = {
		label = 'Boombox',
		weight = 1000,
		stack = false,
		close = true,
		consume = false,
		client = {
			export = 'tom_boombox.useBoombox' -- ? d�ng d�ng t�n resource c?a b?n
		}
	},

	["id_card"] = {
		label = 'ID Card',
		weight = 1,
		stack = false,
		close = true,
		description = 'Giấy Tờ Tùy Thân',
		client = {
			export = 'tom_id.useIDCard'
		}
	},

	["driver_license"] = {
		label = 'Bằng Lái',
		weight = 1,
		stack = false,
		close = true,
		description = 'Bằng Lái Xe',
		client = {
			export = 'tom_id.useDriverLicense'
		}
	},

	["giaychungnhan"] = {
		label = 'Giấy Chứng Nhận',
		weight = 1,
		stack = false,
		description = 'Hoàn Thành Bài Thi Thực Hành Lái Xe',
	},

-- Clothes Item --

	-- Jackets
	['jacket'] = {
		label = '�o Kho�c',
		weight = 500,
		stack = false,
		close = true,
		description = 'Chi?c �o kho�c m?c du?c',
		type = 'item',
		client = {
			event = 'tom_clothes:useClothes'
		},
		allowMetadata = true
	},

	-- Pants
	['pants'] = {
		label = 'Qu?n',
		weight = 500,
		stack = false,
		close = true,
		description = 'Chi?c qu?n m?c du?c',
		type = 'item',
		client = {
			event = 'tom_clothes:useClothes'
		},
		allowMetadata = true
	},

	-- Shoes
	['shoes'] = {
		label = 'Gi�y',
		weight = 500,
		stack = false,
		close = true,
		description = 'Chi?c gi�y m?c du?c',
		type = 'item',
		client = {
			event = 'tom_clothes:useClothes'
		},
		allowMetadata = true
	},

	-- Hats
	['hat'] = {
		label = 'N�n',
		weight = 500,
		stack = false,
		close = true,
		description = 'Chi?c n�n m?c du?c',
		type = 'item',
		client = {
			event = 'tom_clothes:useClothes'
		},
		allowMetadata = true
	},

	-- Gloves
	['gloves'] = {
		label = 'Gang Tay',
		weight = 200,
		stack = false,
		close = true,
		description = 'Gang tay d? gi? ?m ho?c th?i trang.',
		type = 'item',
		client = {
			event = 'tom_clothes:useClothes'
		},
		allowMetadata = true
	},

	-- Earring
	['earring'] = {
		label = 'B�ng Tai',
		weight = 100,
		stack = false,
		close = true,
		description = 'Trang s?c tai d?p m?t.',
		type = 'item',
		client = {
			event = 'tom_clothes:useClothes'
		},
		allowMetadata = true
	},

	-- Bag
	['bag'] = {
		label = 'T�i',
		weight = 300,
		stack = false,
		close = true,
		description = 'T�i deo lung ho?c vai.',
		type = 'item',
		client = {
			event = 'tom_clothes:useClothes'
		},
		allowMetadata = true
	},

	-- Chain
	['chain'] = {
		label = 'D�y Chuy?n',
		weight = 100,
		stack = false,
		close = true,
		description = 'D�y chuy?n deo c? th?i trang.',
		type = 'item',
		client = {
			event = 'tom_clothes:useClothes'
		},
		allowMetadata = true
	},

	-- Bracelet
	['bracelet'] = {
		label = 'V�ng Tay',
		weight = 100,
		stack = false,
		close = true,
		description = 'V�ng deo tay nh? g?n.',
		type = 'item',
		client = {
			event = 'tom_clothes:useClothes'
		},
		allowMetadata = true
	},

	-- Mask
	['mask'] = {
		label = 'Kh?u Trang',
		weight = 100,
		stack = false,
		close = true,
		description = 'Kh?u trang b?o v? ho?c th?i trang.',
		type = 'item',
		client = {
			event = 'tom_clothes:useClothes'
		},
		allowMetadata = true
	},

	-- Watch
	['watch'] = {
		label = '�?ng H?',
		weight = 150,
		stack = false,
		close = true,
		description = '�?ng h? deo tay sang tr?ng.',
		type = 'item',
		client = {
			event = 'tom_clothes:useClothes'
		},
		allowMetadata = true
	},

	-- Glasses
	['glasses'] = {
		label = 'K�nh',
		weight = 120,
		stack = false,
		close = true,
		description = 'K�nh th?i trang ho?c k�nh r�m.',
		type = 'item',
		client = {
			event = 'tom_clothes:useClothes'
		},
		allowMetadata = true
	},
}
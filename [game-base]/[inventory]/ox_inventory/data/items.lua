return {
	["testburger"]               = {
		label = "Test Burger",
		weight = 220,
		degrade = 60,
		client = {
			status = { hunger = 200000 },
			anim = "eating",
			prop = "burger",
			usetime = 2500,
			export = "ox_inventory_examples.testburger",
		},
		server = {
			export = "ox_inventory_examples.testburger",
			test = "what an amazingly delicious burger, amirite?",
		},
		buttons = {
			{
				label = "Lick it",
				action = function(slot)
					print("You licked the burger")
				end,
			},
			{
				label = "Squeeze it",
				action = function(slot)
					print("You squeezed the burger :(")
				end,
			},
			{
				label = "What do you call a vegan burger?",
				group = "Hamburger Puns",
				action = function(slot)
					print("A misteak.")
				end,
			},
			{
				label = "What do frogs like to eat with their hamburgers?",
				group = "Hamburger Puns",
				action = function(slot)
					print("French flies.")
				end,
			},
			{
				label = "Why were the burger and fries running?",
				group = "Hamburger Puns",
				action = function(slot)
					print("Because they're fast food.")
				end,
			},
		},
		consume = 0.3,
	},
	

	-- start of houserobbery
	["houserobbery_bag"] = {
		label = "Heist Bag",
		weight = 500,
		stack = false,
		close = true,
	},

	["houserobbery_tablet"] = {
		label = "House Robbery Tablet",
		weight = 500,
		stack = false,
		close = true,
	},

	["wine"] = {
		label = "Wine",
		weight = 300,
		stack = true,
		close = false,
	},

	['cryptostick'] = {
		label = 'Crypto Stick',
		weight = 100,
		stack = false,
		close = true,
	},

	["whiskey"] = {
		label = "Whiskey",
		weight = 500,
		stack = true,
		close = true,
	},

	["weed_ak47"] = {
		label = "AK47 2g",
		weight = 200,
		stack = true,
		close = false,
	},

	["cokebaggy"] = {
		label = "Bag of Coke",
		weight = 0,
		stack = true,
		close = true,
	},

	["meth"] = {
		label = "Meth",
		weight = 100,
		stack = true,
		close = true,
	},

	["0r_rolex"] = {
		label = "Golden Watch",
		weight = 1500,
		stack = true,
		close = true,
	},

	["0r_diamond_ring"] = {
		label = "Diamond Ring",
		weight = 1500,
		stack = true,
		close = true,
	},

	["goldchain"] = {
		label = "Golden Chain",
		weight = 1500,
		stack = true,
		close = true,
	},

	["tenkgoldchain"] = {
		label = "10k Gold Chain",
		weight = 2000,
		stack = true,
		close = true,
	},

	["goldbar"] = {
		label = "Gold Bar",
		weight = 7000,
		stack = true,
		close = true,
	},

	["iphone"] = {
		label = "iPhone",
		weight = 1000,
		stack = true,
		close = true,
	},

	["samsungphone"] = {
		label = "Samsung S10",
		weight = 1000,
		stack = true,
		close = true,
	},

	["laptop"] = {
		label = "Laptop",
		weight = 4000,
		stack = true,
		close = true,
	},

	["new_tablet"] = {
		label = "Tablet",
		weight = 2000,
		stack = true,
		close = true,
	},

	["smartwatch"] = {
		label = "Smart Watch",
		weight = 2000,
		stack = true,
		close = true,
	},

	-- end of houserobbery

	['light_armour'] = {
        label = 'Light Armour',
        description = 'Áo giáp nhẹ, linh hoạt, phù hợp cho trinh sát và di chuyển nhanh.',
        weight = 1000,
        stack = true,
        close = true,
        client = {
            anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
            disable = { sprint = true },
            usetime = 3000,
        }
    },
    ['medium_armour'] = {
        label = 'Medium Armour',
        description = 'Áo giáp tiêu chuẩn, cân bằng giữa khả năng bảo vệ và sự cơ động.',
        weight = 3000,
        stack = true,
        close = true,
        client = {
            anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
            disable = { sprint = true },
            usetime = 4000,
        }
    },
    ['heavy_armour'] = {
        label = 'Heavy Armour',
        description = 'Áo giáp hạng nặng, bảo vệ tối đa nhưng hạn chế đáng kể tốc độ di chuyển.',
        weight = 5000,
        stack = true,
        close = true,
        client = {
            anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
            disable = { sprint = true },
            usetime = 5000,
        }
    },

	["vehicleplate"] = {
		label = "Vehicle plate",
		weight = 100,
		stack = false,
		close = true,
		consume = 0,
	},

	["screwdriver"] = {
		label = "Screwdriver",
		weight = 500,
		stack = false,
		durability = 100,
		consume = 0,
	},

	-- start of sf_pearls
	--[[ Pearls Restaurant Job ]]
	-- Dishs
	['prl_clownfish_coconut_curry'] = {
		label = "Clownfish Coconut Curry",
		weight = 800,
		stack = true,
		close = true,
		description = "Creamy tropical fish curry",
	},
	['prl_discus_avocado_ceviche'] = {
		label = "Discus Avocado Ceviche",
		weight = 600,
		stack = true,
		close = true,
		description = "Fresh citrus-marinated fish",
	},
	['prl_fried_corydoras_catfish'] = {
		label = "Fried Corydoras Catfish",
		weight = 700,
		stack = true,
		close = true,
		description = "Crispy fried catfish strips",
	},
	['prl_goldfish_teriyaki_broccoli'] = {
		label = "Goldfish Teriyaki Broccoli",
		weight = 850,
		stack = true,
		close = true,
		description = "Sweet glazed fish dish",
	},
	['prl_grilled_angelfish_asparagus'] = {
		label = "Grilled Angelfish Asparagus",
		weight = 900,
		stack = true,
		close = true,
		description = "Charred fish with greens",
	},
	['prl_grouper_tacos_chipotle'] = {
		label = "Grouper Tacos Chipotle",
		weight = 750,
		stack = true,
		close = true,
		description = "Spicy fish taco trio",
	},
	['prl_guppy_skewers_mint_yogurt'] = {
		label = "Guppy Skewers Mint Yogurt",
		weight = 650,
		stack = true,
		close = true,
		description = "Grilled fish on sticks",
	},
	['prl_koi_tempura_ginger_soy'] = {
		label = "Koi Tempura Ginger Soy",
		weight = 700,
		stack = true,
		close = true,
		description = "Light crispy fried fish",
	},
	['prl_marlin_steak_chimichurri'] = {
		label = "Marlin Steak Chimichurri",
		weight = 1200,
		stack = true,
		close = true,
		description = "Hearty fish steak meal",
	},
	['prl_molly_fishcakes_dill_aioli'] = {
		label = "Molly Fishcakes Dill Aioli",
		weight = 800,
		stack = true,
		close = true,
		description = "Creamy fish patties duo",
	},
	['prl_neon_tetra_sushi'] = {
		label = "Neon Tetra Sushi",
		weight = 500,
		stack = true,
		close = true,
		description = "Colorful bite-sized rolls",
	},
	['prl_oscar_po_boy'] = {
		label = "Oscar Po Boy",
		weight = 950,
		stack = true,
		close = true,
		description = "Classic fish sandwich",
	},
	['prl_poached_gourami_thyme'] = {
		label = "Poached Gourami Thyme",
		weight = 850,
		stack = true,
		close = true,
		description = "Delicate herbed fish fillet",
	},
	['prl_salmon_teriyaki_bowl'] = {
		label = "Salmon Teriyaki Bowl",
		weight = 900,
		stack = true,
		close = true,
		description = "Japanese-style rice bowl",
	},
	['prl_shark_steak_herb_butter'] = {
		label = "Shark Steak Herb Butter",
		weight = 1500,
		stack = true,
		close = true,
		description = "Rich buttery fish steak",
	},
	['prl_spicy_betta_stir_fry'] = {
		label = "Spicy Betta Stir Fry",
		weight = 750,
		stack = true,
		close = true,
		description = "Fiery wok-tossed fish",
	},
	['prl_swordfish_kebabs_rosemary'] = {
		label = "Swordfish Kebabs Rosemary",
		weight = 900,
		stack = true,
		close = true,
		description = "Woody grilled fish skewers",
	},
	['prl_swordtail_curry_fenugreek'] = {
		label = "Swordtail Curry Fenugreek",
		weight = 950,
		stack = true,
		close = true,
		description = "Aromatic spiced fish curry",
	},
	['prl_tuna_nicoise_salad'] = {
		label = "Tuna Nicoise Salad",
		weight = 800,
		stack = true,
		close = true,
		description = "French-style fish salad",
	},
	['prl_zebra_danio_fingers'] = {
		label = "Zebra Danio Fingers",
		weight = 650,
		stack = true,
		close = true,
		description = "Crunchy fish appetizer strips",
	},

	-- Sandwiches
	['prl_angelfish_sandwich'] = {
		label = "Angelfish Sandwich",
		weight = 700,
		stack = true,
		close = true,
		description = "Flaky white fish sandwich",
	},
	['prl_catfish_po_boy'] = {
		label = "Catfish Po Boy",
		weight = 950,
		stack = true,
		close = true,
		description = "Crispy Southern fish sandwich",
	},
	['prl_fish_finger_sandwich'] = {
		label = "Fish Finger Sandwich",
		weight = 650,
		stack = true,
		close = true,
		description = "Classic breaded fish fillets",
	},
	['prl_fried_gourami_sandwich'] = {
		label = "Fried Gourami Sandwich",
		weight = 800,
		stack = true,
		close = true,
		description = "Golden fried fish sandwich",
	},
	['prl_fried_grouper_po_boy'] = {
		label = "Fried Grouper Po Boy",
		weight = 1100,
		stack = true,
		close = true,
		description = "Hearty fried fish sub",
	},
	['prl_grilled_swordfish_sandwich'] = {
		label = "Grilled Swordfish Sandwich",
		weight = 900,
		stack = true,
		close = true,
		description = "Meaty grilled fish sandwich",
	},
	['prl_koi_fish_sandwich'] = {
		label = "Koi Fish Sandwich",
		weight = 700,
		stack = true,
		close = true,
		description = "Colorful ornamental fish sandwich",
	},
	['prl_salmon_bagel_sandwich'] = {
		label = "Salmon Bagel Sandwich",
		weight = 850,
		stack = true,
		close = true,
		description = "Creamy salmon on bagel",
	},
	['prl_shark_burger'] = {
		label = "Shark Burger",
		weight = 1200,
		stack = true,
		close = true,
		description = "Large predatory fish patty",
	},
	['prl_smoked_marlin_club_sandwich'] = {
		label = "Smoked Marlin Club Sandwich",
		weight = 1100,
		stack = true,
		close = true,
		description = "Triple-decker smoked fish",
	},
	['prl_smoked_salmon_club_sandwich'] = {
		label = "Smoked Salmon Club Sandwich",
		weight = 950,
		stack = true,
		close = true,
		description = "Layered smoked salmon sandwich",
	},
	['prl_tuna_melt_sandwich'] = {
		label = "Tuna Melt Sandwich",
		weight = 850,
		stack = true,
		close = true,
		description = "Cheesy toasted tuna sandwich",
	},
	['prl_tuna_salad_sandwich'] = {
		label = "Tuna Salad Sandwich",
		weight = 700,
		stack = true,
		close = true,
		description = "Classic creamy tuna sandwich",
	},

	-- Drinks
	['prl_apple_juice'] = {
		label = "Apple Juice",
		weight = 500,
		stack = true,
		close = true,
		description = "Sweet crisp apple drink",
	},
	['prl_carrot_juice'] = {
		label = "Carrot Juice",
		weight = 500,
		stack = true,
		close = true,
		description = "Healthy earthy vegetable juice",
	},
	['prl_cranberry_juice'] = {
		label = "Cranberry Juice",
		weight = 500,
		stack = true,
		close = true,
		description = "Tart red berry drink",
	},
	['prl_grape_juice'] = {
		label = "Grape Juice",
		weight = 500,
		stack = true,
		close = true,
		description = "Rich purple grape flavor",
	},
	['prl_guava_juice'] = {
		label = "Guava Juice",
		weight = 500,
		stack = true,
		close = true,
		description = "Tropical sweet pink juice",
	},
	['prl_kiwi_juice'] = {
		label = "Kiwi Juice",
		weight = 500,
		stack = true,
		close = true,
		description = "Tangy green fruit blend",
	},
	['prl_lemon_juice'] = {
		label = "Lemon Juice",
		weight = 450,
		stack = true,
		close = true,
		description = "Sour citrus concentrate",
	},
	['prl_mango_juice'] = {
		label = "Mango Juice",
		weight = 500,
		stack = true,
		close = true,
		description = "Sweet tropical mango nectar",
	},
	['prl_orange_juice'] = {
		label = "Orange Juice",
		weight = 500,
		stack = true,
		close = true,
		description = "Fresh citrus morning drink",
	},
	['prl_papaya_juice'] = {
		label = "Papaya Juice",
		weight = 500,
		stack = true,
		close = true,
		description = "Smooth tropical orange juice",
	},
	['prl_peach_juice'] = {
		label = "Peach Juice",
		weight = 500,
		stack = true,
		close = true,
		description = "Sweet fuzzy fruit drink",
	},
	['prl_pineapple_juice'] = {
		label = "Pineapple Juice",
		weight = 500,
		stack = true,
		close = true,
		description = "Tropical tangy golden juice",
	},
	['prl_pomegranate_juice'] = {
		label = "Pomegranate Juice",
		weight = 500,
		stack = true,
		close = true,
		description = "Antioxidant-rich ruby red juice",
	},
	['prl_tomato_juice'] = {
		label = "Tomato Juice",
		weight = 500,
		stack = true,
		close = true,
		description = "Savory red vegetable juice",
	},
	['prl_watermelon_juice'] = {
		label = "Watermelon Juice",
		weight = 550,
		stack = true,
		close = true,
		description = "Refreshing light pink juice",
	},

	-- Fishs
	['prl_angelfish'] = {
		label = "Angelfish",
		weight = 800,
		stack = true,
		close = true,
		description = "Tropical freshwater fish",
	},
	['prl_betta'] = {
		label = "Betta Fish",
		weight = 100,
		stack = true,
		close = true,
		description = "Colorful aggressive fish",
	},
	['prl_clownfish'] = {
		label = "Clownfish",
		weight = 200,
		stack = true,
		close = true,
		description = "Bright orange reef fish",
	},
	['prl_corydoras_catfish'] = {
		label = "Corydoras Catfish",
		weight = 500,
		stack = true,
		close = true,
		description = "Small bottom-dwelling catfish",
	},
	['prl_discus'] = {
		label = "Discus Fish",
		weight = 600,
		stack = true,
		close = true,
		description = "Round colorful Amazonian fish",
	},
	['prl_goldfish'] = {
		label = "Goldfish",
		weight = 300,
		stack = true,
		close = true,
		description = "Common pet fish",
	},
	['prl_gourami'] = {
		label = "Gourami",
		weight = 700,
		stack = true,
		close = true,
		description = "Labyrinth fish species",
	},
	['prl_grouper'] = {
		label = "Grouper",
		weight = 1500,
		stack = true,
		close = true,
		description = "Large saltwater predator",
	},
	['prl_guppy'] = {
		label = "Guppy",
		weight = 50,
		stack = true,
		close = true,
		description = "Tiny livebearing fish",
	},
	['prl_koi'] = {
		label = "Koi",
		weight = 1000,
		stack = true,
		close = true,
		description = "Ornamental pond fish",
	},
	['prl_marlin'] = {
		label = "Marlin",
		weight = 1500,
		stack = true,
		close = true,
		description = "Giant billfish species",
	},
	['prl_molly'] = {
		label = "Molly Fish",
		weight = 150,
		stack = true,
		close = true,
		description = "Hardy aquarium fish",
	},
	['prl_neon_tetra'] = {
		label = "Neon Tetra",
		weight = 30,
		stack = true,
		close = true,
		description = "Small glowing fish",
	},
	['prl_oscar'] = {
		label = "Oscar Fish",
		weight = 1200,
		stack = true,
		close = true,
		description = "Aggressive cichlid fish",
	},
	['prl_salmon'] = {
		label = "Salmon",
		weight = 1000,
		stack = true,
		close = true,
		description = "Pink-fleshed migratory fish",
	},
	['prl_shark'] = {
		label = "Shark",
		weight = 2000,
		stack = true,
		close = true,
		description = "Apex ocean predator",
	},
	['prl_swordfish'] = {
		label = "Swordfish",
		weight = 2500,
		stack = true,
		close = true,
		description = "Long-billed game fish",
	},
	['prl_swordtail'] = {
		label = "Swordtail Fish",
		weight = 200,
		stack = true,
		close = true,
		description = "Tailed livebearing fish",
	},
	['prl_tuna'] = {
		label = "Tuna",
		weight = 2000,
		stack = true,
		close = true,
		description = "Fast-swimming saltwater fish",
	},
	['prl_zebra_danio'] = {
		label = "Zebra Danio",
		weight = 40,
		stack = true,
		close = true,
		description = "Striped schooling fish",
	},

	-- Sliced Fishs
	['prl_sliced_angelfish'] = {
		label = "Sliced Angelfish",
		weight = 400,
		stack = true,
		close = true,
		description = "Prepped tropical fish fillet",
	},
	['prl_sliced_betta'] = {
		label = "Sliced Betta",
		weight = 50,
		stack = true,
		close = true,
		description = "Tiny prepared fish",
	},
	['prl_sliced_clownfish'] = {
		label = "Sliced Clownfish",
		weight = 100,
		stack = true,
		close = true,
		description = "Cleaned reef fish",
	},
	['prl_sliced_corydoras_catfish'] = {
		label = "Sliced Corydoras",
		weight = 250,
		stack = true,
		close = true,
		description = "Small catfish fillets",
	},
	['prl_sliced_discus'] = {
		label = "Sliced Discus",
		weight = 300,
		stack = true,
		close = true,
		description = "Amazonian fish cuts",
	},
	['prl_sliced_goldfish'] = {
		label = "Sliced Goldfish",
		weight = 150,
		stack = true,
		close = true,
		description = "Pet fish fillet",
	},
	['prl_sliced_gourami'] = {
		label = "Sliced Gourami",
		weight = 350,
		stack = true,
		close = true,
		description = "Labyrinth fish meat",
	},
	['prl_sliced_grouper'] = {
		label = "Sliced Grouper",
		weight = 750,
		stack = true,
		close = true,
		description = "Large saltwater steaks",
	},
	['prl_sliced_guppy'] = {
		label = "Sliced Guppy",
		weight = 25,
		stack = true,
		close = true,
		description = "Bite-sized fish bits",
	},
	['prl_sliced_koi'] = {
		label = "Sliced Koi",
		weight = 500,
		stack = true,
		close = true,
		description = "Ornamental fish cuts",
	},
	['prl_sliced_marlin'] = {
		label = "Sliced Marlin",
		weight = 750,
		stack = true,
		close = true,
		description = "Billfish meat slabs",
	},
	['prl_sliced_molly'] = {
		label = "Sliced Molly",
		weight = 75,
		stack = true,
		close = true,
		description = "Small aquarium fish",
	},
	['prl_sliced_neon_tetra'] = {
		label = "Sliced Neon Tetra",
		weight = 15,
		stack = true,
		close = true,
		description = "Tiny glowing pieces",
	},
	['prl_sliced_oscar'] = {
		label = "Sliced Oscar",
		weight = 600,
		stack = true,
		close = true,
		description = "Cichlid fish portions",
	},
	['prl_sliced_salmon'] = {
		label = "Sliced Salmon",
		weight = 500,
		stack = true,
		close = true,
		description = "Pink fish fillets",
	},
	['prl_sliced_shark'] = {
		label = "Sliced Shark",
		weight = 1000,
		stack = true,
		close = true,
		description = "Apex predator meat",
	},
	['prl_sliced_swordfish'] = {
		label = "Sliced Swordfish",
		weight = 1250,
		stack = true,
		close = true,
		description = "Firm white steaks",
	},
	['prl_sliced_swordtail'] = {
		label = "Sliced Swordtail",
		weight = 100,
		stack = true,
		close = true,
		description = "Tailed fish cuts",
	},
	['prl_sliced_tuna'] = {
		label = "Sliced Tuna",
		weight = 1000,
		stack = true,
		close = true,
		description = "Red meaty portions",
	},
	['prl_sliced_zebra_danio'] = {
		label = "Sliced Zebra Danio",
		weight = 20,
		stack = true,
		close = true,
		description = "Striped fish pieces",
	},

	-- Ingredients
	['prl_5l_apple_juice'] = {
		label = "5L Apple Juice",
		weight = 5000,
		stack = false,
		close = true,
		description = "Bulk sweet apple juice",
	},
	['prl_5l_carrot_juice'] = {
		label = "5L Carrot Juice",
		weight = 5000,
		stack = false,
		close = true,
		description = "Bulk vegetable juice",
	},
	['prl_5l_cranberry_juice'] = {
		label = "5L Cranberry Juice",
		weight = 5000,
		stack = false,
		close = true,
		description = "Bulk tart berry juice",
	},
	['prl_5l_grape_juice'] = {
		label = "5L Grape Juice",
		weight = 5000,
		stack = false,
		close = true,
		description = "Bulk purple grape drink",
	},
	['prl_5l_guava_juice'] = {
		label = "5L Guava Juice",
		weight = 5000,
		stack = false,
		close = true,
		description = "Bulk tropical pink juice",
	},
	['prl_5l_kiwi_juice'] = {
		label = "5L Kiwi Juice",
		weight = 5000,
		stack = false,
		close = true,
		description = "Bulk green fruit juice",
	},
	['prl_5l_lemon_juice'] = {
		label = "5L Lemon Juice",
		weight = 5000,
		stack = false,
		close = true,
		description = "Bulk sour citrus concentrate",
	},
	['prl_5l_mango_juice'] = {
		label = "5L Mango Juice",
		weight = 5000,
		stack = false,
		close = true,
		description = "Bulk tropical mango nectar",
	},
	['prl_5l_orange_juice'] = {
		label = "5L Orange Juice",
		weight = 5000,
		stack = false,
		close = true,
		description = "Bulk fresh citrus juice",
	},
	['prl_5l_papaya_juice'] = {
		label = "5L Papaya Juice",
		weight = 5000,
		stack = false,
		close = true,
		description = "Bulk tropical orange juice",
	},
	['prl_5l_peach_juice'] = {
		label = "5L Peach Juice",
		weight = 5000,
		stack = false,
		close = true,
		description = "Bulk sweet stonefruit juice",
	},
	['prl_5l_pineapple_juice'] = {
		label = "5L Pineapple Juice",
		weight = 5000,
		stack = false,
		close = true,
		description = "Bulk tangy golden juice",
	},
	['prl_5l_pomegranate_juice'] = {
		label = "5L Pomegranate Juice",
		weight = 5000,
		stack = false,
		close = true,
		description = "Bulk antioxidant-rich juice",
	},
	['prl_5l_tomato_juice'] = {
		label = "5L Tomato Juice",
		weight = 5000,
		stack = false,
		close = true,
		description = "Bulk savory vegetable juice",
	},
	['prl_5l_watermelon_juice'] = {
		label = "5L Watermelon Juice",
		weight = 5000,
		stack = false,
		close = true,
		description = "Bulk sweet melon juice",
	},
	['prl_5l_water'] = {
		label = "5L Water",
		weight = 5000,
		stack = false,
		close = true,
		description = "Large water container",
	},
	['prl_aioli_sauce'] = {
		label = "Aioli Sauce",
		weight = 250,
		stack = true,
		close = true,
		description = "Garlic mayonnaise dip",
	},
	['prl_chimichurri_sauce'] = {
		label = "Chimichurri Sauce",
		weight = 200,
		stack = true,
		close = true,
		description = "Herby green Argentinian sauce",
	},
	['prl_creamy_dipping_sauce'] = {
		label = "Creamy Dipping Sauce",
		weight = 200,
		stack = true,
		close = true,
		description = "Rich smooth condiment",
	},
	['prl_mustard_sauce'] = {
		label = "Mustard Sauce",
		weight = 150,
		stack = true,
		close = true,
		description = "Tangy yellow condiment",
	},
	['prl_tartar_sauce'] = {
		label = "Tartar Sauce",
		weight = 200,
		stack = true,
		close = true,
		description = "Creamy fish accompaniment",
	},
	['prl_teriyaki_sauce'] = {
		label = "Teriyaki Sauce",
		weight = 300,
		stack = true,
		close = true,
		description = "Sweet Japanese glaze",
	},
	['prl_tomato_sauce'] = {
		label = "Tomato Sauce",
		weight = 300,
		stack = true,
		close = true,
		description = "Basic red pasta sauce",
	},
	['prl_yogurt_sauce'] = {
		label = "Yogurt Sauce",
		weight = 200,
		stack = true,
		close = true,
		description = "Cooling creamy dip",
	},
	['prl_butter'] = {
		label = "Butter",
		weight = 250,
		stack = true,
		close = true,
		description = "Creamy dairy fat",
	},
	['prl_buttermilk'] = {
		label = "Buttermilk",
		weight = 500,
		stack = true,
		close = true,
		description = "Tangy cultured milk",
	},
	['prl_cream_cheese'] = {
		label = "Cream Cheese",
		weight = 300,
		stack = true,
		close = true,
		description = "Soft spreadable cheese",
	},
	['prl_coconut_milk'] = {
		label = "Coconut Milk",
		weight = 400,
		stack = true,
		close = true,
		description = "Creamy tropical liquid",
	},
	['prl_mayonnaise'] = {
		label = "Mayonnaise",
		weight = 300,
		stack = true,
		close = true,
		description = "Thick egg-based condiment",
	},
	['prl_breadcrumbs'] = {
		label = "Breadcrumbs",
		weight = 200,
		stack = true,
		close = true,
		description = "Dried ground bread",
	},
	['prl_cornmeal'] = {
		label = "Cornmeal",
		weight = 500,
		stack = true,
		close = true,
		description = "Ground maize flour",
	},
	['prl_flour'] = {
		label = "Flour",
		weight = 1000,
		stack = true,
		close = true,
		description = "Basic wheat powder",
	},
	['prl_rice'] = {
		label = "Rice",
		weight = 1000,
		stack = true,
		close = true,
		description = "Long grain staple",
	},
	['prl_asparagus'] = {
		label = "Asparagus",
		weight = 150,
		stack = true,
		close = true,
		description = "Green spear vegetable",
	},
	['prl_avocado'] = {
		label = "Avocado",
		weight = 200,
		stack = true,
		close = true,
		description = "Creamy green fruit",
	},
	['prl_broccoli'] = {
		label = "Broccoli",
		weight = 300,
		stack = true,
		close = true,
		description = "Green tree vegetable",
	},
	['prl_carrot'] = {
		label = "Carrot",
		weight = 100,
		stack = true,
		close = true,
		description = "Orange root vegetable",
	},
	['prl_celery'] = {
		label = "Celery",
		weight = 150,
		stack = true,
		close = true,
		description = "Crunchy green stalks",
	},
	['prl_cucumber'] = {
		label = "Cucumber",
		weight = 200,
		stack = true,
		close = true,
		description = "Cool green vegetable",
	},
	['prl_garlic'] = {
		label = "Garlic",
		weight = 50,
		stack = true,
		close = true,
		description = "Pungent flavor bulb",
	},
	['prl_ginger'] = {
		label = "Ginger",
		weight = 80,
		stack = true,
		close = true,
		description = "Spicy root rhizome",
	},
	['prl_green_beans'] = {
		label = "Green Beans",
		weight = 150,
		stack = true,
		close = true,
		description = "Long pod vegetable",
	},
	['prl_jalapeno'] = {
		label = "Jalapeño",
		weight = 50,
		stack = true,
		close = true,
		description = "Spicy green chili",
	},
	['prl_lemon'] = {
		label = "Lemon",
		weight = 100,
		stack = true,
		close = true,
		description = "Sour yellow citrus",
	},
	['prl_lettuce'] = {
		label = "Lettuce",
		weight = 150,
		stack = true,
		close = true,
		description = "Crisp leafy green",
	},
	['prl_lime'] = {
		label = "Lime",
		weight = 80,
		stack = true,
		close = true,
		description = "Tart green citrus",
	},
	['prl_onion'] = {
		label = "Onion",
		weight = 150,
		stack = true,
		close = true,
		description = "Pungent layered bulb",
	},
	['prl_pickle'] = {
		label = "Pickle",
		weight = 100,
		stack = true,
		close = true,
		description = "Brined cucumber spear",
	},
	['prl_potatoe'] = {
		label = "Potato",
		weight = 200,
		stack = true,
		close = true,
		description = "Starchy tuber vegetable",
	},
	['prl_red_cabbage'] = {
		label = "Red Cabbage",
		weight = 300,
		stack = true,
		close = true,
		description = "Purple leafy vegetable",
	},
	['prl_spinach'] = {
		label = "Spinach",
		weight = 100,
		stack = true,
		close = true,
		description = "Dark leafy greens",
	},
	['prl_tomato'] = {
		label = "Tomato",
		weight = 120,
		stack = true,
		close = true,
		description = "Juicy red fruit",
	},
	['prl_basil'] = {
		label = "Basil",
		weight = 10,
		stack = true,
		close = true,
		description = "Aromatic green herb",
	},
	['prl_black_pepper'] = {
		label = "Black Pepper",
		weight = 20,
		stack = true,
		close = true,
		description = "Pungent ground spice",
	},
	['prl_cilantro'] = {
		label = "Cilantro",
		weight = 10,
		stack = true,
		close = true,
		description = "Fresh coriander leaves",
	},
	['prl_curry_powder'] = {
		label = "Curry Powder",
		weight = 30,
		stack = true,
		close = true,
		description = "Aromatic spice blend",
	},
	['prl_fenugreek_seeds'] = {
		label = "Fenugreek Seeds",
		weight = 15,
		stack = true,
		close = true,
		description = "Bitter aromatic seeds",
	},
	['prl_fresh_dill'] = {
		label = "Fresh Dill",
		weight = 10,
		stack = true,
		close = true,
		description = "Feathery aromatic herb",
	},
	['prl_fresh_herbs'] = {
		label = "Fresh Herbs",
		weight = 15,
		stack = true,
		close = true,
		description = "Mixed aromatic greens",
	},
	['prl_fresh_thyme'] = {
		label = "Fresh Thyme",
		weight = 10,
		stack = true,
		close = true,
		description = "Woody fragrant herb",
	},
	['prl_lemon_zest'] = {
		label = "Lemon Zest",
		weight = 5,
		stack = true,
		close = true,
		description = "Citrus peel shavings",
	},
	['prl_rosemary'] = {
		label = "Rosemary",
		weight = 10,
		stack = true,
		close = true,
		description = "Pine-like aromatic herb",
	},
	['prl_salt'] = {
		label = "Salt",
		weight = 50,
		stack = true,
		close = true,
		description = "Basic mineral seasoning",
	},
	['prl_sesame_seeds'] = {
		label = "Sesame Seeds",
		weight = 20,
		stack = true,
		close = true,
		description = "Tiny nutty seeds",
	},
	['prl_spices'] = {
		label = "Spices",
		weight = 30,
		stack = true,
		close = true,
		description = "Mixed flavor powders",
	},
	['prl_shredded_cabbage'] = {
		label = "Shredded Cabbage",
		weight = 150,
		stack = true,
		close = true,
		description = "Thinly sliced greens",
	},
	['prl_shredded_carrots'] = {
		label = "Shredded Carrots",
		weight = 100,
		stack = true,
		close = true,
		description = "Grated orange vegetable",
	},
	['prl_shredded_coleslaw'] = {
		label = "Shredded Coleslaw",
		weight = 200,
		stack = true,
		close = true,
		description = "Pre-mixed salad base",
	},
	['prl_sliced_avocado'] = {
		label = "Sliced Avocado",
		weight = 150,
		stack = true,
		close = true,
		description = "Cut creamy fruit",
	},
	['prl_sliced_carrot'] = {
		label = "Sliced Carrot",
		weight = 100,
		stack = true,
		close = true,
		description = "Round orange slices",
	},
	['prl_sliced_celery'] = {
		label = "Sliced Celery",
		weight = 80,
		stack = true,
		close = true,
		description = "Chopped green stalks",
	},
	['prl_sliced_cucumber'] = {
		label = "Sliced Cucumber",
		weight = 120,
		stack = true,
		close = true,
		description = "Cool green rounds",
	},
	['prl_sliced_jalapeno'] = {
		label = "Sliced Jalapeño",
		weight = 30,
		stack = true,
		close = true,
		description = "Spicy pepper rings",
	},
	['prl_sliced_lemon'] = {
		label = "Sliced Lemon",
		weight = 50,
		stack = true,
		close = true,
		description = "Citrus wheel garnish",
	},
	['prl_sliced_lettuce'] = {
		label = "Sliced Lettuce",
		weight = 100,
		stack = true,
		close = true,
		description = "Chopped salad greens",
	},
	['prl_sliced_lime'] = {
		label = "Sliced Lime",
		weight = 40,
		stack = true,
		close = true,
		description = "Tart green wheels",
	},
	['prl_sliced_onion'] = {
		label = "Sliced Onion",
		weight = 80,
		stack = true,
		close = true,
		description = "Pungent white rings",
	},
	['prl_sliced_pickle'] = {
		label = "Sliced Pickle",
		weight = 50,
		stack = true,
		close = true,
		description = "Brined cucumber chips",
	},
	['prl_sliced_potato'] = {
		label = "Sliced Potato",
		weight = 150,
		stack = true,
		close = true,
		description = "Raw starchy rounds",
	},
	['prl_sliced_red_cabbage'] = {
		label = "Sliced Red Cabbage",
		weight = 150,
		stack = true,
		close = true,
		description = "Purple shredded leaves",
	},
	['prl_sliced_tomato'] = {
		label = "Sliced Tomato",
		weight = 80,
		stack = true,
		close = true,
		description = "Juicy red rounds",
	},
	['prl_bagel'] = {
		label = "Bagel",
		weight = 120,
		stack = true,
		close = true,
		description = "Dense ring bread",
	},
	['prl_bread'] = {
		label = "Bread",
		weight = 300,
		stack = true,
		close = true,
		description = "Basic loaf",
	},
	['prl_burger_bun'] = {
		label = "Burger Bun",
		weight = 100,
		stack = true,
		close = true,
		description = "Soft sandwich roll",
	},
	['prl_long_bread'] = {
		label = "Baguette",
		weight = 250,
		stack = true,
		close = true,
		description = "French stick bread",
	},
	['prl_pita_bread'] = {
		label = "Pita Bread",
		weight = 150,
		stack = true,
		close = true,
		description = "Pocket flatbread",
	},
	['prl_soft_taco_shells'] = {
		label = "Soft Taco Shells",
		weight = 200,
		stack = true,
		close = true,
		description = "Flexible corn wraps",
	},
	['prl_bacon'] = {
		label = "Bacon",
		weight = 300,
		stack = true,
		close = true,
		description = "Cured pork strips",
	},
	['prl_egg'] = {
		label = "Egg",
		weight = 60,
		stack = true,
		close = true,
		description = "Fresh chicken egg",
	},
	['prl_capers'] = {
		label = "Capers",
		weight = 50,
		stack = true,
		close = true,
		description = "Pickled flower buds",
	},
	['prl_corn'] = {
		label = "Corn",
		weight = 200,
		stack = true,
		close = true,
		description = "Sweet yellow kernels",
	},
	['prl_green_peas'] = {
		label = "Green Peas",
		weight = 150,
		stack = true,
		close = true,
		description = "Sweet small spheres",
	},
	['prl_nori'] = {
		label = "Nori",
		weight = 20,
		stack = true,
		close = true,
		description = "Dried seaweed sheets",
	},
	['prl_oil'] = {
		label = "Cooking Oil",
		weight = 500,
		stack = true,
		close = true,
		description = "Vegetable cooking fat",
	},
	['prl_pickled_ginger'] = {
		label = "Pickled Ginger",
		weight = 100,
		stack = true,
		close = true,
		description = "Pink sushi accompaniment",
	},
	['prl_soy_sauce'] = {
		label = "Soy Sauce",
		weight = 300,
		stack = true,
		close = true,
		description = "Salty Asian condiment",
	},
	['prl_chipotle_sauce'] = {
		label = "Chipotle Sauce",
		weight = 300,
		stack = true,
		close = true,
		description = "Smoky spicy condiment",
	},
	['prl_tortilla_chips'] = {
		label = "Tortilla Chips",
		weight = 200,
		stack = true,
		close = true,
		description = "Crispy corn snacks",
	},
	['prl_wasabi'] = {
		label = "Wasabi",
		weight = 50,
		stack = true,
		close = true,
		description = "Pungent green paste",
	},
	['prl_bag'] = {
		label = "Bag",
		weight = 500,
		stack = false,
		close = true,
		description = "Reusable carrying container",
	},
	['prl_empty_bag'] = {
		label = "Empty Bag",
		weight = 100,
		stack = true,
		close = true,
		description = "Foldable storage bag",
	},
	['prl_fishing_bait'] = {
		label = "Fishing Bait",
		weight = 50,
		stack = true,
		close = true,
		description = "Live worm lure",
	},
	['prl_fishing_rod'] = {
		label = "Fishing Rod",
		weight = 1500,
		stack = false,
		close = true,
		description = "Basic angling tool",
	},
	['prl_knife'] = {
		label = "Knife",
		weight = 500,
		stack = true,
		close = true,
		description = "Sharp cutting tool",
	},
	['prl_plate'] = {
		label = "Plate",
		weight = 400,
		stack = true,
		close = true,
		description = "Ceramic serving dish",
	},
	['prl_sticker'] = {
		label = "Sticker",
		weight = 5,
		stack = true,
		close = true,
		description = "Decorative adhesive label",
	},
	['prl_empty_cup_1'] = {
		label = "Empty Cup",
		weight = 50,
		stack = true,
		close = true,
		description = "Reusable drink container",
	},
	['prl_empty_cup_2'] = {
		label = "Empty Cup",
		weight = 50,
		stack = true,
		close = true,
		description = "Reusable drink container",
	},
	['prl_empty_cup_3'] = {
		label = "Empty Cup",
		weight = 50,
		stack = true,
		close = true,
		description = "Reusable drink container",
	},
	['prl_ice'] = {
		label = "Ice",
		weight = 100,
		stack = true,
		close = true,
		description = "Crushed ice cubes",
	},
	-- end of sf_pearls

	['money_bag'] = {
		label = 'Money bag',
		description = "Gruppe 6 money bag",
		weight = 250,
		stack = true
	},

	['money_crate'] = {
		label = 'Money crate',
		description = "Gruppe 6 money crate",
		weight = 500,
		stack = true
	},

	["black_money"] = {
		label = "Black Money",
		weight = 0,
		stack = true,
		close = false,
		description = "Dirty money that needs to be cleaned",
		client = {
			image = "black_money.png",
		}
	},

	['gruppe6_tablet'] = {
		label = 'Gruppe 6 tablet',
		description = "",
		weight = 500,
		stack = true
	},

	['baked_bacon'] = {
        label = 'Grilled bacon',
        weight = 10,
        stack = true,
    },

	['baked_meet'] = {
        label = 'Grilled meet',
        weight = 10,
        stack = true,
    },

	['bacon'] = {
        label = 'Bacon',
        weight = 10,
        stack = true,
    },

	['bfries'] = {
        label = 'Big fries',
        weight = 10,
        stack = true,
    },

	['blend_classic'] = {
        label = 'Blend Classic',
        weight = 10,
        stack = true,
    },

	['buns'] = {
        label = 'Patty',
        weight = 10,
        stack = true,
    },

	['fish_fillet'] = {
        label = 'Fish fillet',
        weight = 10,
        stack = true,
    },

	['fishermans_catch'] = {
        label = 'Fisherman´s catch',
        weight = 10,
        stack = true,
    },

	['fried_fillet'] = {
        label = 'Fried fillet',
        weight = 10,
        stack = true,
    },

	['fried_fries'] = {
        label = 'Fried fries',
        weight = 10,
        stack = true,
    },

	['fried_nugets'] = {
        label = 'Fried nuggets',
        weight = 10,
        stack = true,
    },

	['fried_onion'] = {
        label = 'Fried onion',
        weight = 10,
        stack = true,
    },

	['fries_pack'] = {
        label = 'Fries pack',
        weight = 10,
        stack = true,
    },

	['galactic_crusher_deluxe'] = {
        label = 'Galactic Crusher Deluxe',
        weight = 10,
        stack = true,
    },

	['cheese'] = {
        label = 'Cheese',
        weight = 10,
        stack = true,
    },

	['lettuce'] = {
        label = 'Lettuce',
        weight = 10,
        stack = true,
    },

	['meet'] = {
        label = 'Meet',
        weight = 10,
        stack = true,
    },

	['mega_atom_stack'] = {
        label = 'Mega Atom Stack',
        weight = 10,
        stack = true,
    },

	['nugets_pack'] = {
        label = 'Nuggets pack',
        weight = 10,
        stack = true,
    },

	['nuggets_box'] = {
        label = 'Nuggets box',
        weight = 10,
        stack = true,
    },

	['onion'] = {
        label = 'Onion',
        weight = 10,
        stack = true,
    },

    ['tomato'] = {
        label = 'Tomato',
        weight = 10,
        stack = true,
    },

	['onion_rings'] = {
        label = 'Onion rings',
        weight = 10,
        stack = true,
    },

	['pickle'] = {
        label = 'Pickle',
        weight = 10,
        stack = true,
    },

	['quantum_swine_supreme'] = {
        label = 'Quantum Swine Supreme',
        weight = 10,
        stack = true,
    },

	['sfries'] = {
        label = 'Small fries',
        weight = 10,
        stack = true,
    },

	['slice_lettuse'] = {
        label = 'Slice of lettuse',
        weight = 10,
        stack = true,
    },

	['slice_onion'] = {
        label = 'Slice of onion',
        weight = 10,
        stack = true,
    },

	['slice_pickle'] = {
        label = 'Slice of pickle',
        weight = 10,
        stack = true,
    },

	['slice_tomato'] = {
        label = 'Slice of tomato',
        weight = 10,
        stack = true,
    },

	['water_cup'] = {
        label = 'Water cup',
        weight = 10,
        stack = true,
    },

	['cola_cup'] = {
        label = 'Cola cup',
        weight = 10,
        stack = true,
    },

	['sprunk_cup'] = {
        label = 'Sprunk cup',
        weight = 10,
        stack = true,
    },

	['yellowslush'] = {
        label = 'Yellow Splash',
        weight = 10,
        stack = true,
    },

	['blueslush'] = {
        label = 'Blue Burst',
        weight = 10,
        stack = true,
    },

	['greenslush'] = {
        label = 'Green Fizz',
        weight = 10,
        stack = true,
    },

	['upnatom_cup'] = {
        label = 'Empty cup',
        weight = 10,
        stack = true,
    },

	['sugar'] = {
		label = 'Sugar',
		weight = 5,
		stack = true,
		close = false
	},

	['icecream_cone'] = {
		label = 'Icecream cone',
		weight = 5,
		stack = true,
		close = false
	},

	['icecream_scoop'] = {
		label = 'Icecream scoop',
		weight = 5,
		stack = true,
		close = false
	},

	['dirty_icecream_scoop'] = {
		label = 'Dirty icecream scoop',
		weight = 5,
		stack = true,
		close = false
	},

	['milk'] = {
		label = 'Milk',
		weight = 5,
		stack = true,
		close = false
	},

	['wstick'] = {
		label = 'Wooden stick',
		weight = 5,
		stack = true,
		close = false
	},

	['whipping_cream'] = {
		label = 'Heavy whipping cream',
		weight = 5,
		stack = true,
		close = false
	},

	['vanilla_flavor'] = {
		label = 'Vanilla Flavor',
		weight = 5,
		stack = true,
		close = false
	},

	['vanilla_icecream_bucket'] = {
		label = 'Vanilla icecream bucket',
		weight = 5,
		stack = true,
		close = false
	},

	['vanilla_icecream'] = {
		label = 'Vanilla Icecream',
		weight = 5,
		stack = true,
		close = false,
		client = {
			status = { hunger = 20000, thirst = 200000 },
			anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger', flag = 49 },
			prop = { model = `bzzz_icecream_walnut`, pos = vec3(0.02, 0.02, -0.02), rot = vec3(0.0, 100.0, -203.0) },
			disable = { move = true, car = true, combat = true },
			usetime = 2500,
		}
	},

	['vanilla_popsicle'] = {
		label = 'Vanilla Popsicle',
		weight = 5,
		stack = true,
		close = false,
		client = {
			status = { hunger = 20000, thirst = 200000 },
			anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger', flag = 49 },
			prop = { model = `baspel_popsicle_vanilla`, pos = vec3(-0.3, -0.37, -0.04), rot = vec3(0.0, 100.0, -203.0) },
			disable = { move = true, car = true, combat = true },
			usetime = 2500,
				
		}
	},

	['cherry_flavor'] = {
		label = 'Cherry Flavor',
		weight = 5,
		stack = true,
		close = false
	},

	['cherry_icecream_bucket'] = {
		label = 'Cherry icecream bucket',
		weight = 5,
		stack = true,
		close = false
	},

	['cherry_icecream'] = {
		label = 'Cherry Icecream',
		weight = 5,
		stack = true,
		close = false,
		client = {
			status = { hunger = 20000, thirst = 200000 },
			anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger', flag = 49 },
			prop = { model = `bzzz_icecream_cherry`, pos = vec3(0.02, 0.02, -0.02), rot = vec3(0.0, 100.0, -203.0) },
			disable = { move = true, car = true, combat = true },
			usetime = 2500,
		}
	},

	['chocolate_flavor'] = {
		label = 'Chocolate Flavor',
		weight = 5,
		stack = true,
		close = false
	},

	['chocolate_icecream_bucket'] = {
		label = 'Chocolate icecream bucket',
		weight = 5,
		stack = true,
		close = false
	},

	['chocolate_icecream'] = {
		label = 'Chocolate Icecream',
		weight = 5,
		stack = true,
		close = false,
		client = {
			status = { hunger = 20000, thirst = 200000 },
			anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger', flag = 49 },
			prop = { model = `bzzz_icecream_chocolate`, pos = vec3(0.02, 0.02, -0.02), rot = vec3(0.0, 100.0, -203.0) },
			disable = { move = true, car = true, combat = true },
			usetime = 2500,
				
		}
	},

	['chocolate_popsicle'] = {
		label = 'Chocolate Popsicle',
		weight = 5,
		stack = true,
		close = false,
		client = {
			status = { hunger = 20000, thirst = 200000 },
			anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger', flag = 49 },
			prop = { model = `baspel_popsicle_choco`, pos = vec3(-0.3, -0.37, -0.04), rot = vec3(0.0, 100.0, -203.0) },
			disable = { move = true, car = true, combat = true },
			usetime = 2500,
				
		}
	},

	['lemon_flavor'] = {
		label = 'Lemon Flavor',
		weight = 5,
		stack = true,
		close = false
	},

	['lemon_icecream_bucket'] = {
		label = 'Lemon icecream bucket',
		weight = 5,
		stack = true,
		close = false
	},

	['lemon_icecream'] = {
		label = 'Lemon Icecream',
		weight = 5,
		stack = true,
		close = false,
		client = {
			status = { hunger = 20000, thirst = 200000 },
			anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger', flag = 49 },
			prop = { model = `bzzz_icecream_lemon`, pos = vec3(0.02, 0.02, -0.02), rot = vec3(0.0, 100.0, -203.0) },
			disable = { move = true, car = true, combat = true },
			usetime = 2500,
		}
	},

	['pistachio_flavor'] = {
		label = 'Pistachio Flavor',
		weight = 5,
		stack = true,
		close = false
	},

	['pistachio_icecream_bucket'] = {
		label = 'Pistachio icecream bucket',
		weight = 5,
		stack = true,
		close = false
	},

	['pistachio_icecream'] = {
		label = 'Pistachio Icecream',
		weight = 5,
		stack = true,
		close = false,
		client = {
			status = { hunger = 20000, thirst = 200000 },
			anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger', flag = 49 },
			prop = { model = `bzzz_icecream_pistachio`, pos = vec3(0.02, 0.02, -0.02), rot = vec3(0.0, 100.0, -203.0) },
			disable = { move = true, car = true, combat = true },
			usetime = 2500,
		}
	},

	['pistachio_popsicle'] = {
		label = 'Pistachio Popsicle',
		weight = 5,
		stack = true,
		close = false,
		client = {
			anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger', flag = 49 },
			prop = { model = `baspel_popsicle_pistachio`, pos = vec3(-0.3, -0.37, -0.04), rot = vec3(0.0, 100.0, -203.0) },
			disable = { move = true, car = true, combat = true },
			usetime = 2500,
				
		}
	},

	['raspberry_flavor'] = {
		label = 'Raspberry Flavor',
		weight = 5,
		stack = true,
		close = false
	},

	['raspberry_icecream_bucket'] = {
		label = 'Raspberry icecream bucket',
		weight = 5,
		stack = true,
		close = false
	},

	['raspberry_icecream'] = {
		label = 'Raspberry Icecream',
		weight = 5,
		stack = true,
		close = false,
		client = {
			status = { hunger = 20000, thirst = 200000 },
			anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger', flag = 49 },
			prop = { model = `bzzz_icecream_raspberry`, pos = vec3(0.02, 0.02, -0.02), rot = vec3(0.0, 100.0, -203.0) },
			disable = { move = true, car = true, combat = true },
			usetime = 2500,
		}
	},

	['stracciatella_flavor'] = {
		label = 'Stracciatella Flavor',
		weight = 5,
		stack = true,
		close = false
	},

	['stracciatella_icecream_bucket'] = {
		label = 'Stracciatella icecream bucket',
		weight = 5,
		stack = true,
		close = false
	},

	['stracciatella_icecream'] = {
		label = 'Stracciatella Icecream',
		weight = 5,
		stack = true,
		close = false,
		client = {
			status = { hunger = 20000, thirst = 200000 },
			anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger', flag = 49 },
			prop = { model = `bzzz_icecream_stracciatella`, pos = vec3(0.02, 0.02, -0.02), rot = vec3(0.0, 100.0, -203.0) },
			disable = { move = true, car = true, combat = true },
			usetime = 2500,
		}
	},

	['strawberry_flavor'] = {
		label = 'Strawberry Flavor',
		weight = 5,
		stack = true,
		close = false
	},

	['strawberry_icecream_bucket'] = {
		label = 'Strawberry icecream bucket',
		weight = 5,
		stack = true,
		close = false
	},

	['strawberry_icecream'] = {
		label = 'Strawberry Icecream',
		weight = 5,
		stack = true,
		close = false,
		client = {
			status = { hunger = 20000, thirst = 200000 },
			anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger', flag = 49 },
			prop = { model = `bzzz_icecream_strawberry`, pos = vec3(0.02, 0.02, -0.02), rot = vec3(0.0, 100.0, -203.0) },
			disable = { move = true, car = true, combat = true },
			usetime = 2500,
		}
	},

	['strawberry_popsicle'] = {
		label = 'Strawberry Popsicle',
		weight = 5,
		stack = true,
		close = false,
		client = {
			status = { hunger = 20000, thirst = 200000 },
			anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger', flag = 49 },
			prop = { model = `baspel_popsicle_strawberry`, pos = vec3(-0.3, -0.37, -0.04), rot = vec3(0.0, 100.0, -203.0) },
			disable = { move = true, car = true, combat = true },
			usetime = 2500,
				
		}
	},

	['walnut_flavor'] = {
		label = 'Walnut Flavor',
		weight = 5,
		stack = true,
		close = false
	},

	['walnut_icecream_bucket'] = {
		label = 'Walnut icecream bucket',
		weight = 5,
		stack = true,
		close = false
	},

	['walnut_icecream'] = {
		label = 'Walnut Icecream',
		weight = 5,
		stack = true,
		close = false,
		client = {
			status = { hunger = 20000, thirst = 200000 },
			anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger', flag = 49 },
			prop = { model = `bzzz_icecream_walnut`, pos = vec3(0.02, 0.02, -0.02), rot = vec3(0.0, 100.0, -203.0) },
			disable = { move = true, car = true, combat = true },
			usetime = 2500,
		}
	},


	['casino_beer'] = {
		label = 'Casino Beer',
		weight = 0,
		stack = true,
		close = true,
	},
	['casino_burger'] = {
		label = 'Casino Burger',
		weight = 0,
		stack = true,
		close = true,
	},
	['casino_chips'] = {
		label = 'Casino Chips',
		weight = 0,
		stack = true,
		close = true,
	},
	['casino_coffee'] = {
		label = 'Casino Coffee',
		weight = 0,
		stack = true,
		close = true,
	},
	['casino_coke'] = {
		label = 'Casino Kofola',
		weight = 0,
		stack = true,
		close = true,
	},
	['casino_donut'] = {
		label = 'Casino Donut',
		weight = 0,
		stack = true,
		close = true,
	},
	['casino_ego_chaser'] = {
		label = 'Casino Ego Chaser',
		weight = 0,
		stack = true,
		close = true,
	},
	['casino_luckypotion'] = {
		label = 'Casino Lucky Potion',
		weight = 0,
		stack = true,
		close = true,
	},
	['casino_psqs'] = {
		label = 'Casino Ps & Qs',
		weight = 0,
		stack = true,
		close = true,
	},
	['casino_sandwitch'] = {
		label = 'Casino Sandwitch',
		weight = 0,
		stack = true,
		close = true,
	},
	['casino_sprite'] = {
		label = 'Casino Sprite',
		weight = 0,
		stack = true,
		close = true,
	},

	['patrolbag'] = {
		label = 'Patrol Bag',
		weight = 2500,
		stack = false,
		close = true,
		consume = 0,
		allowArmed = true,
		client = { event = 'cmd_patrolbag:clientUse' }
	},
	['electrician_tablet'] = {
    		label = 'Electrician Tablet',
	    weight = 500,
	    stack = true,
	    close = true,
	    description = 'A tablet used by electricians to access work data.',
	},
	["bandage"]                  = {
		label = "Bandage",
		weight = 115,
		client = {
			anim = { dict = "missheistdockssetup1clipboard@idle_a", clip = "idle_a", flag = 49 },
			prop = { model = `prop_rolled_sock_02`, pos = vec3(-0.14, -0.14, -0.08), rot = vec3(-50.0, -50.0, 0.0) },
			disable = { move = true, car = true, combat = true },
			usetime = 2500,
		},
	},
	
	['kq_airdrop_flare'] = {
		label = 'Airdrop Flare',
		weight = 200,
		stack = true,
		close = true,
		description = 'Used to call an airdrop supply crate.',
	},

	["dirty_money"]              = {
		label = "Tiền Cuộn",
	},
	
	['skateboard']               = { ['name'] = 'skateboard', ['label'] = 'Skateboard', ['weight'] = 3000, ['type'] = 'item', ['image'] = 'skateboard.png', ['unique'] = true, ['useable'] = true, ['shouldClose'] = true, ['combinable'] = nil, ['description'] = 'Skateboard' },

	['torture_kit'] = { label = "Bộ đồ tra tấn", weight = 5000, stack = false, close = true},
	
	['forceps'] = {
		label = 'forceps',
		description = "",
		weight = 30,
		stack = true
	},
	['gauze'] = {
		label = 'gauze',
		description = "",
		weight = 30,
		stack = true
	},
	['iodine'] = {
		label = 'iodine',
		description = "",
		weight = 30,
		stack = true
	},
	['bandageg'] = {
		label = 'Bandage',
		description = "Stops Bleeding",
		weight = 30,
		stack = true
	},
	['pill'] = {
		label = 'pill',
		description = "",
		weight = 30,
		stack = true
	},
	['surgical-gloves'] = {
		label = 'surgical gloves',
		description = "",
		weight = 30,
		stack = true
	},
	['surgical-staple'] = {
		label = 'surgical staple',
		description = "",
		weight = 30,
		stack = true
	},
	['surgical-tray'] = {
		label = 'surgical tray',
		description = "",
		weight = 30,
		stack = true
	},
	['syringe'] = {
		label = 'Syringe',
		description = "",
		weight = 30,
		stack = true
	},
	['tape'] = {
		label = 'Tape',
		description = "",
		weight = 30,
		stack = true
	},



	['remove_veh_livery'] = {
		label = 'Remove Livery',
		weight = 100,
		stack = false,
		close = true,
		description = 'Removes the custom livery from your vehicle.',
		client = {
			export = 'item-RegisterForUsed.useItem',
			usetime = 1500,
		}
	},

	["burger"]                   = {
		label = "Burger",
		weight = 150,
		degrade = 4320, -- Food
		client = {
			export = "player-status.usingBurger",
		},
	},
	['contract'] = {
		label = 'Contract',
		weight = 1,
		stack = false,
		close = true,
		description = 'Hợp đồng mua bán xe'
	},

	["hotdog"]                   = {
		label = "Hotdog",
		weight = 200,
		degrade = 4320, -- Food
		client = {
			export = "player-status.hotdog",
		},
		close = true,
	},

	["banhcuon_leningrad"]       = {
		label = "Bánh cuộn Leningrad",
		weight = 45,
		degrade = 4320, -- Food
		client = {
			export = "player-status.usingLeningrad",
		},
		close = true,
	},

	["cahoikemtrung"]            = {
		label = "Cá hồi Kem Trứng",
		weight = 30,
		degrade = 4320, -- Food
		client = {
			export = "player-status.usingCahoikemtrung",
		},
		close = true,
	},

	["hacao"]                    = {
		label = "Há cảo",
		weight = 45,
		degrade = 4320, -- Food
		client = {
			export = "player-status.hacao",
		},
		close = true,
	},

	["tieulongbao"]              = {
		label = "Tiểu Long Bao",
		weight = 45,
		degrade = 4320, -- Food
		client = {
			export = "player-status.tieulongbao",
		},
		close = true,
	},

	["suicao"]                   = {
		label = "Sủi cảo",
		weight = 45,
		degrade = 4320, -- Food
		client = {
			export = "player-status.suicao",
		},
		close = true,
	},

	["mily"]                     = {
		label = "Mì ly",
		weight = 45,
		degrade = 4320, -- Food
		client = {
			export = "player-status.mily",
		},
		close = true,
	},

	["onigiri"]                  = {
		label = "Cơm nắm",
		weight = 80,
		degrade = 4320, -- Food
		client = {
			export = "player-status.onigiri",
		},
		close = true,
	},

	["bread"]                    = {
		label = "Bánh mì không",
		weight = 50,
		degrade = 4320, -- Food
		client = {
			export = "player-status.bread",
		},
		close = true,
	},

	["breadmeat"]                = {
		label = "Bánh mì thịt",
		weight = 30,
		degrade = 4320, -- Food
		client = {
			export = "player-status.breadmeat",
		},
		close = true,
	},

	["sandwich"]                 = {
		label = "Sandwich",
		weight = 30,
		degrade = 4320, -- Food
		client = {
			export = "player-status.sandwich",
		},
		close = true,
	},

	["milkbox"]                  = {
		label = "Sữa hộp (180ml)",
		weight = 18,
		degrade = 4320, -- Food
		client = {
			export = "player-status.milkbox",
		},
		close = true,
	},

	["dabao-xoai"]               = {
		label = "Đá bào Xoài",
		weight = 18,
		degrade = 4320, -- Food
		client = {
			export = "player-status.dabao",
		},
		close = true,
	},

	["dabao-duahau"]             = {
		label = "Đá bào Dưa hấu",
		weight = 18,
		degrade = 4320, -- Food
		client = {
			export = "player-status.dabao",
		},
		close = true,
	},

	["dabao-kiwi"]               = {
		label = "Đá bào Kiwi",
		weight = 18,
		degrade = 4320, -- Food
		client = {
			export = "player-status.dabao",
		},
		close = true,
	},

	["cola"]                     = {
		label = "eCola",
		weight = 370,
		degrade = 10080, -- Food
		client = {
			export = "player-status.usingCola",
		},
	},

	["pd_coffee"]                = {
		label = "Coffee Cup",
		weight = 320,
		degrade = 1440, -- Food
		client = {
			export = "player-status.usingCoffee",
		},
	},

	["pd_donus"]                 = {
		label = "Donus Socola",
		weight = 25,
		degrade = 4320, -- Food
		client = {
			export = "player-status.usingDonus",
		},
	},

	["tie"]                      = {
		label = "Hair Tie",
		weight = 25,
		consume = 0.005,
		client = {
			export = "vHairTie.Tie",
		},
	},

	["parachute"]                = {
		label = "Parachute",
		weight = 8000,
		stack = false,
		client = {
			anim = { dict = "clothingshirt", clip = "try_shirt_positive_d" },
			usetime = 1500,
		},
	},

	["garbage"]                  = {
		label = "Garbage",
	},

	["paperbag"]                 = {
		label = "Paper Bag",
		weight = 1,
		stack = false,
		close = false,
		consume = 0,
	},

	["identification"]           = {
		label = "Identification",
	},

	["panties"]                  = {
		label = "Knickers",
		weight = 10,
		consume = 0,
		client = {
			status = { thirst = -100000, stress = -25000 },
			anim = { dict = "mp_player_intdrink", clip = "loop_bottle" },
			prop = { model = `prop_cs_panties_02`, pos = vec3(0.03, 0.0, 0.02), rot = vec3(0.0, -13.5, -1.5) },
			usetime = 2500,
		},
	},

	['lockpick'] = {
		label = 'Lockpick',
		weight = 160,
		durability = 100,
		client = {
			-- export = 'vContainerRobbery.lockpick'
			export = 'item-RegisterForUsed.useLockpick'
		},
		consume = 5,
		close = true,
	},

	["money"]                    = {
		label = "Money",
	},

	["mustard"]                  = {
		label = "Mustard",
		weight = 500,
		client = {
			status = { hunger = 25000, thirst = 25000 },
			anim = { dict = "mp_player_intdrink", clip = "loop_bottle" },
			prop = { model = `prop_food_mustard`, pos = vec3(0.01, 0.0, -0.07), rot = vec3(1.0, 1.0, -1.5) },
			usetime = 2500,
			notification = "You.. drank mustard",
		},
	},

	["water"]                    = {
		label = "Water",
		weight = 500,
		client = {
			export = "player-status.usingWater",
		},
	},

	["radio"]                    = {
		label = "Radio",
		weight = 900,
		stack = false,
		allowArmed = true,
	},

	["armour"]                   = {
		label = "Bulletproof Vest",
		weight = 3000,
		stack = false,
		client = {
			disable = {
				sprint = true,
			},
			anim = { dict = "clothingshirt", clip = "try_shirt_positive_d" },
			usetime = 10000,
		},
	},

	["clothing"]                 = {
		label = "Clothing",
		consume = 0,
	},

	["mastercard"]               = {
		label = "Mastercard",
		stack = false,
		weight = 10,
	},

	["alive_chicken"]            = {
		label = "Living chicken",
		weight = 1,
		stack = true,
		close = true,
	},

	["blowpipe"]                 = {
		label = "Blowtorch",
		weight = 2,
		stack = true,
		close = true,
	},

	-- ["cannabis"] = {
	-- 	label = "Cannabis",
	-- 	weight = 3,
	-- 	stack = true,
	-- 	close = true,
	-- },

	["carokit"]                  = {
		label = "Body Kit",
		weight = 3,
		stack = true,
		close = true,
	},

	["carotool"]                 = {
		label = "Tools",
		weight = 2,
		stack = true,
		close = true,
	},

	["clothe"]                   = {
		label = "Cloth",
		weight = 1,
		stack = true,
		close = true,
	},

	["cutted_wood"]              = {
		label = "Cut wood",
		weight = 1,
		stack = true,
		close = true,
	},

	["essence"]                  = {
		label = "Gas",
		weight = 1,
		stack = true,
		close = true,
	},

	["fabric"]                   = {
		label = "Fabric",
		weight = 1,
		stack = true,
		close = true,
	},

	["fish"]                     = {
		label = "Fish",
		weight = 1,
		stack = true,
		close = true,
	},

	["fixkit"]                   = {
		label = "Repair Kit",
		weight = 3,
		stack = true,
		close = true,
	},

	["fixtool"]                  = {
		label = "Repair Tools",
		weight = 2,
		stack = true,
		close = true,
	},

	["gazbottle"]                = {
		label = "Gas Bottle",
		weight = 2,
		stack = true,
		close = true,
	},

	-- ["marijuana"] = {
	-- 	label = "Marijuana",
	-- 	weight = 2,
	-- 	stack = true,
	-- 	close = true,
	-- },

	["medikit"]                  = {
		label = "Medikit",
		weight = 2,
		stack = true,
		close = true,
	},

	["packaged_chicken"]         = {
		label = "Chicken fillet",
		weight = 1,
		stack = true,
		close = true,
	},

	["packaged_plank"]           = {
		label = "Packaged wood",
		weight = 1,
		stack = true,
		close = true,
	},

	["petrol"]                   = {
		label = "Oil",
		weight = 1,
		stack = true,
		close = true,
	},

	["petrol_raffin"]            = {
		label = "Processed oil",
		weight = 1,
		stack = true,
		close = true,
	},

	["slaughtered_chicken"]      = {
		label = "Slaughtered chicken",
		weight = 1,
		stack = true,
		close = true,
	},

	["stone"]                    = {
		label = "Stone",
		weight = 1,
		stack = true,
		close = true,
	},

	["washed_stone"]             = {
		label = "Washed stone",
		weight = 1,
		stack = true,
		close = true,
	},

	["wood"]                     = {
		label = "Wood",
		weight = 1,
		stack = true,
		close = true,
	},

	["wool"]                     = {
		label = "Wool",
		weight = 1,
		stack = true,
		close = true,
	},

	-- Weapon Components by Jonhien (v.cartier) --

	------------------------------------------ FISHING ------------------------------------------
	["casualfishingrod"]         = {
		label = "Cần câu Casual",
		weight = 107,
		stack = false,
		durability = 100,
		client = {
			export = "vFishing.UseCasualRod",
		},
		consume = 0.02,
	},
	["midfishingrod"]            = {
		label = "Cần câu Mid",
		weight = 258,
		stack = false,
		durability = 100,
		client = {
			export = "vFishing.UseMidRod",
		},
		consume = 0.01,
	},
	["topfishingrod"]            = {
		label = "Cần câu Top",
		weight = 514,
		stack = false,
		durability = 100,
		client = {
			export = "vFishing.UseTopRod",
		},
		consume = 0.01,
	},

	["baitlura"]                 = {
		label = "Hộp mồi câu cá",
		weight = 2,
		durability = 100,
		stack = true,
		consume = 0.10,
	},

	["fish_seabass"]             = {
		label = "Cá chẽm",
		weight = 3500,
		degrade = 2880,
		stack = true,
	},
	["fish_stripedbass"]         = {
		label = "Cá vược vằn",
		weight = 4000,
		degrade = 2880,
		stack = true,
	},
	["fish_scad"]                = {
		label = "Cá nục",
		weight = 2500,
		degrade = 2880, -- 4320 phút = 3 ngày
		stack = true,
	},
	["fish_smelt"]               = {
		label = "Cá đục",
		weight = 2300,
		degrade = 2880,
		stack = true,
	},
	["fish_mackerel"]            = {
		label = "Cá thu",
		weight = 3000,
		degrade = 2880,
		stack = true,
	},
	["fish_sardine"]             = {
		label = "Cá mòi",
		weight = 2000,
		degrade = 2880,
		stack = true,
	},
	["fish_halibut"]             = {
		label = "Cá lưỡi trâu",
		weight = 4500,
		degrade = 2880,
		stack = true,
	},
	["fish_rockfish"]            = {
		label = "Cá mú",
		weight = 4500,
		degrade = 2880,
		stack = true,
	},
	["fish_salmon"]              = {
		label = "Cá hồi",
		weight = 5500,
		degrade = 2880,
		stack = true,
	},
	["fish_anchovy"]             = {
		label = "Cá cơm",
		weight = 1800,
		degrade = 2880,
		stack = true,
	},
	["fish_whitecroaker"]        = {
		label = "Cá đù trắng",
		weight = 2500,
		degrade = 2880,
		stack = true,
	},
	["fish_urbanmyth"]           = {
		label = "Cá mập con",
		weight = 6000,
		degrade = 2880,
		stack = true,
	},
	["garbage_bag"]              = {
		label = "Bao rác/vật ô nhiễm",
		weight = 100,
		stack = true,
	},

	["pizza_box"]                = {
		label = "Pizza Box",
		weight = 90,
		degrade = 10080,
		client = {
			export = "vPizzaDelivery.PizzaBox",
		},
	},

	["fish_yellowtailamberjack"] = {
		label = "Cá cam",
		weight = 1800,
		stack = true,
	},
	["fish_lingcod"]             = {
		label = "Cá mú bông",
		weight = 3100,
		stack = true,
	},
	["fish_whiteseabass"]        = {
		label = "Cá đù",
		weight = 4300,
		stack = true,
	},

	["fish_shark"]               = {
		label = "Cá mập con",
		weight = 6000,
		stack = true,
	},
	["fish_tuna"]                = {
		label = "Cá ngừ đại dương",
		weight = 5000,
		stack = true,
	},

	["phone"]                    = {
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
			end,
		},
	},

	["simcard"]                  = {
		label = "Sim Card",
		weight = 50,
		stack = false,
		close = true,
		consume = 0,
		server = { export = "lb-phone-simcards.simcard" },
	},

	["handcuff"]                 = {
		label = "Hand-Cuff",
		weight = 425,
		stack = true,
		close = true,
	},

	-- ['spike'] = {
	-- 	label = 'Spikes Short',
	-- 	weight = 3050,
	-- 	stack = true,
	-- 	client = {
	-- 		export = 'vSpikes.PlaceSpike',
	-- 	},
	-- 	close = true,
	-- },
	-- ['spike2'] = {
	-- 	label = 'Spikes Long',
	-- 	weight = 6100,
	-- 	stack = true,
	-- 	client = {
	-- 		export = 'vSpikes.PlaceSpikeLong',
	-- 	},
	-- 	close = true,
	-- },

	['spikestrip']   = {
		label = 'Spike strip',
		weight = 500,
		stack = true,
		close = true,
	},
	['spike_strip_long']               = {
		label = 'Spike Long',
		weight = 5000,
		stack = false,
		close = true,
	},

	['spike_strip_short']               = {
		label = 'Spike Short',
		weight = 3000,
		stack = false,
		close = true,
	},

	["policeshield"]             = {
		label = "Riot Shield",
		weight = 6500,
		stack = false,
		close = true,
	},

	["vehiclekey"]               = {
		label = "Vehicle Keys",
		weight = 10,
		stack = false,
	},

	["access_card"]              = {
		label = "Access Card",
		weight = 10,
		stack = false,
	},

	["key"]                      = {
		label = "Chìa khóa",
		weight = 10,
		stack = true,
	},

	["housekey"]                 = {
		label = "House Keys",
		weight = 10,
		stack = false,
	},

	["ogkush_weed"]              = {
		label = "Búp cần sa (OG Kush)",
		description = "Bạn có thể dùng nó với Giấy cuốn cần sa",
		weight = 1,
		degrade = 16200,
		stack = true,
		client = {
			export = "if-drugs.ogkush_weed",
		},
	},

	["haze_weed"] = {
		label = "Búp cần sa (Haze Weed)",
		description = 'Bạn có thể dùng nó với Giấy cuốn cần sa',
		weight = 1,
		degrade = 16200,
		stack = true,
		client = {
			export = 'if-drugs.haze_weed',
		},
	},

	-- -- ["vaccine"] = {
	-- -- 	label = "Vaccine",
	-- -- 	description = 'Bạn có thể dùng để điều trị nhiễm bệnh từ đại dịch.',
	-- -- 	weight = 10,
	-- -- 	client = {
	-- -- 		export = 'vHalloween.usingVaccine',
	-- -- 	},
	-- -- 	consume = 0.5,
	-- -- },

	["vrow"]                     = {
		label = "Giấy cuốn cần sa",
		description = "Dùng để cuốn Búp cần sa thành 1 điếu cần",
		weight = 13,
		stack = true,
	},

	["joint"]                    = {
		label = "Điếu cần sa",
		description = "Tác dụng: Hồi lại 1 lương máu tương ứng với độ nghiện của nhân vật trong 1 khoảng thời gian",
		weight = 14,
		stack = true,
		client = {
			export = "if-drugs.joint",
		},
	},

	-- ["cocaine"] = {
	-- 	label = "Á phiện trắng",
	-- 	description = 'Tác dụng: Giảm các sát thương từ các loại vũ khí trong 1 khoảng thời gian, thời gian tương ứng vói độ nghiện của nhân vật',
	-- 	weight = 10,
	-- 	stack = true,
	-- 	client = {
	-- 		export = 'if-drugs.cocaine',
	-- 	},
	-- },

	-- ["heroine"] = {
	-- 	label = "Bạch phiến",
	-- 	description = 'Tác dụng: Không còn thấy đói/khát trong 1 khoảng thời gian, thời gian tương ứng vói độ nghiện của nhân vật',
	-- 	weight = 10,
	-- 	stack = true,
	-- 	client = {
	-- 		export = 'if-drugs.heroine',
	-- 	},
	-- },

	-- ["meth"] = {
	-- 	label = "Methamphetamine",
	-- 	description = 'Tác dụng: Tăng 1 lượng giáp tối đa (dưới 50 giáp) tương ứng với độ nghiện của nhân vật trong 1 khoảng thời gian',
	-- 	weight = 10,
	-- 	stack = true,
	-- 	client = {
	-- 		export = 'if-drugs.meth',
	-- 	},
	-- },

	-- ["methadone"] = {
	-- 	label = "Methadone",
	-- 	description = 'Tác dụng: Giảm độ nghiện của nhân vật',
	-- 	weight = 10,
	-- 	stack = true
	-- },

	["spraycan"]                 = {
		label = "Spray Can",
		weight = 400,
		stack = false,
		close = true,
	},

	["spray_graffiti"]           = {
		label = "Spray Can",
		weight = 40,
		stack = false,
		close = true,
		client = {
			export = "vGraffiti.graffiti",
		},
		consume = 0.05,
	},

	["idcard"]                   = {
		label = "Identity Card",
		weight = 100,
		stack = false,
	},

	["licenses"]                 = {
		label = "Licenses Card",
		weight = 100,
		stack = false,
	},

	["dice"]                     = {
		label = "Xúc xắc",
		weight = 120,
		consume = 0.01,
		client = {
			export = "gamble_dice.dice",
		},
	},

	["materials"]                = {
		label = "Materials",
		weight = 80,
		stack = true,
	},
	["scrap_metal"]              = {
		label = "Scrap Metal (2)",
		weight = 80,
		stack = true,
	},

	["scrapmetal"]               = {
		label = "Scrap Metal",
		weight = 80,
		stack = true,
	},

	["steel"]                    = {
		label = "Steel",
		weight = 100,
		stack = true,
	},

	["aluminum"]                 = {
		label = "Aluminum",
		weight = 60,
		stack = true,
	},

	["copper"]                   = {
		label = "Đồng",
		weight = 80,
		stack = true,
	},

	["plastic"]                  = {
		label = "Plastic",
		weight = 40,
		stack = true,
	},

	["rubber"]                   = {
		label = "Rubber",
		weight = 60,
		stack = true,
	},

	["gunpowder"]                = {
		label = "Gunpowder",
		weight = 20,
		stack = true,
	},

	["backpack"]                 = {
		label = "Backpack",
		weight = 220,
		stack = false,
		consume = 0,
		client = {
			export = "advanced_backpack.openBackpack",
		},
	},

	["binoculars"]               = {
		label = "Ống nhòm",
		weight = 655,
		stack = false,
	},

	["toolkit"]                  = {
		label = "Toolkit",
		weight = 1200,
		stack = false,
		consume = 0,
		durability = 100,
		client = {
			export = "vehicleToolkit.toolkit",
		},
	},

	["breath_alcohol_tester"]    = {
		label = "Alcohol Test",
		description = "Máy đo nòng độ cồn",
		weight = 500,
		stack = true,
	},

	["vodka"]                    = {
		label = "Vodka",
		weight = 500,
		stack = true,
	},

	["whiskey"]                  = {
		label = "Whiskey",
		weight = 500,
		stack = true,
	},

	["b52-cocktail"]             = {
		label = "B52 Cocktail",
		weight = 500,
		stack = true,
	},

	["jagerbomb-cocktail"]       = {
		label = "JagerBomb Cocktail",
		weight = 100,
		stack = true,
	},

	["jagermeister"]             = {
		label = "Jagermeister",
		weight = 500,
		stack = true,
	},

	["knockout-cocktail"]        = {
		label = "Knockout Cocktail",
		weight = 100,
		stack = true,
	},

	["macallan-1926"]            = {
		label = "Macallan 1926",
		weight = 500,
		stack = true,
	},

	["rum"]                      = {
		label = "Rượu Rum",
		weight = 100,
		stack = true,
	},

	["vodkanga"]                 = {
		label = "Vodka Nga",
		weight = 500,
		stack = true,
	},

	["medkit"]                   = {
		label = "Medkit",
		weight = 1000,
		stack = false,
	},

	["ventilation"]              = {
		label = "Ventilation",
		weight = 1000,
		stack = false,
	},

	["ventilation_plus"]         = {
		label = "Ventilation Plus",
		weight = 1000,
		stack = false,
	},

	["heater"]                   = {
		label = "Heater",
		weight = 1000,
		stack = false,
	},

	["heater_plus"]              = {
		label = "Heater Plus",
		weight = 1000,
		stack = false,
	},

	["pot"]                      = {
		label = "Pot",
		weight = 1,
		stack = false,
	},

	["pot_plus"]                 = {
		label = "Pot Plus",
		weight = 5,
		stack = false,
	},

	["water_tank"]               = {
		label = "Water Tank",
		weight = 100,
		stack = false,
	},

	["water_bottle_big"]         = {
		label = "Water Bottle Big",
		weight = 200,
		stack = false,
	},

	["watering_can"]             = {
		label = "Watering Can",
		weight = 500,
		stack = false,
	},

	["weed_indoor_seed"]         = {
		label = "In-door Seed",
		weight = 3,
		stack = false,
	},

	["weed_white_widow_seed"]    = {
		label = "White Widow Seed",
		weight = 3,
		stack = false,
	},

	["weed_og_kush_seed"]        = {
		label = "OG Kush Seed",
		weight = 3,
		stack = false,
	},

	["weed_purple_haze_seed"]    = {
		label = "Purple Haze Seed",
		weight = 4,
		stack = false,
	},

	["weed_gorilla_glue_seed"]   = {
		label = "Gorilla Glue Seed",
		weight = 5,
		stack = false,
	},

	["spray"]                    = {
		label = "Spray",
		weight = 1,
		stack = true,
		close = true,
	},

	["spray_remover"]            = {
		label = "Spray Remover",
		weight = 1,
		stack = true,
		close = true,
	},

	["wrench"]                   = {
		label = "Wrench",
		weight = 160,
	},
	["broom"]                    = {
		label = "Broom",
		weight = 160,
	},
	["katana"]                   = {
		label = "Katana",
		weight = 160,
	},
	["dildo"]                    = {
		label = "Dildo",
		weight = 160,
	},
	["cleaver"]                  = {
		label = "Cleaver",
		weight = 160,
	},
	["screwdvr"]                 = {
		label = "Screwdvr",
		weight = 160,
	},
	["racket"]                   = {
		label = "Racket",
		weight = 160,
	},
	["hammer"]                   = {
		label = "Hammer",
		weight = 160,
	},
	["fireaxe"]                  = {
		label = "Fireaxe",
		weight = 160,
	},

	["weapon_book"]              = {
		label = "Weapon Book",
		weight = 160,
	},
	["laser_sight"]              = {
		label = "Laser Sight",
		weight = 160,
	},

	["white_spray"]              = {
		label = "White Spray",
		weight = 40,
		stack = false,
		close = true,
	},

	["scraper"]                  = {
		label = "Scraper",
		weight = 400,
		stack = false,
		close = true,
	},

	["paint_spray"]              = {
		label = "Paint Spray",
		weight = 40,
		stack = false,
		close = true,
	},

	["bodycam"]                  = {
		label = "Bodycam",
		weight = 300,
	},

	["dashcam"]                  = {
		label = "Dashcam",
		weight = 160,
	},

	["v-vape"]                   = {
		label = "Vape I",
		description = "Đây là cây Vape loại 1 do công ty V sản xuất vào tháng 6, 2024",
		stack = true,
		client = {
			export = "vVape.vape",
		},
		weight = 160,
		durability = 100,
		consume = 0.1,
		close = true,
	},

	["purple-lean"]              = {
		label = "Purple Lean",
		description = "Purple Lean, Mã: FuckFakeG, được thiết kế bởi Dasion Tran vào ngày 2 tháng 6 năm 2024.",
		stack = true,
		weight = 160,
		durability = 100,
		consume = 0.2,
		close = true,

		client = {
			export = "vLean.purple-lean",
		},
	},

	["cigarettes_pack"]          = {
		label = "Gói thuốc",
		stack = true,
		weight = 160,
		durability = 100,
		consume = 0.1,
		close = true,

		client = {
			export = "vSmoke.OpenCigarettesPack",
		},
	},

	["bbdc_chains"]              = {
		label = "BBDC Chain",
		description = "BBDC Chains là phần quà tri ân từ nhà thiết kế hdothowl gửi đến BBDC Gang.",
		stack = false,
		weight = 160,
		close = true,
		consume = 0.0001,
		client = {
			export = "vChains.bbdc_chains",
		},
	},

	["crips_chains"]             = {
		label = "Crips Chain",
		stack = false,
		weight = 160,
		close = true,
		consume = 0.0001,
		client = {
			export = "vChains.crips_chains",
		},
	},

	["umbrella"]                 = {
		label = "Umbrella",
		stack = false,
		weight = 160,
		close = true,
		consume = 0.03,
		decay = true,
		client = {
			export = "advanced_umbrella.umbrella",
		},
	},

	["caralarm"]                 = {
		label = "Standard Alarm",
		stack = true,
		weight = 500,
		client = {
			export = "vAlarm.Standard",
		},
	},
	["caralarm2"]                = {
		label = "Advanced Alarm",
		stack = true,
		weight = 500,
		close = true,
		client = {
			export = "vAlarm.Advanced",
		},
	},
	["caralarm3"]                = {
		label = "High-class Alarm",
		stack = true,
		weight = 500,
		client = {
			export = "vAlarm.HighClass",
		},
	},

	["carlock"]                  = {
		label = "Standard Lock",
		stack = true,
		weight = 600,
		client = {
			export = "vAlarm.StandardLock",
		},
	},
	["carlock2"]                 = {
		label = "Advanced Lock",
		stack = true,
		weight = 600,
		close = true,
		client = {
			export = "vAlarm.AdvancedLock",
		},
	},
	["carlock3"]                 = {
		label = "High-class Lock",
		stack = true,
		weight = 600,
		client = {
			export = "vAlarm.HighClassLock",
		},
	},

	["carplay"]                  = {
		label = "Car Play",
		stack = false,
		weight = 45,
		close = true,
	},

	["radioinstallar"]           = {
		label = "Bộ cài đặt Car Play",
		stack = false,
		weight = 45,
		close = true,
	},

	["tablet"]                   = {
		label = "Tablet",
		weight = 500,
		description = "Tablet được sản xuất bởi Tunershop từ nhà phát triển DJs.",
		stack = false,
		client = {
			export = "rahe-racing.racingtablet",
		},
	},

	["chip"]                     = {
		label = "Chip",
		description = "Chip được sử dụng để chơi Poker tại Casino.",
	},

	["black_chip"]               = {
		label = "Chip (Black)",
		description = "Chip được sử dụng để chơi các trò chơi tại Casino.",
	},

	["lucky_ticket"]             = {
		label = "Lucky Wheel Ticket",
		description = "Lucky Wheel Ticket dùng để quay vòng quay may mắn tại Casino.",
	},
	["voucher20"]             = {
		label = "Benny Voucher 20%",
		description = "Voucher giảm giá 20%.",
	},
	["voucher30"]             = {
		label = "Benny Voucher 30%",
		description = "Voucher giảm giá 30%.",
	},
	["voucher50"]             = {
		label = "Benny Voucher 50%",
		description = "Voucher giảm giá 50%.",
	},
	-- ['test_chip'] = {
	-- 	label = 'Chip',
	-- 	description = 'Chip được sử dụng để Test.',
	-- },

	["plate"]                    = {
		label = "Biển số xe",
		weight = 500,
		description = "Có thể dùng để thay đổi biển số xe.",
		stack = false,
		client = {
			export = "vFakePlate.PlacePlate",
		},
	},

	["boomboxt"]                 = {
		label = "Máy phát nhạc",
		weight = 1,
		stack = true,
		close = true,
	},

	
	-- ["toolbox"] = {
	-- 	label = "Tool Box",
	-- 	weight = 1,
	-- 	stack = true,
	-- 	close = true,
	-- },
	
	["diamond_necklace"]         = {
		label = "Diamond Necklace",
		weight = 100,
	},
	["diamonds_box"]             = {
		label = "Diamonds Box",
		weight = 200,
	},
	["luxurious_watch"]          = {
		label = "Luxurious Watch",
		weight = 200,
	},

	["rare_coins"]               = {
		label = "Rare Coins",
		weight = 500,
	},

	["gold_bar"]                 = {
		label = "Gold Bar",
		weight = 500,
	},

	["pickaxe"]                  = {
		label = "Pickaxe",
		weight = 1000,
		durability = 100,
		client = {
			export = "vMiner.Pickaxe",
		},
		consume = 0.02,
		close = true,
	},

	["ore"]                      = {
		label = "Quặng",
		weight = 2000,
		description = "Có thể làm sạch để nhận được khoáng sản.",
		stack = true,
		client = {
			export = "vMiner.Cleaning",
		},
	},
	["coal"]                     = {
		label = "Than đá",
		weight = 500,
		stack = true,
	},

	["charcoal"]                 = {
		label = "Than",
		weight = 200,
		stack = true,
	},
	["bauxite"]                  = {
		label = "Bauxite",
		weight = 1,
		stack = true,
	},
	["bauxite_raw"]              = {
		label = "Bauxite thô",
		weight = 20,
		stack = true,
	},
	["copper_raw"]               = {
		label = "Đồng thô",
		weight = 20,
		stack = true,
	},
	["iron"]                     = {
		label = "Sắt",
		weight = 500,
		stack = true,
	},
	["iron_raw"]                 = {
		label = "Sắt thô",
		weight = 20,
		stack = true,
	},
	["silver"]                   = {
		label = "Bạc",
		weight = 500,
		stack = true,
		close = true,
	},
	["gold"]                     = {
		label = "Vàng",
		weight = 130,
		stack = true,
		close = true,
	},
	["gold_raw"]                 = {
		label = "Vàng thô",
		weight = 15,
		stack = true,
	},
	["diamond"]                  = {
		label = "Kim Cương",
		weight = 120,
		stack = true,
	},
	["diamond_raw"]              = {
		label = "Kim cương thô",
		weight = 200,
		stack = true,
	},
	["emerald"]                  = {
		label = "Lục bảo",
		weight = 80,
		stack = true,
	},
	["emerald_raw"]              = {
		label = "Lục bảo thô",
		weight = 200,
		stack = true,
	},
	["ruby"]                     = {
		label = "Ruby",
		weight = 80,
		stack = true,
	},
	["ruby_raw"]                 = {
		label = "Ruby thô",
		weight = 200,
		stack = true,
	},
	["sapphire"]                 = {
		label = "Sapphire",
		weight = 80,
		stack = true,
	},
	["sapphire_raw"]             = {
		label = "Sapphire thô",
		weight = 200,
		stack = true,
	},

	["silver_ring"]              = {
		label = "Nhẫn Bạc",
		weight = 500,
		stack = true,
	},
	["silver_chains"]            = {
		label = "Dây chuyền Bạc",
		weight = 800,
		stack = true,
	},
	["silver_earring"]           = {
		label = "Bông tai Bạc",
		weight = 600,
		stack = true,
	},
	["gold_ring"]                = {
		label = "Nhẫn Vàng",
		weight = 500,
		stack = true,
	},
	["gold_chains"]              = {
		label = "Dây chuyền Vàng",
		weight = 800,
		stack = true,
	},
	["gold_earring"]             = {
		label = "Bông tai Vàng",
		weight = 600,
		stack = true,
	},
	["ruby_ring"]                = {
		label = "Nhẫn Ruby",
		weight = 500,
		stack = true,
	},
	["ruby_chains"]              = {
		label = "Dây chuyền Ruby",
		weight = 800,
		stack = true,
	},
	["sapphire_chains"]          = {
		label = "Dây chuyền Sapphire",
		weight = 800,
		stack = true,
	},
	["emerald_ring"]             = {
		label = "Nhẫn Lục bảo",
		weight = 500,
		stack = true,
	},
	["emerald_chains"]           = {
		label = "Dây chuyền Lục bảo",
		weight = 800,
		stack = true,
	},
	["emerald_earring"]          = {
		label = "Bông tai Lục bảo",
		weight = 600,
		stack = true,
	},
	["diamond_ring"]             = {
		label = "Nhẫn Kim Cương",
		weight = 500,
		stack = true,
	},
	["diamond_chains"]           = {
		label = "Dây chuyền Kim Cương",
		weight = 800,
		stack = true,
	},
	["diamond_earring"]          = {
		label = "Bông tai Kim Cương",
		weight = 600,
		stack = true,
	},

	["ammonia"]                  = {
		label = "Ammonia",
		weight = 1,
		stack = true,
	},
	["sacid"]                    = {
		label = "Sacid",
		weight = 1,
		stack = true,
	},
	["breaked_meth"]             = {
		label = "Breaked Meth",
		weight = 1,
		stack = true,
	},
	["cooked_meth"]              = {
		label = "Cooked Meth",
		weight = 1,
		stack = true,
	},
	["packed_meth"]              = {
		label = "Packed Meth",
		weight = 1,
		stack = true,
	},
	["powdered_milk"]            = {
		label = "Powdered Milk",
		weight = 1,
		stack = true,
	},
	["unpacked_coke"]            = {
		label = "Unpacked Coke",
		weight = 1,
		stack = true,
	},
	["cutted_coke"]              = {
		label = "Cutted Coke",
		weight = 1,
		stack = true,
	},
	["packed_coke"]              = {
		label = "Packed Coke",
		weight = 1,
		stack = true,
	},
	["plant_spray"]              = {
		label = "Plant Spray",
		weight = 100,
		stack = true,
	},
	["unpacking_weed"]           = {
		label = "Unpacked Weed",
		weight = 10,
		stack = true,
	},
	["packed_weed"]              = {
		label = "Packed Weed",
		weight = 20,
		stack = true,
	},
	["boombox"]                  = {
		label = "Boombox",
		weight = 1000,
		stack = false,
		close = true,
		consume = false,
		client = {
			export = "tom_boombox.useBoombox", -- ? d�ng d�ng t�n resource c?a b?n
		},
	},

	["id_card"]                  = {
		label = "Identity Card",
		weight = 20,
		stack = false,
		close = true,
		description = "Giấy tờ tùy thân",
		client = {
			export = "tom_id.useIDCard",
		},
	},

	["driver_license"]           = {
		label = "Driving License",
		weight = 20,
		stack = false,
		close = true,
		description = "Bằng lái xe",
		client = {
			export = "tom_id.useDriverLicense",
		},
	},

	["giaychungnhan"]            = {
		label = "Giấy chứng nhận",
		weight = 20,
		stack = false,
		description = "Hoàn thành bài thi bằng lái xe",
	},

	-- Clothes Item --

	-- Jackets
	["jacket"]                   = {
		label = "�o Kho�c",
		weight = 700,
		stack = false,
		close = true,
		description = "Chi?c �o kho�c m?c du?c",
		type = "item",
		client = {
			event = "tom_clothes:useClothes",
		},
		allowMetadata = true,
	},

	-- Pants
	["pants"]                    = {
		label = "Qu?n",
		weight = 500,
		stack = false,
		close = true,
		description = "Chi?c qu?n m?c du?c",
		type = "item",
		client = {
			event = "tom_clothes:useClothes",
		},
		allowMetadata = true,
	},

	-- Shoes
	["shoes"]                    = {
		label = "Gi�y",
		weight = 800,
		stack = false,
		close = true,
		description = "Chi?c gi�y m?c du?c",
		type = "item",
		client = {
			event = "tom_clothes:useClothes",
		},
		allowMetadata = true,
	},

	-- Hats
	["hat"]                      = {
		label = "N�n",
		weight = 500,
		stack = false,
		close = true,
		description = "Chi?c n�n m?c du?c",
		type = "item",
		client = {
			event = "tom_clothes:useClothes",
		},
		allowMetadata = true,
	},

	-- Gloves
	["gloves"]                   = {
		label = "Gang Tay",
		weight = 150,
		stack = false,
		close = true,
		description = "Gang tay d? gi? ?m ho?c th?i trang.",
		type = "item",
		client = {
			event = "tom_clothes:useClothes",
		},
		allowMetadata = true,
	},

	-- Earring
	["earring"]                  = {
		label = "B�ng Tai",
		weight = 200,
		stack = false,
		close = true,
		description = "Trang s?c tai d?p m?t.",
		type = "item",
		client = {
			event = "tom_clothes:useClothes",
		},
		allowMetadata = true,
	},

	-- Bag
	["bag"]                      = {
		label = "T�i",
		weight = 500,
		stack = false,
		close = true,
		description = "T�i deo lung ho?c vai.",
		type = "item",
		client = {
			event = "tom_clothes:useClothes",
		},
		allowMetadata = true,
	},

	-- Chain
	["chain"]                    = {
		label = "D�y Chuy?n",
		weight = 100,
		stack = false,
		close = true,
		description = "D�y chuy?n deo c? th?i trang.",
		type = "item",
		client = {
			event = "tom_clothes:useClothes",
		},
		allowMetadata = true,
	},

	-- Bracelet
	["bracelet"]                 = {
		label = "V�ng Tay",
		weight = 100,
		stack = false,
		close = true,
		description = "V�ng deo tay nh? g?n.",
		type = "item",
		client = {
			event = "tom_clothes:useClothes",
		},
		allowMetadata = true,
	},

	-- Mask
	["mask"]                     = {
		label = "Kh?u Trang",
		weight = 200,
		stack = false,
		close = true,
		description = "Kh?u trang b?o v? ho?c th?i trang.",
		type = "item",
		client = {
			event = "tom_clothes:useClothes",
		},
		allowMetadata = true,
	},

	-- Watch
	["watch"]                    = {
		label = "�?ng H?",
		weight = 150,
		stack = false,
		close = true,
		description = "�?ng h? deo tay sang tr?ng.",
		type = "item",
		client = {
			event = "tom_clothes:useClothes",
		},
		allowMetadata = true,
	},

	-- Glasses
	["glasses"]                  = {
		label = "K�nh",
		weight = 120,
		stack = false,
		close = true,
		description = "K�nh th?i trang ho?c k�nh r�m.",
		type = "item",
		client = {
			event = "tom_clothes:useClothes",
		},
		allowMetadata = true,
	},

	["cannabis"]                 = {
		label = "Cannabis",
		weight = 3,
		stack = true,
		close = true,
	},

	["marijuana"]                = {
		label = "Marijuana",
		weight = 2,
		stack = true,
		close = true,
	},

	['spikespack']               = {
		label = 'Spike Pack',
		weight = 5000,
		stack = false,
		close = true,
	},

	--Peuren Chopshop
	["toolbox"]                  = {
		label = "Toolbox",
		description = "Usefull for working on vehicles",
		weight = 2000,
		stack = true,
	},

	["bonnet"]                   = {
		label = "Bonnet",
		description = "A bonnet from a vehicle",
		weight = 3700,
		stack = true,
	},

	["boot"]                     = {
		label = "Trunk",
		description = "A trunk from a vehicle",
		weight = 3700,
		stack = true,
	},

	["door"]                     = {
		label = "Door",
		description = "A door from a vehicle",
		weight = 3600,
		stack = true,
	},

	["engine"]                   = {
		label = "Engine",
		description = "A engine from a vehicle",
		weight = 9000,
		stack = true,
	},

	["wheel"]                    = {
		label = "Wheel",
		description = "A wheel from a vehicle",
		weight = 4200,
		stack = true,
	},
	------------------------------------------------------ pickle_consumables
	["cigarette"]                = {
		label = "Cigarette",
		weight = 10,
		stack = true,
		description = "Điếu thuốc",
	},
	["cigbox"]                   = {
		label = "Cigarette Box",
		weight = 20,
		stack = true,
		description = "Bao thuốc",
	},
	["slaptable"]                = {
		label = "Slap Table",
		weight = 500,
		stack = false,
		description = "Bàn chơi Slap Boxing",
	},

	-------------------------------------------------------- Taco Micheal------------------------------------------
	["milktea"]                  = {
		label = "Milk Tea",
		weight = 450,
		degrade = 2160, -- Drink
		client = {
			export = "player-status.milktea",
		},
		close = true,
	},
	["zesta_orange"]             = {
		label = "Zesta Orange",
		weight = 370,
		degrade = 10080, -- Drink
		client = {
			export = "player-status.zestaorange",
		},
		close = true,
	},
	["taco_beef"]                = {
		label = "Taco Thịt Bò",
		weight = 220,
		degrade = 1440, -- Food
		client = {
			export = "player-status.tacobeef",
		},
		close = true,
	},
	["donut2"]                   = {
		label = "Donut",
		weight = 80,
		degrade = 2880, -- Food
		client = {
			export = "player-status.donut2",
		},
		close = true,
	},
	["pizza_capricciosa"]        = {
		label = "Pizza capricciosa",
		weight = 180,
		degrade = 2880, -- Food
		client = {
			export = "player-status.pizzacapricciosa",
		},
		close = true,
	},
	["hotdog_taco"]              = {
		label = "Hotdog Taco",
		weight = 200,
		degrade = 2160, -- Food
		client = {
			export = "player-status.hotdogtaco",
		},
		close = true,
	},
	["burrito"]                  = {
		label = "Bánh burrito",
		weight = 420,
		degrade = 1440, -- Food
		client = {
			export = "player-status.burrito",
		},
		close = true,
	},
	["burger_chicken"]           = {
		label = "Burger chicken",
		weight = 270,
		degrade = 2160, -- Food
		client = {
			export = "player-status.burgerchicken",
		},
		close = true,
	},

	["poster"]                   = {
		label = "Poster",
		weight = 360,
		description = 'Blank poster for you to put your artwork on'
	},

	-----------------------------------------------------
	["chickensalad"]                  = {
		label = "Salad gà",
		weight = 420,
		degrade = 1440, -- Food
		client = {
			export = "player-status.chickensalad",
		},
		close = true,
	},
	["orange_chicken"]                  = {
		label = "Gà nướng sốt cam",
		weight = 420,
		degrade = 1440, -- Food
		client = {
			export = "player-status.orange_chicken",
		},
		close = true,
	},
	["steak"]                  = {
		label = "Beef steak",
		weight = 420,
		degrade = 1440, -- Food
		client = {
			export = "player-status.steak",
		},
		close = true,
	},
	["sweet_beef"]                  = {
		label = "Thịt bò xào bông cải",
		weight = 420,
		degrade = 1440, -- Food
		client = {
			export = "player-status.sweet_beef",
		},
		close = true,
	},
	["grilledsalmon"]                  = {
		label = "Cá hồi nướng",
		weight = 420,
		degrade = 1440, -- Food
		client = {
			export = "player-status.grilledsalmon",
		},
		close = true,
	},
	["spaghettimeat"]                  = {
		label = "Mì ý thịt bò viên",
		weight = 420,
		degrade = 1440, -- Food
		client = {
			export = "player-status.spaghettimeat",
		},
		close = true,
	},
	-----------------------------
	-- Start of ars_ambulancejob
	['medicalbag'] = {
		label = 'Medical Bag',
		weight = 220,
		stack = true,
		description = "A comprehensive medical kit for treating injuries and ailments.",
	},

	['bandage'] = {
		label = 'Bandage',
		weight = 100,
		stack = true,
		description = "A simple bandage used to cover and protect wounds.",
	},

	['defibrillator'] = {
		label = 'Defibrillator',
		weight = 100,
		stack = true,
		description = "Used for reviving patients.",
	},

	['tweezers'] = {
		label = 'Tweezers',
		weight = 100,
		stack = true,
		description = "Precision tweezers for safely removing foreign objects, such as bullets, from wounds.",
	},

	['burncream'] = {
		label = 'Burn Cream',
		weight = 100,
		stack = true,
		description = "Specialized cream for treating and soothing minor burns and skin irritations.",
	},

	['suturekit'] = {
		label = 'Suture Kit',
		weight = 100,
		stack = true,
		description = "A kit containing surgical tools and materials for stitching and closing wounds.",
	},

	['icepack'] = {
		label = 'Ice Pack',
		weight = 200,
		stack = true,
		description = "An ice pack used to reduce swelling and provide relief from pain and inflammation.",
	},

	['stretcher'] = {
		label = 'Stretcher',
		weight = 200,
		stack = true,
		description = "A stretcher used to moving patients who require medical care.",
	},

	['emstablet'] = {
		label = 'Ems tablet',
		weight = 200,
		stack = true,
	},
	-- End of ars_ambulancejob

	---ND_AMBULANCE
	-- ["stretcher"]                = {
	-- 	label = "Stretcher",
	-- 	weight = 15000,
	-- 	stack = false,
	-- 	consume = 1,
	-- 	server = {
	-- 		export = "ND_Ambulance.createStretcher"
	-- 	}
	-- },
	-- ["defib"]                    = {
	-- 	label = "Monitor/defibrillator",
	-- 	weight = 8000,
	-- 	stack = false,
	-- 	consume = 1,
	-- 	client = {
	-- 		export = "ND_Ambulance.useDefib",
	-- 		add = function(total)
	-- 			if total > 0 then
	-- 				pcall(function()
	-- 					return exports["ND_Ambulance"]:hasDefib(true)
	-- 				end)
	-- 			end
	-- 		end,
	-- 		remove = function(total)
	-- 			if total < 1 then
	-- 				pcall(function()
	-- 					return exports["ND_Ambulance"]:hasDefib(false)
	-- 				end)
	-- 			end
	-- 		end
	-- 	}
	-- },
	-- ["medbag"]                   = {
	-- 	label = "Trauma bag",
	-- 	weight = 1000,
	-- 	stack = false,
	-- 	consume = 1,
	-- 	server = {
	-- 		export = "ND_Ambulance.useBag"
	-- 	},
	-- 	client = {
	-- 		export = "ND_Ambulance.useBag",
	-- 		add = function(total)
	-- 			if total > 0 then
	-- 				pcall(function()
	-- 					return exports["ND_Ambulance"]:bag(true)
	-- 				end)
	-- 			end
	-- 		end,
	-- 		remove = function(total)
	-- 			if total < 1 then
	-- 				pcall(function()
	-- 					return exports["ND_Ambulance"]:bag(false)
	-- 				end)
	-- 			end
	-- 		end
	-- 	}
	-- },
	-- ["burndressing"]             = {
	-- 	label = "Burn Dressing",
	-- 	weight = 50,
	-- 	server = {
	-- 		export = "ND_Ambulance.treatment"
	-- 	},
	-- 	client = {
	-- 		anim = { dict = "missheistdockssetup1clipboard@idle_a", clip = "idle_a", flag = 49 },
	-- 		prop = { model = `prop_toilet_roll_01`, pos = vec3(-0.14, -0.14, -0.08), rot = vec3(-50.0, -50.0, 0.0) },
	-- 		disable = { move = true, car = true, combat = true },
	-- 		usetime = 2500
	-- 	}
	-- },
	-- ["splint"]                   = {
	-- 	label = "Splint",
	-- 	weight = 500,
	-- 	server = {
	-- 		export = "ND_Ambulance.treatment"
	-- 	},
	-- 	client = {
	-- 		anim = { dict = "missheistdockssetup1clipboard@idle_a", clip = "idle_a", flag = 49 },
	-- 		prop = { model = `prop_toilet_roll_01`, pos = vec3(-0.14, -0.14, -0.08), rot = vec3(-50.0, -50.0, 0.0) },
	-- 		disable = { move = true, car = true, combat = true },
	-- 		usetime = 2500
	-- 	}
	-- },
	-- ["gauze"]                    = {
	-- 	label = "Gauze",
	-- 	weight = 80,
	-- 	server = {
	-- 		export = "ND_Ambulance.treatment"
	-- 	},
	-- 	client = {
	-- 		anim = { dict = "missheistdockssetup1clipboard@idle_a", clip = "idle_a", flag = 49 },
	-- 		prop = { model = `prop_toilet_roll_01`, pos = vec3(-0.14, -0.14, -0.08), rot = vec3(-50.0, -50.0, 0.0) },
	-- 		disable = { move = true, car = true, combat = true },
	-- 		usetime = 2500
	-- 	}
	-- },
	-- ["tourniquet"]               = {
	-- 	label = "Tourniquet",
	-- 	weight = 85,
	-- 	server = {
	-- 		export = "ND_Ambulance.treatment"
	-- 	},
	-- 	client = {
	-- 		anim = { dict = "missheistdockssetup1clipboard@idle_a", clip = "idle_a", flag = 49 },
	-- 		prop = { model = `prop_rolled_sock_02`, pos = vec3(-0.14, -0.14, -0.08), rot = vec3(-50.0, -50.0, 0.0) },
	-- 		disable = { move = true, car = true, combat = true },
	-- 		usetime = 2500
	-- 	}
	-- },
---------------------------------------------- test đồ ăn mới --------------
	['doritos_coolranch'] = {
		label = 'Doritos Snack',
		weight = 180,
		degrade = 10800, -- Food
		client = {
			export = 'player-status.doritos_coolranch',
		},
		close = true,
	},
	['trollired'] = {
		label = 'Trollie Red Snack',
		weight = 150,
		degrade = 16200, -- Food
		client = {
			export = 'player-status.trollired',
		},
		close = true,
	},
	['trolliblue'] = {
		label = 'Trollie Blue Snack',
		weight = 150,
		degrade = 16200, -- Food
		client = {
			export = 'player-status.trolliblue',
		},
		close = true,
	},
	['jif'] = {
		label = 'JIP',
		weight = 500,
		degrade = 21600, -- Food
		client = {
			export = 'player-status.jif',
		},
		close = true,
	},

	['prignles_og'] = {
		label = 'prignles',
		weight = 200,
		degrade = 10800, -- Food
		client = {
			export = 'player-status.jif',
		},
		close = true,
	},

	['sweedishfish'] = {
		label = 'sweedishfish',
		weight = 160,
		degrade = 16200, -- Food
		client = {
			export = 'player-status.sweedishfish',
		},
		close = true,
	},
	['whoppers'] = {
		label = 'whoppers',
		weight = 170,
		degrade = 7200, -- Food
		client = {
			export = 'player-status.whoppers',
		},
		close = true,
	},
		['ferrero'] = {
		label = 'ferrero',
		weight = 160,
		degrade = 7200, -- Food
		client = {
			export = 'player-status.ferrero',
		},
		close = true,
	},
		['gummy'] = {
		label = 'gummy',
		weight = 160,
		degrade = 16200, -- Food
		client = {
			export = 'player-status.gummy',
		},
		close = true,
	},
		['milkduds'] = {
		label = 'milkduds',
		weight = 180,
		degrade = 7200, -- Food
		client = {
			export = 'player-status.milkduds',
		},
		close = true,
	},
		['hersheysgiant'] = {
		label = 'hersheysgiant',
		weight = 160,
		degrade = 16200, -- Food
		client = {
			export = 'player-status.hersheysgiant',
		},
		close = true,
	},
			['gobstopper'] = {
		label = 'gobstopper',
		weight = 150,
		degrade = 16200, -- Food
		client = {
			export = 'player-status.gobstopper',
		},
		close = true,
	},
			['dots'] = {
		label = 'dots',
		weight = 150,
		degrade = 16200, -- Food
		client = {
			export = 'player-status.dots',
		},
		close = true,
	},
	--------------------------- Tiger stufff-------------------------
	    -- Body Parts
    ["t1ger_vehicledoor"] = {
        label = "Vehicle Door",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_vehiclehood"] = {
        label = "Vehicle Hood",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_vehicletrunk"] = {
        label = "Vehicle Trunk",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_vehiclewheel"] = {
        label = "Vehicle Wheel",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_vehiclewindow"] = {
        label = "Vehicle Window",
        weight = 1,
        stack = true,
        close = true
    },
    -- Core Parts
    ["t1ger_alternator"] = {
        label = "Alternator",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_brakes"] = {
        label = "Brakes",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_electricmotor"] = {
        label = "Electric Motor",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_evbattery"] = {
        label = "EV Battery",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_fuelinjector"] = {
        label = "Fuel Injector",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_powersteeringpump"] = {
        label = "Power Steering Pump",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_radiator"] = {
        label = "Radiator",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_transmission"] = {
        label = "Transmission",
        weight = 1,
        stack = true,
        close = true
    },
    -- Service Parts
    ["t1ger_airfilter"] = {
        label = "Air Filter",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_batterycoolant"] = {
        label = "Battery Coolant",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_brakefluid"] = {
        label = "Brake Fluid",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_brakepad"] = {
        label = "Brake Pads",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_coolant"] = {
        label = "Coolant",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_drivebelt"] = {
        label = "Drive Belt",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_fuelfilter"] = {
        label = "Fuel Filter",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_hvwiring"] = {
        label = "High Voltage Wiring",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_oilfilter"] = {
        label = "Oil Filter",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_sparkplugs"] = {
        label = "Spark Plugs",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_steeringfluid"] = {
        label = "Steering Fluid",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_tires"] = {
        label = "Tires",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_transmissionfluid"] = {
        label = "Transmission Fluid",
        weight = 1,
        stack = true,
        close = true
    },
    -- Kits
    ["t1ger_repairkit"] = {
        label = "Repair Kit",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_repairkit_adv"] = {
        label = "Advanced Repair Kit",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_carjack"] = {
        label = "Car Jack",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_patchkit"] = {
        label = "Patch Kit",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_fuelcan"] = {
        label = "Fuel Can",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_jumpstarter"] = {
        label = "Jump Starter",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_repairkit_tire"] = {
        label = "Tire Repair Kit",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_diagnostictool"] = {
        label = "Vehicle Diagnostic Tool",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_servicebook"] = {
        label = "Service Book",
        weight = 1,
        stack = true,
        close = true
    },
    -- Prop Emotes
    ["t1ger_roadcone"] = {
        label = "Road Cone",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_toolstrolley"] = {
        label = "Tools Trolley",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_toolbox"] = {
        label = "Tool Box",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_consign"] = {
        label = "Con Sign",
        weight = 1,
        stack = true,
        close = true
    },
    ["t1ger_roadbarrier"] = {
        label = "Road Barrier",
        weight = 1,
        stack = true,
        close = true
    },
    -- Materials
    ["scrap_metal"] = {
		label = "Scrap Metal",
		weight = 1,
		stack = true,
		close = true,
	},
	["steel"] = {
		label = "Steel",
		weight = 1,
		stack = true,
		close = true,
	},
	["aluminium"] = {
		label = "Aluminium",
		weight = 1,
		stack = true,
		close = true,
	},
	["plastic"] = {
		label = "Plastic",
		weight = 1,
		stack = true,
		close = true,
	},
	["rubber"] = {
		label = "Rubber",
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
	["copper"] = {
		label = "Copper",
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
["nos"] = {
    label = "NOS Bottle",
    weight = 2000,
    stack = false,
    close = true,
    client = {
        disable = { move = true, car = true, combat = true },
        usetime = 3500,
        cancel = true,
        export = "ND_Nitro.nos"
    }
},
	["acid"] = {
		label = "Synthetic Acid",
		weight = 1,
		stack = true,
		close = true,
	},
}

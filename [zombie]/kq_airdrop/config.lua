Config = {}

-- Enabled additional debug prints as well as displays all the possible (automatic) drop zones on the map
Config.debug = true


--- SETTINGS FOR ESX
Config.esxSettings = {
	enabled = true,

	-- Whether or not to use the new ESX export method
	useNewESXExport = true,
}

--- SETTINGS FOR QBCORE
Config.qbSettings = {
	enabled = false,
}

-------------------------------------------------
--- ITEM
-------------------------------------------------
Config.item = {
	enabled = true,

	flareItemName = 'kq_airdrop_flare',
	cooldown = 5, -- time in seconds

	drop = {
		flare = true,
		crates = {
			'weapon',
			'ammo',
			'food',
			'drink',
			'medical',
		},
	}
}

-------------------------------------------------
--- GENERAL
-------------------------------------------------

Config.misc = {
	-- Time in minutes as how long the loot should remain on the ground for
	dropLifetime = 10,

	-- Size of the flare/smoke
	flareScale = 1.5,

	-- How long the smoke should stay for
	flareLifetime = 120, -- time in seconds

	-- Whether or not to show the planes on the map
	planeBlips = true,

	-- Whether or not to show the crates on the map
	crateBlips = true,

	crateBlipsLifetime = 60, -- time in seconds
}

-------------------------------------------------
--- LOOT PICKUP ANIMATION
-------------------------------------------------
Config.pickupAnimation = {
	duration = 2, -- in seconds
	dict = 'mp_take_money_mg',
	anim = 'put_cash_into_bag_loop',
	flag = 1,
}

-------------------------------------------------
--- PLANE
-------------------------------------------------

Config.plane = {
	-- Model of the plane. We recommend using bigger planes to make them more visible to the players
	-- Recommended: titan, streamer216
	model = 'titan',

	-- Color of the plane
	color = { r = 30, g = 40, b = 0 },

	-- Velocity of the plane in m/s
	-- This only affects the flight speed before the drop is dropped. The plane will always slow down right
	-- before dropping the crates

	-- Recommended values between 20 and 100. Anything under or over may cause visual issues
	flightSpeed = 100.0,
}

-------------------------------------------------
--- AUTOMATIC DROPS
-------------------------------------------------

Config.automaticDrop = {
	enabled = true,
	-- Time in minutes
	timeBetweenDrops = 60
}

-- Drop zones for the automatic drop
-- coords = coordinates of the zone
-- radius = radius of the potential drop zone
-- flare = true/false, whether to spawn the flare when the crates hit the ground
-- crates = type of crates that will be dropped. As defined per Config.types. Any amount can be given. Will drop in the stated order with slight delay between each drop
Config.drops = {
	{
		coords = vector3(1929.8, 3332.1, 45.5),
		radius = 500.0,
		flare = true,
		crates = {
			'coke',
			'tequila',
			'coke',
		},
	},
	{
		coords = vector3(751.41, 3000.0, 50.0),
		radius = 500.0,
		flare = true,
		crates = {
			'coke',
			'tequila',
			'coke',
		},
	},
	{
		coords = vector3(1430.78, 2044.9, 130.0),
		radius = 500.0,
		flare = true,
		crates = {
			'coke',
			'tequila',
			'coke',
		},
	},
	{
		coords = vector3(-669.5, 2756.3, 80.0),
		radius = 400.0,
		flare = true,
		crates = {
			'coke',
			'tequila',
			'coke',
		},
	},
	{
		coords = vector3(-1558.0, 4601.2, 70.0),
		radius = 300.0,
		flare = true,
		crates = {
			'coke',
			'tequila',
			'coke',
		},
	},
}

-- Types of drops
-- amount = amount of the crates it should drop
-- model = model of the crate
-- chunks = little parts which will be spawned upon crate crash

-- loot
-- -- radius = radius of the loot spawn upon crate crashing
-- -- amount = amount of little crates/items that will spawn
-- -- loot - table of different item crates
-- -- -- hash = model of the drop item
-- -- -- items = list of items, amounts and chances
-- -- -- chance = chance of said "loot" to spawn in relation to other loots
-- -- -- textureVariation = texture variation of the prop
-- -- -- minimumDistanceBetween = minimum distance between the props/loot
-- -- -- offset = object offset
-- -- -- animation = animation used for the pickup
-- -- -- labelSingular = label for one of the items
-- -- -- labelPlurar = label for multiple items
-- -- -- collectMessage = message players will to pickup the item
-- -- -- icon = icon used for target systems
Config.types = {
	['weapon'] = { 
		amount = 1,
		model = 'xm3_prop_xm3_box_pile_tq_01a',
		chunks = 'prop_ld_crate_lid_01',
		loot = {
			radius = 4.0,
			amount = 3,
			loot = {
				{
					hash = 'prop_mil_crate_01',
					items = {
						{ item = 'WEAPON_ASSAULTSHOTGUN', chance = 10, amount = { min = 1, max = 1 } },
						{ item = 'WEAPON_ASSAULTRIFLE_MK2', chance = 12, amount = { min = 1, max = 1 } },
						{ item = 'WEAPON_ADVANCEDRIFLE', chance = 15, amount = { min = 1, max = 1 } },
						{ item = 'WEAPON_GLOCK20', chance = 30, amount = { min = 1, max = 1 } },
						{ item = 'WEAPON_SNIPERRIFLE', chance = 8, amount = { min = 1, max = 1 } },
					},
					chance = 30,
					textureVariation = 0,
					minimumDistanceBetween = 1.0,
					offset = { x = 0.0, y = 0.0, z = 0.0 },
					animation = Config.pickupAnimation,
					labelSingular = 'Weapon Crate',
					labelPlurar = 'Weapon Crates',
					collectMessage = 'You found a weapon crate!',
					icon = 'fas fa-gun',
				},
			},
		},
	},

	['ammo'] = {
		amount = 2,
		model = 'xm3_prop_xm3_box_pile_tq_01a',
		chunks = 'prop_ld_crate_lid_01',
		loot = {
			radius = 4.0,
			amount = 3,
			loot = {
				{
					hash = 'hei_prop_hei_ammo_pile',
					items = {
						{ item = 'ammo-9', chance = 40, amount = { min = 10, max = 30 } },
						{ item = 'ammo-rifle', chance = 25, amount = { min = 15, max = 40 } },
						{ item = 'ammo-rifle2', chance = 15, amount = { min = 10, max = 25 } },
						{ item = 'ammo-shotgun', chance = 12, amount = { min = 5, max = 15 } },
						{ item = 'ammo-sniper', chance = 8, amount = { min = 3, max = 10 } },
					},
					chance = 30,
					textureVariation = 0,
					minimumDistanceBetween = 1.0,
					offset = { x = 0.0, y = 0.0, z = 0.0 },
					animation = Config.pickupAnimation,
					labelSingular = 'Ammo Box',
					labelPlurar = 'Ammo Boxes',
					collectMessage = 'You picked up an ammo crate.',
					icon = 'fas fa-bullet',
				},
			},
		},
	},

	['food'] = {
		amount = 1,
		model = 'xm3_prop_xm3_crate_phac_01b',
		chunks = 'prop_ld_crate_lid_01',
		loot = {
			radius = 5.0,
			amount = 5,
			loot = {
				{
					hash = 'xm3_prop_xm3_product_box_01',
					items = {
						{ item = 'pd_donus', chance = 10, amount = { min = 1, max = 2 } },
						{ item = 'hotdog', chance = 20, amount = { min = 1, max = 3 } },
						{ item = 'banhcuon_leningrad', chance = 10, amount = { min = 1, max = 2 } },
						{ item = 'cahoikemtrung', chance = 8, amount = { min = 1, max = 2 } },
						{ item = 'hacao', chance = 8, amount = { min = 1, max = 2 } },
						{ item = 'tieulongbao', chance = 8, amount = { min = 1, max = 2 } },
						{ item = 'suicao', chance = 6, amount = { min = 1, max = 2 } },
						{ item = 'mily', chance = 10, amount = { min = 1, max = 3 } },
						{ item = 'onigiri', chance = 10, amount = { min = 1, max = 3 } },
						{ item = 'bread', chance = 12, amount = { min = 1, max = 3 } },
						{ item = 'breadmeat', chance = 10, amount = { min = 1, max = 3 } },
						{ item = 'sandwich', chance = 15, amount = { min = 1, max = 3 } },
					},
					chance = 30,
					textureVariation = 0,
					minimumDistanceBetween = 1.0,
					offset = { x = 0.0, y = 0.0, z = 0.0 },
					animation = Config.pickupAnimation,
					labelSingular = 'Food Box',
					labelPlurar = 'Food Boxes',
					collectMessage = 'You scavenged some food supplies.',
					icon = 'fas fa-utensils',
				},
			},
		},
	},

	['drink'] = {
		amount = 2,
		model = 'xm3_prop_xm3_crate_phac_01b',
		chunks = 'prop_ld_crate_lid_01',
		loot = {
			radius = 5.0,
			amount = 4,
			loot = {
				{
					hash = 'xm3_prop_xm3_crate_phac_01b',
					items = {
						{ item = 'milkbox', chance = 10, amount = { min = 1, max = 2 } },
						{ item = 'dabao-xoai', chance = 15, amount = { min = 1, max = 3 } },
						{ item = 'dabao-duahau', chance = 15, amount = { min = 1, max = 3 } },
						{ item = 'dabao-kiwi', chance = 10, amount = { min = 1, max = 3 } },
						{ item = 'cola', chance = 25, amount = { min = 1, max = 3 } },
						{ item = 'pd_coffee', chance = 25, amount = { min = 1, max = 2 } },
					},
					chance = 70,
					textureVariation = 0,
					minimumDistanceBetween = 1.0,
					offset = { x = 0.0, y = 0.0, z = 0.0 },
					animation = Config.pickupAnimation,
					labelSingular = 'Drink Crate',
					labelPlurar = 'Drink Crates',
					collectMessage = 'You collected some beverages.',
					icon = 'fas fa-wine-bottle',
				},
			},
		},
	},

	['medical'] = {
		amount = 1,
		model = 'xm3_prop_xm3_crate_phac_01b',
		chunks = 'prop_ld_crate_lid_01',
		loot = {
			radius = 3.5,
			amount = 4,
			loot = {
				{
					hash = 'ba_prop_battle_crate_m_medical', -- 
					items = {
						{ item = 'bandage', chance = 70, amount = { min = 1, max = 3 } },
						{ item = 'medikit', chance = 30, amount = { min = 1, max = 1 } },
					},
					chance = 70,
					textureVariation = 0,
					minimumDistanceBetween = 1.0,
					offset = { x = 0.0, y = 0.0, z = 0.0 },
					animation = Config.pickupAnimation,
					labelSingular = 'Medical Supply Crate',
					labelPlurar = 'Medical Crates',
					collectMessage = 'You found medical supplies!',
					icon = 'fas fa-briefcase-medical',
				},
			},
		},
	},


	['coke'] = {
		amount = 1,
		model = 'xm3_prop_xm3_box_pile_tq_01a',
		chunks = 'prop_ld_crate_lid_01',
		loot = {
			-- Radius around which items will spawn from the crashed plane
			radius = 5.0,
			-- Amount of loot items that will be spawned
			amount = 8,
			loot = {
				{
					hash = 'm23_1_prop_m31_roostercrate_03a',
					items = {
						{
							item = 'kq_cocaine_brick',
							chance = 100,
							amount = {
								min = 1,
								max = 1,
							},
						}
					},
					chance = 100,
					textureVariation = 0,
					minimumDistanceBetween = 1.0,
					offset = {
						x = 0.0, y = 0.0, z = 0.0,
					},
					animation = Config.pickupAnimation,
					labelSingular = 'Cocaine brick',
					labelPlurar = 'Cocaine brick',
					collectMessage = 'Pickup the cocaine brick',
					icon = 'fas fa-box',
				},
			},
		},
	},
	['tequila'] = {
		amount = 1,
		model = 'prop_lev_crate_01',
		chunks = 'prop_ld_crate_lid_01',
		loot = {
			-- Radius around which items will spawn from the crashed plane
			radius = 5.0,
			-- Amount of loot items that will be spawned
			amount = 8,
			loot = {
				{
					hash = 'xm3_prop_xm3_product_box_01',
					items = {
						{
							item = 'kq_tequila',
							chance = 100,
							amount = {
								min = 2,
								max = 3,
							},
						}
					},
					chance = 70,
					textureVariation = 0,
					minimumDistanceBetween = 1.0,
					offset = {
						x = 0.0, y = 0.0, z = 0.0,
					},
					animation = Config.pickupAnimation,
					labelSingular = 'Tequila box',
					labelPlurar = 'Tequila boxes',
					collectMessage = 'Pickup the tequila box',
					icon = 'fas fa-box',
				},
				{
					hash = 'prop_tequila_bottle',
					items = {
						{
							item = 'kq_tequila',
							chance = 100,
							amount = {
								min = 1,
								max = 1,
							},
						}
					},
					chance = 30,
					textureVariation = 0,
					minimumDistanceBetween = 1.0,
					offset = {
						x = 0.0, y = 0.0, z = 0.0,
					},
					animation = Config.pickupAnimation,
					labelSingular = 'Tequila bottle',
					labelPlurar = 'Tequila bottle',
					collectMessage = 'Pickup the tequila bottle',
					icon = 'fas fa-box',
				},
			},
		},
	},
}

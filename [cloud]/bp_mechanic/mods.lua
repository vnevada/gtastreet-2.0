VehicleModsList = {
    ----------Liveries--------
	[48] = {
		-- jgrade = { 
		-- 	['mechanic'] = 0,
		-- 	['police'] = 0,
		-- },
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 1.0, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Liveries',
		name = 'liveries',
        index = 48,
		cost = 300,
		percent_cost = 7,
		bone = 'chassis',
        type = 'Exterior',
		camera = {val = 'front', x = -2.1, y = 0.6,z = 1.1},
	},
	
----------Windows--------
	[46] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Windows',
		name = 'windows',
        index = 46,
		cost = 400,
		percent_cost = 2,
		bone = 'window_lf1',
		camera = {val = 'right', x = 0.8, y = 0.8,z = 0.8},
        type = 'Exterior',
	},
	
----------Tank--------
	[45] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Intercooler',
		name = 'tank',
        index = 45,
		cost = 2000,
		percent_cost = 4,
		bone = 'chassis',
        type = 'Exterior',
		camera = {val = 'front', x = 0.2, y = 0.3,z = 0.1},
	},
	
----------Trim--------
	[44] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Trim',
		name = 'trim',
        index = 44,
		cost = 200,
		percent_cost = 2,
		bone = 'boot',
		camera = {val = 'front-top', x = 0.5, y = -2.6,z = 1.5},
        type = 'cosmetic',
	},
	
----------Aerials--------
	[43] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Aerials',
		name = 'aerials',
        index = 42,
		cost = 300,
		percent_cost = 2,
		camera = {val = 'front', x = 0.5, y = 0.6,z = 0.4},
        type = 'cosmetic',
	},

----------Arch cover--------
	[42] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Arch cover',
		name = 'archcover',
        index = 42,
		cost = 200,
		percent_cost = 2.5,
		bone = 'engine',
		action = 'openhood',
        type = 'cosmetic',
	},

----------Struts--------
	[41] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Struts',
		name = 'struts',
        index = 41,
		cost = 200,
		percent_cost = 2.5,
		bone = 'engine',
		action = 'openhood',
        type = 'Performance Parts',
	},
	
----------Air filter--------
	[40] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Air filter',
		name = 'airfilter',
        index = 40,
		cost = 400,
		percent_cost = 3.5,
		bone = 'engine',
		action = 'openhood',
        type = 'Performance Parts',
	},
	
----------Engine block--------
	[39] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Engine block',
		name = 'engineblock',
        index = 39,
		cost = 1000,
		percent_cost = 3.5,
		bone = 'engine',
		action = 'openhood',
        type = 'Performance Parts',
	},

----------Hydraulics--------
	[38] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Hydraulics',
		name = 'hydraulics',
        index = 38,
		cost = 2000,
		percent_cost = 7,
		bone = 'wheel_rf',
        type = 'cosmetic',
	},
	
----------Trunk--------
	[37] = {
	jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Trunk',
		name = 'trunk',
        index = 37,
		cost = 2000,
		percent_cost = 4,
        type = 'Exterior',
		bone = 'boot',
		camera = {val = 'back', x = 0.5, y = -1.6,z = 1.3},
        prop = 'imp_prop_impexp_trunk_01a',
	},

----------Speakers--------
	[36] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Speakers',
		name = 'speakers',
        index = 36,
		cost = 200,
		percent_cost = 3,
		bone = 'door_dside_f',
        type = 'Interior',
	},

----------Plaques--------
	[35] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Plaques',
		name = 'plaques',
        index = 35,
		cost = 300,
		percent_cost = 3,
		camera = {val = 'left', x = -0.2, y = -0.5,z = 0.9},
		bone = 'steeseat_dside_fring',
        type = 'Interior',
	},
	
----------Shift leavers--------
	[34] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Shift leavers',
		name = 'shiftleavers',
        index = 34,
		camera = {val = 'left', x = -0.2, y = -0.5,z = 0.9},
		bone = 'steeseat_dside_fring',
		cost = 200,
		percent_cost = 3,
        type = 'Interior',
	},
	
----------Steeringwheel--------
	[33] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Steeringwheel',
		name = 'steeringwheel',
        index = 33,
		bone = 'seat_dside_f',
		cost = 200,
		percent_cost = 3,
		action = 'opendriver',
		camera = {val = 'left', x = -0.2, y = -0.5,z = 0.9},
        type = 'Interior',
	},
	
----------Seats--------
	[32] = {
	    jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Seats',
		name = 'seats',
        index = 32,
		cost = 300,
		percent_cost = 5,
        type = 'Interior',
		bone = 'seat_dside_f',
        prop = 'prop_car_seat',
	},
	
----------Door speaker--------
	[31] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Door speaker',
		name = 'doorspeaker',
        index = 31,
		percent_cost = 3,
		bone = 'door_dside_f',
		cost = 100,
        type = 'Interior',
	},

----------Dial--------
	[30] = {
	    jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Dial',
		name = 'dial',
        index = 30,
		cost = 150,
		percent_cost = 3,
		bone = 'seat_dside_f',
		action = 'opendriver',
		camera = {val = 'left', x = -0.2, y = -0.5,z = 0.9},
        type = 'Interior',
	},
----------Dashboard--------
	[29] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Dashboard',
		name = 'dashboard',
        index = 29,
		cost = 200,
		percent_cost = 5,
		bone = 'seat_dside_f',
        type = 'interior',
	},
	
----------Ornaments--------
	[28] = {
	    jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Ornaments',
		name = 'ornaments',
        index = 28,
		cost = 50,
		percent_cost = 4,
		bone = 'seat_dside_f',
        type = 'cosmetic',
	},
	
----------Trim--------
	[27] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Trim',
		name = 'trim',
        index = 27,
		cost = 200,
		percent_cost = 3,
		bone = 'bumper_f',
        type = 'cosmetic',
	},
	
----------Vanity plates--------
	[26] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Vanity plates',
		name = 'vanityplates',
        index = 26,
		cost = 100,
		percent_cost = 2,
		bone = 'exhaust',
		camera = {val = 'front', x = 0.3, y = 0.8,z = 0.4},
        type = 'cosmetic',
        prop = 'p_num_plate_01',
	},
	
----------Plate holder--------
	[25] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Plate holder',
		name = 'plateholder',
        index = 25,
		cost = 200,
		percent_cost = 3,
		bone = 'exhaust',
		camera = {val = 'front', x = 0.1, y = 0.6,z = 0.4},
        type = 'cosmetic',
	},
---------Back Wheels---------
	[24] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Back Wheels',
		name = 'backwheels',
        index = 24,
		cost = 1000,
		percent_cost = 4,
        type = 'Wheel Parts',
		camera = {val = 'middle', x = 2.1, y = 2.1,z = -0.1},
		bone = 'wheel_lr',
        prop = 'imp_prop_impexp_wheel_03a',
	},
---------Front Wheels---------
	[23] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Front Wheels',
		name = 'frontwheels',
        index = 23,
		cost = 100,
		percent_cost = 5,
		bone = 'wheel_rf',
        type = 'Wheel Parts',
		camera = {val = 'middle', x = 2.1, y = 2.1,z = -0.1},
        prop = 'imp_prop_impexp_wheel_03a',
		list = {WheelType = {Sport = 0, Muscle = 1, Lowrider = 2, SUV = 3, Offroad = 4,Tuner = 5, BikeWheel = 6, HighEnd = 7 , BennysWheel = 8, BespokeWheel = 9, Dragster = 10, Street = 11 } , WheelColor = allcolors, Accessories = { CustomTire = 1, BulletProof = 1, SmokeColor = 1, DriftTires = 1} } 
	},



	
---------Headlights---------
	[22] = {
	    jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Headlights',
		name = 'headlights',
        index = 22,
		cost = 20,
		percent_cost = 3,
		bone = 'headlight_r',
        type = 'cosmetic',
        prop = 'v_ind_tor_bulkheadlight',
	},
	
----------Turbo---------
	[18] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Turbo',
		name = 'turbo',
        index = 18,
		cost = 10000,
		percent_cost = 20,
		bone = 'engine',
        type = 'Performance Parts',
		list = {Default = 0, Turbo = 1}
	},
	
-----------Armor-------------
	[16] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Armor',
		name = 'armor',
        index = 16,
		cost = 20000,
		percent_cost = 25,
		bone = 'bodyshell',
		multicostperlvl = true,
        type = 'Shell',
	},

---------Suspension-----------
	[15] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Suspension',
		name = 'suspension',
        index = 15,
		cost = 1000,
		percent_cost = 6,
		bone = 'wheel_rf',
		multicostperlvl = true,
        type = 'Performance Parts',
	},
-----------Horn----------
    [14] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
        label = 'Horn',
		name = 'horn',
        index = 14,
		cost = 200,
		percent_cost = 3,
		bone = 'bumper_f',
		camera = {val = 'middle', x = 2.1, y = 2.1,z = -0.1},
        type = 'cosmetic',
    },
-----------Transmission-------------
    [13] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
        label = 'Transmission',
		name = 'transmission',
        index = 13,
		cost = 400,
		percent_cost = 8,
		bone = 'engine',
		multicostperlvl = true,
        type = 'Performance Parts',
        prop = 'imp_prop_impexp_gearbox_01',
	},
	
-----------Brakes-------------
	[12] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
        label = 'Brakes',
		name = 'brakes',
        index = 12,
		cost = 500,
		percent_cost = 5,
		bone = 'wheel_rf',
		multicostperlvl = true,
        type = 'Performance Parts',
        prop = 'imp_prop_impexp_brake_caliper_01a',
	},
	
------------Engine----------
	[11] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
        label = 'Engine',
		name = 'engine',
        index = 11,
		cost = 2000,
		percent_cost = 10,
		bone = 'engine',
		action = 'openhood',
		multicostperlvl = true,
        type = 'Performance Parts',
        prop = 'prop_car_engine_01',
	},
    ---------Roof----------
	[10] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Roof',
		name = 'roof',
        index = 10,
		cost = 500,
		percent_cost = 5,
		bone = 'roof',
		camera = {val = 'front-top', x = 0.5, y = -2.6,z = 1.5},
        type = 'exterior',
	},
	
------------Fenders---------
	[8] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Fenders',
		name = 'fenders',
        index = 8,
		cost = 200,
		percent_cost = 5,
        type = 'cosmetic',
		bone = 'wheel_rf',
        prop = 'imp_prop_impexp_car_panel_01a'
	},
	
------------Hood----------
	[7] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Hood',
		name = 'Hood',
        index = 7,
		cost = 0,
		percent_cost = 8,
        type = 'cosmetic',
		bone = 'bumper_f',
		camera = {val = 'front', x = 0.1, y = 0.8,z = 0.8},
        prop = 'imp_prop_impexp_bonnet_02a',
	},
	
----------Grille----------
	[6] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Grille',
		name = 'grille',
        index = 6,
		percent_cost = 3,
		cost = 500,
		bone = 'bumper_f',
		camera = {val = 'front', x = 0.1, y = 0.6,z = 0.4},
        type = 'cosmetic',
	},
	
----------Roll cage----------
	[5] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Roll cage',
		name = 'rollcage',
        index = 5,
		cost = 200,
		percent_cost = 7,
        type = 'interior',
		bone = 'seat_dside_f',
		camera = {val = 'front-top', x = 0.1, y = -1.5,z = 0.5},
        prop = 'imp_prop_impexp_rear_bars_01b'
	},
	
----------Exhaust----------
	[4] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Exhaust',
		name = 'exhaust',
        index = 4,
		cost = 400,
		percent_cost = 6,
        type = 'exterior',
		bone = 'exhaust',
		camera = {val = 'back', x = 0.5, y = -1.6,z = 0.4},
        prop = 'imp_prop_impexp_exhaust_01',
	},
	
----------Skirts----------
	[3] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Skirts',
		name = 'skirts',
        index = 3,
		cost = 300,
		percent_cost = 3,
		bone = 'neon_r',
        type = 'cosmetic',
        prop = 'imp_prop_impexp_rear_bumper_01a',
	},
	
-----------Rear bumpers----------
	[2] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Rear bumpers',
		name = 'rearbumpers',
        index = 2,
		cost = 500,
		percent_cost = 3,
		bone = 'bumper_r',
		camera = {val = 'back', x = 0.5, y = -1.6,z = 0.4},
        type = 'cosmetic',
        prop = 'imp_prop_impexp_rear_bumper_03a',
	},
	
----------Front bumpers----------
	[1] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Front bumpers',
		name = 'frontbumpers',
        index = 1,
		cost = 500,
		percent_cost = 4,
		bone = 'bumper_f',
		camera = {val = 'front', x = 0.1, y = 0.6,z = 0.4},
        type = 'cosmetic',
        prop = 'imp_prop_impexp_front_bumper_01a',
	},
	
----------Spoiler----------
	[0] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Spoiler',
		name = 'spoiler',
        index = 0,
		cost = 1000,
		percent_cost = 5,
		bone = 'boot',
		camera = {val = 'back', x = 0.5, y = -1.6,z = 1.3},
        type = 'cosmetic',
        prop = 'imp_prop_impexp_spoiler_04a',
	},


	['headlight'] = {
	    jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Headlights',
		name = 'headlight',
        index = 101,
		cost = 300,
		percent_cost = 3,
		bone = 'boot',
        type = 'Headlights',
		camera = {val = 'front', x = 0.1, y = 0.6,z = 0.4},
        prop = 'imp_prop_impexp_spoiler_04a',
		list = { Default = -1, White = 0, Blue = 1, ElectricBlue = 2, MintGreen = 3, LimeGreen = 4, Yellow = 5, GoldenShower = 6, Orange = 7, Red = 8, PonyPink = 9, HotPink = 10, Purple = 11, }
	},
	['plate'] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Plate',
		name = 'plate',
        index = 102,
		cost = 500,
		percent_cost = 2,
		camera = {val = 'back', x = 0.5, y = -1.6,z = 1.3},
		bone = 'boot',
        type = 'Plate',
        prop = 'imp_prop_impexp_spoiler_04a',
		list = {BlueWhite = 0, YellowBlack = 1, YellowBlue = 2,BlueWhite1 = 3,BlueWhite2 = 4,Yankton = 5}
	},
	['neon'] = {
	    jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Neon Lights',
		name = 'neon',
        index = 103,
		cost = 400,
		percent_cost = 3,
		bone = 'boot',
        type = 'Neon Lights',
		camera = {val = 'middle', x = 2.1, y = 2.1,z = -0.1},
        prop = 'imp_prop_impexp_spoiler_04a',
		list = {Default = 0, NeonKit = 1}
	},
	['window'] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Window Tints',
		name = 'window',
        index = 104,
		cost = 500,
		percent_cost = 5,
        type = 'Window Tints',
		bone = 'boot',
		camera = {val = 'left', x = -0.3, y = -0.3,z = 0.9},
        prop = 'imp_prop_impexp_spoiler_04a',
		list = {  
			None = 0,  
			Black = 1,  
			DarkSmoke = 2,  
			LightSmoke = 3,  
			Stock = 4,  
			Limo = 5,  
			Green = 6  
		}
	},
	['extra'] = {
		jgrade = 'all',
		discountrate = {
			['mechanic'] = 0.2, 
			['ambulance'] = 0.1, 
			['police'] = 0.15, 
		},
		label = 'Vehicle Extra',
		name = 'extra',
        index = 105,
		percent_cost = 5,
		cost = 500,
        type = 'Extras',
		bone = 'boot',
		camera = {val = 'left', x = -0.3, y = -0.3,z = 0.9},
        prop = 'imp_prop_impexp_spoiler_04a'
	},

	

}




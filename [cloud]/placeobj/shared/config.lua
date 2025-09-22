-----------------------------------------------------------------------------------------------------------------------------------------
-- CONFIG
-----------------------------------------------------------------------------------------------------------------------------------------
Config = {}

Config.Framework = "standalone" -- (qbcore, esx, flexin, creative_network, creative_v5, vrpex)
Config.Command = "placeobj" -- comando para adicionar algum objeto ao servidor
Config.Perm = false -- permissão para adicionar algum objeto ao servidor coloque false para deixar sem verificação de permissão
Config.RemoveItem = false -- remover item para colocar o prop coloque false para não remover
Config.ForceKeyRemoval = true

Config.EditKey = {
	IncreaseX = 172,
    DecreaseX = 173,
	
	IncreaseY = 174,
    DecreaseY = 175,
	
	IncreaseZ = 26,
	DecreaseZ = 20,

	IncreaseRotX = 38,
	DecreaseRotX = 44,

	IncreaseRotZ = 15,
	DecreaseRotZ = 14,
}

Config.Sensitive = {
	x = 0.03,
	y = 0.03,
	z = 0.02,
	rx = 1.0,
	rz = 2.0,
}

Config.PropList = {
	["police_tape"] = {
		label = "Police Tape",
		icon = "fa-solid fa-tape",
		default = "prop_police_tape_01",
		propPattern = "prop_police_tape_%02d", -- 01..14
		maxVariants = 14,
		padding = true,
		SnapToGround = false,
		Invincible = false,
	},
	["fire_tape"] = {
		label = "Fire Tape",
		icon = "fire",
		default = "prop_fire_tape_01",
		propPattern = "prop_fire_tape_%02d", -- 01..14
		maxVariants = 14,
		padding = true,
		SnapToGround = false,
		Invincible = false,
	},
	["ril"] = {
		label = "RIL Marker",
		icon = "align-center",
		default = "ril1",
		propPattern = "ril%d", -- ril1..ril20
		maxVariants = 20,
		padding = false,
		SnapToGround = true,
		Invincible = false,
	},
	["crime_silhouette"] = {
		label = "Crime Scene Body",
		icon = "skull",
		default = "crime_scene_body_silhouete",
		prop = "crime_scene_body_silhouete",
		SnapToGround = false,
		Invincible = false,
    },
	["prop_byard_net02"] = {
		label = "High Traffic Cone",
		icon = "fa-regular fa-lightbulb",
		default = "default",
		prop = "prop_byard_net02",
		SnapToGround = true,
		Invincible = false,
    },
	["prop_barier_conc_05c"] = {
		label = "Short Concrete Barrier",
		icon = "fa-solid fa-xmarks-lines",
		default = "default",
		prop = "prop_barier_conc_05c",
		SnapToGround = true,
		Invincible = false,
    },
	["prop_barier_conc_05b"] = {
		label = "Long Concrete Barrier",
		icon = "fa-solid fa-xmarks-lines",
		default = "default",
		prop = "prop_barier_conc_05b",
		SnapToGround = true,
		Invincible = false,
    },
	["prop_air_conelight"] = {
		label = "Air Cone Light",
		icon = "fa-regular fa-lightbulb",
		default = "default",
		prop = "prop_air_conelight",
		SnapToGround = true,
		Invincible = false,
    },
	['prop_sign_road_01b'] = {
		label = "Sign Road",
		icon = "fa-regular fa-lightbulb",
		default = "default",
		prop = "prop_sign_road_01b",
		SnapToGround = true,
		Invincible = false,
    },
	['prop_sign_road_06a'] = {
		label = "Sign Road",
		icon = "fa-regular fa-lightbulb",
		default = "default",
		prop = "prop_sign_road_06a",
		SnapToGround = true,
		Invincible = false,
    },
	['prop_trafficdiv_01'] = {
		label = "Traffic Sign",
		icon = "fa-regular fa-lightbulb",
		default = "default",
		prop = "prop_trafficdiv_01",
		SnapToGround = true,
		Invincible = false,
    },
	['prop_trafficdiv_02'] = {
		label = "Traffic Sign 2",
		icon = "fa-regular fa-lightbulb",
		default = "default",
		prop = "prop_trafficdiv_02",
		SnapToGround = true,
		Invincible = false,
    },
	["prop_barrier_work05"] = {
		label = "Barrier Work",
		icon = "road-barrier",
		default = "prop_barrier_work05",
		prop = "prop_barrier_work05",
		SnapToGround = true,
		Invincible = false,
		proof = {
			bulletProof = true,
			fireProof = true,
			explosionProof = true,
			collisionProof = true,
			meleeProof = true,
			steamProof = true,
			p7 = true,
			drownProof = true,
		},
		options = {
			{
                label = "Toggle Blip",
				icon = "fa-whiteboard fa-semibold fa-eye-slash",
				event = "PlaceObj:client:ToggleBlip"
			}
        },
		Blip = { sprite = 253, scale = 0.9, color = 1, text = "Roadblock" },
		onPlace = "PlaceObj:CB:client:Place:removePed",
		onRemove = "PlaceObj:CB:client:Remove:removePed",
	},
	
	-- ["engine"] = {
	-- 	label = "Motor",
	-- 	prop = "prop_car_engine_01"
	-- },
	-- ["battery"] = {
	-- 	label = "Bateria",
	-- 	icon = "car-battery",
	-- 	prop = "prop_battery_02"
	-- },
	-- ["tyre"] = {
	-- 	label = "Pneu",
	-- 	prop = "prop_stockade_wheel"
	-- },
	-- ["barrier"] = {
	-- 	label = "Barreira",
	-- 	icon = "road-barrier",
	-- 	prop = "prop_barrier_wat_03a"
	-- },
	-- ["barrier2"] = {
	-- 	label = "Barreira 2",
	-- 	icon = "road-barrier",
	-- 	prop = "prop_barrier_work06b"
	-- },
	-- ["chair"] = {
	-- 	label = "Cadeira",
	-- 	icon = "chair",
	-- 	prop = "prop_off_chair_01",
	-- 	options = {
	-- 		{
	-- 			label = "Sentar",
	-- 			icon = "fa-solid fa-chair",
	-- 			distance = 1.0,
	-- 			event = "placeobj:client:Seat"
	-- 		}
	-- 	}
	-- },
	-- ["tablecoke"] = {
	-- 	label = "Bancada de cocaína",
	-- 	prop = "bkr_prop_coke_table01a",
	-- 	options = {
	-- 		{
	-- 			label = "Produzir",
	-- 			icon = "fa-solid fa-flask",
	-- 			distance = 1.0,
	-- 			serverEvent = "placeobj:server:MakeProducts"
	-- 		}
	-- 	}
	-- },
	-- ["tableweed"] = {
	-- 	label = "Bancada de maconha",
	-- 	icon = "cannabis",
	-- 	prop = "bkr_prop_weed_table_01a",
	-- 	options = {
	-- 		{
	-- 			label = "Produzir",
	-- 			icon = "fa-solid fa-flask",
	-- 			distance = 1.0,
	-- 			serverEvent = "placeobj:server:MakeProducts"
	-- 		}
	-- 	}
	-- },
	-- ["tablemeth"] = {
	-- 	label = "Bancada de metanfetamina",
	-- 	prop = "bkr_prop_meth_table01a",
	-- 	options = {
	-- 		{
	-- 			label = "Produzir",
	-- 			icon = "fa-solid fa-flask",
	-- 			distance = 1.0,
	-- 			serverEvent = "placeobj:server:MakeProducts"
	-- 		}
	-- 	}
	-- },
	-- ["tableweapon"] = {
	-- 	label = "Bancada de armas",
	-- 	icon = "gun",
	-- 	prop = "gr_prop_gr_bench_02b"
	-- },
	-- ["washer"] = {
	-- 	label = "Máquina de lavar",
	-- 	prop = "prop_washer_02"
	-- }
}

Config.Products = {
	["tablecoke"] = {
		{ 
			["timer"] = 20,
			["need"] = {
				{ ["item"] = "sulfuric", ["amount"] = 1 },
				{ ["item"] = "cokeleaf", ["amount"] = 1 }
			},
			["needAmount"] = 1,
			["item"] = "cocaine",
			["itemAmount"] = 3
		}
	},
	["tablemeth"] = {
		{
			["timer"] = 20,
			["need"] = {
				{ ["item"] = "saline", ["amount"] = 1 },
				{ ["item"] = "acetone", ["amount"] = 1 }
			},
			["needAmount"] = 1,
			["item"] = "meth",
			["itemAmount"] = 3
		}
	},
	["tableweed"] = {
		{
			["timer"] = 20,
			["need"] = {
				{ ["item"] = "silk", ["amount"] = 1 },
				{ ["item"] = "weedleaf", ["amount"] = 1 }
			},
			["needAmount"] = 1,
			["item"] = "joint",
			["itemAmount"] = 3
		}
	}
}
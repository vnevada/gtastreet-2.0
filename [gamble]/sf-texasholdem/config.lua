Language = "en"

Config = {}

Config.DevMode = true
Config.SpawnModel = `sf_prop_poker_01`

Config.MoneyItem = "black_chip"

-- txh textures: 0 green, 1 red, 2 blue, 3 purple
Config.Tables = {
    -- 07/11/24 20:58:16
    -- {
	-- 	coords = vec3(969.759826, 46.156212, 80.578048),
	-- 	heading = 328.0,
	-- 	model = 1783728142,
	-- 	spawn = true,
	-- 	texture = 3,
	-- 	type = "normal",
	-- 	smallBlind = 5,
	-- },

    -- 07/11/24 20:59:11
    {
		coords = vec3(983.810914, 66.815834, 80.000550),
		heading = 238.0,
		model = 1783728142,
		spawn = true,
		texture = 1,
		type = "normal",
		smallBlind = 30,
	},

    -- 07/11/24 20:59:58
    {
		coords = vec3(985.625062, 69.390778, 80.000550),
		heading = 58.499992370606,
		model = 1783728142,
		spawn = true,
		texture = 1,
		type = "normal",
		smallBlind = 30,
	},

    -- 07/11/24 21:06:51
    {
		coords = vec3(945.954346, 67.590850, 112.550210),
		heading = 329.5,
		model = 1783728142,
		spawn = true,
		texture = 0,
		type = "normal",
		smallBlind = 1,
	},

    -- 07/11/24 21:07:22
    {
		coords = vec3(914.624816, 58.454918, 110.661248),
		heading = 142.99998474122,
		model = 1783728142,
		spawn = true,
		texture = 0,
		type = "normal",
		smallBlind = 1,
	},
	-- 07/12/24 00:56:46
    {
		coords = vec3(976.827026, 41.619598, 80.000602),
		heading = 329.5,
		model = 1783728142,
		spawn = true,
		texture = 0,
		type = "normal",
		smallBlind = 1,
	},

    -- 07/12/24 00:57:36
    {
		coords = vec3(970.492676, 31.664214, 80.000602),
		heading = 237.0,
		model = 1783728142,
		spawn = true,
		texture = 0,
		type = "normal",
		smallBlind = 1,
	},

}

Config.PrepareTime = 20

TxhModels = {
	`sf_prop_poker_01`,
}

Bets = {
	5,
	500
}

BetChips = {
	[10] = `vw_prop_chip_10dollar_x1`,
	[50] = `vw_prop_chip_50dollar_x1`,
	[100] = `vw_prop_chip_100dollar_x1`,
	[120] = `vw_prop_chip_10dollar_st`,
	[500] = `vw_prop_chip_500dollar_x1`,
	[600] = `vw_prop_chip_50dollar_st`,
	[1000] = `vw_prop_chip_1kdollar_x1`,
	[1200] = `vw_prop_chip_100dollar_st`,
	[5000] = `vw_prop_chip_5kdollar_x1`,
	[6000] = `vw_prop_chip_500dollar_st`,
	[10000] = `vw_prop_chip_10kdollar_x1`,
	[60000] = `vw_prop_chip_5kdollar_st`,
	[120000] = `vw_prop_chip_10kdollar_st`,
	["dealer"] = `sf_prop_chip_1`,
	["big"] = `sf_prop_chip_2`,
	["small"] = `sf_prop_chip_3`,
	["allin"] = `sf_prop_allin`,
}

Config.CancelDist = 10.0 -- distance between player and target coords that exits the game

-- https://docs.fivem.net/docs/game-references/controls/
Config.Controls = {
	["check_cards"] = 337,
	["auto_check_fold"] = 22,
	["exit"] = 200,
	["bet"] = 191,
	["check"] = 22,
	["fold"] = 23,
	["call"] = 26
}

-- display players money
Config.DisplayMoney = true

-- hide cards when you press X next time
Config.CardsToggle = true

Config.Society = {
	enable = false,
	accountName = "society_casino",
	potPercent = 0.2, -- percentage of money to add to society from potentially (0.0 - 1.0) (removes the % from the pot)
	entryFee = 30, -- entry fee that goes to the society
}
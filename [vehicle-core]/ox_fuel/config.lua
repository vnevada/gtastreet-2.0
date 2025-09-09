Config = {
	-- Get notified when a new version releases
	versionCheck = true,

	-- Enable support for ox_target
	ox_target = true,

	-- /*
	-- * Show or hide gas stations blips
	-- * 0 - Hide all
	-- * 1 - Show nearest (5000ms interval check)
	-- * 2 - Show all
	-- */
	showBlips = 1,

	-- What keys to disable while fueling
	disabledKeys = { 0, 22, 23, 24, 29, 30, 31, 37, 44, 56, 82, 140, 166, 167, 168, 170, 288, 289, 311, 323 },

	-- Total duration (ex. 10% missing fuel): 10 / 0.25 * 250 = 10 seconds

	-- Fuel refill value (every 250msec add 0.25%)
	refillValue = 0.50,

	-- Fuel tick time (every 250 msec)
	refillTick = 250,

	-- Fuel cost (Added once every tick)
	priceTick = 1.25,

	-- Can durability loss per refillTick
	durabilityTick = 1.0,

	-- Enables fuel can
	petrolCan = {
		enabled = true,
		maxCarry = 1,
		liters = 10,
		duration = 10000,
		price = 200,
		refillPrice = 150,
	},

	-- Fuel usage multiplier based on class (default 1.0)
	classUsage = {
		[0]  = 5.00, -- Compacts
		[1]  = 8.00, -- Sedans (mốc chuẩn)
		[2]  = 10.20, -- SUVs
		[3]  = 8.05, -- Coupes
		[4]  = 10.30, -- Muscles
		[5]  = 14.25, -- Sports Classic
		[6]  = 18.30, -- Sports 1.40
		[7]  = 20.00, -- Super 
		[8]  = 10.00, -- Motorcycles
		[9]  = 15.00, -- Off-Road1.60
		[10] = 14.00, -- Industrial (xe tải nặng)
		[11] = 10.00, -- Utility
		[12] = 12.00, -- Vans
		[13] = 0.00, -- Cycles (xe đạp, không dùng xăng)
		[14] = 20.00, -- Boats (nếu dùng chung hệ thống)
		[15] = 0.00, -- Helicopters
		[16] = 15.00, -- Planes
		[17] = 10.00, -- Service (bus, taxi dịch vụ...)
		[18] = 12.20, -- Emergency (PD/EMS – vẫn tiết kiệm chút để làm nhiệm vụ)
		[19] = 20.00, -- Military
		[20] = 15.00, -- Commercial
		[21] = 85.00, -- Trains (tuỳ server, có thể 0.0 nếu không quản lý)
	},

	-- Fuel usage per second based on vehicle RPM
	rpmUsage = {
		[1.0] = 0.080,
		[0.9] = 0.070,
		[0.8] = 0.060,
		[0.7] = 0.050,
		[0.6] = 0.040,
		[0.5] = 0.030,
		[0.4] = 0.020,
		[0.3] = 0.015,
		[0.2] = 0.010,
		[0.1] = 0.005,
		[0.0] = 0.002,
	},

	-- Electic vehicles (not currently used)
	electricModels = {
		[`airtug`] = true,
		[`neon`] = true,
		[`raiden`] = true,
		[`caddy`] = true,
		[`caddy2`] = true,
		[`caddy3`] = true,
		[`cyclone`] = true,
		[`dilettante`] = true,
		[`dilettante2`] = true,
		[`surge`] = true,
		[`tezeract`] = true,
		[`imorgon`] = true,
		[`khamelion`] = true,
		[`voltic`] = true,
		[`iwagen`] = true,
	},

	-- Gas pump models
	pumpModels = {
		`prop_gas_pump_old2`,
		`prop_gas_pump_1a`,
		`prop_vintage_pump`,
		`prop_gas_pump_old3`,
		`prop_gas_pump_1c`,
		`prop_gas_pump_1b`,
		`prop_gas_pump_1d`,
	}
}

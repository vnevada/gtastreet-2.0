Config = {}

-- Vị Trí Đám Cháy --
Config.FireClusters = {
	[1] = {
		name = "franklin",
		fires = {
			[1] = {
				vector3(-10.94, -1433.45, 31.12),
				vector3(-11.32, -1429.30, 31.10),
				vector3(-10.96, -1438.13, 31.10),
			},
			[2] = {
				vector3(-13.98, -1428.35, 31.10),
			},
			[3] = {
				vector3(-12.41, -1437.08, 31.10),
			},
		},
	},
    [2] = {
        name = "taco",
        fires = {
			[1] = {
                vector3(16.73, -1601.86, 29.39),
                vector3(12.49, -1600.37, 29.39),
                vector3(11.16, -1600.16, 29.39),
                vector3(10.04, -1601.97, 29.39),
                vector3(10.84, -1603.06, 29.39),
			},
			[2] = {
				vector3(8.57, -1604.84, 29.39),
			},
			[3] = {
				vector3(10.84, -1603.06, 29.39),
			},
		},
	},
	[3] = {
        name = "dimsum",
        fires = {
			[1] = {
                vector3(-657.64, -884.70, 28.89),
                vector3(-666.83, -882.76, 28.89),
                vector3(-671.32, -883.40, 24.64),
                vector3(-659.10, -884.71, 24.64),
			},
			[2] = {
				vector3(-655.20, -886.32, 31.02),
			},
			[3] = {
				vector3(-671.32, -883.40, 24.64),
			},
		},
	},
}

-- Thời gian để trừ máu ( khi có đồ bảo hộ )
Config.Timedamage = 2000

-- Số máu trừ ( khi có đồ bảo hộ )
Config.Healthprotect = 1

-- Thời gian cháy lan ra
Config.Timeforspread = 5 * 60 * 100 -- 5 phút

-- Thời gian random ra vụ cháy
Config.Randomtime = 500 * 60 * 1000

-- Log Discord
Config.Discordlog =
	"https://discord.com/api/webhooks/1379529372498923671/U7dZUamh_ZuDcAK94kX4W7EH3C2ulTAoQb4eGbXCfNPISF99g0cPW1kcM10vDoOcS_Bw"

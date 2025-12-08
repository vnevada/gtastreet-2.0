Config = {}

-- Toạ độ quầy hàng
Config.DiscordWebhook =
	"https://discord.com/api/webhooks/1413166462654484540/YI0WD_wHlO1IFGApIiDtseVchbPWd6hg1iBolFtXcd_dKoUccqBNDjZXumNVMn9M4aUH"
Config.StallCoords = vector3(14.11, -1596.05, 29.39)
Config.StallRadius = 2.0
Config.TextPrompt = "Mua đồ ăn & nước"

-- Thời gian giữa 2 lần mua để tránh spam (ms)
Config.PurchaseCooldown = 1200
Config.MaxQtyPerPurchase = 20

Config.Items = {
	-- --------- Đồ ăn ----------
	{ label = "Burger Chicken", name = "burger_chicken", price = 10, section = "food" },
	{ label = "Taco Beef", name = "taco_beef", price = 12, section = "food" },
	{ label = "Burrito", name = "burrito", price = 12, section = "food" },
	{ label = "Pizza Capricciosa", name = "pizza_capricciosa", price = 7, section = "food" },
	{ label = "Hotdog Taco", name = "hotdog_taco", price = 5, section = "food" },
	{ label = "PD Donus", name = "pd_donus", price = 5, section = "food" },

	-- --------- Nước ----------
	{ label = "PD Coffee", name = "pd_coffee", price = 4, section = "drink" },
	{ label = "Milk Tea", name = "milktea", price = 7, section = "drink" },
	{ label = "Zesta Orange", name = "zesta_orange", price = 6, section = "drink" },
	{ label = "Cola", name = "cola", price = 8, section = "drink" },
}

Config.UseOxInventory = GetResourceState("ox_inventory") == "started"

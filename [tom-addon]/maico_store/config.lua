Config = {}

-- Toạ độ quầy hàng
Config.DiscordWebhook =
	"https://discord.com/api/webhooks/1413166462654484540/YI0WD_wHlO1IFGApIiDtseVchbPWd6hg1iBolFtXcd_dKoUccqBNDjZXumNVMn9M4aUH"
Config.StallCoords = vector3(148.53, -1054.52, 21.96)
Config.StallRadius = 2.0
Config.TextPrompt = "Mua đồ ăn & nước"

-- Thời gian giữa 2 lần mua để tránh spam (ms)
Config.PurchaseCooldown = 1200
Config.MaxQtyPerPurchase = 20

Config.Items = {
	-- --------- Đồ ăn ----------
	{ label = "Salad gà", name = "chickensalad", price = 10, section = "food" },
	{ label = "Gà nướng sốt cam", name = "orange_chicken", price = 12, section = "food" },
	{ label = "Beef steak", name = "steak", price = 12, section = "food" },
	{ label = "Thịt bò xào bông cải", name = "sweet_beef", price = 7, section = "food" },
	{ label = "Cá hồi nướng", name = "grilledsalmon", price = 5, section = "food" },
	{ label = "Mì ý thịt bò viên", name = "spaghettimeat", price = 5, section = "food" },

	-- --------- Nước ----------
	{ label = "PD Coffee", name = "pd_coffee", price = 4, section = "drink" },
	{ label = "Milk Tea", name = "milktea", price = 7, section = "drink" },
	{ label = "Zesta Orange", name = "zesta_orange", price = 6, section = "drink" },
	{ label = "Cola", name = "cola", price = 8, section = "drink" },
}

Config.UseOxInventory = GetResourceState("ox_inventory") == "started"

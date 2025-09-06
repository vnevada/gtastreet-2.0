-- ESX bootstrap (an toàn cho nhiều phiên bản)
local ESX = rawget(_G, "ESX")

if not ESX then
	if GetResourceState("es_extended") == "started" then
		-- ESX mới (export)
		if exports["es_extended"] and exports["es_extended"].getSharedObject then
			ESX = exports["es_extended"]:getSharedObject()
		end
	end
end

-- Lấy identifier chuẩn cho ESX multi-char: thường xPlayer.getIdentifier() trả về 'charXXXX:...'
local function getIdentifier(xPlayer)
	if xPlayer and xPlayer.getIdentifier then
		return xPlayer:getIdentifier()
	end
	-- fallback
	return (xPlayer and xPlayer.identifier) or nil
end

-- Kiểm tra whitelist theo bảng maico_whitelist
local function IsWhitelisted(identifier, cb)
	if not identifier then
		return cb(false)
	end
	exports.oxmysql:scalar("SELECT 1 FROM maico_whitelist WHERE identifier = ? LIMIT 1", { identifier }, function(ok)
		cb(ok ~= nil)
	end)
end

-- Client yêu cầu mở → server check → OK mới cho mở
RegisterNetEvent("maico_store:tryOpen", function()
	local src = source
	local xPlayer = ESX and ESX.GetPlayerFromId(src)
	if not xPlayer then
		return
	end

	local identifier = getIdentifier(xPlayer) -- ví dụ: 'char1822:...'
	IsWhitelisted(identifier, function(allowed)
		if allowed then
			TriggerClientEvent("maico_store:openUI", src)
		else
			-- Bạn đổi notify theo hệ thống của bạn nếu muốn
			TriggerClientEvent("esx:showNotification", src, "~r~Bạn không có quyền mở shop này.")
		end
	end)
end)

-- (Tuỳ chọn) Lệnh admin để thêm/xoá whitelist nhanh
-- /addwl <identifier>
RegisterCommand("addwl", function(source, args)
	local src = source
	local xAdmin = ESX and ESX.GetPlayerFromId(src)
	if src ~= 0 and (not xAdmin or (xAdmin.getGroup and xAdmin:getGroup() ~= "admin")) then
		TriggerClientEvent("esx:showNotification", src, "~r~Bạn không có quyền.")
		return
	end
	local id = args[1]
	if not id or #id < 8 then
		if src ~= 0 then
			TriggerClientEvent("esx:showNotification", src, "~y~Dùng: /addwl <identifier>")
		end
		return
	end
	exports.oxmysql:execute("INSERT IGNORE INTO maico_whitelist (identifier) VALUES (?)", { id }, function()
		if src ~= 0 then
			TriggerClientEvent("esx:showNotification", src, "~g~Đã thêm vào whitelist.")
		end
	end)
end, false)

-- /delwl <identifier>
RegisterCommand("delwl", function(source, args)
	local src = source
	local xAdmin = ESX and ESX.GetPlayerFromId(src)
	if src ~= 0 and (not xAdmin or (xAdmin.getGroup and xAdmin:getGroup() ~= "admin")) then
		TriggerClientEvent("esx:showNotification", src, "~r~Bạn không có quyền.")
		return
	end
	local id = args[1]
	if not id or #id < 8 then
		if src ~= 0 then
			TriggerClientEvent("esx:showNotification", src, "~y~Dùng: /delwl <identifier>")
		end
		return
	end
	exports.oxmysql:execute("DELETE FROM maico_whitelist WHERE identifier = ?", { id }, function()
		if src ~= 0 then
			TriggerClientEvent("esx:showNotification", src, "~g~Đã xoá khỏi whitelist.")
		end
	end)
end, false)

local cooldown = {}
local COOLDOWN_MS = 800 -- phụ thêm phía server

-- Tạo tra cứu giá theo name để chống fake giá từ client
local priceIndex = {}
for _, it in ipairs(Config.Items) do
	priceIndex[it.name] = { price = it.price, label = it.label }
end

-- Helper: gửi log Discord
local function SendDiscordLog(title, description, color)
	local embed = {
		{
			["title"] = title,
			["description"] = description,
			["color"] = color or 3447003, -- xanh dương
			["footer"] = { ["text"] = os.date("Ngày %d/%m/%Y • %H:%M:%S") },
		},
	}

	PerformHttpRequest(
		Config.DiscordWebhook,
		function(err, text, headers) end,
		"POST",
		json.encode({
			username = "Thằng Tom Viết Logs",
			embeds = embed,
		}),
		{ ["Content-Type"] = "application/json" }
	)
end

-- Helper: lấy ESX player
local function GetXPlayer(src)
	if ESX and ESX.GetPlayerFromId then
		return ESX.GetPlayerFromId(src)
	end
	return nil
end

-- Helper: add item
local function AddItemToPlayer(src, name, count)
	count = count or 1
	if Config.UseOxInventory then
		exports.ox_inventory:AddItem(src, name, count)
		return true
	end

	local xPlayer = GetXPlayer(src)
	if xPlayer then
		xPlayer.addInventoryItem(name, count)
		return true
	end

	return false
end

-- Helper: remove money (money là item)
local function RemoveMoneyItem(src, amount)
	if Config.UseOxInventory then
		local have = exports.ox_inventory:GetItem(src, "money", nil, true) or 0
		if have >= amount then
			exports.ox_inventory:RemoveItem(src, "money", amount)
			return true
		end
		return false
	else
		local xPlayer = GetXPlayer(src)
		if not xPlayer then
			return false
		end

		-- với ESX inventory
		local have = xPlayer.getInventoryItem("money").count
		if have >= amount then
			xPlayer.removeInventoryItem("money", amount)
			return true
		end
		return false
	end
end

-- đổi RegisterNetEvent nhận thêm qty:
RegisterNetEvent("tom_foodstall:buy", function(itemName, qty)
	local src = source
	if type(itemName) ~= "string" then
		return
	end

	-- Cooldown server
	local now = os.clock() * 1000
	if cooldown[src] and (now - cooldown[src]) < COOLDOWN_MS then
		TriggerClientEvent("tom_foodstall:notify", src, "Bạn thao tác quá nhanh.", "error")
		return
	end
	cooldown[src] = now

	local info = priceIndex[itemName]
	if not info then
		TriggerClientEvent("tom_foodstall:notify", src, "Mặt hàng không tồn tại.", "error")
		return
	end

	-- qty: sanitize + clamp
	qty = math.floor(tonumber(qty) or 1)
	if qty < 1 then
		qty = 1
	end
	local maxQty = (Config.MaxQtyPerPurchase or 20)
	if qty > maxQty then
		qty = maxQty
	end

	local price = tonumber(info.price) or 0
	if price <= 0 then
		TriggerClientEvent("tom_foodstall:notify", src, "Giá không hợp lệ.", "error")
		return
	end

	local total = price * qty

	-- Trừ tiền
	local ok = RemoveMoneyItem(src, total)
	if not ok then
		TriggerClientEvent(
			"tom_foodstall:notify",
			src,
			("Bạn không đủ tiền mặt (cần $%d)."):format(total),
			"error"
		)
		return
	end

	-- Thêm item (số lượng = qty)
	local added = AddItemToPlayer(src, itemName, qty)
	if not added then
		TriggerClientEvent(
			"tom_foodstall:notify",
			src,
			"Không thêm được vật phẩm, liên hệ admin.",
			"error"
		)
		-- Hoàn tiền nếu add item fail
		local xPlayer = ESX.GetPlayerFromId(src)
		if xPlayer and xPlayer.addMoney then
			xPlayer.addMoney(total)
		end
		return
	end

	TriggerClientEvent(
		"tom_foodstall:notify",
		src,
		("Đã mua %s x%d với tổng $%d."):format(info.label, qty, total),
		"success"
	)

	-- Lấy tên nhân vật
	local function GetPlayerDisplayName(src)
		-- Fallback: tên FiveM nếu không có ESX
		local display = GetPlayerName(src) or ("Player#" .. tostring(src))

		if ESX and ESX.GetPlayerFromId then
			local xPlayer = ESX.GetPlayerFromId(src)
			if xPlayer and xPlayer.getName then
				local n = xPlayer.getName()
				if n and n ~= "" then
					display = n
				end
			end
		end
		return display
	end

	local playerName = GetPlayerDisplayName(src)

	local desc = string.format(
		"👤 **Tên trong game**: %s\n🍔 **Mua**: %s\n📦 **Số lượng**: x%d\n💵 **Giá mỗi món**: $%d\n💰 **Tổng tiền**: $%d",
		playerName,
		info.label,
		qty,
		info.price,
		total
	)

	SendDiscordLog("🛒 Thằng Tom Bán Ra", desc, 65280)
end)

-- Dọn cooldown khi rời
AddEventHandler("playerDropped", function()
	cooldown[source] = nil
end)

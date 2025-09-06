-- helper: chuẩn hoá cách lấy identifier từ ESX
local function GetIdentifier(xPlayer)
	return (xPlayer.getIdentifier and xPlayer.getIdentifier()) or xPlayer.identifier
end

local function NormalizePlate(p)
	if type(p) ~= "string" then
		return p
	end
	return (p:gsub("^%s+", ""):gsub("%s+$", "")):upper()
end

local function formatInt(amount)
	local formatted = tostring(amount)
	while true do
		formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", "%1,%2")
		if k == 0 then
			break
		end
	end
	return formatted
end

ESX.RegisterServerCallback("AdvancedTicket:server:GetTargetData", function(source, cb, type, targetId)
	if type == "ped" then
		local xTarget = ESX.GetPlayerFromId(targetId)
		if xTarget then
			local tIdentifier = GetIdentifier(xTarget)
			local response = MySQL.query.await("SELECT * FROM users WHERE identifier = ?", { tIdentifier })
			return cb({ response = response, attime = os.date("%d/%m/%Y - %X") })
		end
	elseif type == "vehicle" then
		local response = MySQL.query.await("SELECT * FROM vehicle_core WHERE plate = ?", { targetId })
		return cb({ response = response, attime = os.date("%X - %d/%m/%Y") })
	end
end)

ESX.RegisterServerCallback("AdvancedTicket:server:CreateTicket", function(source, cb, data)
	if data.type == "ped" then
		local xTarget = ESX.GetPlayerFromId(data.target)
		if xTarget then
			local tIdentifier = GetIdentifier(xTarget)

			local insertId = MySQL.insert.await(
				"INSERT INTO ticket (identifier, type, data) VALUES (?, ?, ?)",
				{ tIdentifier, data.type, json.encode(data.data) }
			)

			-- làm sạch price: bỏ $ và dấu phẩy nếu có
			local priceNum = tostring(data.data.price):gsub("[^%d]", "")
			local content = ("**%s** đã tạo **Ticket %s** cho **%s** với phí phạt là **$%s**\n\nNội dung vi phạm: %s"):format(
				Player(source).state.playerName,
				insertId,
				data.data.violator,
				formatInt(priceNum),
				data.data.vcontent
			)

			TriggerEvent(
				"AdminLog:server:TicketLogs",
				7257955,
				("%s - Tạo Ticket"):format(Player(source).state.playerName),
				content
			)
			cb(insertId)
		else
			cb(false)
		end
	elseif data.type and data.type:lower() == "vehicle" then
		local plate = NormalizePlate(data.data.plate)

		-- Lưu: identifier = plate (đã normalize), type = 'vehicle' (chữ thường),
		-- JSON chỉ là data.data để client đọc trực tiếp các field (price, vcontent, officer,...)
		local insertId = MySQL.insert.await(
			"INSERT INTO ticket (identifier, type, data) VALUES (?, ?, ?)",
			{ plate, "vehicle", json.encode(data.data) }
		)

		-- Làm sạch số tiền để log cho đẹp (không ảnh hưởng DB)
		local priceNum = tostring(data.data.price or 0):gsub("[^%d]", "")

		local content = ("**%s** đã tạo **Ticket %s** cho phương tiện **%s** với phí phạt là **$%s**\n\nNội dung vi phạm: %s"):format(
			Player(source).state.playerName,
			insertId,
			plate,
			formatInt(priceNum),
			tostring(data.data.vcontent or "")
		)

		TriggerEvent(
			"AdminLog:server:TicketLogs",
			7257955,
			("%s - Tạo Ticket"):format(Player(source).state.playerName),
			content
		)

		-- log nhẹ để debug lúc test
		print(("[TICKET][VEH] created #%s for plate=%s price=%s"):format(insertId, plate, priceNum))

		cb(insertId)
	else
		cb(false)
	end
end)

RegisterServerEvent("AdvancedTicket:server:ConfirmTicket", function(officerId, violator, data)
	TriggerClientEvent("AdvancedTicket:client:ConfirmTicket", violator, officerId, data)
end)

RegisterServerEvent("AdvancedTicket:server:DoneTicket", function(violator, officer, data)
	TriggerClientEvent("AdvancedTicket:client:DoneTicket", officer, violator, data)
end)

ESX.RegisterServerCallback("AdvancedTicket:server:ViewTicket", function(source, cb, id)
	local response = MySQL.query.await("SELECT * FROM ticket WHERE id = ?", { id })
	cb(response)
end)

-- /selfticket <sotien> <ly do...>
RegisterCommand("selfticket", function(source, args)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer then
		return
	end

	local amount = tonumber(args[1]) or 100
	table.remove(args, 1)
	local reason = (#args > 0) and table.concat(args, " ") or "Test Citizen Ticket"

	local identifier = (xPlayer.getIdentifier and xPlayer.getIdentifier()) or xPlayer.identifier
	local payload = {
		price = amount,
		officer = GetPlayerName(source) .. " (#)",
		attime = os.date("%H:%M:%S - %d/%m/%Y"),
		vcontent = reason,
	}

	local id = MySQL.insert.await(
		"INSERT INTO ticket (identifier, type, data) VALUES (?, ?, ?)",
		{ identifier, "ped", json.encode(payload) }
	)
	print(("[SELF TICKET] #%s -> %s $%d - %s"):format(id, identifier, amount, reason))
end, false)

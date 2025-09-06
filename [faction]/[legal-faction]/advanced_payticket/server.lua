-- advanced_payticket/server.lua

-- ESX = exports['es_extended']:getSharedObject()  -- bật nếu ESX không global

-- =============== Helpers ===============
local function GetIdentifier(xPlayer)
	if xPlayer and xPlayer.getIdentifier then
		return xPlayer.getIdentifier()
	end
	return xPlayer and xPlayer.identifier or nil
end

local function NormalizePlate(p)
	if type(p) ~= "string" then
		return p
	end
	p = p:gsub("^%s+", ""):gsub("%s+$", "")
	return string.upper(p)
end

-- Chuẩn hoá giá tiền: nhận mọi kiểu ("$100", "100 VNĐ", 100, nil) -> số
local function ToAmount(v)
	if v == nil then
		return 0
	end
	if type(v) == "number" then
		return math.floor(v)
	end
	if type(v) ~= "string" then
		return 0
	end
	local digits = v:gsub("[^%d]", "")
	if digits == "" then
		return 0
	end
	local n = tonumber(digits) or 0
	return math.floor(n)
end

-- Unwrap vé cũ (json.encode(data)) hoặc mới (json.encode(data.data))
local function DecodeTicketData(raw)
	if type(raw) ~= "string" then
		return {}
	end
	local ok, parsed = pcall(json.decode, raw)
	if not ok or type(parsed) ~= "table" then
		return {}
	end
	-- vé cũ: { type='vehicle', target=..., data={...} }
	if parsed.data and type(parsed.data) == "table" then
		return parsed.data
	end
	-- vé mới: { price=..., officer=... }
	return parsed
end

-- =============== VEHICLE tickets (by plate) ===============
ESX.RegisterServerCallback("PayTicket:server:VehicleTicket", function(source, cb, playerId)
	local xPlayer = ESX.GetPlayerFromId(playerId)
	if not xPlayer then
		cb({})
		return
	end

	local identifier = GetIdentifier(xPlayer)
	if not identifier then
		cb({})
		return
	end

	-- 1) users.id (DB của bạn lưu vehicle_core.identifier = users.id)
	local u = MySQL.single.await("SELECT id FROM users WHERE identifier = ?", { identifier })
	if not (u and u.id) then
		print(("[PAYTICKET][VEH] %s: user id not found"):format(tostring(identifier)))
		cb({})
		return
	end

	-- 2) Lấy plate theo users.id
	local vehicles = MySQL.query.await("SELECT plate FROM vehicle_core WHERE identifier = ?", { u.id }) or {}

	if #vehicles == 0 then
		print(("[PAYTICKET][VEH] %s (uid=%s): no vehicles"):format(tostring(identifier), tostring(u.id)))
		cb({})
		return
	end

	local plates = {}
	for _, v in ipairs(vehicles) do
		if v.plate then
			plates[#plates + 1] = NormalizePlate(v.plate)
		end
	end

	-- 3) Tickets theo IN(...) + type=vehicle
	local qs = {}
	for i = 1, #plates do
		qs[i] = "?"
	end
	local sql = ("SELECT * FROM ticket WHERE LOWER(`type`) = 'vehicle' AND UPPER(TRIM(`identifier`)) IN (%s)"):format(
		table.concat(qs, ",")
	)
	local rows = MySQL.query.await(sql, plates) or {}

	-- Debug: in 1 dòng mẫu (nếu có)
	if rows[1] then
		local safe = rows[1]
		local snippet = type(safe.data) == "string" and (safe.data:sub(1, 120) .. (#safe.data > 120 and "…" or ""))
			or "<non-string>"
		print(
			("[PAYTICKET][VEH][DBG] sample row id=%s plate=%s data=%s"):format(
				tostring(safe.id),
				tostring(safe.identifier),
				snippet
			)
		)
	else
		print("[PAYTICKET][VEH][DBG] no ticket rows from DB for your plates")
	end

	-- 4) Chuẩn hoá cho NUI: v.data là chuỗi JSON và **phải lồng** { data = {...} }
	local nui = {}
	for _, t in ipairs(rows) do
		local d = DecodeTicketData(t.data)
		local payload = {
			price = ToAmount(d.price), -- số
			officer = d.officer or d.police or d.creator or "Unknown",
			badgenum = d.badgenum or d.badge or "",
			attime = d.time or d.attime or d.created or os.date("%H:%M:%S - %d/%m/%Y"),
			vcontent = d.vcontent or d.content or d.reason or "",
		}
		nui[#nui + 1] = {
			id = t.id,
			identifier = NormalizePlate(t.identifier), -- plate
			data = json.encode({ data = payload }), -- NUI cần lồng "data"
		}
	end

	print(
		("[PAYTICKET][VEH] %s (uid=%s): %d vehicles -> %d tickets (NUI-compatible)"):format(
			tostring(identifier),
			tostring(u.id),
			#plates,
			#nui
		)
	)

	cb(nui)
end)

-- =============== CITIZEN tickets (by player identifier) ===============
ESX.RegisterServerCallback("PayTicket:server:CitizenTicket", function(source, cb, playerId)
	local xPlayer = ESX.GetPlayerFromId(playerId)
	if not xPlayer then
		cb({})
		return
	end

	local identifier = GetIdentifier(xPlayer)
	if not identifier then
		cb({})
		return
	end

	local rows = MySQL.query.await(
		"SELECT * FROM ticket WHERE identifier = ? AND (type IS NULL OR LOWER(`type`) = 'ped')",
		{ identifier }
	) or {}

	-- Debug
	print(("[PAYTICKET][CIT] %s: %d tickets"):format(tostring(identifier), #rows))

	-- NUI yêu cầu: data là chuỗi JSON PHẲNG (không lồng "data")
	for i = 1, #rows do
		local d = DecodeTicketData(rows[i].data)
		d.price = ToAmount(d.price) -- số
		rows[i].data = json.encode(d)
	end

	cb(rows)
end)

-- =============== PAY & REMOVE ===============
ESX.RegisterServerCallback("PayTicket:server:RemoveTicket", function(source, cb, id, price)
	local amt = ToAmount(price)
	if amt <= 0 then
		print(("[PAYTICKET][PAY] invalid amount for ticket %s: %s"):format(tostring(id), tostring(price)))
		cb(false)
		return
	end

	exports.ox_inventory:RemoveItem(source, "money", amt)
	MySQL.query.await("DELETE FROM ticket WHERE id = ?", { id })
	print(("[PAYTICKET][PAY] src=%s paid $%s for ticket #%s"):format(tostring(source), tostring(amt), tostring(id)))
	cb(true)
end)

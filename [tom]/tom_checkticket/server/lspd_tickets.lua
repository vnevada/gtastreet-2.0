-- server/lspd_tickets.lua
local Perm = require("server.perm") -- <-- import module ở trên
local Q = exports.oxmysql
local DUE_HOURS = 168 -- 7 days

-- (nếu bạn cần ESX chỉ để get xPlayer/identifier thì vẫn giữ;
-- còn quyền đã dựa vào StateBag nên ESX không còn bắt buộc)
if not ESX then
	local ok, obj = pcall(function()
		return exports["es_extended"]:getSharedObject()
	end)
	if ok and obj then
		ESX = obj
	end
end

local function NormalizePlate(p)
	if type(p) ~= "string" then
		return p
	end
	return (p:gsub("^%s+", ""):gsub("%s+$", "")):upper()
end

-- Trả true nếu users.wanted = 1 cho 'identifier' (hỗ trợ char####:..., id)
local function getWantedByIdentifier(identifier)
	if not identifier or identifier == "" then
		return false
	end

	local ident = tostring(identifier)

	-- Ưu tiên exact match (thêm BINARY để tránh collation lạ)
	local row = Q:singleSync("SELECT wanted+0 AS w FROM users WHERE BINARY identifier = ? LIMIT 1", { ident })
	if row then
		local ok = tonumber(row.w) == 1
		-- print("[WANTED][EXACT]", ident, ok) -- bật nếu cần
		return ok
	end

	-- Nếu là dạng char####:xxxxx → thử theo id ####
	local charId = ident:match("^char(%d+):")
	if charId then
		charId = tonumber(charId)
		if charId then
			-- theo users.id
			local row2 = Q:singleSync("SELECT wanted+0 AS w FROM users WHERE id = ? LIMIT 1", { charId })
			if row2 then
				local ok = tonumber(row2.w) == 1
				-- print("[WANTED][BY ID]", charId, ok)
				return ok
			end

			-- theo prefix 'char####:%'
			local row3 = Q:singleSync(
				"SELECT wanted+0 AS w FROM users WHERE identifier LIKE ? LIMIT 1",
				{ ("char" .. charId .. ":%") }
			)
			if row3 then
				local ok = tonumber(row3.w) == 1
				-- print("[WANTED][BY CHAR PREFIX]", "char"..charId..":%", ok)
				return ok
			end
		end
	end

	-- Fallback nới lỏng (đề phòng DB lưu biến thể lạ)
	local row4 = Q:singleSync(
		"SELECT wanted+0 AS w FROM users WHERE identifier = ? OR identifier LIKE ? LIMIT 1",
		{ ident, "%" .. ident }
	)
	if row4 then
		local ok = tonumber(row4.w) == 1
		-- print("[WANTED][LOOSE]", ident, ok)
		return ok
	end

	-- print("[WANTED][MISS]", ident)
	return false
end

local function getWantedByPlate_vc(plate)
	if not plate or plate == "" then
		return false
	end
	local row = Q:singleSync(
		[[
		SELECT u.wanted
		FROM vehicle_core vc
		JOIN users u ON u.id = vc.identifier
		WHERE UPPER(TRIM(vc.plate)) = ?
		LIMIT 1
	]],
		{ NormalizePlate(plate) }
	)
	return row and row.wanted == 1 or false
end

local function toNumberPrice(v)
	v = v and tostring(v) or "0"
	return tonumber((v:gsub("[^0-9]", ""))) or 0
end

local function parseAttime(attime)
	if not attime or attime == "" then
		return nil
	end
	local d1, m1, y1, H1, M1, S1 = attime:match("^(%d%d)/(%d%d)/(%d%d%d%d)%s*%-%s*(%d%d):(%d%d):(%d%d)$")
	if d1 then
		return os.time({ year = y1, month = m1, day = d1, hour = H1, min = M1, sec = S1 })
	end
	local H2, M2, S2, d2, m2, y2 = attime:match("^(%d%d):(%d%d):(%d%d)%s*%-%s*(%d%d)/(%d%d)/(%d%d%d%d)$")
	if H2 then
		return os.time({ year = y2, month = m2, day = d2, hour = H2, min = M2, sec = S2 })
	end
	return nil
end

local function fmt(ts)
	return ts and os.date("!%Y-%m-%d %H:%M:%S", ts) or nil
end

-- Lấy owner fullname theo plate dựa trên vehicle_core.identifier = users.id
local function getOwnerNameByPlate_vc(plate)
	if not plate or plate == "" then
		return nil
	end
	local norm = NormalizePlate(plate)

	-- Join vehicle_core -> users: vc.identifier là users.id
	local ok, rows = pcall(function()
		return Q:executeSync(
			[[
			SELECT u.firstname, u.lastname
			FROM vehicle_core vc
			JOIN users u ON u.id = vc.identifier
			WHERE UPPER(TRIM(vc.plate)) = ?
			LIMIT 1
		]],
			{ norm }
		)
	end)
	if ok and rows and rows[1] then
		local fn = (rows[1].firstname or ""):gsub("^%s+", ""):gsub("%s+$", "")
		local ln = (rows[1].lastname or ""):gsub("^%s+", ""):gsub("%s+$", "")
		local full = (fn .. " " .. ln):gsub("%s+", " "):gsub("^%s*(.-)%s*$", "%1")
		return full ~= "" and full or nil
	end
	return nil
end

lib.callback.register("lspd:getTickets", function(source)
	if not Perm.isLSPD(source) then
		return { error = "unauthorized" }
	end

	local rows = Q:executeSync("SELECT id, type, identifier, data FROM `ticket` ORDER BY id DESC LIMIT 800", {}) or {}
	local out = {}

	for _, r in ipairs(rows) do
		local ok, d = pcall(function()
			return json.decode(r.data or "{}")
		end)
		d = ok and d or {}
		local att = d.attime or d.time or d.created_at
		local ats = parseAttime(att)
		local due = ats and (ats + DUE_HOURS * 3600) or nil

		-- trước khi append out[#out+1] = { ... }
		-- plate cho vé vehicle
		local plate = nil
		if r.type == "vehicle" then
			plate =
				NormalizePlate((r.identifier and tostring(r.identifier)) or (d.data and d.data.plate) or d.plate or "")
			if plate == "" then
				plate = nil
			end
		end

		-- cờ wanted
		local wanted = false
		if r.type == "vehicle" then
			wanted = getWantedByPlate_vc(plate) -- bạn đã có hàm này trước đó
		else
			wanted = getWantedByIdentifier(r.identifier) -- 👈 dùng hàm mới
		end

		-- owner (tuỳ chọn)
		local owner = (d.owner or d.owner_name or (d.data and (d.data.owner or d.data.owner_name or d.data.name)))
			or nil
		if (not owner or owner == "") and plate then
			owner = getOwnerNameByPlate_vc(plate)
		end
		-- print(
		-- 	("DBG ticket #%s type=%s identifier=%s wanted=%s"):format(
		-- 		tostring(r.id),
		-- 		tostring(r.type),
		-- 		tostring(r.identifier),
		-- 		tostring(wanted)
		-- 	)
		-- )
		out[#out + 1] = {
			id = r.id,
			type = r.type,
			officer = d.officer or (d.data and d.data.officer) or nil,
			violation = d.content or (d.data and d.data.vcontent) or nil,
			price = toNumberPrice(d.price),
			attime_dt = fmt(ats),
			due_at = fmt(due),
			is_overdue = (due and os.time() > due) or false,
			plate = plate,
			owner = owner,
			violator = (r.type ~= "vehicle") and (d.violator or d.name) or nil,
			wanted = wanted, -- ✅ dùng biến wanted đã tính
		}
	end

	return { tickets = out }
end)

RegisterNetEvent("lspd:wantedTicket", function(ticketId)
	local src = source
	if not Perm or not Perm.isLSPD or not Perm.isLSPD(src) then
		return
	end
	local id = tonumber(ticketId)
	if not id then
		return
	end

	local row = Q:singleSync("SELECT id, type, identifier, data FROM ticket WHERE id = ?", { id })
	if not row then
		return
	end

	-- parse JSON (hỗ trợ vé cũ/ mới)
	local d = {}
	local ok, parsed = pcall(function()
		return json.decode(row.data or "{}")
	end)
	if ok and type(parsed) == "table" then
		d = (parsed.data and type(parsed.data) == "table") and parsed.data or parsed
	end

	-- cập nhật users.wanted = 1
	if row.type ~= "vehicle" then
		-- Citizen ticket: identifier = users.identifier
		Q:executeSync("UPDATE users SET wanted = 1 WHERE identifier = ?", { row.identifier })
	else
		-- Vehicle ticket: identifier = plate -> map sang users.id qua vehicle_core.identifier = users.id
		local plate = (tostring(row.identifier or "")):gsub("^%s+", ""):gsub("%s+$", ""):upper()
		if plate ~= "" then
			Q:executeSync(
				[[
                UPDATE users
                SET wanted = 1
                WHERE id IN (
                    SELECT vc.identifier FROM vehicle_core vc WHERE UPPER(TRIM(vc.plate)) = ?
                )
            ]],
				{ plate }
			)
		end
	end

	print(("[LSPD][WANTED] src=%s -> ticket #%s set users.wanted=1"):format(src, id))
end)

-- HỦY TRUY NÃ (users.wanted = 0)
RegisterNetEvent("lspd:unwantedTicket", function(ticketId)
	local src = source
	if not Perm or not Perm.isLSPD or not Perm.isLSPD(src) then
		return
	end
	local id = tonumber(ticketId)
	if not id then
		return
	end

	local row = Q:singleSync("SELECT id, type, identifier, data FROM ticket WHERE id = ?", { id })
	if not row then
		return
	end

	-- set users.wanted = 0 theo loại vé
	if row.type ~= "vehicle" then
		-- Citizen ticket: identifier = users.identifier
		Q:executeSync("UPDATE users SET wanted = 0 WHERE identifier = ?", { row.identifier })
	else
		-- Vehicle ticket: identifier = plate -> map sang users.id qua vehicle_core.identifier = users.id
		local plate = (tostring(row.identifier or "")):gsub("^%s+", ""):gsub("%s+$", ""):upper()
		if plate ~= "" then
			Q:executeSync(
				[[
                UPDATE users
                SET wanted = 0
                WHERE id IN (
                    SELECT vc.identifier FROM vehicle_core vc WHERE UPPER(TRIM(vc.plate)) = ?
                )
            ]],
				{ plate }
			)
		end
	end

	print(("[LSPD][UNWANTED] src=%s -> ticket #%s set users.wanted=0"):format(src, id))
end)

function IsPlayerWanted(identifier)
	if not identifier or identifier == "" then
		return false
	end
	local row = exports.oxmysql:singleSync(
		"SELECT wanted+0 AS wanted FROM users WHERE BINARY identifier = ? LIMIT 1",
		{ identifier }
	)
	local wanted = row and row.wanted or 0
	return wanted == 1
end

exports("IsPlayerWanted", IsPlayerWanted)

-- Check theo identifier của người chơi gọi (an toàn nhất)
lib.callback.register("tom_checkticket:isWanted", function(source)
	local xPlayer = ESX.GetPlayerFromId(source)
	if not xPlayer then
		return false
	end

	local row = exports.oxmysql:singleSync(
		"SELECT wanted+0 AS wanted FROM users WHERE BINARY identifier = ? LIMIT 1",
		{ xPlayer.identifier }
	)
	local wanted = row and row.wanted or 0
	-- print(("[tom_checkticket] %s wanted=%s"):format(xPlayer.identifier, wanted))
	return wanted == 1
end)

-- ============================
--  LSPD — Tab Truy nã (simple)
-- ============================

-- helper: check quyền PD (giữ nguyên nếu bạn đã có)
local function IsPD(src)
	if Perm and Perm.isLSPD then
		return Perm.isLSPD(src)
	end
	local xPlayer = ESX and ESX.GetPlayerFromId(src)
	local j = xPlayer and xPlayer.job and xPlayer.job.name
	return j == "police" or j == "lspd" or j == "leo"
end

-- Lấy danh sách users (KHÔNG CID) + phân trang
-- client gọi: lib.callback.await("lspd:getPeople", false, { search="", page=1, pageSize=25 })
lib.callback.register("lspd:getPeople", function(source, opts)
	local function IsPD(src)
		if Perm and Perm.isLSPD then
			return Perm.isLSPD(src)
		end
		local xPlayer = ESX and ESX.GetPlayerFromId(src)
		local j = xPlayer and xPlayer.job and xPlayer.job.name
		return j == "police" or j == "lspd" or j == "leo"
	end

	if not IsPD(source) then
		return { error = "unauthorized" }
	end

	opts = type(opts) == "table" and opts or {}
	local search = tostring(opts.search or ""):gsub("^%s+", ""):gsub("%s+$", "")
	local page = math.max(tonumber(opts.page) or 1, 1)
	local pageSize = math.min(math.max(tonumber(opts.pageSize) or 25, 5), 100)
	local offset = (page - 1) * pageSize

	local cols = [[ id, identifier, firstname, lastname, (wanted+0) AS wanted ]]

	local total = 0
	if search ~= "" then
		local like = "%" .. search .. "%"
		-- Đếm tổng
		local row = Q:singleSync(
			[[
            SELECT COUNT(*) AS c
            FROM users
            WHERE identifier LIKE ? OR firstname LIKE ? OR lastname LIKE ?
        ]],
			{ like, like, like }
		) or {}
		total = tonumber(row.c or 0) or 0

		-- Lấy trang
		local rows = Q:executeSync(
			([[
            SELECT %s
            FROM users
            WHERE identifier LIKE ? OR firstname LIKE ? OR lastname LIKE ?
            ORDER BY id DESC
            LIMIT ? OFFSET ?
        ]]):format(cols),
			{ like, like, like, pageSize, offset }
		) or {}

		return { people = rows, total = total, page = page, pageSize = pageSize }
	else
		local row = Q:singleSync([[ SELECT COUNT(*) AS c FROM users ]], {}) or {}
		total = tonumber(row.c or 0) or 0

		local rows = Q:executeSync(
			([[
            SELECT %s
            FROM users
            ORDER BY id DESC
            LIMIT ? OFFSET ?
        ]]):format(cols),
			{ pageSize, offset }
		) or {}

		return { people = rows, total = total, page = page, pageSize = pageSize }
	end
end)

-- Giữ nguyên lspd:setWanted bạn đã có (không đổi)

-- Gạt wanted 0/1 (giữ nguyên nếu bạn đã thêm)
lib.callback.register("lspd:setWanted", function(source, payload)
	-- check quyền PD như cũ...
	if not IsPD(source) then
		return { error = "unauthorized" }
	end
	if type(payload) ~= "table" then
		return { error = "bad_payload" }
	end

	local identifier = payload.identifier and tostring(payload.identifier) or nil
	local uid = payload.id and tonumber(payload.id) or nil
	local wanted = (tonumber(payload.wanted) == 1) and 1 or 0

	if not identifier and not uid then
		return { error = "missing_target" }
	end

	local sql, params
	if identifier then
		sql = "UPDATE users SET wanted = ? WHERE identifier = ?"
		params = { wanted, identifier }
	else
		sql = "UPDATE users SET wanted = ? WHERE id = ?"
		params = { wanted, uid }
	end

	local res = Q:executeSync(sql, params)
	local ok = res and ((res.affectedRows or 0) > 0 or (res.changedRows or 0) >= 0)
	return { ok = ok, wanted = wanted }
end)

-- (Nếu bạn có thêm listWanted trước đó, cũng bỏ cid ở SELECT)
lib.callback.register("lspd:listWanted", function(source, limit)
	if not IsPD(source) then
		return { error = "unauthorized" }
	end
	limit = math.min(tonumber(limit) or 300, 500)

	local rows = Q:executeSync(
		[[
        SELECT id, identifier, firstname, lastname, (wanted+0) AS wanted
        FROM users
        WHERE wanted = 1
        ORDER BY id DESC
        LIMIT ?
    ]],
		{ limit }
	) or {}

	return { people = rows }
end)

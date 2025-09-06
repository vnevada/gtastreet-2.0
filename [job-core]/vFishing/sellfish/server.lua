-- server.lua (refactor atomic sell, anti-replay)

-- =========================
-- ESX Callbacks (giữ nguyên)
-- =========================
ESX.RegisterServerCallback("FishSell:server:GetData", function(source, cb, data)
	local fishData = MySQL.query.await("SELECT * FROM fish_sellzone")
	cb(fishData)
end)

ESX.RegisterServerCallback("FishSell:server:GetDataFromId", function(source, cb, id)
	MySQL.Async.fetchAll("SELECT * FROM fish_sellzone WHERE id = ?", { tonumber(id) }, function(results)
		cb(results)
	end)
end)

ESX.RegisterServerCallback("FishSell:server:GetBoatItems", function(source, cb, plate)
	local inventory = exports.ox_inventory:GetInventory("glove" .. plate, false)
	cb(inventory)
end)

ESX.RegisterServerCallback("FishSell:server:GetSellZoneData", function(source, cb)
	MySQL.Async.fetchAll("SELECT * FROM fish_sellzone", {}, function(results)
		cb(results)
	end)
end)

-- =========================
-- vFishing callbacks (giữ)
-- =========================
lib.callback.register("vFishing:callback:GetPlayerFish", function(source)
	local results = true
	local inv = exports.ox_inventory:GetInventory(source, true)
	for _, v in pairs((inv and inv.items) or {}) do
		if type(v.name) == "string" and v.name:match("^fish_") then
			if v.metadata and v.metadata.durability and (v.metadata.durability < 1) then
				results = false
				break
			end
		end
	end
	return results
end)

lib.callback.register("vFishing:callback:GetRealTime", function(source)
	return tonumber(os.date("%H"))
end)

-- =========================================================
-- 🔒 NEW: Anti-replay / mutex / cooldown ngay trên SERVER
-- =========================================================
local ActiveSales = {} -- src -> true khi đang xử lý bán
local LastSellAt = {} -- src -> os.time() lần bán gần nhất
local COOLDOWN = 6 -- giây: khớp cooldown client để chặn spam

local function now()
	return os.time()
end

-- Helper: lấy list cá theo type từ 1 row fish_sellzone
local function getFishListFromRow(row, typeStr)
	if typeStr == "mid" then
		return row.MidFish and json.decode(row.MidFish) or {}
	elseif typeStr == "top" then
		return row.TopFish and json.decode(row.TopFish) or {}
	else
		return row.CasualFish and json.decode(row.CasualFish) or {}
	end
end

-- Helper: tìm giá + tên hiển thị từ list theo tag
local function resolveFishPriceAndName(fishList, tag)
	for _, f in ipairs(fishList or {}) do
		if f.tag == tag then
			return tonumber(f.price) or 0, (f.fishName or tag)
		end
	end
	return 0, tag
end

-- Nếu bạn có server-side SellingRate, áp dụng ở đây (mặc định: không đổi)
local function applySellingRate(basePrice)
	return basePrice
end

-- Helper: đếm item trong inventory (stash hoặc player)
local function countItemInInventory(inv, itemName)
	local count = 0
	if not inv or not inv.items then
		return 0
	end
	for _, it in pairs(inv.items) do
		if it.name == itemName then
			count = (it.count or 0)
			break
		end
	end
	return count
end

-- =========================================================
-- ✅ NEW: Bán 1 loại cá — ATOMIC, không tin client amount/price
-- payload = { zoneId, type = "casual"/"mid"/"top", tag, amount, inBoat, plate? }
-- =========================================================
RegisterNetEvent("FishSell:server:SellSingle", function(payload)
	local src = source
	if ActiveSales[src] then
		return
	end -- mutex
	ActiveSales[src] = true

	local t0 = now()
	if LastSellAt[src] and (t0 - LastSellAt[src]) < COOLDOWN then
		ActiveSales[src] = nil
		return
	end

	-- Ép kiểu & chống dữ liệu bẩn từ client
	local zoneId = tonumber(payload and payload.zoneId) or 0
	local typeStr = tostring(payload and payload.type or "casual")
	local tag = tostring(payload and payload.tag or "")
	local amount = math.max(0, math.floor(tonumber(payload and payload.amount) or 0))
	local inBoat = (payload and payload.inBoat) == true
	local plate = inBoat and tostring(payload.plate or "") or nil

	if zoneId <= 0 or tag == "" or amount <= 0 then
		ActiveSales[src] = nil
		return
	end

	-- Tra giá từ DB
	local rows = MySQL.query.await("SELECT * FROM fish_sellzone WHERE id = ?", { zoneId })
	if not rows or not rows[1] then
		ActiveSales[src] = nil
		return
	end
	local row = rows[1]
	local fishList = getFishListFromRow(row, typeStr)
	local unitPrice, fishName = resolveFishPriceAndName(fishList, tag)
	if unitPrice <= 0 then
		ActiveSales[src] = nil
		return
	end
	unitPrice = applySellingRate(unitPrice)

	-- Kiểm tra tồn & TRỪ ngay trong cùng giao dịch
	if inBoat then
		if not plate or plate == "" then
			ActiveSales[src] = nil
			return
		end
		local stash = "glove" .. plate
		local inv = exports.ox_inventory:GetInventory(stash, false)
		local have = countItemInInventory(inv, tag)
		if have < amount then
			ActiveSales[src] = nil
			return
		end
		exports.ox_inventory:RemoveItem(stash, tag, amount)
	else
		local have = exports.ox_inventory:GetItemCount(src, tag)
		if have < amount then
			ActiveSales[src] = nil
			return
		end
		exports.ox_inventory:RemoveItem(src, tag, amount)
	end

	-- CỘNG tiền (item money) — giống Pawnshop
	local total = amount * unitPrice
	if total > 0 then
		exports.ox_inventory:AddItem(src, "money", total)
	end

	-- (tuỳ chọn) bạn có thể gửi AdminLog ở đây

	LastSellAt[src] = t0
	ActiveSales[src] = nil
end)

-- =========================================================
-- ✅ NEW: Bán tất cả cá trong túi — ATOMIC (on-foot)
-- payload = { zoneId, type = "casual"/"mid"/"top" }
-- =========================================================
RegisterNetEvent("FishSell:server:SellAllOnFoot", function(payload)
	local src = source
	if ActiveSales[src] then
		return
	end
	ActiveSales[src] = true

	local t0 = now()
	if LastSellAt[src] and (t0 - LastSellAt[src]) < COOLDOWN then
		ActiveSales[src] = nil
		return
	end

	local zoneId = tonumber(payload and payload.zoneId) or 0
	local typeStr = tostring(payload and payload.type or "casual")
	if zoneId <= 0 then
		ActiveSales[src] = nil
		return
	end

	local rows = MySQL.query.await("SELECT * FROM fish_sellzone WHERE id = ?", { zoneId })
	if not rows or not rows[1] then
		ActiveSales[src] = nil
		return
	end
	local row = rows[1]
	local fishList = getFishListFromRow(row, typeStr)

	local inv = exports.ox_inventory:GetInventory(src, true)
	local total = 0

	for _, it in pairs((inv and inv.items) or {}) do
		if type(it.name) == "string" and it.name:match("^fish_") and (it.count or 0) > 0 then
			local unitPrice = 0
			for _, f in ipairs(fishList or {}) do
				if f.tag == it.name then
					unitPrice = applySellingRate(tonumber(f.price) or 0)
					break
				end
			end
			if unitPrice > 0 then
				exports.ox_inventory:RemoveItem(src, it.name, it.count)
				total = total + (it.count * unitPrice)
			end
		end
	end

	if total > 0 then
		exports.ox_inventory:AddItem(src, "money", total)
	end

	-- (tuỳ chọn) AdminLog ở đây

	LastSellAt[src] = t0
	ActiveSales[src] = nil
end)

-- =========================================================
-- 🪓 DEPRECATE: Các event cũ (tạm vô hiệu để ngăn double)
-- =========================================================
RegisterServerEvent("FishSell:server:RemoveItem", function(playerId, item, count)
	-- DEPRECATED: không còn dùng (tránh trừ lặp khi rớt mạng)
	-- Giữ lại để client cũ không báo lỗi trong lúc chuyển đổi
	-- print(("[FishSell] Deprecated RemoveItem called by %d"):format(source))
end)

RegisterServerEvent("FishSell:server:RemoteItemFromBoat", function(plate, item, count)
	-- DEPRECATED
	-- print(("[FishSell] Deprecated RemoteItemFromBoat called by %d"):format(source))
end)

RegisterNetEvent("FishSell:server:GiveCash", function(playerId, amount)
	-- DEPRECATED: cộng tiền được gom vào SellSingle / SellAllOnFoot
	-- Giữ lại để chống crash; KHÔNG cộng tiền ở đây để tránh double
	-- print(("[FishSell] Deprecated GiveCash called by %d"):format(source))
end)

-- (Dev helper cũ bị xoá để tránh rác inventory)
-- Citizen.CreateThread(function()
--     exports.ox_inventory:AddItem(2, "fish_salmon", 10)
-- end)

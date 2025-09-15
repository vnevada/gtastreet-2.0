-- firescript_server.lua (optimized)

---------------------------------------
-- ESX bootstrap
---------------------------------------
local ESX = rawget(_G, "ESX")
if not ESX then
	if GetResourceState("es_extended") == "started" then
		local ok, obj = pcall(function()
			return exports["es_extended"]:getSharedObject()
		end)
		if ok and obj then
			ESX = obj
		end
	end
end
if not ESX then
	print("^1[fire_script] ESX not found. Make sure es_extended starts BEFORE fire_script.^0")
end

---------------------------------------
-- State
---------------------------------------
Fire = { active = {} } -- fireId -> { id, status, timestamp, stages = { [stage] = { coordsList } } }
local fireClusters = Config.FireClusters
local fireIdCounter = 0

-- Dedupe cho đường sync cũ (giữ tương thích nhưng không spam)
local syncedOnce = {} -- fireId -> true

---------------------------------------
-- Discord log
---------------------------------------
local function sendDiscordLog(title, message, color)
	local discordWebhook = Config.Discordlog
	if not discordWebhook or discordWebhook == "" then
		return
	end
	local embed = { { title = title, description = message, color = color or 16711680 } }
	PerformHttpRequest(
		discordWebhook,
		function() end,
		"POST",
		json.encode({ username = "FireScript Logger", embeds = embed }),
		{ ["Content-Type"] = "application/json" }
	)
end

---------------------------------------
-- Helpers
---------------------------------------
local function ensureFireState(fireId)
	Fire.active[fireId] = Fire.active[fireId]
		or {
			id = fireId,
			status = "active",
			timestamp = os.time(),
			stages = {},
		}
	return Fire.active[fireId]
end

local function isAdmin(src)
	if src == 0 then
		return true
	end -- console
	if not ESX then
		return false
	end
	local xPlayer = ESX.GetPlayerFromId(src)
	return xPlayer and xPlayer.getGroup and xPlayer.getGroup() == "admin"
end

-- Phát 1 tầng cháy ra client + cập nhật UI job (single source of truth)
local function broadcastStage(fireId, stage, coordsList)
	if not coordsList or #coordsList == 0 then
		return
	end

	-- đẩy hiệu ứng cháy xuống tất cả client
	TriggerClientEvent("firefighter:clientCreateCluster", -1, fireId, coordsList)

	-- cập nhật UI job qua firefighter_server (lấy tọa độ đầu làm địa danh)
	if stage == 1 then
		TriggerEvent("firefighter:updateFireList", coordsList[1], os.time(), stage)
	end

	-- chỉ notify tên đường khi tầng đầu
	if stage == 1 then
		TriggerClientEvent("firefighter:notifyStreetName", -1, { coords = coordsList[1], stage = stage })
	end

	print(("🔥 Fire #%d — stage %d broadcasted (%d points)"):format(fireId, stage, #coordsList))
end

-- Kết thúc hẳn 1 đám cháy (server-side)
local function finishFire(fireId, reason)
	local st = Fire.active[fireId]
	if not st then
		return
	end
	st.status = "extinguished"
	TriggerClientEvent("firefighter:fireExtinguished", -1, fireId)
	TriggerClientEvent("firefighter:remoteRemoveFire", -1, fireId)
	sendDiscordLog("✅ Fire extinguished", ("Fire #%d finished (%s)"):format(fireId, reason or "completed"), 458751)
	-- giữ lại entry để /listfires vẫn thấy trạng thái, hoặc có thể xoá:
	-- Fire.active[fireId] = nil
end

---------------------------------------
-- Commands
---------------------------------------
-- /createfire <clusterId>
RegisterCommand("createfire", function(source, args)
	if not isAdmin(source) then
		TriggerClientEvent("chat:addMessage", source, { args = { "^1❌ Bạn không có quyền dùng lệnh này" } })
		return
	end

	local clusterId = tonumber(args[1])
	local cluster = fireClusters and fireClusters[clusterId]
	if not cluster or type(cluster.fires) ~= "table" then
		TriggerClientEvent(
			"chat:addMessage",
			source,
			{ args = { "^1⚠️ Cú pháp đúng: /createfire [vị trí]" } }
		)
		return
	end

	fireIdCounter = fireIdCounter + 1
	local fireId = fireIdCounter
	local delayPerStage = Config.Timeforspread or 300000 -- fallback 5 phút

	local logMsg = ("🔥 Tạo đám cháy #%d tại khu **%s**"):format(
		fireId,
		cluster.name or ("cluster " .. tostring(clusterId))
	)
	sendDiscordLog("🔥 Đám Cháy Mới", logMsg, 16744192)

	local st = ensureFireState(fireId)

	-- Tạo từng tầng
	local function triggerStage(stage)
		local coordsList = cluster.fires[stage]
		if not coordsList then
			return
		end
		st.stages[stage] = { coordsList = coordsList }
		broadcastStage(fireId, stage, coordsList)
	end

	-- Tầng đầu ngay lập tức
	triggerStage(1)

	-- Các tầng kế tiếp theo timer
	for stage = 2, 10 do
		if cluster.fires[stage] then
			SetTimeout((stage - 1) * delayPerStage, function()
				-- đám cháy này đã kết thúc thì thôi
				local s = Fire.active[fireId]
				if not s or s.status ~= "active" then
					return
				end
				triggerStage(stage)
			end)
		end
	end
end, false)

-- /stopfire <fireId> — kết thúc nhanh 1 đám
RegisterCommand("stopfire", function(source, args)
	if not isAdmin(source) then
		TriggerClientEvent("chat:addMessage", source, { args = { "^1❌ Bạn không có quyền dùng lệnh này" } })
		return
	end
	local fireId = tonumber(args[1] or "")
	if not fireId or not Fire.active[fireId] then
		TriggerClientEvent("chat:addMessage", source, { args = { "^1⚠️ Sai ID hoặc Fire không tồn tại" } })
		return
	end
	finishFire(fireId, "manual stop")
	TriggerClientEvent("chat:addMessage", source, { args = { ("^2Đã dừng Fire #%d"):format(fireId) } })
end, false)

-- /listfires — liệt kê trạng thái
RegisterCommand("listfires", function(source)
	if not isAdmin(source) then
		TriggerClientEvent("chat:addMessage", source, { args = { "^1❌ Bạn không có quyền dùng lệnh này" } })
		return
	end
	local count = 0
	for id, st in pairs(Fire.active) do
		count = count + 1
		local stages = 0
		for _ in pairs(st.stages or {}) do
			stages = stages + 1
		end
		TriggerClientEvent("chat:addMessage", source, {
			args = { ("#%d | %s | stages=%d | t=%d"):format(id, st.status or "?", stages, st.timestamp or 0) },
		})
	end
	if count == 0 then
		TriggerClientEvent("chat:addMessage", source, { args = { "^3(Trống) Không có Fire nào" } })
	end
end, false)

---------------------------------------
-- Legacy sync (giữ tương thích – KHÔNG spam)
---------------------------------------
-- Trước đây client có bắn sự kiện này. Giờ ta dedupe theo fireId để không còn spam log.
RegisterServerEvent("firefighter:syncFireForJobUI")
AddEventHandler("firefighter:syncFireForJobUI", function(fireId, coordsList)
	if not fireId then
		return
	end
	if syncedOnce[fireId] then
		-- đã nhận 1 lần → bỏ qua các lần sau để tránh spam
		return
	end
	syncedOnce[fireId] = true

	local who = ("src:%s"):format(tostring(source))
	print(("📥 [FF Job] (legacy) sync fire #%d from %s"):format(fireId, who))

	local st = ensureFireState(fireId)
	st.status = "active"
	st.timestamp = st.timestamp or os.time()
	st.stages[1] = st.stages[1] or { coordsList = coordsList or {} }

	-- Đẩy danh sách cho UI (theo chuẩn mới – single source)
	TriggerClientEvent("firefighter:syncFireList", -1, Fire.active)
end)

---------------------------------------
-- Extinguish handlers (client → server)
---------------------------------------
-- Client báo: một flame cụ thể đã dập xong → có thể cộng điểm, v.v.
RegisterServerEvent("firefighter:extinguishFlame")
AddEventHandler("firefighter:extinguishFlame", function(fireId, flameIndex)
	-- hook nếu bạn muốn tính điểm/XP
	-- print(("Flame %d of Fire #%d is out (src:%d)"):format(tonumber(flameIndex or -1), tonumber(fireId or -1), source))
	TriggerClientEvent("firefighter:remoteRemoveFlame", -1, fireId, flameIndex)
end)

-- Client báo: toàn bộ fireId đã dập xong
RegisterServerEvent("firefighter:extinguishFire")
AddEventHandler("firefighter:extinguishFire", function(fireId)
	finishFire(fireId, "client completed")
end)

---------------------------------------
-- Auto create (nếu muốn bật random fire)
---------------------------------------
--[[ Ví dụ bật lại bằng cách gọi TriggerEvent("firefighter:autoCreateFire", <clusterId>)
Citizen.CreateThread(function()
    while true do
        Wait(Config.Randomtime or 300000)
        local max = fireClusters and #fireClusters or 0
        if max > 0 then
            local randomId = math.random(1, max)
            TriggerEvent("firefighter:autoCreateFire", randomId)
        end
    end
end)
]]

RegisterNetEvent("firefighter:autoCreateFire")
AddEventHandler("firefighter:autoCreateFire", function(clusterId)
	local cluster = fireClusters and fireClusters[clusterId]
	if not cluster then
		return
	end

	fireIdCounter = fireIdCounter + 1
	local fireId = fireIdCounter
	local delayPerStage = Config.Timeforspread or 300000

	sendDiscordLog(
		"🔥 Tự Phát Cháy",
		("🔥 [AUTO] Fire #%d tại **%s**"):format(fireId, cluster.name or ("cluster " .. tostring(clusterId))),
		16744192
	)

	local st = ensureFireState(fireId)

	local function triggerStage(stage)
		local coordsList = cluster.fires[stage]
		if not coordsList then
			return
		end
		st.stages[stage] = { coordsList = coordsList }
		broadcastStage(fireId, stage, coordsList)
	end

	triggerStage(1)
	for stage = 2, 10 do
		if cluster.fires[stage] then
			SetTimeout((stage - 1) * delayPerStage, function()
				local s = Fire.active[fireId]
				if not s or s.status ~= "active" then
					return
				end
				triggerStage(stage)
			end)
		end
	end
end)

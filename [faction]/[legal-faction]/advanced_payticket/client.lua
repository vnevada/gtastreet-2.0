local v = exports.core_function

-- ========== Helpers ==========

local function Draw3DText(coords, text)
	SetTextColour(95, 123, 153, 255)
	SetTextScale(0.4, 0.3)
	SetTextFont(8)
	SetTextDropshadow(0, 0, 0, 0, 255)
	SetTextDropShadow()
	SetTextOutline()
	SetTextCentre(true)

	BeginTextCommandDisplayText("STRING")
	AddTextComponentSubstringPlayerName(text)
	SetDrawOrigin(coords.x, coords.y, coords.z + 0.4, 0)
	EndTextCommandDisplayText(0.0, 0.0)
	ClearDrawOrigin()
end

-- format 1,234
local function formatInt(amount)
	local formatted = tostring(amount or 0)
	while true do
		local new, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", "%1,%2")
		formatted = new
		if k == 0 then
			break
		end
	end
	return formatted
end

-- ép mọi kiểu giá trị về SỐ: "100", "$100", "100 VNĐ", 100, nil -> 100
local function toAmount(v)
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
	return math.floor(tonumber(digits) or 0)
end

-- JSON decode an toàn -> table (hoặc {})
local function safeDecode(s)
	if type(s) ~= "string" then
		return {}
	end
	local ok, obj = pcall(json.decode, s)
	if not ok or type(obj) ~= "table" then
		return {}
	end
	return obj
end

-- ========== World anchor & ox_target ==========

-- Chỉ DÙNG 1 biến coords (tránh trùng lặp)
local coords = vector3(450.18, -975.92, 30.66)
local ticketPair = { dotId = nil, zoneId = nil }

local function cleanupTicketPair()
	if ticketPair.dotId then
		pcall(function()
			exports.ox_target:RemoveIndicatorDot(ticketPair.dotId)
		end)
		ticketPair.dotId = nil
	end
	if ticketPair.zoneId then
		pcall(function()
			exports.ox_target:removeZone(ticketPair.zoneId)
		end)
		ticketPair.zoneId = nil
	end
end

local function makeStableId(prefix, v3)
	return (("%s_%.2f_%.2f_%.2f"):format(prefix, v3.x, v3.y, v3.z)):gsub("%-", "_")
end

-- Mở UI khi tương tác
local function OpenTicketCheck()
	CheckTicket("citizen")
end

CreateThread(function()
	Wait(500) -- đợi ox_target/exports sẵn sàng
	cleanupTicketPair()

	local idBase = makeStableId("ticket_check", coords)

	-- DOT hiển thị
	pcall(function()
		exports.ox_target:RemoveIndicatorDot(idBase)
	end)
	exports.ox_target:AddIndicatorDot(idBase, coords, {
		distance = 3.0,
		zOffset = 0.55,
	})
	ticketPair.dotId = idBase

	-- Vùng tương tác
	ticketPair.zoneId = exports.ox_target:addSphereZone({
		coords = coords,
		radius = 2.2,
		debug = false,
		drawSprite = false,
		showRadius = false,
		zOffset = 0.55,
		options = {
			{
				name = idBase .. ":open",
				icon = "fa-solid fa-ticket",
				label = "Bấm để kiểm tra Ticket",
				distance = 2.8,
				onSelect = function()
					OpenTicketCheck()
				end,
			},
		},
	})
end)

AddEventHandler("onResourceStop", function(res)
	if res ~= GetCurrentResourceName() then
		return
	end
	cleanupTicketPair()
end)

-- ========== NUI handlers ==========

RegisterNuiCallback("close-menu", function(data, cb)
	SetNuiFocus(false, false)
	SendNUIMessage({
		display = false,
		clear = true,
	})
	cb("ok")
end)

RegisterNuiCallback("ticket-view", function(data, cb)
	TriggerEvent("AdvancedTicket:client:ViewTicket", data.id)
	cb("ok")
end)

RegisterNuiCallback("ticket-check", function(data, cb)
	CheckTicket(data.type)
	cb("ok")
end)

RegisterNuiCallback("ticket-pay", function(data, cb)
	local playerId = GetPlayerServerId(PlayerId())
	local payAmount = toAmount(data.price)

	if exports.ox_inventory:GetItemCount("money") < payAmount then
		return v:SendErrorMessage(
			playerId,
			("Bạn ~r~không có đủ $%s~w~ để thanh toán vé phạt."):format(formatInt(payAmount))
		)
	end

	ESX.TriggerServerCallback("PayTicket:server:RemoveTicket", function(ok)
		if ok then
			v:SendClientMessage(
				playerId,
				91,
				146,
				163,
				("[Ticket]~s~ Bạn ~g~đã thanh toán~w~ Ticket ~s~#%s~w~."):format(data.id)
			)

			local content = ("**%s** đã thanh toán **Ticket %s** với chi phí là **$%s**"):format(
				LocalPlayer.state.playerName,
				data.id,
				formatInt(payAmount)
			)
			TriggerServerEvent(
				"AdminLog:server:TicketLogs",
				16768589,
				("%s - Thanh toán vé phạt"):format(LocalPlayer.state.playerName),
				content
			)

			SendNUIMessage({ clear = true })
			CheckTicket(data.type)
		end
	end, data.id, payAmount)
	cb("ok")
end)

-- ========== Core: CheckTicket (Citizen / Vehicle) ==========

function CheckTicket(kind)
	local playerId = GetPlayerServerId(PlayerId())

	if kind == "citizen" then
		ESX.TriggerServerCallback("PayTicket:server:CitizenTicket", function(rows)
			if not rows then
				return
			end

			-- mở UI & nav
			SendNUIMessage({ display = true, type = "citizen", nav = true })
			SetNuiFocus(true, true)

			print(("[PAYTICKET][CLIENT] Citizen rows: %s"):format(tostring(#rows)))

			for i = 1, #rows do
				local v = rows[i]
				local data = safeDecode(v.data) -- JSON phẳng từ server
				local priceNum = toAmount(data.price)

				SendNUIMessage({
					display = true,
					type = "citizen",
					nav = false,
					ticketId = v.id,
					officer = data.officer or data.police or data.creator or "Unknown",
					badgenum = data.badgenum or data.badge or "",
					time = data.attime or data.time or data.created or "",
					price = priceNum, -- số
					realPrice = formatInt(priceNum), -- "1,234"
				})
			end
		end, playerId)
	elseif kind == "vehicle" then
		ESX.TriggerServerCallback("PayTicket:server:VehicleTicket", function(rows)
			if not rows then
				return
			end

			-- mở UI & nav
			SendNUIMessage({ display = true, type = "vehicle", nav = true })
			SetNuiFocus(true, true)

			print(("[PAYTICKET][CLIENT] Vehicle rows: %s"):format(tostring(#rows)))

			for i = 1, #rows do
				local v = rows[i]
				-- Server đã trả v.data là chuỗi JSON **có field data** cho vehicle
				local wrapper = safeDecode(v.data)
				local data = (type(wrapper.data) == "table") and wrapper.data or wrapper
				local priceNum = toAmount(data.price)

				SendNUIMessage({
					display = true,
					type = "vehicle",
					nav = false,

					ticketId = v.id,
					plate = v.identifier or v.plate or "",
					officer = data.officer or data.police or data.creator or "Unknown",
					badgenum = data.badgenum or data.badge or "",
					time = data.attime or data.time or data.created or "",
					price = priceNum, -- số
					realPrice = formatInt(priceNum), -- "1,234"
				})
			end
		end, playerId)
	end
end

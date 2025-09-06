local targetId
local uiOpen = false
local lastBuy = 0
local RES_NAME = GetCurrentResourceName()

-- Reset NUI khi resource start / player spawn
CreateThread(function()
	-- bảo đảm NUI luôn tắt khi mới vào
	SetNuiFocus(false, false)
	SendNUIMessage({ action = "forceClose" })
end)

AddEventHandler("onResourceStart", function(res)
	if res == RES_NAME then
		SetNuiFocus(false, false)
		SendNUIMessage({ action = "forceClose" })
		print("[tom_foodstall] NUI reset on resource start")
	end
end)

-- ==== TẠO OX_TARGET ZONE ====
CreateThread(function()
	while not NetworkIsSessionStarted() do
		Wait(0)
	end

	targetId = exports.ox_target:addSphereZone({
		coords = Config.StallCoords,
		radius = Config.StallRadius,
		debug = false,
		drawSprite = false,
		options = {
			{
				name = "tom_foodstall:open",
				icon = "fa-solid fa-burger",
				label = Config.TextPrompt,
				distance = 2.5,
				onSelect = function()
					TriggerServerEvent("maico_store:tryOpen")
				end,
			},
		},
	})
end)

-- ==== UI ====
function OpenStallUI()
	if uiOpen then
		return
	end
	uiOpen = true

	SetNuiFocus(true, true)
	SendNUIMessage({
		action = "open",
		items = Config.Items,
		maxQty = Config.MaxQtyPerPurchase or 20,
	})
end

RegisterNUICallback("close", function(_, cb)
	uiOpen = false
	SetNuiFocus(false, false)
	cb(1)
end)

RegisterNUICallback("buy", function(data, cb)
	local now = GetGameTimer()
	if (now - lastBuy) < Config.PurchaseCooldown then
		cb({ ok = false, msg = "Bạn thao tác quá nhanh, vui lòng chờ..." })
		return
	end
	lastBuy = now

	local item = tostring(data.name or "")
	local qty = tonumber(data.qty) or 1
	if qty < 1 then
		qty = 1
	end

	TriggerServerEvent("tom_foodstall:buy", item, qty)
	cb({ ok = true })
end)

-- Thông báo kết quả trả về từ server (tuỳ bạn muốn show ở đâu)
RegisterNetEvent("tom_foodstall:notify", function(msg, typ)
	typ = typ or "info"
	-- Nếu bạn có lib.notify:
	if lib and lib.notify then
		lib.notify({ title = "Stall", description = msg, type = typ })
	else
		-- fallback
		BeginTextCommandThefeedPost("STRING")
		AddTextComponentSubstringPlayerName(("[Stall] %s"):format(msg))
		EndTextCommandThefeedPostTicker(false, false)
	end
end)

RegisterNetEvent("maico_store:openUI", function()
	OpenStallUI()
end)

-- Mở bằng lệnh (debug tuỳ chọn)
-- RegisterCommand("foodstall", function()
-- 	OpenStallUI()
-- end)

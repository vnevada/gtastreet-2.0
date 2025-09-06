local isOpen = false

RegisterCommand("lspd_tickets", function()
	if isOpen then
		return
	end
	local res = lib.callback.await("lspd:getTickets", false) -- tên phải TRÙNG 100%
	if not res or res.error then
		lib.notify({ title = "LSPD", description = "Bạn không có quyền.", type = "error" })
		return
	end
	isOpen = true
	SetNuiFocus(true, true)
	SendNUIMessage({ action = "open", payload = res.tickets or {} })
end, false)

RegisterNUICallback("close", function(_, cb)
	isOpen = false
	SetNuiFocus(false, false)
	cb(true)
end)

RegisterNUICallback("wanted", function(data, cb)
	local id = tonumber(data.id)
	if not id then
		cb(false)
		return
	end
	TriggerServerEvent("lspd:wantedTicket", id)
	cb(true)
end)

RegisterNUICallback("unwanted", function(data, cb)
	local id = tonumber(data.id)
	if not id then
		cb(false)
		return
	end
	TriggerServerEvent("lspd:unwantedTicket", id)
	cb(true)
end)

-- NUI -> server: lấy danh sách users
RegisterNUICallback("pd_get_people", function(data, cb)
	local res = lib.callback.await("lspd:getPeople", false, data)
	cb(res or { people = {}, total = 0, page = 1, pageSize = 25 })
end)

-- NUI -> server: set wanted 0/1
RegisterNUICallback("pd_set_wanted", function(data, cb)
	local res = lib.callback.await("lspd:setWanted", false, { identifier = data.identifier, wanted = data.wanted })
	cb(res or { ok = false })
end)

RegisterKeyMapping("lspd_tickets", "LSPD Ticket Dashboard", "keyboard", "F7")

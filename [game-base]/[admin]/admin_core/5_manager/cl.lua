local v = exports.core_function
-- local Items = require 'ox_inventory.data.items'


TriggerEvent("chat:addSuggestion", "/makeadmin", "Lệnh dùng để set Admin Level cho người chơi.", {
	{ name = "playerId", help = "Vui lòng nhập ID của người chơi đang trực tuyến." },
	{ name = "Admin Level", help = "Vui lòng nhập Level của Admin (1-5)" },
})



RegisterCommand('giveitemmeta', function(_, args)
    -- 1. Setup variables
    local playerId = GetPlayerServerId(PlayerId())
    local targetId = tonumber(args[1])
    local item = args[2]
    local count = tonumber(args[3]) 

    -- 2. Validate Access (Client-side check is visual only; Server MUST also check)
    -- Assuming 'v' is your global core object. If it's undefined, this will crash.
    if v and v.GetPlayerAdmin and v:GetPlayerAdmin() < 5 then
        if v.noAccess then return v:noAccess(5) end
        return print("Access Denied")
    end

    -- 3. Validate Arguments
    -- We enforce 'count' to ensure the JSON starts at the 4th argument.
    if not targetId or not item or not count then
        print("^1[Usage]^7 /giveitemmeta <id> <item> <count> <json_metadata>")
        -- Example: /giveitemmeta 1 phone 1 {"lbPhoneNumber":"123"}
        return
    end

    if v and v.GetPlayerOnline and not v:GetPlayerOnline(targetId) then
        return v:SendClientMessage(
            playerId, 255, 255, 255,
            "~r~Warning~w~: Player ~r~not found~w~."
        )
    end

    -- 4. The Magic Fix: Rebuild the JSON string
    -- This takes every argument from #4 onwards and joins them with a space.
    -- This allows you to type spaces in your JSON without it breaking!
    local rawMetadata = table.concat(args, ' ', 4)

    -- 5. Send to Server
    if rawMetadata == "" then rawMetadata = "{}" end -- Handle empty metadata safely
    TriggerServerEvent('admin_core:giveItemWithMetadata', targetId, item, count, rawMetadata)
end)


RegisterCommand("makeadmin", function(source, args)
	local playerId = GetPlayerServerId(PlayerId())
	local targetId = tonumber(args[1])
	local adminLevel = tonumber(args[2])

	if v:GetPlayerAdmin() < 5 then
		return v:noAccess(5)
	end
	if not v:GetPlayerOnline(targetId) then
		return v:SendClientMessage(
			playerId,
			255,
			255,
			255,
			"~r~Warning~w~: Người chơi ~r~không tồn tại~w~, vui lòng kiểm tra lại."
		)
	end
	if type(adminLevel) ~= "number" then
		return v:SendClientMessage(
			playerId,
			255,
			255,
			255,
			"~r~Warning~w~: ~r~Admin Level~w~ không hợp lệ, vui lòng kiểm tra lại."
		)
	end
	if adminLevel > 5 or adminLevel < 0 then
		return v:SendClientMessage(playerId, 255, 255, 255, "~r~Warning~w~: Admin Level chỉ ~r~từ 1 đến 5~w~.")
	end

	ESX.TriggerServerCallback("AdminCore:server:MakeAdmin", function(callback)
		if callback then
			v:SendClientMessage(
				targetId,
				255,
				255,
				255,
				("~b~Admin Level~s~: Bạn đã được set thành ~b~Admin Level %s~s~ bởi ~b~%s~s~."):format(
					adminLevel,
					callback.playerName
				)
			)
			v:SendClientMessage(
				targetId,
				255,
				255,
				255,
				("~b~Admin Level~s~: Bạn đã set ~b~%s~s~ thành ~b~Admin Level %s~s~."):format(
					callback.targetName,
					adminLevel
				)
			)
		end
	end, targetId, adminLevel)
end)

TriggerEvent("chat:addSuggestion", "/makefaction", "Lệnh dùng để set Faction cho người chơi.", {
	{ name = "playerId", help = "Vui lòng nhập ID của người chơi đang trực tuyến." },
})

RegisterCommand('sitem', function(source, args)

	local playerId = GetPlayerServerId(PlayerId())
	if v:GetPlayerAdmin() < 1 then
		return v:noAccess(1)
	end

    if not args[1] then
        return print("Usage: /sitem [nameOrLabel]")
    end

    local query = args[1]:lower()
    for key, item in pairs(Items) do
        local label = item.label or key
        if key:lower() == query or label:lower() == query then
            print(("Found: key=%s, label=%s, weight=%s"):format(
                key, label, item.weight or "N/A"
            ))
            return
        end
    end

    print("Item not found in table")
end)


RegisterCommand("tax", function(source, args)

    local playerId = GetPlayerServerId(PlayerId())
	if v:GetPlayerAdmin() < 1 then
		return v:noAccess(1)
	end

    local src      = source
    local targetId = tonumber(args[1])
    local amount   = tonumber(args[2])
    local reason   = table.concat(args, " ", 3)

    if not targetId or not amount then
        return v:SendClientMessage(
			playerId,
			255,
			255,
			255,
			"Sử dụng: ~r~/tax ~w~[playerid] [amount] [reason]")
    end

	TriggerServerEvent("AdminCore:server:GiveTax", targetId, amount, reason, false)
end)



RegisterCommand("aduty", function(source, args)
	local playerId = GetPlayerServerId(PlayerId())
	if v:GetPlayerAdmin() < 1 then
		return v:noAccess(1)
	end

	local message = table.concat(args, " ")

	if LocalPlayer.state.AdminOnDuty == nil then
		if string.len(tostring(table.concat(args, " "))) == 0 then
			return v:SendClientMessage(
				playerId,
				255,
				255,
				255,
				"Sử dụng: ~r~/aduty [Admin Name]~w~ - Để On Duty với tên Admin của bạn."
			)
		end

		LocalPlayer.state:set("AdminOnDuty", message, false)
		v:SendClientMessage(
			playerId,
			69,
			100,
			168,
			"[Admin Duty]~s~ Bạn đã ~g~bật~s~ Duty, bây giờ bạn không nên tham gia IC."
		)
		TriggerServerEvent("AdminCore:server:AdminDuty", playerId, message, true)
	else
		LocalPlayer.state:set("AdminOnDuty", nil, false)
		v:SendClientMessage(
			playerId,
			69,
			100,
			168,
			"[Admin Duty]~s~ Bạn đã ~r~tắt~s~ Duty, bây giờ bạn có thể tham gia IC."
		)
		TriggerServerEvent("AdminCore:server:AdminDuty", playerId, message, false)
	end
end)

Citizen.CreateThread(function()
	while true do
		local Sleep = 10000
		for i, v in pairs(ESX.Game.GetPlayers()) do
			Sleep = 1000
			local coords = GetEntityCoords(GetPlayerPed(v))
			local playerCoords = GetEntityCoords(PlayerPedId())

			if #(coords - playerCoords) < 10 then
				if Player(GetPlayerServerId(v)).state.AdminOnDuty and not Player(GetPlayerServerId(v)).state.Flying then
					coords = GetOffsetFromEntityInWorldCoords(
						GetPlayerPed(GetPlayerFromServerId(GetPlayerServerId(v))),
						0.0,
						0.0,
						1.05
					)
					Draw3DText(coords, 58, 78, 105, ("%s"):format(Player(GetPlayerServerId(v)).state.AdminOnDuty))
					Sleep = 1
				end
			end
		end
		Citizen.Wait(Sleep)
	end
end)

RegisterCommand("makefaction", function(_, args)
	local targetId = tonumber(args[1])
	local playerId = GetPlayerServerId(PlayerId())

	if not targetId then
		return print("⚠️ Bạn cần nhập ID người chơi.")
	end

	if v:GetPlayerAdmin() < 5 then
		return v:noAccess(5)
	end

	if not v:GetPlayerOnline(targetId) then
		return v:SendClientMessage(playerId, 255, 255, 255, "~r~Người chơi không tồn tại.")
	end

	if not LocalPlayer.state.AdminOnDuty then
		return v:SendErrorMessage(playerId, "Bạn cần bật Duty trước.")
	end

	TriggerServerEvent("admin:makefaction:getFactions", targetId)
end)

-- Lệnh /getvector3
RegisterCommand("getvector3", function()
	local ped = PlayerPedId()
	local coords = GetEntityCoords(ped)
	-- In ra dạng vector3(x, y, z)
	local msg = ("vector3(%.2f, %.2f, %.2f)"):format(coords.x, coords.y, coords.z)
	if v:GetPlayerAdmin() < 5 then
		return v:noAccess(5)
	end
	print(msg)
	TriggerEvent("chat:addMessage", {
		color = { 0, 255, 0 },
		args = { "[Vector3]", msg },
	})
end, false)

-- Lệnh /getvector4
RegisterCommand("getvector4", function()
	local ped = PlayerPedId()
	local coords = GetEntityCoords(ped)
	local heading = GetEntityHeading(ped)
	-- In ra dạng vector4(x, y, z, h)
	local msg = ("vector4(%.2f, %.2f, %.2f, %.2f)"):format(coords.x, coords.y, coords.z, heading)
	if v:GetPlayerAdmin() < 5 then
		return v:noAccess(5)
	end
	print(msg)
	TriggerEvent("chat:addMessage", {
		color = { 0, 200, 255 },
		args = { "[Vector4]", msg },
	})
end, false)

RegisterNetEvent("admin:makefaction:showFactionMenu", function(factions, targetId)
	local options = {}
	for _, faction in pairs(factions) do
		table.insert(options, {
			title = faction.name .. " (" .. faction.type .. ")",
			description = "ID: " .. faction.id,
			icon = "users",
			onSelect = function()
				TriggerServerEvent("admin:makefaction:assignFaction", targetId, faction)
			end,
		})
	end

	lib.registerContext({
		id = "makefaction_menu",
		title = "Chọn Faction cho người chơi",
		options = options,
	})

	lib.showContext("makefaction_menu")
end)

function SelectFaction(playerId, targetId)
	local FactionData = exports.faction_panel.ExportFactionData()
	local elements = {
		head = { "", "SELECT FACTION - EDIT", "" },
		rows = {},
	}
	table.insert(elements.rows, {
		data = {},
		cols = {
			"Tag & Type",
			"Faction Name",
			"",
		},
	})
	--------------- Government ---------------
	for i = 1, #FactionData do
		if FactionData[i].type == "gov" then
			local type = "Government"
			table.insert(elements.rows, {
				data = { type = "gov", tag = FactionData[i].tag },
				cols = {
					FactionData[i].tag .. " / " .. type,
					FactionData[i].name,
					"{{Chọn|button_select}}",
				},
			})
		end
	end
	--------------- Company ---------------
	table.insert(elements.rows, {
		data = {},
		cols = {
			"",
			"",
			"",
		},
	})
	for i = 1, #FactionData do
		if FactionData[i].type == "company" then
			local type = "Company"
			table.insert(elements.rows, {
				data = { type = "company", tag = FactionData[i].tag },
				cols = {
					FactionData[i].tag .. " / " .. type,
					FactionData[i].name,
					"{{Chọn|button_select}}",
				},
			})
		end
	end
	--------------- Gang ---------------
	table.insert(elements.rows, {
		data = {},
		cols = {
			"",
			"",
			"",
		},
	})
	for i = 1, #FactionData do
		if FactionData[i].type == "gang" then
			local type = "Gang"
			table.insert(elements.rows, {
				data = { type = "gang", tag = FactionData[i].tag },
				cols = {
					FactionData[i].tag .. " / " .. type,
					FactionData[i].name,
					"{{Chọn|button_select}}",
				},
			})
		end
	end
	ESX.UI.Menu.Open("list", GetCurrentResourceName(), "AdminCore_MakeFaction", elements, function(data, menu)
		if data.value == "button_select" then
			ESX.TriggerServerCallback("AdminCore:server:MakeFaction", function(callback)
				if callback then
					v:SendClientMessage(
						targetId,
						255,
						255,
						255,
						("~b~Faction Invited~s~: Bạn đã được set vào Faction ~b~%s~s~ bởi ~b~%s~s~."):format(
							data.data.tag,
							callback.playerName
						)
					)
					v:SendClientMessage(
						targetId,
						255,
						255,
						255,
						("~b~Faction Invited~s~: Bạn đã set ~b~%s~s~ vào Faction ~b~%s~s~."):format(
							callback.targetName,
							data.data.tag
						)
					)
					menu.close()
				end
			end, targetId, data.data.tag, data.data.type)
		end
	end, function(data, menu)
		menu.close()
	end)
end

function Draw3DText(coords, r, g, b, text)
	SetTextColour(r, g, b, 255)
	SetTextScale(0.28, 0.28)
	SetTextFont(0)
	SetTextDropshadow(0, 0, 0, 0, 255)
	SetTextDropShadow()
	SetTextOutline()
	SetTextCentre(true)

	BeginTextCommandDisplayText("STRING")
	AddTextComponentSubstringPlayerName(text)
	SetDrawOrigin(coords.x, coords.y, coords.z - 0.07, 0)
	EndTextCommandDisplayText(0.0, 0.0)
	ClearDrawOrigin()
end

local showId = false

RegisterCommand("ashowid", function(source, args)
	local playerId = GetPlayerServerId(PlayerId())
	if v:GetPlayerAdmin() < 5 then
		return v:noAccess(5)
	end
	-- if not LocalPlayer.state.AdminOnDuty then return v:SendErrorMessage(playerId, 'Bạn ~r~cần phải bật Duty~w~ của Admin trước khi thực hiện lệnh này.') end

	showId = not showId
end)

Citizen.CreateThread(function()
	while true do
		local Sleep = 10000
		if LocalPlayer.state.AdminRank and LocalPlayer.state.AdminRank > 0 then
			Sleep = 5000
			if showId then
				for i, v in pairs(ESX.Game.GetPlayers()) do
					local coords = GetEntityCoords(GetPlayerPed(v))
					local playerCoords = GetEntityCoords(PlayerPedId())

					if #(coords - playerCoords) < 10 then
						if GetPlayerServerId(v) ~= GetPlayerServerId(PlayerId()) then
							coords = GetOffsetFromEntityInWorldCoords(GetPlayerPed(v), 0.0, 0.0, 1.05)
							Draw3DText(
								coords,
								255,
								255,
								255,
								("%s (%s) HP %s"):format(
									Player(GetPlayerServerId(v)).state.playerName,
									GetPlayerServerId(v),
									GetEntityHealth(GetPlayerPed(v))
								)
							)
							Sleep = 5
						end
					end
				end
			end
		end
		Citizen.Wait(Sleep)
	end
end)

RegisterCommand("pos", function(source, args)
	local playerId = GetPlayerServerId(PlayerId())
	if v:GetPlayerAdmin() < 5 then
		return v:noAccess(5)
	end
	if string.len(tostring(table.concat(args, " "))) == 0 then
		return v:SendClientMessage(
			playerId,
			255,
			255,
			255,
			"Sử dụng: ~r~/pos [note]~w~ - Ví dụ: /pos savepos, /pos luuvitri."
		)
	end

	local pos, heading = GetEntityCoords(PlayerPedId()), GetEntityHeading(PlayerPedId())

	local coords = ("[%s] %s - Coords: %.3f, %.3f, %.3f - Heading: %.3f"):format(
		tostring(args[1]),
		pos,
		pos.x,
		pos.y,
		pos.z,
		heading
	)
	v:SendClientMessage(playerId, 255, 255, 255, coords)
	TriggerServerEvent("AdminCore:server:ExportsCoords", pos, heading, tostring(args[1]))
end)

RegisterCommand("bringcar", function(source, args)
	local playerId = GetPlayerServerId(PlayerId())
	if v:GetPlayerAdmin() < 5 then
		return v:noAccess(5)
	end
	if string.len(tostring(table.concat(args, " "))) == 0 then
		return v:SendClientMessage(
			playerId,
			255,
			255,
			255,
			"Sử dụng: ~r~/bringcar [plate]~w~ - Để dịch chuyển phương tiện đến vị trí của bạn."
		)
	end

	local pos = GetEntityCoords(PlayerPedId())
	local plate = tostring(args[1])
	local response = lib.callback.await("AdminCore:server:BringCar", source, plate)

	if response then
		SetEntityCoords(PlayerPedId(), response.x, response.y, response.z)
		local vehicle = ESX.Game.GetVehicles()
		for i = 1, #vehicle do
			if string.match(GetVehicleNumberPlateText(vehicle[i]), plate) then
				SetEntityCoords(vehicle[i], pos.x, pos.y, pos.z)
				SetEntityCoords(PlayerPedId(), pos.x, pos.y, pos.z)
				break
			end
		end
	else
		v:SendErrorMessage(playerId, "~r~Không thể được xác định~w~ phương tiện trong máy chủ.")
	end
end)

RegisterCommand('registersociety', function(source, args)
    local src = source
	local playerId = GetPlayerServerId(PlayerId())

	if v:GetPlayerAdmin() < 5 then
		return v:noAccess(5)
	end

    local j = args[1]
    local s = args[2]

    if not j or not s then
        return v:SendClientMessage(
			playerId,
			255,
			255,
			255,
			'Sử dụng: ~r~/registersociety ~w~<job> <society>')
    end

	TriggerServerEvent('AdminCore:server:CreateSociety', playerId, j, s)
end)

RegisterCommand('admin:society:addmoney', function(source, args)
	local src = source
	local playerId = GetPlayerServerId(PlayerId())

	if v:GetPlayerAdmin() < 5 then
		return v:noAccess(5)
	end

    local society = args[1]
    local amount = args[2]

    if not amount or not society then
        return v:SendClientMessage(
			playerId,
			255,
			255,
			255,
			'Sử dụng: ~r~/admin:society:addmoney ~w~<society> <amount>')
    end

	

	-- TriggerServerEvent('esx_society:depositMoney', society, amount)
	TriggerServerEvent('AdminCore:server:Society:addMoney', playerId, society ,amount)
end)



RegisterCommand('admin:bossmenu', function()
	local src = source
	local playerId = GetPlayerServerId(PlayerId())

	if v:GetPlayerAdmin() < 5 then
		return v:noAccess(5)
	end
    
	TriggerServerEvent('admin_core:checkBossMenuPermission')
end)

RegisterNetEvent('admin_core:openBossMenuCallback')
AddEventHandler('admin_core:openBossMenuCallback', function(canOpen, society)
	print(canOpen, society)
    if not canOpen or not society then return end

    TriggerEvent('esx_society:openBossMenu', society, function()
        ESX.CloseContext()
    end, { wash = false })
end)


RegisterCommand("gotocar", function(source, args)
	local playerId = GetPlayerServerId(PlayerId())
	if v:GetPlayerAdmin() < 5 then
		return v:noAccess(5)
	end
	if string.len(tostring(table.concat(args, " "))) == 0 then
		return v:SendClientMessage(
			playerId,
			255,
			255,
			255,
			"Sử dụng: ~r~/gotocar [plate]~w~ - Để dịch chuyển đến phương tiện chỉ định."
		)
	end

	local plate = tostring(args[1])

	local response = lib.callback.await("AdminCore:server:GotoCar", source, plate)
	if response then
		SetEntityCoords(PlayerPedId(), response.x, response.y, response.z)
	else
		v:SendErrorMessage(playerId, "~r~Không thể được xác định~w~ phương tiện trong máy chủ.")
	end
end)

RegisterCommand("fixcar", function(source, args)
	local playerId = GetPlayerServerId(PlayerId())
	if v:GetPlayerAdmin() < 5 then
		return v:noAccess(5)
	end
	if string.len(tostring(table.concat(args, " "))) == 0 then
		return v:SendClientMessage(
			playerId,
			255,
			255,
			255,
			"Sử dụng: ~r~/fixcar [plate]~w~ - Để sửa phương tiện theo biển số xe."
		)
	end

	local pos = GetEntityCoords(PlayerPedId())
	local plate = tostring(args[1])
	local response = lib.callback.await("AdminCore:server:BringCar", source, plate)

	if response then
		SetEntityCoords(PlayerPedId(), response.x, response.y, response.z)
		local vehicle = ESX.Game.GetVehicles()
		for i = 1, #vehicle do
			if string.match(GetVehicleNumberPlateText(vehicle[i]), plate) then
				SetEntityCoords(PlayerPedId(), pos.x, pos.y, pos.z - 1.0)
				SetVehicleUndriveable(vehicle[i], false)
				SetVehicleFixed(vehicle[i])
				healthBodyLast = 1000.0
				healthEngineLast = 1000.0
				healthPetrolTankLast = 1000.0
				SetVehicleEngineOn(vehicle[i], true, false)
				break
			end
		end
	else
		v:SendErrorMessage(playerId, "~r~Không thể được xác định~w~ phương tiện trong máy chủ.")
	end
end)

RegisterCommand("hoisinh", function(source, args)
    local targetId = tonumber(args[1])

    if v:GetPlayerAdmin() < 5 then
        return v:noAccess(5)
    end

	local dataToSend = { revive = true, targetServerId = targetId }
	print(targetId)

    if GetConvar("fiveguard_enable", "true") == "true" then
        exports["fiveguard"]:ExecuteServerEvent("AdminCore:server:RevivePlayer", targetId)
		TriggerServerEvent('ars_ambulancejob:admin:healPlayer', dataToSend)
		TriggerServerEvent('s4-realisticdisease:fastTreatPlayer', targetId)
		
    else
        TriggerServerEvent("AdminCore:server:RevivePlayer", targetId)
		TriggerServerEvent('ars_ambulancejob:admin:healPlayer', dataToSend)
		TriggerServerEvent('s4-realisticdisease:fastTreatPlayer', targetId)
    end
end)


RegisterCommand("vfix", function(source, args)
	local playerId = GetPlayerServerId(PlayerId())
	local targetId = tonumber(args[1])

	if v:GetPlayerAdmin() < 5 then
		return v:noAccess(5)
	end

	print(targetId)

	if targetId == nil then
		targetId = playerId
	end

	if GetConvar("fiveguard_enable", "true") == "true" then
		exports["fiveguard"]:ExecuteServerEvent("AdminCore:server:FixVehicle", targetId)
	else
		TriggerServerEvent("AdminCore:server:FixVehicle", targetId)
	end
end)

RegisterCommand("acardel", function(source, args)
	local distance = tonumber(args[1])

	if v:GetPlayerAdmin() < 5 then
		return v:noAccess(5)
	end

	if GetConvar("fiveguard_enable", "true") == "true" then
		exports["fiveguard"]:ExecuteServerEvent(
			"AdminCore:server:RemoveVehicleFromDistance",
			PlayerPedId(),
			distance or 5.0
		)
	else
		TriggerServerEvent("AdminCore:server:RemoveVehicleFromDistance", PlayerPedId(), distance or 5.0)
	end
end)

RegisterCommand("cdump", function(source, args)
	local playerId = GetPlayerServerId(PlayerId())
	local targetId = tonumber(args[1])

	if v:GetPlayerAdmin() < 5 then
		return v:noAccess(5)
	end

	local playerDummy = ClonePed(PlayerPedId(), true, true, true)
	local pos = GetEntityCoords(PlayerPedId())
	SetEntityCoords(playerDummy, pos.x, pos.y, pos.z)
end)

RegisterCommand("toggleverify", function(source, args)
	local firstname = args[1]
	local lastname = args[2]

	if v:GetPlayerAdmin() < 5 and v:GetPlayerModerator() < 2 then
		return v:noAccess(5)
	end

	if string.len(table.concat(args, " ")) == 0 then
		return v:SendClientMessage(
			GetPlayerServerId(PlayerId()),
			255,
			255,
			255,
			"Sử dụng: ~r~/toggleverify [firstname] [lastname]~w~ - Tắt V:Verify của người chơi."
		)
	end

	local res = lib.callback.await("AdminCore:server:ToggleVerified", source, firstname, lastname)

	if json.encode(res) ~= "[]" then
		v:Notify(GetPlayerServerId(PlayerId()), 6000, res.type, res.title, res.content or "")
	end
end)

RegisterCommand("c", function(source, args)
	local playerId = GetPlayerServerId(PlayerId())
	if string.len(tostring(table.concat(args, " "))) == 0 then
		return v:SendClientMessage(
			playerId,
			255,
			255,
			255,
			"Sử dụng: ~r~/c [nội dung]~w~ - Dùng để trò chuyện nội dung OOC với toàn STAFF."
		)
	end
	ExecuteCommand(("staff %s"):format(table.concat(args, " ")))
end)

RegisterCommand("staff", function(source, args)
	local playerId = GetPlayerServerId(PlayerId())

	if v:GetPlayerAdmin() < 1 and v:GetPlayerModerator() < 1 then
		return v:Notify(
			playerId,
			6000,
			"error",
			"Không có quyền hạn",
			"Bạn không có quyền để sử dụng lệnh này."
		)
	end

	if string.len(tostring(table.concat(args, " "))) == 0 then
		return v:SendClientMessage(
			playerId,
			255,
			255,
			255,
			"Sử dụng: ~r~/staff [nội dung]~w~ - Dùng để trò chuyện nội dung OOC với toàn STAFF."
		)
	end

	TriggerServerEvent("AdminCore:server:SendSTAFFMessage", playerId, table.concat(args, " "))
end)

RegisterNetEvent("AdminCore:client:SendSTAFFMessage", function(message)
	v:SendClientMessage(GetPlayerServerId(PlayerId()), 51, 204, 255, message)
end)

function AccessCode()
	local playerId = GetPlayerServerId(PlayerId())
	local input = lib.inputDialog("Mã bảo mật", {
		{ type = "input", password = true, label = "Access Code?" },
	})
	if not input then
		return
	end
	local response = lib.callback.await("AdminCore:server:CheckAccessCode", source, input[1])

	if not response then
		return v:Notify(
			playerId,
			6000,
			"error",
			"Access Code không hợp lệ",
			"Hệ thông đã gửi thông báo đến Nevada."
		)
	end

	if response[1].status == 1 then
		return v:Notify(
			playerId,
			6000,
			"error",
			"Access Code đã được sử dụng",
			"Hệ thông đã gửi thông báo đến Nevada."
		)
	end

	return response, input[1]
end

RegisterCommand("createveh", function(source, args)
	local playerId = GetPlayerServerId(PlayerId())
	local targetId = tonumber(args[1])

	if v:GetPlayerAdmin() < 5 then
		return v:noAccess(5)
	end

	-- local response, code = AccessCode()

	-- if response then
	local input = lib.inputDialog("Create Your Vehicle", {
		{
			type = "input",
			label = "Firstname",
			description = "Firstname của nhân vật sẽ sở hữu phương tiện",
			required = true,
			min = 1,
			max = 16,
		},
		{
			type = "input",
			label = "Lastname",
			description = "Lastname của nhân vật sẽ sở hữu phương tiện",
			required = true,
			min = 1,
			max = 16,
		},
		{
			type = "input",
			label = "Phương tiện",
			description = "Tên model như: s14, skyline, mustang65, sultan, etc...",
			required = true,
			icon = "car",
		},
	})

	if not input then
		return
	end

	if GetVehicleModelValue(GetHashKey(input[3])) == 0 then
		return v:Notify(
			playerId,
			6000,
			"error",
			"Model không hợp lệ",
			"Tên phương tiện không có trong dữ liệu máy chủ, hãy kiểm tra lại tên hoặc báo cho Developer."
		)
	end

	response = lib.callback.await("AdminCore:server:CreateVehicle", source, input, code)

	if response == "invalid_player" then
		return v:Notify(
			playerId,
			6000,
			"error",
			"Người chơi không hợp lệ",
			"Hãy kiểm tra lại Firstname & Lastname của người chơi sở hữu phương tiện vì nó không có trong hệ thống máy chủ."
		)
	end
	-- end
end)

RegisterCommand("respawncar", function(source, args)
	local playerId = GetPlayerServerId(PlayerId())
	if v:GetPlayerAdmin() < 5 then
		return v:noAccess(5)
	end

	local input = lib.inputDialog("Respawn Vehicles", {
		{ type = "input", label = "Biển số xe", required = true, icon = "car" },
	})

	if not input then
		return
	end

	local pCoords = GetEntityCoords(PlayerPedId())
	local response = lib.callback.await("AdminCore:callback:RespawnCar", source, input[1], pCoords)

	if response.code == 0 then
		v:Notify(
			playerId,
			10000,
			"success",
			"Thao tác thành công",
			"Bạn đã dịch chuyển phương tiện %s về lại vị trí bạn đang đứng, hãy /v list và lấy nó ra."
		)
	elseif response.code == 1 then
		v:Notify(playerId, 6000, "error", "Biển số này không tồn tại trong dữ liệu")
	else
		return v:Notify(playerId, 6000, "error", ("Có lỗi xảy ra (#%s)"):format(response.code))
	end
end)

RegisterCommand("setallmoney", function(source)
	local playerId = GetPlayerServerId(PlayerId())
	if v:GetPlayerAdmin() < 5 then
		return v:noAccess(5)
	end

	local input = lib.inputDialog("Set Money to All Player", {
		{ type = "input", label = "Số tiền", required = true, icon = "dollar" },
	})
	if not input then
		return
	end

	local response, code = AccessCode()

	if response then
		local results = lib.callback.await("AdminCore:callback:SetAllMoney", source, input[1], code)
		if results.code == 1 then
			v:Notify(
				playerId,
				10000,
				"success",
				"Set All Money",
				("Có tổng %s nhân vật đã nhận được $%s."):format(results.count, input[1])
			)
		else
			return v:Notify(playerId, 6000, "error", ("Có lỗi xảy ra (#%s)"):format(response.code))
		end
	else
		v:Notify(playerId, 6000, "error", "Access Code không hợp lệ.")
	end
end)

-- Frame = 1409969679, -- model for frame dont touch
--  Arms = -334789282, -- model for arms dont touch
RegisterCommand("adobject", function(source, args)
	if v:GetPlayerAdmin() < 5 then
		return v:noAccess(5)
	end

	local distance = tonumber(args[1])
	local hash = tonumber(args[2])

	local object = lib.getNearbyObjects(GetEntityCoords(PlayerPedId()), distance)

	for i, v in pairs(object) do
		if GetEntityModel(v.object) == hash then
			DeleteObject(v.object)
		end
	end
end)

RegisterCommand("setped", function(source, args)
	if v:GetPlayerAdmin() < 5 then
		return v:noAccess(5)
	end

	local player = lib.getNearbyPlayers(GetEntityCoords(PlayerPedId()), 10, true)
	local PlayerList = {}
	for i = 1, #player do
		local pId = GetPlayerServerId(player[i].id)
		local pName = Player(GetPlayerServerId(player[i].id)).state.playerName
		table.insert(PlayerList, i, { value = pId, label = ("%s"):format(pName) })
	end

	local input = lib.inputDialog("Set Player Ped", {
		{ type = "select", label = "Người mua", options = PlayerList },
		{ type = "input", label = "Ped Model" },
	})
	if not input then
		return
	end

	if GetConvar("fiveguard_enable", "true") == "true" then
		exports["fiveguard"]:ExecuteServerEvent("AdminCore:server:SetPlayerPed", input[1], input[2])
	else
		TriggerServerEvent("AdminCore:server:SetPlayerPed", input[1], input[2])
	end
end)

RegisterNetEvent("AdminCore:client:SetPlayerPed", function(model)
	local pCoords = GetEntityCoords(PlayerPedId())
	exports.spawnmanager:spawnPlayer({
		x = pCoords.x,
		y = pCoords.y,
		z = pCoords.z,
		heading = 177.48,
		model = model,
		skipFade = true,
	}, function()
		SetPlayerModel(PlayerId(), model)
		SetModelAsNoLongerNeeded(model)

		SetPedAoBlobRendering(PlayerPedId(), true)
		ResetEntityAlpha(PlayerPedId())
		SetEntityCollision(PlayerPedId(), true)
		FreezeEntityPosition(PlayerPedId(), false)
		SetEntityInvincible(PlayerPedId(), false)

		SetEntityCoords(PlayerPedId(), pCoords.x, pCoords.y, pCoords.z)
		for i = 0, 19 do
			SetPedFaceFeature(PlayerPedId(), i, 0)
		end
		-- Set Ped Head Overlay --
		for i = 0, 12 do
			SetPedHeadOverlay(PlayerPedId(), i, 0, 0)
			SetPedHeadOverlayColor(PlayerPedId(), i, 0, 0, 0)
		end

		SetPedComponentVariation(PlayerPedId(), 2, 0, 0, 0)
		SetPedHairColor(PlayerPedId(), 0, 0)

		-- Set Ped Components / Accessories --
		for i = 1, 13 do
			SetPedPropIndex(PlayerPedId(), i, 0, 0, true)
		end
	end)
end)

RegisterCommand("fixmic", function(source, args)
	if v:GetPlayerAdmin() < 5 then
		return v:noAccess(5)
	end

	local option = tonumber(args[1])

	Wait(1000)
	if option == 1 then
		v:Notify(
			GetPlayerServerId(PlayerId()),
			6000,
			"success",
			"Fixed Microphone",
			"Set Player Talking Override to true"
		)
		MumbleSetActive(true)
	else
		v:Notify(
			GetPlayerServerId(PlayerId()),
			6000,
			"success",
			"Fixed Microphone",
			"Set Player Talking Override to false"
		)
		MumbleSetActive(false)
	end
end)

RegisterCommand("randomname", function(source)
	if v:GetPlayerAdmin() < 5 then
		return v:noAccess(5)
	end

	if GetConvar("fiveguard_enable", "true") == "true" then
		exports["fiveguard"]:ExecuteServerEvent("AdminCore:server:RandomName")
	else
		TriggerServerEvent("AdminCore:server:RandomName")
	end
end)

RegisterCommand("checkdata", function(source, args)
	if v:GetPlayerAdmin() < 5 then
		return v:noAccess(5)
	end

	local input = lib.inputDialog("Basic dialog", { "Firstname", "Lastname" })
	if not input then
		return
	end

	local results = lib.callback.await("AdminCore:callback:GetPlayerVehicleData", source, 1, input)

	if not results or not results.success then
		if not results.title then
			return v:Notify(
				GetPlayerServerId(PlayerId()),
				6000,
				"error",
				"Không tìm thấy dữ liệu người dùng",
				"Hãy kiểm tra lại tên của người chơi, hoặc dữ liệu Vehicle 1.0 của người chơi không có phương tiện."
			)
		else
			return v:Notify(GetPlayerServerId(PlayerId()), 6000, results.type, results.title, results.content)
		end
	end

	if results.success and type(results.results) == "table" then
		v:SendClientMessage(
			GetPlayerServerId(PlayerId()),
			255,
			255,
			255,
			("~s~[Dữ liệu phương tiện của ~r~%s %s~s~ tại thời điểm GTA Street - Version 1.0]"):format(
				input[1],
				input[2]
			)
		)
		for i, data in pairs(results.results) do
			v:SendClientMessage(
				GetPlayerServerId(PlayerId()),
				255,
				255,
				255,
				("~s~[~r~%s~s~] - Name: ~r~%s~s~ | Plate ~r~%s~s~ | Garage: ~r~%s~s~"):format(
					data.id,
					data.name,
					data.plate,
					data.garage
				)
			)
		end
	end
end)

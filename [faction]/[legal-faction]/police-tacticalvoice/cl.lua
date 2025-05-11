local vfunc = exports.core_function

local TacticalRoom = {
	{ id = 1,  default = false, faction = "LSPD", name = 'C-TAC1' }, -- 1
	{ id = 2,  default = false, faction = "LSPD", name = 'C-TAC2' }, -- 2
	{ id = 3,  default = false, faction = "LSPD", name = 'C-TAC3' }, -- 3
	{ id = 4,  default = false, faction = "LSPD", name = 'Training Division' }, -- 4
	{ id = 5,  default = false, faction = "LSPD", name = 'Academy Training' }, -- 5
	{ id = 6,  default = false, faction = "LSPD", name = 'Metro Training' }, -- 6
	{ id = 7,  default = false, faction = "LSPD", name = 'None' },
	{ id = 8,  default = false, faction = "LSPD", name = 'None' },
	{ id = 9,  default = false, faction = "LSPD", name = 'None' },
	{ id = 10, default = true, faction = "LSPD", name = 'Citywide' }, -- 10
	{ id = 11, default = false, faction = "LSPD, LSFD", name = 'Mutual Aid Citywide' }, -- 11
	{ id = 12, default = true, faction = "LSFD", name = 'LSFD Citywide' }, -- 12
	{ id = 13, default = false, faction = "LSFD", name = 'LSFD Citywide (2)' }, -- 13
	{ id = 14, default = false, faction = "LSFD", name = 'LSFD Citywide (3)' }, -- 14
}

local active = false

function ShowTacticalRoom(string)
	SetTextFont(4)
	SetTextProportional(1)
	SetTextScale(0.4, 0.4)
	SetTextColour(39, 140, 34, 255)
	SetTextDropShadow(0, 0, 0, 0, 255)
	SetTextEdge(1, 0, 0, 0, 255)
	SetTextDropShadow()
	SetTextOutline()
    SetTextJustification(0)
	BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(string)
    EndTextCommandDisplayText(0.962, 0.44)
end

function ShowTacticalActive(string, x, y)
	SetTextFont(4)
	SetTextProportional(1)
	SetTextScale(0.38, 0.38)
	SetTextColour(138, 132, 207, 255)
	SetTextDropShadow(0, 0, 0, 0, 255)
	SetTextEdge(1, 0, 0, 0, 255)
	SetTextDropShadow()
	SetTextOutline()
    SetTextJustification(0)
	BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(string)
    EndTextCommandDisplayText(x, y)
end

function ShowTacticalDefault(string, x, y)
	SetTextFont(4)
	SetTextProportional(1)
	SetTextScale(0.38, 0.38)
	SetTextColour(220, 222, 122, 255)
	SetTextDropShadow(0, 0, 0, 0, 255)
	SetTextEdge(1, 0, 0, 0, 255)
	SetTextDropShadow()
	SetTextOutline()
    SetTextJustification(0)
	BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(string)
    EndTextCommandDisplayText(x, y)
end

local Tactical = {}

RegisterCommand('tac', function(source, args)
	local playerId = GetPlayerServerId(PlayerId())
	local tacNum = tonumber(args[1])
	if LocalPlayer.state.factionType ~= 'gov' then return SendErrorMessage(playerId, 'Bạn ~r~không ở trong~w~ tổ chức thuộc ~r~Government~w~.') end

	if type(tacNum) == 'number' then
		if tacNum < 0 or tacNum > #TacticalRoom then return vfunc:SendErrorMessage(playerId, ('Tactical Room chỉ tồn tại ~r~kênh 1 đến %s~w~.'):format(#TacticalRoom)) end

		local tacticalRoom = 'C-TAC'..tacNum

		for i = 1, #TacticalRoom do
			if tacNum == TacticalRoom[i].id then
				tacticalRoom = TacticalRoom[i].name
				if not string.match(TacticalRoom[i].faction, LocalPlayer.state.factionTag) then
					return vfunc:Notify(playerId, 6000, 'error', 'Không có quyền truy cập', ('Kênh Radio này chỉ dành cho %s'):format(TacticalRoom[i].faction)) end
				break
			end
		end

		if LocalPlayer.state.TacticalRoom == tacNum then return vfunc:SendErrorMessage(playerId, ('Bạn đang trong ~r~%s~w~, nếu muốn rời hãy ~r~/tac 0~w~.'):format(tacticalRoom)) end

		if tacNum == 0 then
			if LocalPlayer.state.TacticalRoom == nil then return vfunc:SendErrorMessage(playerId, ('Bạn ~r~chưa tham gia~w~ vào Tactical nào cả.'):format(LocalPlayer.state.TacticalRoom)) end
			TriggerServerEvent('TacticalRoom:server:PlayerDisconnect', playerId, LocalPlayer.state.TacticalRoom)
			LocalPlayer.state:set('TacticalRoom', nil, true)
			exports['pma-voice']:setVoiceProperty('radioEnabled', false)
			exports['pma-voice']:setVoiceProperty('micClicks', false)
			exports["pma-voice"]:SetRadioChannel(0)
			exports["pma-voice"]:removePlayerFromRadio()
			return
		end
		local switchRoom = false
		if LocalPlayer.state.TacticalRoom then
			switchRoom = true
			TriggerServerEvent('TacticalRoom:server:PlayerDisconnect', playerId, LocalPlayer.state.TacticalRoom)
		end
		LocalPlayer.state:set('TacticalRoom', tacNum, true)
		exports['pma-voice']:setVoiceProperty('radioEnabled', true)
		exports['pma-voice']:setVoiceProperty('micClicks', true)
		exports['pma-voice']:setRadioChannel(tacNum)
		exports['pma-voice']:setRadioVolume(100)
		TriggerServerEvent('TacticalRoom:server:PlayerJoined', playerId, tacNum, switchRoom)
	else vfunc:SendErrorMessage(playerId, 'Tactical Room chỉ được nhập ~r~giá trị là số~w~.')
	end
end)

Citizen.CreateThread(function()
    while true do
        Wait(1000)
        if LocalPlayer.state.factionDuty then
            if LocalPlayer.state.TacticalRoom == nil then
				for i = 1, #TacticalRoom do
					print('Debug #1', TacticalRoom[i].faction)
					print('Debug #2', LocalPlayer.state.factionTag)
					print('Debug #3', TacticalRoom[i].default)
					if string.match(TacticalRoom[i].faction, LocalPlayer.state.factionTag) and TacticalRoom[i].default then
						ExecuteCommand(('tac %s'):format(TacticalRoom[i].id))
					end
				end
            end
        end
    end
end)


RegisterKeyMapping("tac 0",  "Exit Tactical", "keyboard", '')
RegisterKeyMapping("tac 1",  "LSPD: C-TAC1", "keyboard", '')
RegisterKeyMapping("tac 2",  "LSPD: C-TAC2", "keyboard", '')
RegisterKeyMapping("tac 3",  "LSPD: C-TAC3", "keyboard", '')
RegisterKeyMapping("tac 4",  "LSPD: Training Division", "keyboard", '')
RegisterKeyMapping("tac 5",  "LSPD: Academy Training", "keyboard", '')
RegisterKeyMapping("tac 6",  "LSPD: Metro Training", "keyboard", '')
RegisterKeyMapping("tac 10", "LSPD: Citywide", "keyboard", '')

RegisterKeyMapping("tac 11", "Mutual Aid Citywide", "keyboard", '')

RegisterKeyMapping("tac 12", "LSFD: Citywide", "keyboard", '')
RegisterKeyMapping("tac 13", "LSFD: Citywide (2)", "keyboard", '')
RegisterKeyMapping("tac 14", "LSFD: Citywide (3)", "keyboard", '')

RegisterNetEvent('TacticalRoom:client:SyncTactical', function(playerId, data)
	Tactical = data
end)

local usingRadio = false
AddEventHandler("pma-voice:radioActive", function(radioTalking)
	usingRadio = radioTalking
end)


Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1)
		if LocalPlayer.state.TacticalRoom and not LocalPlayer.state.HideHUD then
			local playerId = GetPlayerServerId(PlayerId())
			if usingRadio then
				if not active then
					active = true
					TriggerServerEvent('TacticalRoom:server:UpdateStatus', playerId, 1)
				end
			else
				if active then
					active = false
					TriggerServerEvent('TacticalRoom:server:UpdateStatus', playerId, 0)
				end
			end
			local tacNum = LocalPlayer.state.TacticalRoom

			local tacticalRoom = 'C-TAC'..tacNum

			for i = 1, #TacticalRoom do
				if tacNum == TacticalRoom[i].id then
					tacticalRoom = TacticalRoom[i].name
				end
			end

			local y = 0.465
			ShowTacticalRoom(tacticalRoom)
			for id, v in pairs(Tactical) do
				if tonumber(id) == tonumber(tacNum) then
					for i = 1, #v do
						if v[i].status ==  1 then ShowTacticalActive(('%s'):format(v[i].playerName), 0.962, y) y = y + 0.025
						else ShowTacticalDefault(('%s'):format(v[i].playerName), 0.962, y) y = y + 0.025 end
					end
				end
			end
		end
    end
end)
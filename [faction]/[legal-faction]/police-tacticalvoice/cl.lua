local vfunc = exports.core_function
local currentVolume = 100

local TacticalRoom = {
	{ id = 1,  default = false, faction = "LSPD", name = 'C-TAC1' },
	{ id = 2,  default = false, faction = "LSPD", name = 'C-TAC2' },
	{ id = 3,  default = false, faction = "LSPD", name = 'C-TAC3' },
	{ id = 4,  default = false, faction = "LSPD", name = 'Training Division' },
	{ id = 5,  default = false, faction = "LSPD", name = 'Academy Training' },
	{ id = 6,  default = false, faction = "LSPD", name = 'Metro Training' },
	{ id = 7,  default = false, faction = "LSPD", name = 'None' },
	{ id = 8,  default = false, faction = "LSPD", name = 'None' },
	{ id = 9,  default = false, faction = "LSPD", name = 'None' },
	{ id = 10, default = true, faction = "LSPD", name = 'Citywide' },
	{ id = 11, default = false, faction = "LSPD, LSFD", name = 'Mutual Aid Citywide' },
	{ id = 12, default = true, faction = "LSFD", name = 'LSFD Citywide' },
	{ id = 13, default = false, faction = "LSFD", name = 'LSFD Citywide (2)' },
	{ id = 14, default = false, faction = "LSFD", name = 'LSFD Citywide (3)' },
}

local currentRoomData = {}
local currentRoomName = nil

local function JoinTactical(tacNum)
    local playerId = GetPlayerServerId(PlayerId())
    
    if LocalPlayer.state.factionType ~= 'gov' then return vfunc:SendErrorMessage(playerId, 'Bạn ~r~không ở trong~w~ tổ chức thuộc ~r~Government~w~.') end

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
            SendNUIMessage({ action = "hideTactical" })
            currentRoomName = nil
            return
        end
        local switchRoom = false
        if LocalPlayer.state.TacticalRoom then
            switchRoom = true
            TriggerServerEvent('TacticalRoom:server:PlayerDisconnect', playerId, LocalPlayer.state.TacticalRoom)
        end
        LocalPlayer.state:set('TacticalRoom', tacNum, true)
        currentRoomName = tacticalRoom
        exports['pma-voice']:setVoiceProperty('radioEnabled', true)
        exports['pma-voice']:setVoiceProperty('micClicks', true)
        exports['pma-voice']:setRadioChannel(tacNum)
        exports['pma-voice']:setRadioVolume(currentVolume)
        TriggerServerEvent('TacticalRoom:server:PlayerJoined', playerId, tacNum, switchRoom)
    else 
        vfunc:SendErrorMessage(playerId, 'Tactical Room chỉ được nhập ~r~giá trị là số~w~.')
    end
end

local function UpdateUI()
    if not LocalPlayer.state.TacticalRoom or LocalPlayer.state.HideHUD then
        SendNUIMessage({ action = "hideTactical" })
        return
    end

    local players = {}
    local count = 0
    -- We only process the room we are in
    local tacNum = tostring(LocalPlayer.state.TacticalRoom)
    if currentRoomData[tacNum] then
        count = #currentRoomData[tacNum]
        for _, p in pairs(currentRoomData[tacNum]) do
            table.insert(players, { name = p.playerName, status = p.status })
        end
    end

    SendNUIMessage({
        action = "updateTactical",
        room = currentRoomName,
        count = count,
        players = players
    })
end

RegisterCommand('tac', function(source, args)
    if LocalPlayer.state.factionType ~= 'gov' then
        return TriggerClientEvent('ox_lib:notify', src, {type = 'error', description = 'Bạn không ở trong tổ chức thuộc ~r~Government~w~.'}) 
    end
    local tacNum = tonumber(args[1])
    JoinTactical(tacNum)
end)

RegisterCommand('tacvol', function(source, args)
    if LocalPlayer.state.factionType ~= 'gov' then
        return TriggerClientEvent('ox_lib:notify', src, {type = 'error', description = 'Bạn không ở trong tổ chức thuộc ~r~Government~w~.'}) 
    end
    local vol = tonumber(args[1])
    local playerId = GetPlayerServerId(PlayerId())
    
    if vol and vol >= 0 and vol <= 100 then
        currentVolume = vol
        if LocalPlayer.state.TacticalRoom then
            exports['pma-voice']:setRadioVolume(vol)
        end
        vfunc:Notify(playerId, 3000, 'success', 'Tactical Volume', ('Đã chỉnh âm lượng radio thành %s%%'):format(vol))
    else
        vfunc:Notify(playerId, 3000, 'info', 'Tactical Volume', ('Âm lượng hiện tại: %s%%. Sử dụng /tacvol [0-100] để thay đổi.'):format(currentVolume))
    end
end)

Citizen.CreateThread(function()
    Wait(2000) -- Initial wait
    while true do
        Wait(2000)
        if LocalPlayer.state.factionDuty then
            if LocalPlayer.state.TacticalRoom == nil then
				for i = 1, #TacticalRoom do
					if string.match(TacticalRoom[i].faction, LocalPlayer.state.factionTag) and TacticalRoom[i].default then
						JoinTactical(TacticalRoom[i].id)
                        break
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

RegisterNetEvent('TacticalRoom:client:SyncTactical', function(data)
	currentRoomData = data
    UpdateUI()
end)

local usingRadio = false
local active = false

AddEventHandler("pma-voice:radioActive", function(radioTalking)
	usingRadio = radioTalking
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
    end
end)

RegisterCommand('callsign', function(source, args)
    local callsign = table.concat(args, " ")
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    local streetHash = GetStreetNameAtCoord(coords.x, coords.y, coords.z)
    local streetName = GetStreetNameFromHashKey(streetHash)
    
    TriggerServerEvent('TacticalRoom:server:UpdateCallsign', callsign, streetName)
end)

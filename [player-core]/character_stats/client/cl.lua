
ESX = exports["es_extended"]:getSharedObject()

local v = exports.core_function
local playerId = GetPlayerServerId(PlayerId())


local data = exports['cd_easytime']:GetAllData()

print(data.hours) -- 08 [number]
print(data.mins) -- 00 [number]


-- TriggerEvent('chat:addSuggestions', {
--     {
--         name='/trogiup',
--         help='Xem các câu lệnh phổ biến',
--     },
--     {
--         name='/my',
--         help='Xem các thông tin của nhân vật',
--         params={
--             { name = "tùy chọn", help = "Lựa chọn có sẵn: stats, veh(icle), time, invest" },
--         }
--     },
-- })

RegisterCommand('trogiup', function(source)
	local playerId = GetPlayerServerId(PlayerId())
	ShowPlayerHelp(playerId)
	TriggerEvent('FactionEvent:client:CommandList', playerId)
end)

RegisterCommand('my', function(source, args)
	local playerId = GetPlayerServerId(PlayerId())

    if args[1] == 'stats' then
        ShowPlayerStats(playerId)
	elseif args[1] == 'veh' then
		TriggerEvent('vehiclePersonal:client:ShowPlayerMenuList', playerId)
	elseif args[1] == 'status' then
		v:SendClientMessage(playerId, 255, 255, 255, ('~y~Character Status~s~: [Đói: ~y~%s~s~] [Khát: ~y~%s~s~].'):format(LocalPlayer.state.Hunger, LocalPlayer.state.Thirst))
	elseif args[1] == 'invest' then
		TriggerEvent('vInvestment:client:CheckPlayerInvestment')
	elseif args[1] == 'casino' then
		local res = lib.callback.await('vSociety:callback:GetPlayerCasinoData')

		local LuckyWheel = '~g~Ngay bây giờ'
		if res.LuckyWheel then LuckyWheel = ('~r~%s'):format(res.LuckyWheelTime) end
		local VIP = '~r~Không có'
		if res.VIP then VIP = ('~g~%s'):format(res.VIPTime) end
		v:SendClientMessage(playerId, 255, 255, 255, ('~y~[Casino Stats]~s~ VIP: %s~s~ - Lucky Wheel: %s~s~.'):format(VIP, LuckyWheel))


	elseif args[1] == 'wpfactory' then
		TriggerEvent('WeaponManu:client:CheckPlayerSkill')
	elseif args[1] == 'time' then
		local RealTime = lib.callback.await('CharacterStats:callback:GetServerTime')
        local year, month, day, hour, minutes, seconds = GetLocalTime()
		-- local ServerHours = lib.callback.await('AdvancedWeather:server:GetServerTime')

		local ServerHours = data.hours

		if string.len(seconds) == 1 then seconds = '0' .. seconds end
		if string.len(minutes) == 1 then minutes = '0' .. minutes end
		
		if ServerHours == nil then
			ServerHours = "00"
		elseif string.len(ServerHours) == 1 then
			ServerHours = '0' .. ServerHours
		end


		local pHours = LocalPlayer.state.PlayHours
		v:SendClientMessage(playerId, 255, 255, 255, ('~y~[Character Online]~s~ %s giờ %s phút %s giây.'):format(pHours.Hours, pHours.Minutes, pHours.Seconds))
		v:SendClientMessage(playerId, 255, 255, 255, ('~y~[Real Time]~s~ %s - ~y~[IC Time]~s~ %s:%s:%s.'):format(RealTime, ServerHours, minutes, seconds))

		if LocalPlayer.state.InPrison then
			local sec = LocalPlayer.state.PrisonTimeLeft
			local hours, mins = 0, 0
			while sec > 59 do
				sec = sec - 60
				mins = mins + 1
			end

			while mins > 60 do
				mins = mins - 60
				hours = hours + 1
			end

			local time = ''
			if hours ~= 0 then time = ('%s giờ '):format(hours) end
			if mins ~= 0 then  time = ('%s%s phút'):format(time, mins) end
			if sec ~= 0 then  time = ('%s %s giây'):format(time, sec) end

			v:SendClientMessage(playerId, 255, 255, 255, ('~y~[IC Prison]~s~ Time Left~s~: ~y~%s~s~ (%s giây).'):format(time, LocalPlayer.state.PrisonTimeLeft))
		end
		if LocalPlayer.state.OOCPrison then
			function DispTime(sec)
				local days = math.floor(sec/86400)
				local hours = math.floor(math.fmod(sec, 86400)/3600)
				local minutes = math.floor(math.fmod(sec,3600)/60)
				local seconds = math.floor(math.fmod(sec,60))
				local time = ''
				local d, h, m, s = days, hours, minutes, seconds
				if d ~= 0 then time = ('%d ngày '):format(d) end
				if h ~= 0 then time = ('%s%d giờ '):format(time, h) end
				if m ~= 0 then time = ('%s%d phút '):format(time, m) end
				if s ~= 0 then time = ('%s%d giây '):format(time, s) end
				return time
			end
			v:SendClientMessage(playerId, 255, 255, 255, ('~y~[OOC Prison] ~s~Time Left~s~: ~y~%s~s~ (%s giây)'):format(DispTime(LocalPlayer.state.OOCTimeLeft), LocalPlayer.state.OOCTimeLeft))
		end
		v:SendClientMessage(playerId, 255, 255, 255, '~s~----------------------------------------------------------------------------')
	else
		v:ArgsNull('/my [tùy chọn]', 'Tùy chọn: ~r~stats~w~, ~r~veh~w~, ~r~status~w~, ~r~time~w~, ~r~invest~w~, ~r~wpfactory~w~.')
    end
end)

-- RegisterCommand('formattime', function(src)
-- 	local time = LocalPlayer.state.PrisonTimeLeft
-- 	local secondTime = 0
-- 	local hours, mins = 0, 0
-- 	while time > 0 do
-- 		print('a')
-- 		if time > 60 then
-- 			time = time - 60
-- 			mins = mins + 1
-- 		else
-- 			secondTime = time
-- 			time = 0
-- 		end
-- 	end

-- 	print(mins, secondTime)
-- end)

function ShowPlayerHelp(playerId)
	TriggerEvent('chatMessage', "^4[Chung]~w~ ", {255, 255, 255}, "/caidat, /my")
	TriggerEvent('chatMessage', "^4[Chat]~w~ ", {255, 255, 255}, "/b, /ooc, /pm, /id, /cw")
	TriggerEvent('chatMessage', "^4[Phương tiện]~w~ ", {255, 255, 255}, "/v list, /lock, /engine, /window, /door, /setspeed")
	TriggerEvent('chatMessage', "^4[Roleplay]~w~ ", {255, 255, 255}, "/blindfold, /me, /ame, /do")
	TriggerEvent('chatMessage', "^4[Job]~w~ ", {255, 255, 255}, "/buycrate, /sellcrate, /takecrate, /placecrate, /getcrate")
end

function ShowPlayerStats(playerId)
	v:SendClientMessage(playerId, 255, 255, 255, ('~b~[Acccount Info] ~s~Fivem Name: ~b~%s~s~ - Character Name: ~b~%s~s~ (%s)'):format(GetPlayerName(PlayerId()), LocalPlayer.state.playerName, playerId))
	if LocalPlayer.state.Premium or LocalPlayer.state.Donator then
		local Premium = '~r~Chưa kích hoạt'
		if LocalPlayer.state.Premium then Premium = '~g~Đã kích hoạt' end
		v:SendClientMessage(playerId, 255, 255, 255, ('~b~[Acccount Info] ~s~Premium Account: %s~s~ - Donator Rank: ~b~%s~s~'):format(Premium, LocalPlayer.state.Donator))
	end

	if LocalPlayer.state.AdminRank > 0 or LocalPlayer.state.Moderator then
		v:SendClientMessage(playerId, 255, 255, 255, ('~b~[OOC Info] ~s~Admin Rank: ~b~%s~s~ - Moderator/Supporter Rank: ~b~%s~s~'):format(LocalPlayer.state.AdminRank or 0, LocalPlayer.state.Moderator or 0))
	end
	local pHours = LocalPlayer.state.PlayHours
	v:SendClientMessage(playerId, 255, 255, 255, ('~b~[Character Info] ~s~Online: ~b~%s~s~ giờ ~b~%s~s~ phút ~b~%s~s~ giây'):format(pHours.Hours, pHours.Minutes, pHours.Seconds))

	local Pocket = exports.ox_inventory:Search('count', 'money')
	local Bank
	ESX.PlayerData = ESX.GetPlayerData()
	for i=1, #ESX.PlayerData.accounts, 1 do
		if ESX.PlayerData.accounts[i].name == 'bank' then
			Bank = ESX.PlayerData.accounts[i].money
			break
		end
	end
	v:SendClientMessage(playerId, 255, 255, 255, ('~b~[Cash Info] ~s~Tiền mặt: ~b~$%s~s~ - Tiền ngân hàng: ~b~$%s~s~ - Tổng tiền: ~b~$%s~s~'):format(FormatInt(Pocket), FormatInt(Bank), FormatInt(Bank+Pocket)))
	v:SendClientMessage(playerId, 255, 255, 255, ('~b~[Job Info] ~s~Main Job: ~b~%s~s~ - Side Job: ~b~%s~s~'):format(LocalPlayer.state.mainJob, LocalPlayer.state.sideJob))

	if LocalPlayer.state.factionName then
		v:SendClientMessage(playerId, 255, 255, 255, ('~b~[Faction Info] ~s~Faction Name: ~b~%s~s~ (%s) - Rank: ~b~%s~s~ - Division: ~b~%s~s~'):format(LocalPlayer.state.factionName, LocalPlayer.state.factionTag, LocalPlayer.state.factionRank, LocalPlayer.state.factionDivision))
	end
	if LocalPlayer.state.Business then
		local data = LocalPlayer.state.Business
		v:SendClientMessage(playerId, 255, 255, 255, ('~b~[Business Info] ~s~Business Name: ~b~%s~s~ (%s) - Rank: ~b~%s~s~ - Division: ~b~%s~s~'):format(data.name, data.tag, data.rank, data.division))
	end

end

function FormatInt(amount)
	local formatted = amount
	while true do  
		formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1,%2')
		if (k==0) then
			break
		end
	end
	return formatted
end

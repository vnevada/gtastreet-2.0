local v = exports.core_function

local FreezeLogin = 0
local FreezeTiming = 5

RegisterNetEvent('vcore:client:playerConnected', function(data)
    local playerId = GetPlayerServerId(PlayerId())
	TriggerEvent('chat:clear')
    v:SendClientMessage(playerId, 255, 255 ,255, "Welcome ~b~GTA:Street~w~.")
    
    v:SendClientMessage(playerId, 255, 255 ,255, ("Bạn đã đăng nhập vào máy chủ bằng nhân vật ~b~%s~w~ và ID của bạn là ~b~%s~w~."):format(data.name, playerId))
    v:SendClientMessage(playerId, 255, 255 ,255, ("Lần cuối truy cập của nhân vật này là ~b~%s~w~."):format(data.lastLogin))

	FreezeLogin = FreezeTiming
	SetEntityCollision(PlayerPedId(), true)
	FreezeEntityPosition(PlayerPedId(), true)
	SetPlayerInvincible(PlayerId(), true)

	while FreezeLogin >= 0 do
		local IsLoaded = ESX.IsPlayerLoaded()
		if IsLoaded then
			if FreezeLogin > 0 then
				FreezeLogin -= 1
			end
			if FreezeLogin == 0 then
				FreezeLogin = -1
				SetEntityCollision(PlayerPedId(), true)
				FreezeEntityPosition(PlayerPedId(), false)
				SetPlayerInvincible(PlayerId(), false)
			end
		end
		Citizen.Wait(1000)
	end
end)

Citizen.CreateThread(function ()
	while true do
		local sleep = 1000
		if FreezeLogin > 0 then
			SetEntityCollision(PlayerPedId(), false)
			FreezeEntityPosition(PlayerPedId(), true)
			SetPlayerInvincible(PlayerId(), true)
			sleep = 5
		end
		Citizen.Wait(sleep)
	end
end)

RegisterNetEvent('CharacterData:client:UpdatePlayHours', function(data)
	LocalPlayer.state:set('PlayHours', {Hours = data.hours, Minutes = data.minutes, Seconds = data.seconds}, true)
end)

Citizen.CreateThread(function()
    while true do
        local IsLoaded = ESX.IsPlayerLoaded()
        local Sleep = 1000
        if IsLoaded then
            local PlayHours = LocalPlayer.state.PlayHours

            local data = {
                hours   = tonumber(PlayHours.Hours) or 0,
                minutes = tonumber(PlayHours.Minutes) or 0,
                seconds = tonumber(PlayHours.Seconds) or 0,
            }
            
            if data.seconds < 60 then
                data.seconds += 1
            else
                data.seconds = 0

                if data.minutes < 60 then
                    data.minutes += 1
                else
                    data.minutes = 0
                    data.hours += 1
                end
            end
            LocalPlayer.state:set('PlayHours', {Hours = data.hours, Minutes = data.minutes, Seconds = data.seconds}, true)
			
        end
        Citizen.Wait(Sleep)
    end
end)


RegisterNetEvent('CharacterData:client:NotifyConnect', function(playerName)
    lib.notify({
		id = 'player_connect_'..math.random(0, 100),
		title = 'Player Connected...',
		description = ('%s đã tham gia vào máy chủ.'):format(playerName),
		showDuration 	= true,
		duration		= 6000,

		position = 'bottom-right',
		style = {
			backgroundColor = '#141517',
			color = '#5fb86e',
			['.description'] = {
			  color = '#909296'
			}
		},
		icon = 'user-plus',
		iconColor = '#5fb86e'
	})
end)


RegisterNetEvent('CharacterData:client:NotifyDisconnect', function(playerName, reason)
	lib.notify({
		id = 'player_disconnect_'..math.random(0, 100),
		title = 'Player Disconnected...',
		description = ('%s đã thoát khỏi máy chủ. Lý do: %s.'):format(playerName, reason),
		showDuration 	= true,
		duration		= 6000,

		position = 'bottom-right',
		style = {
			backgroundColor = '#141517',
			color = '#e8c15d',
			['.description'] = {
			  color = '#909296'
			}
		},
		icon = 'user-xmark',
		iconColor = '#e8c15d'
	})
end)


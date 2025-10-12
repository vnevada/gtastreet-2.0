local playerWepScroll = 0

-- Citizen.CreateThread(function()
--     while true do
--         Citizen.Wait(1)
--         local results, hash = GetCurrentPedWeapon(PlayerPedId())
-- 		if hash ~= -15696115261 and not IsPedInAnyVehicle(PlayerPedId(), false) then
--             DisableControlAction(1, 22)
-- 		end
--     end
-- end)

Citizen.CreateThread(function()
    while true do
        -- Prevent crashing.
		-- HideHudComponentThisFrame(14)
		-- Stop Spawn
		local Sleep = 10000
		local IsLoaded = ESX.IsPlayerLoaded()
		if IsLoaded then
			Sleep = 100
			SetBigmapActive(false, false)
			local results, hash = GetCurrentPedWeapon(PlayerPedId())

			if hash then
				if not IsPlayerFreeAiming(PlayerId()) then
					if IsControlPressed(1, 22) and IsControlPressed(1, 32) or IsControlPressed(1, 22) and IsControlPressed(1, 33)
					or IsControlPressed(1, 22) and IsControlPressed(1, 34) or IsControlPressed(1, 22) and IsControlPressed(1, 35) then
						Wait(2000)
						DisablePlayerFiring(PlayerId(), true)
					end
				else
					DisableControlAction(1, 22)
				end
			end


			SetPedSuffersCriticalHits(PlayerPedId(), false)
			SetCreateRandomCops(false)
			SetCreateRandomCopsNotOnScenarios(false)
			SetCreateRandomCopsOnScenarios(false)
			SetGarbageTrucks(false)
			SetRandomBoats(false)

			
			local pCoords = GetEntityCoords(PlayerPedId())
			local nCoords = vec3(-557.223, -612.818, 34.256)
			if #(nCoords - pCoords) < 100 then
				Sleep = 1000
				local range = 100
				local pos = vec3(-557.223, -612.818, 34.256)
				RemoveVehiclesFromGeneratorsInArea(
					pos.x - range, pos.y - range, pos.z - range,
					pos.x + range, pos.y + range, pos.z + range);
			end
		end

		Citizen.Wait(Sleep)
    end
end)

function GetPlayerAdmin()
    return LocalPlayer.state.AdminRank or 0;
end

function GetPlayerModerator()
    return LocalPlayer.state.Moderator or 0;
end

function noAccess(level)
    TriggerEvent('chatMessage', "", {255, 255, 255}, "Bạn phải cần quyền ~r~Admin Level " .. level .. "~w~ trở lên mới có thể sử dụng lệnh này")
end

function SendClientMessage(serverId, r, g, b, message)
    TriggerServerEvent('CoreFunction:server:SendClientMessage', serverId, r, g, b, message)
end


RegisterNetEvent('CoreFunction:client:SendClientMessage', function(playerId, r, g, b, message)
	TriggerEvent('chatMessage', "", {r, g, b}, message)
	-- local myID = PlayerId()
	-- local pID = GetPlayerFromServerId(playerId)
	-- if pID == myID then
	-- 	TriggerEvent('chatMessage', "", {r, g, b}, message)
	-- end
end)

RegisterNetEvent('CoreFunction:client:SendAdminMessage', function(message)
	local playerId = GetPlayerServerId(PlayerId())
    SendClientMessage(playerId, 255, 255,255, message)
end)

function SendAdminMessage(message)
    TriggerServerEvent("CoreFunction:server:SendAdminMessage", message)
end

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded',function(xPlayer, isNew, skin)
	TriggerEvent('chat:addTemplate', 'warning', "<img src='data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAADIAAAAyCAYAAAAeP4ixAAAACXBIWXMAAAsTAAALEwEAmpwYAAAF8WlUWHRYTUw6Y29tLmFkb2JlLnhtcAAAAAAAPD94cGFja2V0IGJlZ2luPSLvu78iIGlkPSJXNU0wTXBDZWhpSHpyZVN6TlRjemtjOWQiPz4gPHg6eG1wbWV0YSB4bWxuczp4PSJhZG9iZTpuczptZXRhLyIgeDp4bXB0az0iQWRvYmUgWE1QIENvcmUgNi4wLWMwMDIgNzkuMTY0NDYwLCAyMDIwLzA1LzEyLTE2OjA0OjE3ICAgICAgICAiPiA8cmRmOlJERiB4bWxuczpyZGY9Imh0dHA6Ly93d3cudzMub3JnLzE5OTkvMDIvMjItcmRmLXN5bnRheC1ucyMiPiA8cmRmOkRlc2NyaXB0aW9uIHJkZjphYm91dD0iIiB4bWxuczp4bXA9Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC8iIHhtbG5zOnhtcE1NPSJodHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAvbW0vIiB4bWxuczpzdEV2dD0iaHR0cDovL25zLmFkb2JlLmNvbS94YXAvMS4wL3NUeXBlL1Jlc291cmNlRXZlbnQjIiB4bWxuczpkYz0iaHR0cDovL3B1cmwub3JnL2RjL2VsZW1lbnRzLzEuMS8iIHhtbG5zOnBob3Rvc2hvcD0iaHR0cDovL25zLmFkb2JlLmNvbS9waG90b3Nob3AvMS4wLyIgeG1wOkNyZWF0b3JUb29sPSJBZG9iZSBQaG90b3Nob3AgMjEuMiAoV2luZG93cykiIHhtcDpDcmVhdGVEYXRlPSIyMDI0LTAxLTEwVDAwOjI2OjU0KzA3OjAwIiB4bXA6TWV0YWRhdGFEYXRlPSIyMDI0LTAxLTEwVDAwOjI2OjU0KzA3OjAwIiB4bXA6TW9kaWZ5RGF0ZT0iMjAyNC0wMS0xMFQwMDoyNjo1NCswNzowMCIgeG1wTU06SW5zdGFuY2VJRD0ieG1wLmlpZDpiM2NlM2JjYy03OWYyLTQzNDUtODQ3NS0wZmRkMDYwNzFjNzgiIHhtcE1NOkRvY3VtZW50SUQ9ImFkb2JlOmRvY2lkOnBob3Rvc2hvcDplNjVlZTBkNS02ZWMyLWIwNDgtOGIxYi1hNmFlN2I2NGYxMWIiIHhtcE1NOk9yaWdpbmFsRG9jdW1lbnRJRD0ieG1wLmRpZDpmMGE3NWQxYi0wOTEyLTMwNGMtOWMzZi1hOWVlYTNmYTMyMzIiIGRjOmZvcm1hdD0iaW1hZ2UvcG5nIiBwaG90b3Nob3A6Q29sb3JNb2RlPSIzIiBwaG90b3Nob3A6SUNDUHJvZmlsZT0ic1JHQiBJRUM2MTk2Ni0yLjEiPiA8eG1wTU06SGlzdG9yeT4gPHJkZjpTZXE+IDxyZGY6bGkgc3RFdnQ6YWN0aW9uPSJjcmVhdGVkIiBzdEV2dDppbnN0YW5jZUlEPSJ4bXAuaWlkOmYwYTc1ZDFiLTA5MTItMzA0Yy05YzNmLWE5ZWVhM2ZhMzIzMiIgc3RFdnQ6d2hlbj0iMjAyNC0wMS0xMFQwMDoyNjo1NCswNzowMCIgc3RFdnQ6c29mdHdhcmVBZ2VudD0iQWRvYmUgUGhvdG9zaG9wIDIxLjIgKFdpbmRvd3MpIi8+IDxyZGY6bGkgc3RFdnQ6YWN0aW9uPSJzYXZlZCIgc3RFdnQ6aW5zdGFuY2VJRD0ieG1wLmlpZDpiM2NlM2JjYy03OWYyLTQzNDUtODQ3NS0wZmRkMDYwNzFjNzgiIHN0RXZ0OndoZW49IjIwMjQtMDEtMTBUMDA6MjY6NTQrMDc6MDAiIHN0RXZ0OnNvZnR3YXJlQWdlbnQ9IkFkb2JlIFBob3Rvc2hvcCAyMS4yIChXaW5kb3dzKSIgc3RFdnQ6Y2hhbmdlZD0iLyIvPiA8L3JkZjpTZXE+IDwveG1wTU06SGlzdG9yeT4gPC9yZGY6RGVzY3JpcHRpb24+IDwvcmRmOlJERj4gPC94OnhtcG1ldGE+IDw/eHBhY2tldCBlbmQ9InIiPz4vg7zWAAAJJ0lEQVRogc2aa3BV1RmGn2+tfW4hISQQLgHvIHiBiopWx97HKyqg1aJOK0JrW6Q64qWKOG1Vqs7Uzui0te3oaGfsj3a07aitWm8dqyNa2qICQgDrhQQJEAI5Sc45e6/19ceBEJKcnH2SwvSd2T/2Xutb+33XXuvb71p7izIwOhoOo3Xm6dh8F44Am0yhhRDVCJIpfHcBW53GATgvXnSqqDkZ708SkakqTALGAFWAAF0KO0V1i4EmtcE76t0/xfv1IrjAKC4EzaQQVUARr3i1WF8gJEHDlPGMmtgAzvXjG5TQEQuqegzIVQoXi8p00CRGKNE5owUOQ+QkD+AdQKQi6xB5VtU9Abw/VC5DEiLomZpMXOe8XgxaPdSbAwEiMxRmhGqWSiB/RvXnBl4tNVJKwVRUW5jkbOJXEbyGlSuB4Yjo07akFS7VyL3inH8c5ZhKwmML8apXRYF9C2uuBbGVM40PVb3aO7/SK98SJFZMeSFKSoPgQYc+ATQOk2NsKIzxqr/2Gj2iMZ58SSGiioqM9EHySRVz/f+WZnwousgZ+7SqjhEBjBnwKDnZ1Zgaj3lGjf08pfLQIYKqfknVPa/en0tndidR//Qr4TFT+1wRvPeplnFHPVWoHjlb1B8iuoNDERLiX5m4ddMcq1G2b9/Kp9fc0eus2PddbZ8+GGXbr483zQ4d1CuJlPlNTY0s6FsW7N6xcf+ZQODNfJcL/+9EAIgRwlCvzmVlZdLaX/YuC9J2P2X12ljI5R+q9PWCKsgQpVcYK0B3Xu/3HZ0vitPNSHGMmUTzNopHK35P/i7ENsTmEDk0nwdVfHeuSCouvO+J0VweHcA/lYRhZJiW+zXqgELxCLxJFkkZc1oUBAviktF8AVtXS8PihSSPmET2tTdp++1TSGCLKXGw2L2kG759NVWzZpLf9AHbf/EYvrMLSSZi3FzxycSlYW3iK2r9yygEoVMUwWUySxGxcYRovoAdWUPjPcvITD8OgPS0KZiR1Wz/2aOYVKqkGHUOwoixNy1m1Nzz98ZOJjGugZY778N35+KJAXxV3U2G6GVRsEtnnoJkUkc6eAgo24IWQkxtDRPvW94jYh8yJx6Hra4m+8bbiLFgDhz76hwaRoy/dQmj5px3QFli4gTS06aQfX0lmi8gNoYLcv6oQII/Whu02usmn4hHbsDr2WVFOI+prmLivcvJTD9+wDqZE6ZhR2TIrlyFGNMzkdU5cJ5xS7/bT0SPmMbxpKdOJvv3lcU1R7kkIGK8mDDy5nmjkbMauXnlRABoLseoebNLitiHuvmX0HDdInwuD96jzheH09Lv9AynUqiaNZOaL59VjI0D7y50Lp8KUCYDgzPrBZOIt4Spnz8PCQJaf/owWMP4226gdnbZh16EDSrJgEcbsdMDk7Cn+tDFml2STtH+h78w4oxZpKYcXbZ+3VcvQrtzSDoVW0RuzXqyr76OZNKx6oNI0hdOM8bIzLieUKwlamuj+fa7yW/+MFZM/dcvo+6yi2PVza3bQPOyFbiObHF+xSIF6v1Mo6E7Vit4KUsqRbhtB823/ii2mDjIrd1A8213E7Xvjp1+geILNZGabJzXSZWaC5NOEbbuoPn7d5Hf+EGF0f2RW7ue5mX3ELXvwaSSFcd7kXGG4pZNxTDpFOG21oqG2UDIrdtA8+0riHa1D0kEAKq1huK+05Bg0un9w6xpc8Xx3e+u6xlOJpUaKg2AVIU2tz9MJk24dRstd96Ha98TOy5q3UHLHSuI2tox6WGJKPIAuofTgEYRBJa6K+ZhakbEjrP1o6i78pLiyQBL1wqRN8DOoUbvtx2LGTX3gnj+aC8kCKi/4lLGLlmIDwvgh7Ok1j3GqN8ypNB9LvbG8rZjMPTYmXx+iGIE412rMdY0VRq6z8WOu3XJsETsQ/38eYy9/tqiv3IVihGQ0G82WiisriROnQPvGXfTYmovOreymw6CusvnMPZ730SjsMIno2Dk3yYKUquAKF6M9oiI+yS616wn17QpVt26+fNoWLIIjRyx99IUwiDxllFME7A+TozvzlF74Tmxn0Ru7Qaab/khzbfEtzN1l8+l+nOnx7fx8KHi3zNiogjh6Vgh3pM68vBYVffZDt/VRdTWXpGdSTROiD9XVJ4zGnSb9J7dpDo7HgfKdoEkk+x+7iV8tnPQerm1+22HJJMV2Rm3q53sG28hyRh2RcSncp2PZLp2Y9RZNGSjhO65cktLSSbIbdhEy/If4zqyg4jobzsOsDMlxERtu2i+/R4KH29Byi3gRMAV/uZ8978iKWCXNk4GBItvdonENTD4BwlJJCj852PyTZupPuuzB/Rcbs16mu9YUdLFShDgdnfQ+eYqqmZOJxhd11PmdrXTsmwF3e+uw1RlBhexF8moc4lItNGIYm+eMAlDhPjoYx8kJnsbzChn6yWZpPDhJ+TWNVF18gxsVYauVatp+cH9ZQ1gUcxuOleuIn38NBJj6ils2UrL8nvJrXkfMyKGhxVBovCZoKPzLhOChCAfnfWFXjXMEflU3WpERsXpEc3lCRpGY0fXU/joE7RQQBLxFkUahphMhsSkRqLtO3Btu5DYDli6glzXqXjf8/FUWr+xoFe5kM9Gi7raux6Jux2rkQPvkCAou8PYD94XTae1sX2aAhnLzUljH+hNMegeceB41CoeNcqZfk/3wpIfmntBAgsM8ZOiMfGy0/67YcPOJ9m25YGwT0dL/oQT+lwRvNPqrfWHPxNWjfiiVLIxfZAh1qxM1ZgLrNFd/cpK0cxOOHx0y4wzXhAXnXKQ+cWCd/79sVMmnl3TOKZ5oD8fSg5q46KdFn++UfdSmYx88CHyJsacI9Y0B0HAQEfp2SmCqG4XmAv+sUPHui8P83sxwWwRtqAUjesAR5w00ylhfqEJC4tB2g42717IGiu3SBB8DZF+c6IvYuZLRSL/sHHuDJTfDZdhOYj6PxnnzjRGfhI3pqLEL6pNIPPVBOep8iwQVsyyZON4o/7FwIVzjI/mgb5XSfiQ/g5SzAsqvJBw7jNezAKMnAdMG0pbwGbgr6ZQeCxQ/w81oFL5LtWw/tdC9R3QG40xt4ky3aGzUE4CjgXGArXAvm31PLBbhO2I2SSw2ql/W1TeU/Fd4v2wkuN/AVxuOYZ36D0AAAAAAElFTkSuQmCC' height='14'> <b>{0}</b>{1}")
end)


function SendErrorMessage(serverId, message)
    TriggerServerEvent('CoreFunction:server:SendErrorMessage', serverId, message)
end

RegisterNetEvent('CoreFunction:client:SendErrorMessage', function(playerId, message)
	if GetPlayerServerId(PlayerId()) == playerId then
		TriggerEvent('chat:addMessage', { templateId = 'warning', multiline = true, args = { '', message } })
	end
end)

function AdvancedNotify(serverId, data)
    TriggerServerEvent('CoreFunction:server:AdvancedNotify', serverId, data)
end

function Notify(serverId, duration, type, title, message)
    TriggerServerEvent('CoreFunction:server:Notify', serverId, duration, type, title, message)
end

local NotifyColour = {
	['red'] 	= {title = '#C53030', content = '#909296', background = '#141517', icon = '#C53030'},
	['green'] 	= {title = '#5fb86e', content = '#909296', background = '#141517', icon = '#5fb86e'},
	['yellow'] 	= {title = '#e8c15d', content = '#909296', background = '#141517', icon = '#e8c15d'},
	['blue'] 	= {title = '#0099ff', content = '#909296', background = '#141517', icon = '#0099ff'},
}

RegisterNetEvent('CoreFunction:client:AdvancedNotify', function(data)
	lib.notify({
		id = ('core_function_%s'):format(math.random(0, 100)),
		title 			= data.title,
		description 	= data.content,
		showDuration 	= true,
		duration		= 6000,
		position 		= data.position or 'bottom-right',
		style = {
			backgroundColor = NotifyColour[data.color].background,
			color = NotifyColour[data.color].title,
			['.description'] = {
			  color = NotifyColour[data.color].content
			}
		},
		icon 			= data.icon,
		iconColor 		= NotifyColour[data.color].icon,
		iconAnimation 	= 'beatFade',
	})
end)

RegisterNetEvent('CoreFunction:client:Notify', function(duration, type, title, message)
	local data = {title = title, content = message}
	if type == 'success' then
		data.color 	= 'green'
		data.icon 	= 'check'
	elseif type == 'error' then
		data.color 	= 'red'
		data.icon 	= 'ban'
	elseif type == 'hint' then
		data.color 	= 'yellow'
		data.icon 	= 'question'
	elseif type == 'info' then
		data.color 	= 'blue'
		data.icon 	= 'info'
	elseif type == 'login' or type == 'logout' then
		data.color 	= 'yellow'
		if type == 'login' then data.icon 	= 'user-plus'
		else data.icon 	= 'user-xmark' end
	end
	lib.notify({
		id = ('core_function_%s'):format(math.random(0, 100)),
		title 			= data.title,
		description 	= data.content,
		showDuration 	= true,
		duration		= duration,
		position 		= 'bottom',
		style = {
			backgroundColor = NotifyColour[data.color].background or '#141517',
			color = NotifyColour[data.color].title,
			['.description'] = {
			  color = NotifyColour[data.color].content
			}
		},
		icon 			= data.icon,
		iconColor 		= NotifyColour[data.color].icon,
		iconAnimation 	= 'beatFade',
	})
end)

function SetPlayerRoutingBucket(playerId, routingBucket)
	TriggerServerEvent('CoreFunction:server:SetPlayerRountingBucket', playerId, routingBucket)
end

function GetPlayerRoutingBucket(playerId)
	local routingBucket = nil
	ESX.TriggerServerCallback('CoreFunction:server:GetPlayerRoutingBucket', function(cb)
		routingBucket = cb.results
	end, playerId)
	Wait(50)
	return routingBucket
end

function ArgsNull(hint, message)
    TriggerEvent('chatMessage', "", {255, 255, 255}, "Sử dụng: ~r~" .. hint .. "~w~ - " .. message)
end

function ShowNotice(msg)
    exports.notif:SendNotification({
        text = msg,
        type = 'bottomLeft',
        timeout = 1,
    })
end

local function xorshift32()
	local seed = lib.callback.await('CoreFunction:callback:GetSeed', GetPlayerServerId(PlayerId()))
    seed = seed ~ (seed << 13)
    seed = seed ~ (seed >> 17)
    seed = seed ~ (seed << 5)
    return seed & 0xFFFFFFFF
end

function Random(min, max)
    local rand = xorshift32()
    local normalized = (rand / 0xFFFFFFFF)
    return math.floor(normalized * (max - min + 1)) + min
end

function format_int(amount)
	local formatted = amount
	while true do  
		formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1,%2')
		if (k==0) then
			break
		end
	end
	return formatted
end

function Upper(str)
    return (str:gsub("^%l", string.upper))
end

function GetPlayerCash(playerId)
    local money = exports.ox_inventory:GetItemCount('money')
    return money
end


function GivePlayerCash(playerId, count)
	if GetConvar('fiveguard_enable', 'true') == 'true' then
		exports["fiveguard"]:ExecuteServerEvent("core_function:server:GivePlayerCash", playerId, count)
	else TriggerServerEvent("core_function:server:GivePlayerCash", playerId, count)
	end
    exports['vteam_2dtext']:Show2DText('~g~+$'..format_int(count))
end

function FinePlayerCash(playerId, count)
    if GetConvar('fiveguard_enable', 'true') == 'true' then
		exports["fiveguard"]:ExecuteServerEvent('core_function:server:FinePlayerCash', playerId, count)
	else TriggerServerEvent('core_function:server:FinePlayerCash', playerId, count)
	end
	exports['vteam_2dtext']:Show2DText('~r~-$'..format_int(count))
end

function EnumeratePeds()
    return coroutine.wrap(function()
        local handle, ped = FindFirstPed()
        if not handle or handle == -1 then return end
        local success
        repeat
            coroutine.yield(ped)
            success, ped = FindNextPed(handle)
        until not success
        EndFindPed(handle)
    end)
end

Citizen.CreateThread(function()
	while true do
		local Sleep = 10000
		local IsLoaded = ESX.IsPlayerLoaded()
		if IsLoaded then
			Sleep = 1000
			local results, hash = GetCurrentPedWeapon(PlayerPedId())

			if hash then
				Sleep = 10 -- prevent crashing
				if IsControlPressed(1, 21) and IsControlPressed(1, 32) then
					DisableControlAction(1, 142, true)
					DisableControlAction(1, 140, true)
					DisableControlAction(1, 263, true)
				end

				if IsControlPressed(1, 21) and IsControlPressed(1, 142) then
					DisableControlAction(1, 32, true)
					DisableControlAction(1, 140, true)
					DisableControlAction(1, 263, true)
				end
			end

			local playerPed = PlayerPedId()

			for ped in EnumeratePeds() do
				if not IsPedAPlayer(ped) and DoesEntityExist(ped) then
					-- Nếu không phải người chơi, và là NPC local
					if GetEntityHealth(ped) > 100 then
						SetEntityHealth(ped, 100) -- Giảm máu NPC còn 100
					end
				end
			end

		end
		Citizen.Wait(Sleep)
	end
end)

Citizen.CreateThread(function()
	while true do
		local Sleep = 10000
		local IsLoaded = ESX.IsPlayerLoaded()
		if IsLoaded then
			local vehicle = lib.getNearbyVehicles(GetEntityCoords(PlayerPedId()), 30, true)
			for i, v in pairs(vehicle) do
				local plate = GetVehicleNumberPlateText(v.vehicle)
				if plate then
					if not string.find(plate, 'VR') then 
						if Entity(v.vehicle).state.Locked ~= false and Entity(v.vehicle).state.Locked ~= true and GetVehicleClass(v.vehicle) ~= 13 then
							if not string.find(plate, 'GP') and not string.find(plate, 'GC') and not string.find(plate, 'VR') and not string.find(plate, 'RT') then
								SetVehicleDoorsLocked(v.vehicle, 2)
							end
						end
					end
				end
				Sleep = 3000
			end
		end
		Citizen.Wait(Sleep)
    end
end)

RegisterCommand('vehname', function(source)
	if GetPlayerAdmin() > 0 then
		local vehicle = lib.getClosestVehicle(GetEntityCoords(PlayerPedId()), 10, true)
		print(GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)))
	end
end)

local driveBy = false

Citizen.CreateThread(function()
	while true do
	
		local Sleep = 10000
		local IsLoaded = ESX.IsPlayerLoaded()
		if IsLoaded then
			Sleep = 1
			SetPlayerHealthRechargeMultiplier(PlayerId(), 0.0)

			-- These natives have to be called every frame.
			SetVehicleDensityMultiplierThisFrame(0.01) -- set traffic density to 0 
			SetRandomVehicleDensityMultiplierThisFrame(0.01) -- set random vehicles (car scenarios / cars driving off from a parking spot etc.) to 0
			SetParkedVehicleDensityMultiplierThisFrame(0.25) -- set random parked vehicles (parked car scenarios) to 0
			SetNumberOfParkedVehicles(15)

			SetPedDensityMultiplierThisFrame(1.0) -- set npc/ai peds density to 0
			SetScenarioPedDensityMultiplierThisFrame(1.0, 1.0) -- set random npc/ai peds or scenario peds to 0
			SetPedConfigFlag(PlayerPedId(), 184, true)

			--- GANG ATTACK
			SetRelationshipBetweenGroups(1, GetHashKey("AMBIENT_GANG_HILLBILLY"), GetHashKey('PLAYER'))
			SetRelationshipBetweenGroups(1, GetHashKey("AMBIENT_GANG_BALLAS"), GetHashKey('PLAYER'))
			SetRelationshipBetweenGroups(1, GetHashKey("AMBIENT_GANG_MEXICAN"), GetHashKey('PLAYER'))
			SetRelationshipBetweenGroups(1, GetHashKey("AMBIENT_GANG_FAMILY"), GetHashKey('PLAYER'))
			SetRelationshipBetweenGroups(1, GetHashKey("AMBIENT_GANG_MARABUNTE"), GetHashKey('PLAYER'))
			SetRelationshipBetweenGroups(1, GetHashKey("AMBIENT_GANG_SALVA"), GetHashKey('PLAYER'))
			SetRelationshipBetweenGroups(1, GetHashKey("GANG_1"), GetHashKey('PLAYER'))
			SetRelationshipBetweenGroups(1, GetHashKey("GANG_2"), GetHashKey('PLAYER'))
			SetRelationshipBetweenGroups(1, GetHashKey("GANG_9"), GetHashKey('PLAYER'))
			SetRelationshipBetweenGroups(1, GetHashKey("GANG_10"), GetHashKey('PLAYER'))
			SetRelationshipBetweenGroups(1, GetHashKey("FIREMAN"), GetHashKey('PLAYER'))
			SetRelationshipBetweenGroups(1, GetHashKey("MEDIC"), GetHashKey('PLAYER'))
			SetRelationshipBetweenGroups(1, GetHashKey("COP"), GetHashKey('PLAYER'))

			SetGarbageTrucks(true) -- Stop garbage trucks from randomly spawning
			SetRandomBoats(false) -- Stop random boats from spawning in the water.
			SetCreateRandomCops(false) -- disable random cops walking/driving around.
			SetCreateRandomCopsNotOnScenarios(false) -- stop random cops (not in a scenario) from spawning.
			SetCreateRandomCopsOnScenarios(false) -- stop random cops (in a scenario) from spawning.

			-- if GetSelectedPedWeapon(PlayerPedId()) == -15696115261 or IsPedInAnyVehicle(PlayerPedId(), false) then
			-- 	HideHudComponentThisFrame(14)
			-- end

			local results, hash = GetCurrentPedWeapon(PlayerPedId())
			if hash ~= -15696115261 and IsPlayerFreeAiming(PlayerId()) and IsPedInAnyVehicle(PlayerPedId(), false) then
				SetFollowVehicleCamViewMode(3)
				driveBy = true
			else
				if driveBy then
					driveBy = false
					SetFollowVehicleCamViewMode(1)
				end
			end

			for i = 1, 12 do
				EnableDispatchService(i, false)
			end
			SetPlayerWantedLevel(PlayerId(), 0, false)
			SetPlayerWantedLevelNow(PlayerId(), false)
			SetPlayerWantedLevelNoDrop(PlayerId(), 0, false)

			-- local x,y,z = table.unpack(GetEntityCoords(PlayerPedId()))
			-- ClearAreaOfVehicles(x, y, z, 1000, false, false, false, false, false)
			-- RemoveVehiclesFromGeneratorsInArea(x - 500.0, y - 500.0, z - 500.0, x + 500.0, y + 500.0, z + 500.0);
		end
		Citizen.Wait(Sleep)
	end
end)

function GetPlayerOnline(playerId)
    local results = false
    for i, v in pairs(ESX.Game.GetPlayers()) do
        if GetPlayerServerId(v) == playerId then
            results = true
        end
    end
    return results
end

Crouched = false
CrouchedForce = false
Aimed = false
Cooldown = false
PlayerInfo = {
	playerPed = PlayerPedId(),
	playerID = GetPlayerIndex(),
	nextCheck = GetGameTimer() + 1500
}
CoolDownTime = 500 -- in ms

NormalWalk = function()
	SetPedMaxMoveBlendRatio(PlayerInfo.playerPed, 1.0)
	ResetPedMovementClipset(PlayerInfo.playerPed, 0.55)
	ResetPedStrafeClipset(PlayerInfo.playerPed)
	SetPedCanPlayAmbientAnims(PlayerInfo.playerPed, true)
	SetPedCanPlayAmbientBaseAnims(PlayerInfo.playerPed, true)
	ResetPedWeaponMovementClipset(PlayerInfo.playerPed)
	Crouched = false
end

SetupCrouch = function()
	while not HasAnimSetLoaded('move_ped_crouched') do
		Citizen.Wait(5)
		RequestAnimSet('move_ped_crouched')
	end
end

RemoveCrouchAnim = function()
	RemoveAnimDict('move_ped_crouched')
end

CanCrouch = function()
	if IsPedOnFoot(PlayerInfo.playerPed) and not IsPedInAnyVehicle(PlayerInfo.playerPed, false) and not IsPedJumping(PlayerInfo.playerPed) and not IsPedFalling(PlayerInfo.playerPed) and not IsPedDeadOrDying(PlayerInfo.playerPed) then
		return true
	else
		return false
	end
end

CrouchPlayer = function()
	SetPedUsingActionMode(PlayerInfo.playerPed, false, -1, "DEFAULT_ACTION")
	SetPedMovementClipset(PlayerInfo.playerPed, 'move_ped_crouched', 0.55)
	SetPedStrafeClipset(PlayerInfo.playerPed, 'move_ped_crouched_strafing') -- it force be on third person if not player will freeze but this func make player can shoot with good anim on crouch if someone know how to fix this make request :D
	SetWeaponAnimationOverride(PlayerInfo.playerPed, "Ballistic")
	Crouched = true
	Aimed = false
end

SetPlayerAimSpeed = function()
	SetPedMaxMoveBlendRatio(PlayerInfo.playerPed, 0.2)
	Aimed = true
end

IsPlayerFreeAimed = function()
	if IsPlayerFreeAiming(PlayerInfo.playerID) or IsAimCamActive() or IsAimCamThirdPersonActive() then
		return true
	else
		return false
	end
end

CrouchLoop = function()
	SetupCrouch()
	while CrouchedForce do
		DisableFirstPersonCamThisFrame()

		local now = GetGameTimer()
		if now >= PlayerInfo.nextCheck then
			PlayerInfo.playerPed = PlayerPedId()
			PlayerInfo.playerID = GetPlayerIndex()
			PlayerInfo.nextCheck = now + 1500
		end

		local CanDo = CanCrouch()
		if CanDo and Crouched and IsPlayerFreeAimed() then
			SetPlayerAimSpeed()
		elseif CanDo and (not Crouched or Aimed) then
			CrouchPlayer()
		elseif not CanDo and Crouched then
			CrouchedForce = false
			NormalWalk()
		end

		Citizen.Wait(5)
	end
	NormalWalk()
	RemoveCrouchAnim()
end

RegisterCommand('crouch', function()
    SetPlayerCrouch()
end, false)

function SetPlayerCrouch()
    DisableControlAction(0, 36, true) -- magic
	if not Cooldown then
		CrouchedForce = not CrouchedForce

		if CrouchedForce then
			CreateThread(CrouchLoop) -- Magic Part 2 lamo
		end

		Cooldown = true
		SetTimeout(CoolDownTime, function()
			Cooldown = false
		end)
	end
end

RegisterKeyMapping('crouch', 'Crouch', 'keyboard', 'x') -- now its better player can change to any bottom they want

-- Exports --
GetPlayerCrouch = function()
	return Crouched
end
local mp_pointing = false

function startPointing()
    local ped = PlayerPedId()
    RequestAnimDict("anim@mp_point")
    while not HasAnimDictLoaded("anim@mp_point") do
        Wait(0)
    end
    SetPedCurrentWeaponVisible(ped, 0, 1, 1, 1)
    SetPedConfigFlag(ped, 36, 1)
    Citizen.InvokeNative(0x2D537BA194896636, ped, "task_mp_pointing", 0.5, 0, "anim@mp_point", 24)
    RemoveAnimDict("anim@mp_point")
end

function stopPointing()
    local ped = PlayerPedId()
    Citizen.InvokeNative(0xD01015C7316AE176, ped, "Stop")
    if not IsPedInjured(ped) then
        ClearPedSecondaryTask(ped)
    end
    if not IsPedInAnyVehicle(ped, 1) then
        SetPedCurrentWeaponVisible(ped, 1, 1, 1, 1)
    end
    SetPedConfigFlag(ped, 36, 0)
    ClearPedSecondaryTask(ped)
end

RegisterCommand('pointfinger', function()
    if not IsPedInAnyVehicle(PlayerPedId(), false) then
        if mp_pointing then
            stopPointing()
            mp_pointing = false
        else
            startPointing()
            mp_pointing = true
        end
        while mp_pointing do
            local ped = PlayerPedId()
            local camPitch = GetGameplayCamRelativePitch()
            if camPitch < -70.0 then
                camPitch = -70.0
            elseif camPitch > 42.0 then
                camPitch = 42.0
            end
            camPitch = (camPitch + 70.0) / 112.0

            local camHeading = GetGameplayCamRelativeHeading()
            local cosCamHeading = Cos(camHeading)
            local sinCamHeading = Sin(camHeading)
            if camHeading < -180.0 then
                camHeading = -180.0
            elseif camHeading > 180.0 then
                camHeading = 180.0
            end
            camHeading = (camHeading + 180.0) / 360.0

            local blocked = 0
            local nn = 0

            local coords = GetOffsetFromEntityInWorldCoords(ped, (cosCamHeading * -0.2) - (sinCamHeading * (0.4 * camHeading + 0.3)), (sinCamHeading * -0.2) + (cosCamHeading * (0.4 * camHeading + 0.3)), 0.6)
            local ray = Cast_3dRayPointToPoint(coords.x, coords.y, coords.z - 0.2, coords.x, coords.y, coords.z + 0.2, 0.4, 95, ped, 7);
            nn,blocked,coords,coords = GetRaycastResult(ray)

            Citizen.InvokeNative(0xD5BB4025AE449A4E, ped, "Pitch", camPitch)
            Citizen.InvokeNative(0xD5BB4025AE449A4E, ped, "Heading", camHeading * -1.0 + 1.0)
            Citizen.InvokeNative(0xB0A6CFD2C69C1088, ped, "isBlocked", blocked)
            Citizen.InvokeNative(0xB0A6CFD2C69C1088, ped, "isFirstPerson", Citizen.InvokeNative(0xEE778F8C7E1142E2, Citizen.InvokeNative(0x19CAFA3C87F7C2FF)) == 4)
            Wait(1)
        end
    end
end)
RegisterKeyMapping('pointfinger', 'Point Finger', 'keyboard', 'B')

function Draw3DText(coords, r, g, b, text)
    SetTextColour(r, g, b, 255)
    SetTextScale(0.3, 0.3)
    SetTextFont(0)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(coords.x, coords.y, coords.z+0.95, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end


RegisterCommand('pid', function(source)
	Wait(5000)
	while IsControlPressed(0, 213) do
        local Sleep = 5
		local players = lib.getNearbyPlayers(GetEntityCoords(PlayerPedId()), 10, true)
		for i, v in pairs(players) do
			if not Player(GetPlayerServerId(v.id)).state.Flying then
				Draw3DText(GetEntityCoords(v.ped)+vec3(0.0,0.0,0.2), 255, 255, 255, ('[%s]'):format(GetPlayerServerId(v.id)))
			end
		end
		Citizen.Wait(Sleep)
    end
end)

RegisterKeyMapping('pid', 'Show Player ID', 'keyboard', 'HOME') -- now its better player can change to any bottom they want


-- RegisterCommand('wheelchair', function()
--     if LocalPlayer.state.factionCategory == 'medic' or GetPlayerAdmin() == 5 then
--         LoadModel('prop_wheelchair_01')
--         local wheelchair = CreateObject(GetHashKey('prop_wheelchair_01'), GetEntityCoords(PlayerPedId()), true)
--     end
-- end, false)

-- RegisterCommand('removewheelchair', function()
--     if LocalPlayer.state.factionCategory == 'medic' or GetPlayerAdmin() == 5 then

--         local wheelchair = GetClosestObjectOfType(GetEntityCoords(PlayerPedId()), 15.0, GetHashKey('prop_wheelchair_01'))

--         print(wheelchair)
--         print(DoesEntityExist(wheelchair))
--         if DoesEntityExist(wheelchair) then
--             DeleteObject(wheelchair)
--             DeleteEntity(wheelchair)
--         end
--     end
-- end, false)

-- Citizen.CreateThread(function()
-- 	while true do
-- 		local Sleep = 500

-- 		local ped = PlayerPedId()
-- 		local pedCoords = GetEntityCoords(ped)

-- 		local closestObject = GetClosestObjectOfType(pedCoords, 3.0, GetHashKey("prop_wheelchair_01"), false)

-- 		if DoesEntityExist(closestObject) then
-- 			Sleep = 5

-- 			local wheelChairCoords = GetEntityCoords(closestObject)
-- 			local wheelChairForward = GetEntityForwardVector(closestObject)
			
-- 			local sitCoords = (wheelChairCoords + wheelChairForward * - 0.5)
-- 			local pickupCoords = (wheelChairCoords + wheelChairForward * 0.3)

-- 			if GetDistanceBetweenCoords(pedCoords, sitCoords, true) <= 1.0 then
--                 print(sitCoords)
-- 				Draw3DText(sitCoords-vector(0.0,0.0,1.0), 255, 255, 255, "[E] Ngoi")

-- 				if IsControlJustPressed(0, 38) then
-- 					Sit(closestObject)
-- 				end
-- 			end

--             if LocalPlayer.state.factionCategory == 'medic' or GetPlayerAdmin() == 5 then
--                 if GetDistanceBetweenCoords(pedCoords, pickupCoords, true) <= 1.0 then
--                     Draw3DText(pickupCoords-vector(0.0,0.0,0.5), 255, 255, 255, "[E] De day")

--                     if IsControlJustPressed(0, 38) then
--                         PickUp(closestObject)
--                     end
--                 end
--             end
-- 		end

-- 		Citizen.Wait(Sleep)
-- 	end
-- end)

-- Sit = function(wheelchairObject)
-- 	local closestPlayer, closestPlayerDist = GetClosestPlayer()

-- 	if closestPlayer ~= nil and closestPlayerDist <= 1.5 then
-- 		if IsEntityPlayingAnim(GetPlayerPed(closestPlayer), 'missfinale_c2leadinoutfin_c_int', '_leadin_loop2_lester', 3) then
-- 			ShowNotification("Somebody is already using the wheelchair!")
-- 			return
-- 		end
-- 	end

-- 	LoadAnim("missfinale_c2leadinoutfin_c_int")

-- 	AttachEntityToEntity(PlayerPedId(), wheelchairObject, 0, 0, 0.0, 0.4, 0.0, 0.0, 180.0, 0.0, false, false, false, false, 2, true)

-- 	local heading = GetEntityHeading(wheelchairObject)

    
-- 	while IsEntityAttachedToEntity(PlayerPedId(), wheelchairObject) do
-- 		Citizen.Wait(5)

-- 		if IsPedDeadOrDying(PlayerPedId()) then
-- 			DetachEntity(PlayerPedId(), true, true)
-- 		end

-- 		if not IsEntityPlayingAnim(PlayerPedId(), 'missfinale_c2leadinoutfin_c_int', '_leadin_loop2_lester', 3) then
-- 			TaskPlayAnim(PlayerPedId(), 'missfinale_c2leadinoutfin_c_int', '_leadin_loop2_lester', 8.0, 8.0, -1, 69, 1, false, false, false)
-- 		end

-- 		if IsControlPressed(0, 32) then
-- 			local x, y, z  = table.unpack(GetEntityCoords(wheelchairObject) + GetEntityForwardVector(wheelchairObject) * -0.02)
-- 			SetEntityCoords(wheelchairObject, x,y,z)
-- 			PlaceObjectOnGroundProperly(wheelchairObject)
-- 		end

-- 		if IsControlPressed(1,  34) then
-- 			heading = heading + 0.4

-- 			if heading > 360 then
-- 				heading = 0
-- 			end

-- 			SetEntityHeading(wheelchairObject,  heading)
-- 		end

-- 		if IsControlPressed(1,  9) then
-- 			heading = heading - 0.4

-- 			if heading < 0 then
-- 				heading = 360
-- 			end

-- 			SetEntityHeading(wheelchairObject,  heading)
-- 		end

-- 		if IsControlJustPressed(0, 76) then
-- 			DetachEntity(PlayerPedId(), true, true)

-- 			local x, y, z = table.unpack(GetEntityCoords(wheelchairObject) + GetEntityForwardVector(wheelchairObject) * - 0.7)

-- 			SetEntityCoords(PlayerPedId(), x,y,z)
-- 		end
-- 	end
-- end

-- PickUp = function(wheelchairObject)
-- 	local closestPlayer, closestPlayerDist = GetClosestPlayer()

-- 	if closestPlayer ~= nil and closestPlayerDist <= 1.5 then
-- 		if IsEntityPlayingAnim(GetPlayerPed(closestPlayer), 'anim@heists@box_carry@', 'idle', 3) then
-- 			ShowNotification("Somebody is already driving the wheelchair!")
-- 			return
-- 		end
-- 	end

-- 	NetworkRequestControlOfEntity(wheelchairObject)

-- 	LoadAnim("anim@heists@box_carry@")

-- 	AttachEntityToEntity(wheelchairObject, PlayerPedId(), GetPedBoneIndex(PlayerPedId(),  28422), -0.00, -0.3, -0.73, 195.0, 180.0, 180.0, 0.0, false, false, true, false, 2, true)

-- 	while IsEntityAttachedToEntity(wheelchairObject, PlayerPedId()) do
-- 		Citizen.Wait(5)

-- 		if not IsEntityPlayingAnim(PlayerPedId(), 'anim@heists@box_carry@', 'idle', 3) then
-- 			TaskPlayAnim(PlayerPedId(), 'anim@heists@box_carry@', 'idle', 8.0, 8.0, -1, 50, 0, false, false, false)
-- 		end

-- 		if IsPedDeadOrDying(PlayerPedId()) then
-- 			DetachEntity(wheelchairObject, true, true)
-- 		end

-- 		if IsControlJustPressed(0, 76) then
-- 			DetachEntity(wheelchairObject, true, true)
--             ClearPedTasksImmediately(PlayerPedId())
-- 		end
-- 	end

-- 	StopAnimTask(PlayerPedId(), 'anim@heists@box_carry@', 'idle', 1.0)
-- end

-- DrawText3Ds = function(coords, text, scale)
-- 	local x,y,z = coords.x, coords.y, coords.z
-- 	local onScreen, _x, _y = World3dToScreen2d(x, y, z)
-- 	local pX, pY, pZ = table.unpack(GetGameplayCamCoords())

-- 	SetTextScale(scale, scale)
-- 	SetTextFont(4)
-- 	SetTextProportional(1)
-- 	SetTextEntry("STRING")
-- 	SetTextCentre(1)
-- 	SetTextColour(255, 255, 255, 215)

-- 	AddTextComponentString(text)
-- 	DrawText(_x, _y)

-- 	local factor = (string.len(text)) / 370

-- 	DrawRect(_x, _y + 0.0150, 0.030 + factor, 0.025, 41, 11, 41, 100)
-- end

-- GetPlayers = function()
--     local players = {}

--     for i = 0, 31 do
--         if NetworkIsPlayerActive(i) then
--             table.insert(players, i)
--         end
--     end

--     return players
-- end

-- GetClosestPlayer = function()
-- 	local players = GetPlayers()
-- 	local closestDistance = -1
-- 	local closestPlayer = -1
-- 	local ply = GetPlayerPed(-1)
-- 	local plyCoords = GetEntityCoords(ply, 0)
	
-- 	for index,value in ipairs(players) do
-- 		local target = GetPlayerPed(value)
-- 		if(target ~= ply) then
-- 			local targetCoords = GetEntityCoords(GetPlayerPed(value), 0)
-- 			local distance = Vdist(targetCoords["x"], targetCoords["y"], targetCoords["z"], plyCoords["x"], plyCoords["y"], plyCoords["z"])
-- 			if(closestDistance == -1 or closestDistance > distance) then
-- 				closestPlayer = value
-- 				closestDistance = distance
-- 			end
-- 		end
-- 	end
	
-- 	return closestPlayer, closestDistance
-- end

-- LoadAnim = function(dict)
-- 	while not HasAnimDictLoaded(dict) do
-- 		RequestAnimDict(dict)
		
-- 		Citizen.Wait(1)
-- 	end
-- end

-- LoadModel = function(model)
-- 	while not HasModelLoaded(model) do
-- 		RequestModel(model)
		
-- 		Citizen.Wait(1)
-- 	end
-- end

-- ShowNotification = function(msg)
-- 	SetNotificationTextEntry('STRING')
-- 	AddTextComponentSubstringWebsite(msg)
-- 	DrawNotification(false, true)
-- end

RegisterCommand('id', function(source, args)
	local playerId = GetPlayerServerId(PlayerId())
	local nameFind = table.concat(args, " ")
	if GetPlayerAdmin() < 5 then return noAccess(5) end

    if string.len(nameFind) == 0 then return v:SendClientMessage(playerId, 255, 255, 255, "Sử dụng: ~r~/id [tên nhân vật]~w~ - Dùng để kiểm tra người chơi trực tuyến.") end

	ESX.TriggerServerCallback('CoreFunction:server:FindPlayer', function(cb)
		if cb then
			for i, v in pairs(cb) do
				if v.name then
					local id = ''
					if GetPlayerAdmin() > 0 then id = ('[%s] '):format(v.id) end
					if v.afk then -- isAFK_Sec
						if type(v.min) == 'number' and v.min > 0 then
							SendClientMessage(playerId, 255, 255, 255, ('~s~(( %sCharacter: ~g~%s~s~ - Tình trạng: ~r~AFK~s~ [%s phút %s giây] ))'):format(id, v.name, v.min, v.sec or 0))
						end
						if type(v.sec) == 'number' and v.sec > 0 and type(v.min) == 'number' and v.min == 0 | nil then
							SendClientMessage(playerId, 255, 255, 255, ('~s~(( %sCharacter: ~g~%s~s~ - Tình trạng: ~r~AFK~s~ [%s giây] ))'):format(id, v.name, v.sec or 0))
						end
					else
						SendClientMessage(playerId, 255, 255, 255, ('~s~(( %sCharacter: ~g~%s~s~ - Tình trạng: ~g~Hoạt động~s~ ))'):format(id, v.name))
					end
				end
			end
		end
	end, nameFind)
end)

-- AddEventHandler('ox_inventory:currentWeapon', function(currentWeapon)
-- 	CurrentWeapon = currentWeapon
-- 	while true do
-- 		local Sleep = 1
-- 		if IsPedShooting(PlayerPedId()) then
-- 			if CurrentWeapon.metadata.ammo == 0 then
-- 				local title 	= ('Phát hiện nghi vấn Bug Ammo (%s)'):format(LocalPlayer.state.playerName)

-- 				local items = ''
-- 				local inventory = exports.ox_inventory:GetPlayerItems()
-- 				for i, v in pairs(inventory) do
-- 					if json.encode(v.metadata) ~= '[]' then
-- 						items = ('%s%s. %s **(Count: %s)**\n'):format(items, i, v.name, v.count)
-- 						items = ('%s> *(Metadata: %s)*\n'):format(items, json.encode(v.metadata))
-- 					else
-- 						items = ('%s%s. %s **(Count: %s)**\n'):format(items, i, v.name, v.count)
-- 					end
-- 				end
-- 				local content 	= ('Current Weapon Name: **%s** (Serial: **%s**)\n\n%s'):format(currentWeapon.name, currentWeapon.metadata.serial, items)
-- 				TriggerServerEvent('AdminLog:server:AddLog', 'ammo', 'red', title, content)
-- 				Wait(1000)
-- 			end
-- 		end
-- 		Wait(Sleep)
-- 	end
-- end)


-- local CurrentWeapon = nil
-- local WeaponThreadRunning = false
-- local WeaponsByHash = exports.Weapon:GetWeaponsByHash()

-- AddEventHandler('ox_inventory:currentWeapon', function(currentWeapon)
-- 	-- print('Debug: currentWeapon', currentWeapon)
--     CurrentWeapon = currentWeapon
	
--     if not CurrentWeapon then
--         WeaponThreadRunning = false
--         return
--     end


--     if not WeaponThreadRunning then
--         WeaponThreadRunning = true

--         CreateThread(function()
--             while WeaponThreadRunning do
--                 local Sleep = 500

--                 if CurrentWeapon then
-- 					local hash = CurrentWeapon.hash

--                     if WeaponsByHash[hash] then
--                         Sleep = 70
-- 					else
-- 						Sleep = 1000
--                     end
					
--                     if IsPedShooting(PlayerPedId()) then
--                         Sleep = 1
--                         if CurrentWeapon.metadata.ammo == 0 then
--                             local title = ('Phát hiện nghi vấn Bug Ammo (%s)'):format(LocalPlayer.state.playerName)

--                             local items = ''
--                             local inventory = exports.ox_inventory:GetPlayerItems()
--                             for i, v in pairs(inventory) do
--                                 if json.encode(v.metadata) ~= '[]' then
--                                     items = ('%s%s. %s **(Count: %s)**\n'):format(items, i, v.name, v.count)
--                                     items = ('%s> *(Metadata: %s)*\n'):format(items, json.encode(v.metadata))
--                                 else
--                                     items = ('%s%s. %s **(Count: %s)**\n'):format(items, i, v.name, v.count)
--                                 end
--                             end

--                             local content = ('Current Weapon Name: **%s** (Serial: **%s**)\n\n%s')
--                                 :format(CurrentWeapon.name, CurrentWeapon.metadata.serial, items)

--                             TriggerServerEvent('AdminLog:server:AddLog', 'ammo', 'red', title, content)

--                             Wait(1000) -- cooldown so it won’t spam
--                         end
--                     end
--                 end

--                 -- print('Debug: Weapon Thread Sleep', Sleep)
--                 Wait(Sleep)
--             end
--             WeaponThreadRunning = false
--         end)
--     end
-- end)
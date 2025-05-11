local v = exports.core_function

RegisterCommand('whitelist', function()
	if v:GetPlayerAdmin() < 5  then return v:noAccess(5) end

	ShowWhitelistMenu()
end)

function ShowWhitelistMenu()
	SetNuiFocus(true, true)
	SendNUIMessage({
		display = true,
		type = 'whitelist',
		first = true,
	})
	ESX.TriggerServerCallback('Whitelist:server:GetData', function(data)
		print(json.encode(data))
		for i = 1, #data do
			SendNUIMessage({
				display = true,
				type = 'whitelist',
				SteamID = data[i].SteamID,
				AddBy 	= data[i].AddBy
			})
		end
	end)
end

RegisterNUICallback('RemoveID', function(data, cb)
	ESX.TriggerServerCallback('Whitelist:server:RemoveID', function(cb)
		if cb then
			ShowWhitelistMenu()
		end
	end, data.steamId)
	cb('ok')
end)

RegisterNUICallback('AddID', function(data, cb)
	ESX.TriggerServerCallback('Whitelist:server:AddID', function(cb)
		if cb then
			ShowWhitelistMenu()
		else
			v:SendErrorMessage(GetPlayerServerId(PlayerId()), 'Steam ID này ~r~đã có~w~ trong Whitelist.')
		end
	end, data.steamId)
	cb('ok')
end)


RegisterNUICallback('CloseMenu', function(data, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false
    })
    cb('ok')
end)

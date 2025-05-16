
function UpdateStateBag(playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    MySQL.Async.fetchAll('SELECT settings FROM users WHERE identifier = @identifier', {
		['@identifier'] = xPlayer.identifier
	}, function(results)
        results = json.decode(results[1].settings)

        local toggleData = {
            ooc     = 0,
            pm      = 0,
            fooc    = 0,
            hud     = 0,
            discord = 0,
            keybind = 0,
            drugsell = 0,
        }
        if results then
            toggleData = {
                ooc     = results.toggle['ooc'],
                pm      = results.toggle['pm'],
                fooc    = results.toggle['fooc'],
                hud     = results.toggle['hud'],
                discord = results.toggle['discord'],
                keybind = results.toggle['keybind'],
                drugsell = results.toggle['drugsell'],
            }
            TriggerClientEvent('vSettings:client:UpdateStateBag', playerId, toggleData)
            TriggerClientEvent('vHud:client:ChangeHUD', playerId, tonumber(results.toggle['hud']))
        end
	end)
end

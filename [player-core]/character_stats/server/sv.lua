ESX = exports["es_extended"]:getSharedObject()


ESX.RegisterServerCallback('charstats:server:getPlayerStats', function(src, cb, source)

    local timestamp = os.date("%d/%m/%Y ^5-~s~ %X");

    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then return end
    local getPlayerName = xPlayer.getName()
    local identifier = xPlayer.getIdentifier()

    local bank = xPlayer.getAccount("bank").money

    MySQL.Async.fetchAll('SELECT faction, gang, jobdata FROM users WHERE identifier = @identifier', {
		['@identifier'] = identifier
	}, function(results)
        facResults = json.decode(results[1].faction)
        gangResults = json.decode(results[1].gang)
        jobResults = json.decode(results[1].jobdata)

        cb({
            timestamp = timestamp,
            fivem = GetPlayerName(src), name = getPlayerName, slot = string.sub(identifier, 5, 5),
            bank = bank,
            mainjob = jobResults.main, sidejob = jobResults.side,
            faction = facResults, gang = gangResults
        })
	end)
end)

lib.callback.register('CharacterStats:callback:GetServerTime', function()
    return ('%s:%s:%s - %s'):format(os.date('%H'), os.date('%M'), os.date('%S'), os.date("%d/%m/%Y"))
end)
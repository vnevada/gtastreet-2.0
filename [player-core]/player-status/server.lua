RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    MySQL.Async.fetchAll('SELECT player_status FROM users WHERE identifier = @identifier', {
		['@identifier'] = xPlayer.identifier
	}, function(results)
        local results = json.decode(results[1].status)

        local thirst, hunger = 0, 0
        if results then
            for i = 1, #results do
                if results[i].label == 'hunger' then
                    hunger = results[i].value
                elseif results[i].label == 'thirst' then
                    thirst = results[i].value
                end
                -- if results[i].label == 'hunger' or results[i].label == 'thirst' then
                --     local status = {{label = "hunger", value = 100}, {label = "thirst", value = 100}}
                --     MySQL.Async.fetchAll('UPDATE users SET status = ? WHERE identifier = ?', {json.encode(status), xPlayer.identifier})
                -- end
            end
            TriggerClientEvent('PlayerStatus:client:UpdateStateBag', player, hunger, thirst, xPlayer.getName())
        end
	end)
end)


function GetPlayerStatus(playerId)
    local data = {
        hunger = Player(playerId).state.Hunger,
        thirst = Player(playerId).state.Thirst
    }
    return data
end

-- AddEventHandler('esx:playerDropped', function(playerId, reason)
--     print('a', GetPlayerHunger(playerId))
--     for i, v in ipairs(GetPlayers()) do
--         print(i, v)
--     end
-- end)

AddEventHandler('esx:playerDropped', function(playerId, reason)
    local status = GetPlayerStatus(playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
	MySQL.Async.fetchAll('SELECT player_status FROM users WHERE identifier = @identifier', {
		['@identifier'] = xPlayer.identifier
	}, function(results)
        local results = json.decode(results[1].status)
        if status.thirst and status.hunger then
            if tonumber(status.thirst) > 0 and tonumber(status.hunger) > 0 then
                results = {
                    {label = 'hunger', value = tonumber(status.hunger)},
                    {label = 'thirst', value = tonumber(status.thirst)}
                } 
            else
                results = {
                    {label = 'hunger', value = 10},
                    {label = 'thirst', value = 10}
                }
            end
        else
            results = {
                {label = 'hunger', value = 10},
                {label = 'thirst', value = 10}
            } 
        end
        print(tonumber(status.thirst), tonumber(status.hunger), json.encode(results))
        MySQL.Async.fetchAll('UPDATE users SET player_status = ? WHERE identifier = ?', {json.encode(results), xPlayer.identifier})
	end)
end)
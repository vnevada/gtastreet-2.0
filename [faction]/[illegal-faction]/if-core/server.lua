
function UpdatePlayerStateBag(playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    MySQL.Async.fetchAll('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier}, function(results)
        local playerFaction = json.decode(results[1].gang)
        local data = nil
        MySQL.Async.fetchAll('SELECT * FROM faction WHERE name = name', {playerFaction.name}, function(results)
            local factionData

            for i = 1, #results do
                if results[i].name == playerFaction.name then
                    factionData = results[i]
                end
            end
            if factionData then
                if playerFaction.name == factionData.name then
                    local div = json.decode(factionData.division)
                    for d = 1, #div do
                        if tonumber(div[d].id) == tonumber(playerFaction.division) then
                            division = div[d].name
                        end
                    end
                    local rank = 'nil'
                    for i, v in pairs(json.decode(factionData.rank)) do
                        if v.id == playerFaction.rank then
                            rank = v.name
                        end
                    end
                    data = {
                        pName  = xPlayer.getName(),
                        name   = factionData.name,
                        tag    = factionData.tag,
                        type   = factionData.type,
                        category = factionData.category,
                        colour = factionData.colour,
                        div    = division,
                        rank   = rank,
                    }
                end
            end
            TriggerClientEvent('GangEvent:client:UpdateStateBag', playerId, data)
        end)
    end)
end

RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    UpdatePlayerStateBag(player)
end)

RegisterServerEvent('GangEvent:server:UpdatePlayerStatebag', function(playerId)
    UpdatePlayerStateBag(playerId)
end)



RegisterServerEvent('GangEvent:server:message', function(playerId, gangName, rgb, message)
    TriggerClientEvent("GangEvent:client:message", -1, playerId, gangName, rgb, message)
end)
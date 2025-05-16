RegisterServerEvent('jobCore:server:SetPlayerJob', function(playerId, jobName, jobSide)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    MySQL.Async.fetchAll('SELECT * FROM users WHERE identifier = @identifier', {['@identifier'] = xPlayer.identifier
    }, function(results)

        local jobData = json.decode(results[1].jobdata)
        local main, side = 'Không có', 'Không có'
        if jobSide == 'main' then
            main = jobName
            side = jobData.side
        else 
            main = jobData.main
            side = jobName
        end

        local job = {
            ['main'] = main,
            ['side'] = side
        }
        TriggerClientEvent('jobCore:client:UpdateStateBag', playerId, main, side)
        MySQL.Async.fetchAll('UPDATE users SET jobdata = @job WHERE identifier = @identifier', {
            ['@job'] = json.encode(job),
            ['@identifier'] = xPlayer.identifier
        })
    end)
end)

RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    MySQL.Async.fetchAll('SELECT * FROM users WHERE identifier = @identifier', {['@identifier'] = xPlayer.identifier
    }, function(results)
        local jobData = json.decode(results[1].jobdata)
        local main, side = jobData.main, jobData.side
        TriggerClientEvent('jobCore:client:UpdateStateBag', player, main, side)
    end)
end)

-- RegisterServerEvent('JobVehicle:server:SetStateBag', function(playerId, vehicleId)
--     vehId = NetworkGetEntityFromNetworkId(vehicleId)
--     Entity(vehId).state:set('VehicleJob', playerId, true)
--     print(vehId, Entity(vehId).state.VehicleJob)
-- end)
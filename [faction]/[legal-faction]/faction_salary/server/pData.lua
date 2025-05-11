RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    local response = MySQL.query.await('SELECT fSalary FROM users WHERE identifier = ?', {xPlayer.identifier})
    local salary = json.decode(response[1].fSalary)
    local data = {
        hours = salary.hours,
        minutes = salary.minutes,
        seconds = salary.seconds,
    }
    TriggerClientEvent('FactionSalary:client:UpdatePlayerSalary', player, data)


    local pData = MySQL.query.await('SELECT * FROM salary_player WHERE pName = ?', {xPlayer.getName()})

    if json.encode(pData) ~= '[]' then
        local sData = json.decode(pData[1].salaryData)
        if sData.takeDate < os.time() then
            MySQL.query.await('DELETE FROM salary_player WHERE pName = ?', {xPlayer.getName()})
        end
    end
end)

function GetPlayerSalary(playerId)
    local data = {
        hours   = Player(playerId).state.Salary.hours,
        minutes = Player(playerId).state.Salary.minutes,
        seconds = Player(playerId).state.Salary.seconds
    }
    return data
end

AddEventHandler('esx:playerDropped', function(playerId, reason)
    local salary = GetPlayerSalary(playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
	
    if Player(playerId).state.factionType == 'gov' then
        local data = {
            hours   = salary.hours or 0,
            minutes = salary.minutes or 0,
            seconds = salary.seconds or 0,
        }

        MySQL.query.await('UPDATE users SET fSalary = ? WHERE identifier = ?', {json.encode(data), xPlayer.identifier})
    end
end)
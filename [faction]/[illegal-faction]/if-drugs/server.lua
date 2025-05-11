local ox_inventory = exports.ox_inventory

function SendError(playerId, message)
    TriggerClientEvent('DrugCore:client:SendErrorMessage', playerId, playerId, message)
end

function SendMessage(playerId, message)
    TriggerClientEvent('DrugCore:client:SendClientMessage', playerId, playerId, message)
end

ESX.RegisterServerCallback('DrugCore:client:GetPlayerAddiction', function(src, cb, playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)

    if xPlayer then
        local results = MySQL.query.await('SELECT addiction FROM users WHERE identifier = ?', {xPlayer.identifier})
        cb(results[1].addiction)
    end
end)

RegisterServerEvent('DrugCore:client:SetPlayerAddiction', function(playerId, value)
    local xPlayer = ESX.GetPlayerFromId(playerId)

    if xPlayer then
        local results = MySQL.query.await('SELECT addiction FROM users WHERE identifier = ?', {xPlayer.identifier})
        MySQL.query.await('UPDATE users SET addiction = ? WHERE identifier = ?', {(results[1].addiction or 0) + value, xPlayer.identifier})
    end
end)
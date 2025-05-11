--  MySQL.insert.await('INSERT INTO table_name (identifier) VALUES (?)', {xPlayer.identifier})
--  MySQL.query.await('SELECT * FROM table_name WHERE identifier = ?', {xPlayer.identifier})
--  MySQL.query.await('DELETE FROM table_name WHERE id = ?', {id})



ESX.RegisterServerCallback('PayTicket:server:VehicleTicket', function(source, cb, playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    if xPlayer then

        local vehicle_data = MySQL.query.await('SELECT * FROM vehicle_core WHERE identifier = ?', {xPlayer.identifier})
        local response = MySQL.query.await('SELECT * FROM ticket WHERE type = "vehicle"', {})

        local data = {}
        for i, v in pairs(vehicle_data) do
            for _, ticket in pairs(response) do
                if v.plate == ticket.identifier then
                    table.insert(data, response[_])
                end
            end
        end
        cb(data)
    end
end)

ESX.RegisterServerCallback('PayTicket:server:CitizenTicket', function(source, cb, playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    if xPlayer then
        local response = MySQL.query.await('SELECT * FROM ticket WHERE identifier = ?', {xPlayer.identifier})
        cb(response)
    end
end)


ESX.RegisterServerCallback('PayTicket:server:RemoveTicket', function(source, cb, id, price)
    exports.ox_inventory:RemoveItem(source, 'money', price)
    MySQL.query.await('DELETE FROM ticket WHERE id = ?', {id})
    cb(true)
end)


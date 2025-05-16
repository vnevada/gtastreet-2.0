ESX.RegisterServerCallback('AdvancedPet:server:GetPetData', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    local response = MySQL.query.await('SELECT * FROM advanced_pet WHERE identifier = ?', {xPlayer.identifier})
    cb(response)
end)

RegisterServerEvent('AdvancedPet:server:CreatePet', function(playerId, model)
    local xPlayer = ESX.GetPlayerFromId(playerId)

    MySQL.insert.await('INSERT INTO advanced_pet (identifier, model, name) VALUES (?, ?, ?)', {
        xPlayer.identifier, model, 'Huskyhaha'
    })
end)

ESX.RegisterServerCallback('AdvancedPet:server:GetPedFromId', function(source, cb, id)
    local response = MySQL.query.await('SELECT * FROM advanced_pet WHERE id = ?', {id})
    cb(response)
end)

RegisterServerEvent('AdvancedPet:server:ChangeName', function(id, name)
    MySQL.query.await('UPDATE advanced_pet SET name = ? WHERE id = ?', {name, id})
end)
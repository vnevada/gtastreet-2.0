
local DescriptionData = {}

RegisterServerEvent('DescriptionMarker:server:SyncDescription', function()
    local response = MySQL.query.await('SELECT * FROM description_marker', {})
    DescriptionData = response
    TriggerClientEvent('DescriptionMarker:client:SyncDescription', -1, DescriptionData)
end)

RegisterServerEvent('DescriptionMarker:server:Create', function(playerId, coords, date, content, image)
    local xPlayer = ESX.GetPlayerFromId(playerId)

    if image then
        MySQL.insert.await('INSERT INTO description_marker (createBy, coords, description, date, image) VALUES (?, ?, ?, ?, ?)', {
            xPlayer.getName(), json.encode(coords), content, os.time()+date*86400, image
        })
    else
        MySQL.insert.await('INSERT INTO description_marker (createBy, coords, description, date) VALUES (?, ?, ?, ?)', {
            xPlayer.getName(), json.encode(coords), content, os.time()+date*86400
        })
    end
    TriggerEvent('DescriptionMarker:server:SyncDescription')
end)

ESX.RegisterServerCallback('DescriptionMarker:server:GetData', function(src, cb, id)
    local xPlayer = ESX.GetPlayerFromId(src)
    local response = MySQL.query.await('SELECT * FROM description_marker WHERE id = ?', {id})
    cb(xPlayer.getName() == response[1].createBy)
end)

RegisterServerEvent('DescriptionMarker:server:Remove', function(id)
    MySQL.Async.fetchAll('DELETE FROM description_marker WHERE id = ?', {id})
    TriggerEvent('DescriptionMarker:server:SyncDescription')
end)

Citizen.CreateThread(function()
    while true do
        Wait(2000)
        for i = 1, #DescriptionData do
            if DescriptionData[i].date < os.time() then
                MySQL.Async.fetchAll('DELETE FROM description_marker WHERE id = ?', {DescriptionData[i].id})
                TriggerEvent('DescriptionMarker:server:SyncDescription')
            end
        end
    end
end)
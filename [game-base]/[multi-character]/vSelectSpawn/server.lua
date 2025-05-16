AddEventHandler('esx:playerDropped', function(playerId, reason)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    MySQL.query.await('UPDATE users SET Respawn = ? WHERE identifier = ?', {os.time()+3600, xPlayer.identifier})
end)

RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    local res = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
    if json.encode(res) ~= '[]' then
        if res[1].appearance ~= nil then
            if res[1].Respawn < os.time() then
                TriggerClientEvent('vSelectSpawn:client:SelectSpawn', player)
            end
        end
    end
end)

lib.callback.register('vSelectSpawn:client:GetSpawnData', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    local PlayerData = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})

    local HouseData = MySQL.query.await('SELECT * FROM 0r_houses WHERE owner = ?', {xPlayer.identifier})
    local ApartmentData = MySQL.query.await('SELECT * FROM 0resmon_apartment_rooms WHERE pid = ?', {PlayerData[1].id})
    return HouseData, ApartmentData
end)

lib.callback.register('vSelectSpawn:client:GetDataFromData', function(source, data)
    local xPlayer = ESX.GetPlayerFromId(source)
    if data.type == 'housing' then
        return MySQL.query.await('SELECT coords FROM 0r_houses WHERE hcode = ?', {data.dataid})
    end
end)
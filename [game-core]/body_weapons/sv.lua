ESX.RegisterServerCallback('BodyWeapon:server:AddedBodyWeapon', function(playerId, cb, coords, info)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local objectCoords = {
        x = coords.x, y = coords.y, z = coords.z,
        rx = coords.px, ry = coords.py, rz = coords.pz,
    }
    local objectInfo = {
        name = info.weapon, label = info.weaponName, bone = info.bone, weaponName = info.weaponItem
    }
    MySQL.Async.fetchAll('SELECT * FROM body_weapon WHERE id = ? AND weapon = ?', {xPlayer.identifier, info.weaponName}, function(results)
        if json.encode(results[1]) == 'null' then
            MySQL.insert.await('INSERT INTO body_weapon (id, weapon, coords, info) VALUES\n\
                                                        (@id, @weapon, @coords, @info)', {
                ['@id'] = xPlayer.identifier,
                ['@weapon'] = info.weaponName,
                ['@coords'] = json.encode(objectCoords),
                ['@info'] = json.encode(objectInfo)
            })
            cb(true)
        else
            MySQL.Async.fetchAll('UPDATE body_weapon SET coords = ?, info = ? WHERE id = ? AND weapon = ?', {
                json.encode(objectCoords), json.encode(objectInfo),
                xPlayer.identifier, info.weaponName
            })
            cb(true)
        end
    end)
end)

RegisterServerEvent('BodyWeapon:server:GetBodyWeapon', function(playerId, weaponName)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    if xPlayer then
        MySQL.Async.fetchAll('SELECT * FROM body_weapon WHERE id = ? AND weapon = ?', {xPlayer.identifier, weaponName}, function(results)
            if json.encode(results[1]) ~= 'null' then
                TriggerClientEvent('BodyWeapon:server:SyncBodyWeapon', playerId, results[1].coords, results[1].info)
            end
        end)
    end
end)
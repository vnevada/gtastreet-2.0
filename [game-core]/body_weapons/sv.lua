ESX.RegisterServerCallback('BodyWeapon:server:AddedBodyWeapon', function(playerId, cb, coords, info)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local objectCoords = {
        x = coords.x, y = coords.y, z = coords.z,
        rx = coords.px, ry = coords.py, rz = coords.pz,
    }
    -- Added boneName to be stored in the database for easier UI display
    local objectInfo = {
        name = info.weapon, 
        label = info.weaponName, 
        bone = info.bone, 
        boneName = info.boneName, -- Added this line
        weaponName = info.weaponItem
    }

    MySQL.Async.fetchAll('SELECT * FROM body_weapon WHERE id = @id AND weapon = @weapon', {
        ['@id'] = xPlayer.identifier,
        ['@weapon'] = info.weaponItem
    }, function(results)
        if #results == 0 then
            MySQL.Async.execute('INSERT INTO body_weapon (id, weapon, coords, info) VALUES (@id, @weapon, @coords, @info)', {
                ['@id'] = xPlayer.identifier,
                ['@weapon'] = info.weaponItem,
                ['@coords'] = json.encode(objectCoords),
                ['@info'] = json.encode(objectInfo)
            }, function()
                cb(true)
            end)
        else
            MySQL.Async.execute('UPDATE body_weapon SET coords = @coords, info = @info WHERE id = @id AND weapon = @weapon', {
                ['@coords'] = json.encode(objectCoords),
                ['@info'] = json.encode(objectInfo),
                ['@id'] = xPlayer.identifier,
                ['@weapon'] = info.weaponItem
            }, function()
                cb(true)
            end)
        end
    end)
end)

-- New callback to get all weapon configurations for a player at once
ESX.RegisterServerCallback('BodyWeapon:server:GetAllBodyWeapons', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        MySQL.Async.fetchAll('SELECT * FROM body_weapon WHERE id = @id', {
            ['@id'] = xPlayer.identifier
        }, function(results)
            cb(results)
        end)
    else
        cb({})
    end
end)

-- New callback to delete a specific weapon configuration
ESX.RegisterServerCallback('BodyWeapon:server:DeleteBodyWeapon', function(source, cb, weaponName)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        MySQL.Async.execute('DELETE FROM body_weapon WHERE id = @id AND weapon = @weapon', {
            ['@id'] = xPlayer.identifier,
            ['@weapon'] = weaponName
        }, function(affectedRows)
            cb(affectedRows > 0)
        end)
    else
        cb(false)
    end
end)
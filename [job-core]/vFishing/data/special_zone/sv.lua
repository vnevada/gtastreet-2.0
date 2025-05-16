RegisterNetEvent('specialFishZone:server:CreateZone', function(source)
    local ped = GetPlayerPed(source)
    local playerCoords = GetEntityCoords(ped)

    MySQL.Async.insert('INSERT INTO fish_specialZone (posX, posY, posZ) VALUES (@posX, @posY, @posZ)', {
        ['@posX'] = 10000.0,
        ['@posY'] = 10000.0,
        ['@posZ'] = 10000.0,
    },function(result)
    end)
end)

RegisterNetEvent('specialFishZone:server:UpdateNewSpecialZone', function(dataID, idDisable)
    MySQL.update('UPDATE fish_specialZone SET status = 0 WHERE id = @dataID', {
        ['@dataID']   = idDisable
    })
    MySQL.update('UPDATE fish_specialZone SET status = 1 WHERE id = @dataID', {
        ['@dataID']   = dataID
    })
end)

------------------------------
------ AUTO UPDATE DRAW ------
------------------------------
SpecialZone = {}

AddEventHandler('onResourceStart', function(resourceName)
    if resourceName == GetCurrentResourceName() then
        SpecialFishZone_GetSQL()
    end
end)

function SpecialFishZone_GetSQL()
    -- SpecialZone = MySQL.query.await('SELECT * FROM fish_specialZone')
    TriggerClientEvent("specialFishZone:client:updateAllData", -1, SpecialZone)
end

RegisterNetEvent("specialFishZone:server:getAllData", function()
    TriggerClientEvent("specialFishZone:client:updateAllData", source, SpecialZone)
end)

RegisterNetEvent("specialFishZone:server:updateAllData", function()
    SpecialFishZone_GetSQL()
end)

------------------------------
------------------------------
------------------------------

ESX.RegisterServerCallback('specialFishZone:server:GetZoneData', function(source, cb)
    MySQL.Async.fetchAll('SELECT * FROM fish_specialZone', {}, function(results)
        cb(json.encode(results))
    end)
end)

ESX.RegisterServerCallback('specialFishZone:server:UpdatePosition', function(source, cb, dataID, playerCoords)
    MySQL.update('UPDATE fish_specialZone SET posX = @posX, posY = @posY, posZ = @posZ WHERE id = @dataID', {
        ['@posX'] = playerCoords.x,
        ['@posY'] = playerCoords.y,
        ['@posZ'] = playerCoords.z,
        ['@dataID']   = dataID
    }, function(results)
        cb({results = true})
    end)
end)

ESX.RegisterServerCallback('specialFishZone:server:SetPlayerPos', function(source, cb, dataID)
    MySQL.Async.fetchAll('SELECT * FROM fish_specialZone WHERE id = @dataID', {['@dataID'] = dataID}, function(results)
        cb({x = results[1].posX, y = results[1].posY, z = results[1].posZ})
    end)
end)

ESX.RegisterServerCallback('specialFishZone:server:SetZoneBlips', function(source, cb, dataID)
    MySQL.Async.fetchAll('SELECT * FROM fish_specialZone WHERE id = @dataID', {['@dataID'] = dataID}, function(results)
        local blips = results[1].blips

        if blips == 0 then  blips = 1
        else blips = 0 end

        MySQL.update('UPDATE fish_specialZone SET blips = @blips, blipsboolen = 0 WHERE id = @dataID', {
            ['@blips'] = blips,
            ['@dataID']   = dataID
        }, function(results)
            cb(true)
        end)

    end)
end)

ESX.RegisterServerCallback('specialFishZone:server:SetZoneStatus', function(source, cb, dataID)
    MySQL.Async.fetchAll('SELECT * FROM fish_specialZone WHERE id = @dataID', {['@dataID'] = dataID}, function(results)
        local status = results[1].status

        if status == 0 then  status = 1
        else status = 0 end

        MySQL.update('UPDATE fish_specialZone SET status = @status WHERE id = @dataID', {
            ['@status'] = status,
            ['@dataID']   = dataID
        }, function(results)
            cb(true)
        end)

    end)
end)

ESX.RegisterServerCallback('specialFishZone:server:RemoveData', function(source, cb, dataID)
    MySQL.update('DELETE FROM fish_specialZone WHERE id = ?', {dataID})
    cb({results = true})
end)

RegisterServerEvent('specialFishZone:server:EnableBlips', function(blipsdata, blipsboolen, dataID)
    MySQL.update('UPDATE fish_specialZone SET blipsdata = @blipsdata, blipsboolen = @blipsboolen WHERE id = @dataID', {
        ['@blipsdata'] = blipsdata,
        ['@blipsboolen'] = blipsboolen,
        ['@dataID'] = dataID
    }, function(results)
    end)
end)

RegisterServerEvent('specialFishZone:server:DisableBlips', function(dataID)
    MySQL.update('UPDATE fish_specialZone SET blips = 0, blipsdata = 0, blipsboolen = 0 WHERE id = @dataID', {
        ['@dataID'] = dataID
    }, function(results)
    end)
end)
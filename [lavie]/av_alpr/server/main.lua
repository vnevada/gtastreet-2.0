RegisterNetEvent('av_alpr:checkOwner', function(plate, cam)
    local src = source
    local plateClean = plate:gsub('%s+', '')
    local owner = "Unknown"

    if Config.UseESX then
        MySQL.Async.fetchAll('SELECT vc.identifier, u.firstname, u.lastname FROM vehicle_core AS vc JOIN users AS u ON u.id = vc.identifier WHERE vc.plate = ? LIMIT 1', {plateClean}, function(result)
            if result and result[1] then
                local ownerIdentifier = result[1].identifier
                local firstName = result[1].firstname
                local lastName = result[1].lastname
                owner = firstName .. " " .. lastName
                TriggerClientEvent('av_alpr:setOwner', src, cam, owner)
            else
                TriggerClientEvent('av_alpr:setOwner', src, cam, owner)
            end
        end)
    else
         TriggerClientEvent('av_alpr:setOwner', src, cam, owner)
    end
end)

RegisterNetEvent('av_alpr:saveLog', function(data)
end)
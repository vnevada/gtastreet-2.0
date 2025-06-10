local function notify(source, message, type)
    TriggerClientEvent('ox_lib:notify', source, {
        title = 'PD',
        description = message,
        type = type or 'inform'
    })
end

local function isValidTarget(source, idStr, usage)
    local targetId = tonumber(idStr)
    if not targetId then
        notify(source, 'Dùng: ' .. usage, 'warning')
        return nil
    end
    if targetId <= 0 or targetId == source then
        notify(source, 'ID không hợp lệ!', 'error')
        return nil
    end
    local ped = GetPlayerPed(targetId)
    if not ped or not DoesEntityExist(ped) then
        notify(source, 'Người chơi không tồn tại hoặc đã thoát!', 'error')
        return nil
    end
    return targetId
end

local function IsBehindTarget(srcPed, tgtPed)
    local srcCoords = GetEntityCoords(srcPed)
    local tgtCoords = GetEntityCoords(tgtPed)
    if #(srcCoords - tgtCoords) > (Config.MaxCuffDistance or 3.0) then return false end

    local srcHeading = GetEntityHeading(srcPed)
    local tgtHeading = GetEntityHeading(tgtPed)
    local diff = math.abs((srcHeading - tgtHeading + 180) % 360 - 180)

    return diff <= 60
end

RegisterCommand("cuff", function(source, args)
    if not exports['PD']:isPolice(source) then
        notify(source, 'Bạn không phải cảnh sát!', 'error')
        return
    end

    local targetId = isValidTarget(source, args[1], "/cuff [id]")
    if not targetId then return end

    local srcPed = GetPlayerPed(source)
    local tgtPed = GetPlayerPed(targetId)
    if not DoesEntityExist(srcPed) or not DoesEntityExist(tgtPed) then return end

    if not IsBehindTarget(srcPed, tgtPed) then
        notify(source, 'Phải đứng sau người chơi để còng!', 'warning')
        return
    end

    local heading = GetEntityHeading(srcPed)
    TriggerClientEvent("pd:client:playAggressiveCuff", targetId, heading)
    TriggerClientEvent("pd:client:playCuffAnimPolice", source)

    SetTimeout(600, function()
        TriggerClientEvent("pd:client:setCuffed", targetId, true, "cuffs")
    end)
end, false)

RegisterCommand("uncuff", function(source, args)
    if not exports['PD']:isPolice(source) then
        notify(source, 'Bạn không phải cảnh sát!', 'error')
        return
    end

    local targetId = isValidTarget(source, args[1], "/uncuff [id]")
    if not targetId then return end

    local srcPed = GetPlayerPed(source)
    local tgtPed = GetPlayerPed(targetId)
    if not DoesEntityExist(srcPed) or not DoesEntityExist(tgtPed) then return end

    if not IsBehindTarget(srcPed, tgtPed) then
        notify(source, 'Phải đứng sau người chơi để tháo còng!', 'warning')
        return
    end

    TriggerClientEvent("pd:client:playUncuffAnimPolice", source)
    TriggerClientEvent("pd:client:setCuffed", targetId, false, "cuffs")
end, false)

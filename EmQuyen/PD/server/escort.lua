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

RegisterCommand("escort", function(source, args)
    if not exports['PD']:isPolice(source) then
        notify(source, 'Bạn không phải cảnh sát!', 'error')
        return
    end

    local target = isValidTarget(source, args[1], "/escort [id]")
    if not target then return end

    local srcPed = GetPlayerPed(source)
    local tgtPed = GetPlayerPed(target)

    if #(GetEntityCoords(srcPed) - GetEntityCoords(tgtPed)) > 3.0 then
        notify(source, 'Phải đứng gần người bị còng!', 'warning')
        return
    end

    if not Entity(tgtPed).state.isCuffed then
        notify(source, 'Người này chưa bị còng!', 'error')
        return
    end

    if Entity(tgtPed).state.isEscorted then
        notify(source, 'Người này đã đang được dắt đi!', 'error')
        return
    end

    Entity(tgtPed).state:set("isEscorted", true, true)
    Entity(tgtPed).state:set("escorter", source, true)

    TriggerClientEvent("pd:client:startEscort", target, source)
    TriggerClientEvent("pd:client:playEscortAnim", source)
end, false)

RegisterCommand("unescort", function(source, args)
    if not exports['PD']:isPolice(source) then
        notify(source, 'Bạn không phải cảnh sát!', 'error')
        return
    end

    local target = isValidTarget(source, args[1], "/unescort [id]")
    if not target then return end

    TriggerClientEvent("pd:client:stopEscort", target)
    TriggerClientEvent("pd:client:stopEscortAnim", source)

    local tgtPed = GetPlayerPed(target)
    Entity(tgtPed).state:set("isEscorted", false, true)
    Entity(tgtPed).state:set("escorter", nil, true)
end, false)

RegisterCommand("putinveh", function(source, args)
    if not exports['PD']:isPolice(source) then
        notify(source, 'Bạn không phải cảnh sát!', 'error')
        return
    end

    local seatId = tonumber(args[1]) or nil
    local targetId = nil

    for _, id in pairs(GetPlayers()) do
        local ped = GetPlayerPed(id)
        if ped and Entity(ped).state.isEscorted and Entity(ped).state.escorter == source then
            targetId = tonumber(id)
            break
        end
    end

    if not targetId then
        notify(source, 'Bạn chưa escort ai để đưa vào xe cả!', 'error')
        return
    end

    local tgtPed = GetPlayerPed(targetId)
    if not Entity(tgtPed).state.isCuffed then
        notify(source, 'Người này chưa bị còng!', 'error')
        return
    end

    TriggerClientEvent("pd:client:stopEscort", targetId)
    TriggerClientEvent("pd:client:stopEscortAnim", source)
    Entity(tgtPed).state:set("isEscorted", false, true)
    Entity(tgtPed).state:set("escorter", nil, true)

    TriggerClientEvent("pd:client:putInVehicle", targetId, seatId)
end, false)

RegisterCommand("outveh", function(source, args)
    if not exports['PD']:isPolice(source) then
        notify(source, 'Bạn không phải cảnh sát!', 'error')
        return
    end

    local targetId = isValidTarget(source, args[1], "/outveh [id]")
    if not targetId then return end

    local tgtPed = GetPlayerPed(targetId)
    if not Entity(tgtPed).state.isCuffed then
        notify(source, 'Người này chưa bị còng!', 'error')
        return
    end

    TriggerClientEvent("pd:client:pullOutFromVehicle", targetId, source)
end, false)

RegisterNetEvent("pd:server:setEscorter", function(policeSrc)
    local src = source
    local ped = GetPlayerPed(src)
    Entity(ped).state:set("escorter", policeSrc, true)
end)

RegisterCommand("dualenxe", function(source, args, raw)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return end

    local targetId = tonumber(args[1])
    if not targetId then
        TriggerClientEvent('chat:addMessage', source, {
            args = {"^1System", "Usage: /dualenxe [playerId]"}
        })
        return
    end

    -- Check người dùng lệnh có đang ngồi trên xe không
    local ped = GetPlayerPed(source)
    if IsPedInAnyVehicle(ped, false) then
        TriggerClientEvent('chat:addMessage', source, {
            args = {"^1System", "Bạn phải đứng dưới đất mới dùng được lệnh này."}
        })
        return
    end

    -- Check khoảng cách giữa source và target
    local targetPed = GetPlayerPed(targetId)
    if targetPed == 0 then return end
    local srcCoords = GetEntityCoords(ped)
    local tgtCoords = GetEntityCoords(targetPed)
    if #(srcCoords - tgtCoords) > 3.0 then
        TriggerClientEvent('chat:addMessage', source, {
            args = {"^1System", "Người chơi đó không ở gần bạn."}
        })
        return
    end

    -- Nếu ok thì trigger client để đưa target vào xe
    TriggerClientEvent('putinveh:clientPutOtherInNearest', -1, targetId)
end, false)

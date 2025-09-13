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

    -- Gửi targetId về client của người gọi lệnh để xử lý
    TriggerClientEvent('putinveh:tryPutPlayer', source, targetId)
end, false)
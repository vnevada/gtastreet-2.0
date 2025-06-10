RegisterCommand("radarspeed", function(source, args)
    local minSpeed = tonumber(args[1])
    local maxSpeed = tonumber(args[2])
    if not minSpeed or not maxSpeed then
        TriggerClientEvent("chat:addMessage", source, {
            args = { "^1Hệ thống:", "Sai cú pháp. Dùng: /radarspeed [minSpeed] [maxSpeed]" }
        })
        return
    end

    TriggerClientEvent("radar:createCheckpoint", source, minSpeed, maxSpeed)
end, false)

RegisterCommand("clearradarspeed", function(source)
    TriggerClientEvent("radar:clearCheckpoint", source)
end, false)

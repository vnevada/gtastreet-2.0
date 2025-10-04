RegisterCommand("id", function(source, args)
    if #args < 1 then
        TriggerClientEvent("chat:addMessage", source, {
            args = {"^1Hệ thống", "Dùng: /id <ID hoặc tối thiểu 3 ký tự>"}
        })
        return
    end

    local keyword = table.concat(args, " ")
    local results = {}

    if tonumber(keyword) then
        local targetId = tonumber(keyword)
        if GetPlayerName(targetId) then
            table.insert(results, "[" .. targetId .. "] " .. GetPlayerName(targetId))
        end
    else
        if string.len(keyword) < 3 then
            TriggerClientEvent("chat:addMessage", source, {
                args = {"^3Hệ thống", "Bạn phải nhập ít nhất 3 ký tự để tìm theo tên!"}
            })
            return
        end

        keyword = string.lower(keyword)
        for _, playerId in ipairs(GetPlayers()) do
            local name = GetPlayerName(playerId)
            if name and string.find(string.lower(name), keyword, 1, true) then
                table.insert(results, "[" .. playerId .. "] " .. name)
            end
        end
    end

    if #results == 0 then
        TriggerClientEvent("chat:addMessage", source, {
            args = {"^3Hệ thống", "Không tìm thấy ai với: " .. keyword}
        })
    elseif #results == 1 then
        TriggerClientEvent("chat:addMessage", source, {
            args = {"^2Hệ thống", "Tìm thấy: " .. results[1]}
        })
    else
        TriggerClientEvent("chat:addMessage", source, {
            args = {"^2Kết quả", table.concat(results, ", ")}
        })
    end
end, false)

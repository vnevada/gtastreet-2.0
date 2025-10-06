---@diagnostic disable: undefined-global

RegisterCommand("findcar", function(source, args, rawCommand)
    if not IsPlayerAceAllowed(source, "command.findcar") then
        TriggerClientEvent("chat:addMessage", source, {
            args = {"^1FindCar", "Bạn không có quyền sử dụng lệnh này!"}
        })
        return
    end

    local input = args[1] and args[1]:lower() or ""
    if #input < 3 then
        TriggerClientEvent("chat:addMessage", source, {
            args = {"^1FindCar", "Bạn phải nhập ít nhất 3 ký tự!"}
        })
        return
    end

    local results = {}
    for _, v in ipairs(Vehicles) do
        if string.find(v.name:lower(), input, 1, true) or
           string.find(v.model:lower(), input, 1, true) then
            table.insert(results, v)
        end
    end

    if #results == 0 then
        TriggerClientEvent("chat:addMessage", source, {
            args = {"^1FindCar", "Không tìm thấy xe: " .. input}
        })
    elseif #results == 1 then
        TriggerClientEvent("findcar:spawnVehicle", source, results[1].model)
    else
        local msg = "^2Tìm thấy " .. #results .. " xe: "
        for i, v in ipairs(results) do
            msg = msg .. v.name .. " (" .. v.model .. ")"
            if i < #results then msg = msg .. ", " end
        end
        TriggerClientEvent("chat:addMessage", source, {
            args = {"^3FindCar", msg}
        })
    end
    local index = tonumber(args[2])
if index and results[index] then
    TriggerClientEvent("findcar:spawnVehicle", source, results[index].model)
    return
end
end, false)

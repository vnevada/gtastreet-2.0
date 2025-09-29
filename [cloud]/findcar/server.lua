---@diagnostic disable: undefined-global
local ESX = exports["es_extended"]:getSharedObject()
ESX.RegisterCommand('findcar', 'admin', function(xPlayer, args, showError)
    local input = args.name:lower()
    if #input < 3 then
        TriggerClientEvent("chat:addMessage", xPlayer.source, {
            args = {"^1FindCar", "Bạn phải nhập ít nhất 3 ký tự!"}
        })
        return
    end
    local vehicles = GetAllVehicleModels()
    local results = {}
    for _, model in ipairs(vehicles) do
        local displayName = string.lower(GetDisplayNameFromVehicleModel(model))
        if string.find(displayName, input, 1, true) then
            table.insert(results, {name = displayName, model = model})
        end
    end
    if #results == 0 then
        TriggerClientEvent("chat:addMessage", xPlayer.source, {
            args = {"^1FindCar", "Không tìm thấy xe: " .. input}
        })
    elseif #results == 1 then
        TriggerClientEvent("findcar:spawnVehicle", xPlayer.source, results[1].model)
    else
        local msg = "^2Tìm thấy " .. #results .. " xe: "
        for i, v in ipairs(results) do
            msg = msg .. v.name .. " (" .. v.model .. ")"
            if i < #results then msg = msg .. ", " end
        end
        TriggerClientEvent("chat:addMessage", xPlayer.source, { args = {"^3FindCar", msg}})
    end
end, false, {
    help = "Tìm xe theo tên (admin only)",
    arguments = {
        { name = 'name', help = "Tên xe cần tìm", type = 'string' }
    }
})

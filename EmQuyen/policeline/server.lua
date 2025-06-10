local placedLines = {}

RegisterNetEvent("policeline:placeLine", function(from, to)
    local src = source
    if not src or type(src) ~= "number" or not GetPlayerName(src) then return end

    if not placedLines[src] then placedLines[src] = {} end

    -- Giới hạn mỗi người 10 dây
    if #placedLines[src] >= 10 then return end

    local id = #placedLines[src] + 1
    table.insert(placedLines[src], {id = id, from = from, to = to})
    TriggerClientEvent("policeline:addLine", -1, src, id, from, to)
end)

RegisterNetEvent("policeline:requestLines", function()
    local src = source
    if not src or type(src) ~= "number" or not GetPlayerName(src) then return end

    for owner, lines in pairs(placedLines) do
        for _, line in ipairs(lines) do
            TriggerClientEvent("policeline:addLine", src, owner, line.id, line.from, line.to)
        end
    end
end)

RegisterNetEvent("policeline:removeLine", function(lineId)
    local src = source
    if not src or type(src) ~= "number" or not GetPlayerName(src) then return end

    if placedLines[src] then
        for i, line in ipairs(placedLines[src]) do
            if line.id == lineId then
                table.remove(placedLines[src], i)
                TriggerClientEvent("policeline:removeLine", -1, src, lineId)
                break
            end
        end
    end
end)

RegisterCommand("cleartape", function(source)
    local src = source
    if not src or type(src) ~= "number" or not GetPlayerName(src) then return end

    placedLines[src] = nil
    TriggerClientEvent("policeline:clearLines", -1, src)
end, false)

AddEventHandler("playerDropped", function()
    local src = source
    if not src or type(src) ~= "number" then return end

    placedLines[src] = nil
    TriggerClientEvent("policeline:clearLines", -1, src)
end)
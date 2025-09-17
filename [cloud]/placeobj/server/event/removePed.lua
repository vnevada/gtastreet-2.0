-- Store all barriers, each player can have multiple
local barriers = {}

-- Player places a barrier
RegisterNetEvent("PlaceObj:server:removePed:onPlace")
AddEventHandler("PlaceObj:server:removePed:onPlace", function(Object)
    local src = source
    if not barriers[src] then
        barriers[src] = {}
    end

    table.insert(barriers[src], Object)
    -- DumpTable(barriers)
    TriggerClientEvent("PlaceObj:client:removePed:onUpdate", -1, barriers)
end)

RegisterNetEvent("PlaceObj:server:removePed:onRemove")
AddEventHandler("PlaceObj:server:removePed:onRemove", function(Object)
    local src = source
    if barriers[src] and #barriers[src] > 0 then
        for i, barrier in ipairs(barriers[src]) do
            if barrier.id == Object.id then
                table.remove(barriers[src], i)
                break
            end
        end
        if #barriers[src] == 0 then
            barriers[src] = {}
        end
        -- DumpTable(barriers)
        TriggerClientEvent("PlaceObj:client:removePed:onUpdate", -1, barriers)
    end
end)


RegisterNetEvent("PlaceObj:server:removePed:removeAll")
AddEventHandler("PlaceObj:server:removePed:removeAll", function()
    barriers = {}
    TriggerClientEvent("PlaceObj:client:removePed:onUpdate", -1, barriers)
end)

-- -- Player removes all their barriers
-- RegisterNetEvent("barrier:removeAll")
-- AddEventHandler("barrier:removeAll", function()
--     local src = source
--     barriers[src] = nil
--     TriggerClientEvent("PlaceObj:client:removePed:onUpdate", -1, barriers)
-- end)

-- Cleanup if player disconnects
-- AddEventHandler("playerDropped", function()
--     local src = source
--     barriers[src] = nil
--     TriggerClientEvent("PlaceObj:client:removePed:onUpdate", -1, barriers)
-- end)

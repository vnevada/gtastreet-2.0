RegisterNetEvent("pd:server:startEscort", function(targetId)
    local sourceId = source
    TriggerClientEvent("pd:client:startEscort", targetId, sourceId)
    TriggerClientEvent("pd:client:playEscortAnim", sourceId)
end)

RegisterNetEvent("pd:server:stopEscort", function(targetId)
    local sourceId = source
    TriggerClientEvent("pd:client:stopEscort", targetId)
    TriggerClientEvent("pd:client:stopEscortAnim", sourceId)
end)

-- Optional nếu cần lưu escorter:
RegisterNetEvent("pd:server:setEscorter", function(escorterId)
    -- Ghi nhận escorter trong server-side nếu cần theo dõi
end)

RegisterNetEvent("pd:server:playEscortAnim", function(target)
    TriggerClientEvent("pd:client:playEscortAnim", target)
end)

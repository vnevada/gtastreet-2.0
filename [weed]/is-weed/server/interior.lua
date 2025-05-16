RegisterNetEvent("Weed:Enter_Interior", function(name)
    onlinePlayers["id:"..source].inInterior = name

    local gotKeys = false

    for _, v in ipairs(onlinePlayers["id:"..source].keys) do
        if v == name then
            gotKeys = true
            break
        end
    end

    if gotKeys then
        TriggerClientEvent("inside-ui:Notify", source, false, translate("server", "notify_interior_info"), 4000, "info")
    end

    TriggerClientEvent("Weed:Enter_Interior", source, name, Lab[name].data, Lab[name].coords.Main, gotKeys, Lab[name].tookWateringCan)
end)

RegisterNetEvent("Weed:Leave_Interior", function(name)
    onlinePlayers["id:"..source].inInterior = false

    TriggerClientEvent("Weed:Leave_Interior", source, name)
end)
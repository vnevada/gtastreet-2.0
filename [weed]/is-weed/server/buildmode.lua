RegisterNetEvent("Weed:Cancel_Building", function()
    if not onlinePlayers["id:"..source].isBuilding then serverNotify(source, translate("server", "notify_buildmode_error_1"), 3000, "error") return end

    serverNotify(source, translate("server", "notify_buildmode_exit"), 3000, "info")
    onlinePlayers["id:"..source].isBuilding = false
end)

RegisterNetEvent("Weed:Place_Ventilation", function(name)
    local item = onlinePlayers["id:"..source].isBuilding
    onlinePlayers["id:"..source].isBuilding = nil
    Remove_Item(source, item, 1)

    Lab[name].data.ventilation = {item = item, status = "Off", mode = "Economy", usageTime = 0}
    exports.oxmysql:execute('UPDATE weed_laboratories SET data = @data WHERE name = @name',
    {
        ['@name'] = name,
        ['@data'] = json.encode(Lab[name].data)
    })

    serverNotify(source, translate("server", "notify_montage_ventilation"), 3000, "success")

    local Players = GetPlayersInInterior(name)

    for k, v in pairs(Players) do
        TriggerClientEvent("Weed:Place_Ventilation", v)
    end
end)

RegisterNetEvent("Weed:Place_Heater", function(name)
    local item = onlinePlayers["id:"..source].isBuilding
    onlinePlayers["id:"..source].isBuilding = nil
    Remove_Item(source, item, 1)

    Lab[name].data.heater = {item = item, status = "Off", mode = "Economy", usageTime = 0}
    exports.oxmysql:execute('UPDATE weed_laboratories SET data = @data WHERE name = @name',
    {
        ['@name'] = name,
        ['@data'] = json.encode(Lab[name].data)
    })

    serverNotify(source, translate("server", "notify_montage_heater"), 3000, "success")

    local Players = GetPlayersInInterior(name)

    for k, v in pairs(Players) do
        TriggerClientEvent("Weed:Place_Heater", v)
    end
end)

RegisterNetEvent("Weed:Place_Pot", function(name, pot)
    local item = onlinePlayers["id:"..source].isBuilding
    onlinePlayers["id:"..source].isBuilding = nil
    Remove_Item(source, item, 1)

    Lab[name].data.pots[pot] = {item = item, usage = 0}
    exports.oxmysql:execute('UPDATE weed_laboratories SET data = @data WHERE name = @name',
    {
        ['@name'] = name,
        ['@data'] = json.encode(Lab[name].data)
    })

    serverNotify(source, translate("server", "notify_montage_pot"), 3000, "success")

    local Players = GetPlayersInInterior(name)

    for k, v in pairs(Players) do
        TriggerClientEvent("Weed:Place_Pot", v, pot)
    end
end)

RegisterNetEvent("Weed:Place_Watering_Can", function(name)
    local item = onlinePlayers["id:"..source].isBuilding
    onlinePlayers["id:"..source].isBuilding = nil
    Remove_Item(source, item, 1)

    Lab[name].data.watering_can = {capacity = 0.0}
    exports.oxmysql:execute('UPDATE weed_laboratories SET data = @data WHERE name = @name',
    {
        ['@name'] = name,
        ['@data'] = json.encode(Lab[name].data)
    })

    serverNotify(source, translate("server", "notify_montage_watering_can"), 3000, "success")

    local Players = GetPlayersInInterior(name)

    for k, v in pairs(Players) do
        TriggerClientEvent("Weed:Place_Watering_Can", v, name)
    end
end)
RegisterNetEvent("Weed:Disable_Fill_Water_Tank", function(name)
    onlinePlayers["id:"..source].fillingTank = true
    Lab[name].fillingTank = true
end)

RegisterNetEvent("Weed:Enable_Fill_Water_Tank", function(name)
    onlinePlayers["id:"..source].fillingTank = false
    Lab[name].fillingTank = nil
end)

RegisterNetEvent("Weed:Fill_Water_Tank", function(name, item)
    Remove_Item(source, item, 1)
    Lab[name].data.water_tank.capacity = Lab[name].data.water_tank.capacity + cfg.Parts[item].capacity

    if Lab[name].data.water_tank.capacity > cfg.Parts["water_tank"].capacity then
        Lab[name].data.water_tank.capacity = cfg.Parts["water_tank"].capacity
    end
end)

RegisterServerCallback("Weed:Get_Water_Tank", function(source, cb, name)
    cb(Lab[name].data.water_tank.capacity)
end)

RegisterNetEvent("Weed:Take_Watering_Can", function(name)
    if Lab[name].tookWateringCan then serverNotify(source, translate("server", "notify_water_error_1"), 3000, "error") return end

    onlinePlayers["id:"..source].hasWateringCan = true
    Lab[name].tookWateringCan = true

    local pot_list = {}

    for k, v in pairs(Lab[name].data.pots) do
        if v.seed then
            pot_list[k] = v.prop
        end
    end

    local Players = GetPlayersInInterior(name)

    for k, v in pairs(Players) do
        TriggerClientEvent("Weed:Take_Watering_Can", v, name, Lab[name].data.watering_can.capacity, pot_list, onlinePlayers["id:"..source].CID)
    end
end)

RegisterNetEvent("Weed:Put_Watering_Can", function(name)
    onlinePlayers["id:"..source].hasWateringCan = false
    Lab[name].tookWateringCan = nil

    local Players = GetPlayersInInterior(name)

    for k, v in pairs(Players) do
        TriggerClientEvent("Weed:Place_Watering_Can", v, name)
    end
end)

RegisterNetEvent("Weed:Fill_Watering_Can", function(name)
    local missingWater = cfg.Parts["watering_can"].capacity - Lab[name].data.watering_can.capacity
    local gotWater = Lab[name].data.water_tank.capacity > 0.0
    local canFillMax = Lab[name].data.water_tank.capacity >= missingWater

    if gotWater and missingWater > 0.0 then
        if canFillMax then
            Lab[name].data.watering_can.capacity = Lab[name].data.watering_can.capacity + missingWater
            Lab[name].data.water_tank.capacity = Lab[name].data.water_tank.capacity - missingWater
        else
            Lab[name].data.watering_can.capacity = Lab[name].data.watering_can.capacity + Lab[name].data.water_tank.capacity
            Lab[name].data.water_tank.capacity = 0.0
        end

        exports.oxmysql:execute('UPDATE weed_laboratories SET data = @data WHERE name = @name',
        {
            ['@name'] = name,
            ['@data'] = json.encode(Lab[name].data)
        })

        TriggerClientEvent("Weed:Fill_Watering_Can", source, name, Lab[name].data.watering_can.capacity)
    elseif missingWater <= 0.0 then
        serverNotify(source, translate("server", "notify_water_info_1"), 3000, "info")
    elseif not gotWater then
        serverNotify(source, translate("server", "notify_water_error_2"), 3000, "error")
    end
end)


RegisterNetEvent("Weed:Water_Seed", function(name, pot)
    local missingWater = (100.0 - Lab[name].data.pots[pot].hydration) / 100 * 6
    local gotWater = Lab[name].data.watering_can.capacity > 0.0
    local canWater = Lab[name].data.pots[pot].hydration < 100.0

    if gotWater and canWater and missingWater > 0.0 then
        if Lab[name].data.watering_can.capacity >= missingWater then
            local convertToPercentage = (missingWater / 6) * 100

            Lab[name].data.pots[pot].hydration = math.min(100, Lab[name].data.pots[pot].hydration + convertToPercentage)
            Lab[name].data.watering_can.capacity = Lab[name].data.watering_can.capacity - missingWater
        else
            local convertToPercentage = (Lab[name].data.watering_can.capacity / 6) * 100

            Lab[name].data.pots[pot].hydration = math.min(100, Lab[name].data.pots[pot].hydration + convertToPercentage)
            Lab[name].data.watering_can.capacity = 0.0
        end

        exports.oxmysql:execute('UPDATE weed_laboratories SET data = @data WHERE name = @name',
        {
            ['@name'] = name,
            ['@data'] = json.encode(Lab[name].data)
        })

        TriggerClientEvent("Weed:Water_Seed", source, name, pot, Lab[name].data.watering_can.capacity)
    elseif not gotWater then
        serverNotify(source, translate("server", "notify_water_error_3"), 3000, "error")
    elseif not canWater then
        serverNotify(source, translate("server", "notify_water_info_2"), 3000, "info")
    end
end)

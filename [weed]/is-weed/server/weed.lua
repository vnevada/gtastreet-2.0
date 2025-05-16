RegisterNetEvent("Weed:Pot_Plant_Seed", function(name, item, pot)
    if Lab[name].data.pots[pot].seed then serverNotify(source, translate("server", "notify_weed_error_1"), 3000, "error") return end

    Lab[name].data.pots[pot].seed = item
    Lab[name].data.pots[pot].avg_temperature = Lab[name].temperature
    Lab[name].data.pots[pot].progress = 0.0
    Lab[name].data.pots[pot].hydration = 0.0
    Lab[name].data.pots[pot].withoutWater = 0
    Lab[name].data.pots[pot].prop = 1
    
    Remove_Item(source, item, 1)

    exports.oxmysql:execute('UPDATE weed_laboratories SET data = @data WHERE name = @name',
    {
        ['@name'] = name,
        ['@data'] = json.encode(Lab[name].data)
    })

    TriggerClientEvent("Weed:Pot_Plant_Seed", -1, name, Get_Citizen(source), pot)

    TriggerClientEvent("Weed:Update_Planted_Weed", -1, name, isWeedPlanted(name))
end)

RegisterServerCallback("Weed:Get_Weed", function(source, cb, name, pot)
    local pot = Lab[name].data.pots[pot]

    cb({seed = pot.seed, avg_temp = pot.avg_temperature, progress = pot.progress, hydration = pot.hydration})
end)

RegisterNetEvent("Weed:Cut_Weed", function(name, pot)
    if not Lab[name].data.pots[pot].seed then serverNotify(source, translate("server", "notify_weed_error_2"), 3000, "error") return end

    local v = Lab[name].data.pots[pot]

    local amount = nil

    if (v.avg_temperature >= (cfg.Seed[v.seed].temperature[cfg.Temperature_Unit] - cfg.Seed.temperature_tolerance[cfg.Temperature_Unit])) and (v.avg_temperature <= (cfg.Seed[v.seed].temperature[cfg.Temperature_Unit] + cfg.Seed.temperature_tolerance[cfg.Temperature_Unit])) then
        amount = math.floor(math.random(cfg.Seed[v.seed].cut_weed[v.prop].min, cfg.Seed[v.seed].cut_weed[v.prop].max))
    else
        amount = math.floor(math.random(cfg.Seed[v.seed].cut_weed[v.prop].min, cfg.Seed[v.seed].cut_weed[v.prop].max) * cfg.Seed.temperature_multiplier)
    end

    if v.progress >= 100.0 then
        amount = math.floor(amount * cfg.Seed.max_growth_multiplier)
    end

    Add_Item(source, cfg.Seed[v.seed].drug, amount)

    Lab[name].data.pots[pot].usage = Lab[name].data.pots[pot].usage + 1

    local breakPot = nil

    if v.usage >= cfg.Parts[v.item].usage then
        breakPot = math.random(0, 100) >= 50
    end

    if breakPot then
        Lab[name].data.pots[pot] = {}
    else
        Lab[name].data.pots[pot] = {item = v.item, usage = v.usage}
    end
    
    exports.oxmysql:execute('UPDATE weed_laboratories SET data = @data WHERE name = @name',
    {
        ['@name'] = name,
        ['@data'] = json.encode(Lab[name].data)
    })

    local full_name = Get_Name(source)

    local Players = GetPlayersInInterior(name)

    for k, value in pairs(Players) do
        if not breakPot then
            serverNotify(value, translate("server", "notify_weed_success_1", full_name, amount), 5000, "success")
            TriggerClientEvent("Weed:Remove_Seed", value, pot)
        else
            serverNotify(value, translate("server", "notify_weed_success_2", full_name, amount), 5000, "success")
            TriggerClientEvent("Weed:Remove_Seed_And_Pot", value, pot)
        end
    end
end)

RegisterNetEvent("Weed:Pot_Delete_Seed", function(name, pot)
    local v = Lab[name].data.pots[pot]

    Lab[name].data.pots[pot] = {item = v.item, usage = v.usage}

    exports.oxmysql:execute('UPDATE weed_laboratories SET data = @data WHERE name = @name',
    {
        ['@name'] = name,
        ['@data'] = json.encode(Lab[name].data)
    })

    local Players = GetPlayersInInterior(name)

    for k, value in pairs(Players) do
        TriggerClientEvent("Weed:Remove_Seed", value, pot)
    end

    TriggerClientEvent("Weed:Update_Planted_Weed", -1, name, isWeedPlanted(name))
end)
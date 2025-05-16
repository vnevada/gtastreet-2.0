cfg.Prefix = exports[cfg.ExportPrefix]:getSharedObject()

AddEventHandler('playerDropped', function()
    local id = "id:"..source

    if onlinePlayers[id].carryTrash then
        local name = onlinePlayers[id].inInterior
        local trash = onlinePlayers[id].carryTrash

        for i, v in ipairs(Lab[name].data.cleaning) do
            if v == trash then
                table.remove(Lab[name].data.cleaning, i)
                break
            end
        end

        TriggerEvent("Weed:Cleaning_Check_Progress", name)
    end

    if onlinePlayers[id].fillingTank then
        local name = onlinePlayers[id].inInterior

        Lab[name].fillingTank = nil
    end

    if onlinePlayers[id].hasWateringCan then
        local name = onlinePlayers[id].inInterior

        Lab[name].tookWateringCan = nil
    
        local Players = GetPlayersInInterior(name)

        for k, v in pairs(Players) do
            if source ~= v then
                TriggerClientEvent("Weed:Place_Watering_Can", v, name)
            end
        end
    end

    onlinePlayers[id] = nil
end)

RegisterServerCallback('Weed:Player_Joined', function(source, cb)
    while not DatabaseLoaded do Wait(5) end

    local CID = Get_Citizen(source)
    local id = "id:"..source

    onlinePlayers[id] = {hasWateringCan = false, fillingTank = false, isBuilding = false, carryTrash = false, inInterior = false, keys = {}, CID = CID}

    for k, v in pairs(Lab) do
        for i, value in ipairs(v.lab_keys) do
            if CID == value.CID then
                table.insert(onlinePlayers[id].keys, k)
                break
            end
        end
    end

    cb({Main = Lab, Keys = onlinePlayers[id].keys})
end)

AddEventHandler('onResourceStart', function(name)
    if name == GetCurrentResourceName() then
        Lab = {}
        onlinePlayers = {}

        local result = exports.oxmysql:executeSync('SELECT * FROM weed_laboratories', {})
        print("Database loading...")

        for i, v in ipairs(result) do
            local coords = json.decode(v.coords)
            local lab_keys = json.decode(v.lab_keys)
            local data = json.decode(v.data)
            local bill = json.decode(v.bill)

            Lab[v.name] = {coords = coords, price = v.price, player = v.player, lab_keys = lab_keys, data = data, laptop_password = v.laptop_password, darkweb_rep = v.darkweb_rep, bill = bill, door = false, avg_temperature = {}, rpm = 0}

            if cfg.Temperature_Unit == "Celsius" then
                Lab[v.name].temperature = 10
            elseif cfg.Temperature_Unit == "Fahrenheit" then
                Lab[v.name].temperature = 50
            end

            if data.heater.item and data.heater.status == "On" then
                Lab[v.name].temperature = cfg.Parts[data.heater.item].mode[data.heater.mode].Temperature[cfg.Temperature_Unit]
            end

            if data.ventilation.item and data.ventilation.status == "On" then
                Lab[v.name].rpm = cfg.Parts[data.ventilation.item].mode[data.ventilation.mode].RPM
            end
        end

        DatabaseLoaded = true
        print("Database loaded correctly.")
        CreateUsableItems()
        Loop()
    end
end)

AddEventHandler('onResourceStop', function(name)
    if name == GetCurrentResourceName() then
        for k, v in pairs(Lab) do
            if v.order and v.order.vehicle then
                DeleteEntity(v.order.vehicle.Entity)
            end
        end
    end
end)

function Loop()
    local tick = 0
    while true do
        Wait(1000)
        for k, v in pairs(Lab) do

            -- Orders
            if v.data.order and v.data.order.cooldown and v.data.order.current_cooldown then
                v.data.order.current_cooldown = v.data.order.current_cooldown + 1

                if v.data.order.current_cooldown >= (v.data.order.cooldown * 60) then
                    v.data.order.cooldown = nil
                    v.data.order.current_cooldown = nil

                    local interior = GetPlayersInInterior(k)
                    local keys = GetPlayersWithKeys(k)

                    for _, player in pairs(keys) do
                        serverNotify(player, translate("server", "notify_package_info_1"), 5000, "info")
                    end

                    for _, player in pairs(interior) do
                        TriggerClientEvent("Weed:Spawn_Packages", player, k, v.data.order.packages)
                    end
                end
            end

            -- Temperature in Room
            if v.data.heater.item and v.data.heater.status == "On" then
                v.data.heater.usageTime = v.data.heater.usageTime + 1

                if v.data.heater.usageTime >= (cfg.Parts[v.data.heater.item].usageTime * 3600) then
                    v.data.heater = {}

                    local Players = GetPlayersInInterior(k)

                    for _, id in pairs(Players) do
                        TriggerClientEvent("Weed:Remove_Heater", id)
                        serverNotify(id, translate("server", "notify_main_info_1"), 3000, "error")
                    end
                end
            end

            -- Ventilator RPM
            if v.data.ventilation.item and v.data.heater.status == "On" then
                v.data.ventilation.usageTime = v.data.ventilation.usageTime + 1

                if v.data.ventilation.usageTime >= (cfg.Parts[v.data.ventilation.item].usageTime * 3600) then
                    v.data.ventilation = {}

                    local Players = GetPlayersInInterior(k)

                    for _, id in pairs(Players) do
                        TriggerClientEvent("Weed:Remove_Ventilation", id)
                        serverNotify(id, translate("server", "notify_main_info_2"), 3000, "error")
                    end
                end
            end

            -- Weed
            for pot, value in pairs(v.data.pots) do
                if value.seed then
                    local lastProp = value.prop

                    if (value.progress >= 0.0 and value.progress < 25.0) and value.prop ~= 1 then
                        value.prop = 1
                    elseif (value.progress >= 25.0 and value.progress < 50.0) and value.prop ~= 2 then
                        value.prop = 2
                    elseif (value.progress >= 50.0 and value.progress < 75.0) and value.prop ~= 3 then
                        value.prop = 3
                    elseif (value.progress >= 75.0) and value.prop ~= 4 then
                        value.prop = 4
                    end

                    if lastProp ~= value.prop then
                        local Players = GetPlayersInInterior(k)

                        for key, id in pairs(Players) do
                            TriggerClientEvent("Weed:Update_Plant", id, k, pot, value.prop)
                        end
                    end

                    if value.progress < 100.0 then
                        if not v.avg_temperature[pot] then
                            v.avg_temperature[pot] = {}
                        end

                        table.insert(v.avg_temperature[pot], v.temperature)

                        if #v.avg_temperature[pot] >= 60 then
                            local avg_temperature = 0

                            for _, temperature in ipairs(v.avg_temperature[pot]) do
                                avg_temperature = avg_temperature + temperature
                            end

                            avg_temperature = avg_temperature / #v.avg_temperature[pot]
                            local new_temperature = (avg_temperature + value.avg_temperature) / 2

                            value.avg_temperature = new_temperature
                            v.avg_temperature[pot] = {}
                        end

                        if value.hydration <= 0.0 then
                            value.withoutWater = value.withoutWater + 1

                            if value.withoutWater >= 3600 then
                                v.data.pots[pot] = {item = value.item, usage = value.usage}

                                local Players = GetPlayersInInterior(k)

                                for _, id in pairs(Players) do
                                    TriggerClientEvent("Weed:Remove_Seed", id, pot)
                                    serverNotify(id, translate("server", "notify_main_info_3"), 3000, "error")
                                end
                            end
                        elseif value.hydration > 0.0 then
                            local increase_progress = cfg.Seed[value.seed].increase_progress
                            local decrease_hydration = cfg.Seed[value.seed].decrease_hydration

                            if v.data.ventilation.item and v.data.ventilation.status == "On" then
                                increase_progress = increase_progress + cfg.Parts[v.data.ventilation.item].increase_progress
                            elseif v.data.heater.item and v.data.heater.status == "On" then
                                increase_progress = increase_progress + cfg.Parts[v.data.heater.item].increase_progress
                            end

                            value.progress = value.progress + increase_progress
                            value.hydration = value.hydration - decrease_hydration
                        end
                    end
                end
            end

            if tick == 180 then
                if v.data.heater.item and v.data.heater.status == "On" then
                    v.bill.usedWatts = v.bill.usedWatts + (cfg.Parts[v.data.heater.item].mode[v.data.heater.mode].Power * 3)
                end

                if v.data.ventilation.item and v.data.ventilation.status == "On" then
                    v.bill.usedWatts = v.bill.usedWatts + (cfg.Parts[v.data.ventilation.item].mode[v.data.ventilation.mode].Power * 3)
                end

                if not v.bill.payDate and v.bill.usedWatts > 0 then
                    local currentTime = os.time()
                    local zone = getDate(currentTime, "m", 0)

                    v.bill.statementDate = {time = zone.time, date = zone.date}
                    v.bill.payDate = getDate(currentTime, "d", cfg.Bill.daysToPay)
                end

                exports.oxmysql:execute('UPDATE weed_laboratories SET data = @data, bill = @bill WHERE name = @name',
                {
                    ['@name'] = k,
                    ['@data'] = json.encode(Lab[k].data),
                    ['@bill'] = json.encode(Lab[k].bill)
                })

                tick = 0
            end
            
        end
        tick = tick + 1
    end
end
RegisterNetEvent("Weed:Create_Order", function(name, data)
    local finalPrice = 0
    local packages = {}

    for item, amount in pairs(data.items) do
        table.insert(packages, {hash = cfg.Delivery_Packages[math.random(1, #cfg.Delivery_Packages)]})
        local foundItem = false 

        if data.type == "PartsShop" then
            for _, category in ipairs(cfg.Laptop.apps["parts-shop"]) do
                if foundItem then break end
                for __, shopItem in ipairs(category.items) do
                    if shopItem.name == item then
                        finalPrice = finalPrice + (shopItem.price * amount)
                        break
                    end
                end
            end
        elseif data.type == "DarkWeb" then
            for shopItem, v in pairs(cfg.Seed) do
                if shopItem == item then
                    finalPrice = finalPrice + (v.price * amount)
                    break
                end
            end
        end
    end

    local Bank_Money = Check_Bank_Cash(source)

    if Bank_Money < finalPrice then serverNotify(source, translate("server", "notify_order_error_1", reformatInt(finalPrice - Bank_Money)), 5000, "error") return end

    Remove_Bank_Cash(source, finalPrice)

    if data.type == "DarkWeb" then
        Lab[name].darkweb_rep = Lab[name].darkweb_rep + 1
    end
    Lab[name].data.order = {type = data.type, items = data.items, price = finalPrice, current_cooldown = 0, cooldown = math.random(cfg.Courier_Cooldown.min, cfg.Courier_Cooldown.max), packages = packages}

    exports.oxmysql:execute('UPDATE weed_laboratories SET data = @data, darkweb_rep = @darkweb_rep WHERE name = @name',
    {
        ['@name'] = name,
        ['@data'] = json.encode(Lab[name].data),
        ['@darkweb_rep'] = Lab[name].darkweb_rep
    })

    local Players = GetPlayersWithKeys(name)
    local full_name = Get_Name(source)

    for k, v in pairs(Players) do
        serverNotify(v, translate("server", "notify_order_info_1", full_name, reformatInt(finalPrice)), 7500, "info")
    end

    TriggerClientEvent("Weed:RefreshAppParts", -1, name)
end)

RegisterServerCallback('Weed:GetOrderData', function(source, cb, name)
    cb(Lab[name].data.order)
end)

RegisterNetEvent("Weed:Open_Package", function(name)
    local package = #Lab[name].data.order.packages
    local hash = Lab[name].data.order.packages[package].hash
    table.remove(Lab[name].data.order.packages, package)

    local random_item = nil

    for k, v in pairs(Lab[name].data.order.items) do
        random_item = {name = k, amount = v}
        Lab[name].data.order.items[k] = nil
        break
    end

    Add_Item(source, random_item.name, random_item.amount)

    local Players = GetPlayersInInterior(name)

    for _, id in pairs(Players) do
        TriggerClientEvent("Weed:Open_Package", id, name, Get_Citizen(source), package, hash, random_item)
    end

    if #Lab[name].data.order.packages == 0 then
        Lab[name].data.order = nil

        local Players = GetPlayersWithKeys(name)
        local full_name = Get_Name(source)

        for _, id in pairs(Players) do
            serverNotify(id, translate("server", "notify_order_info_2", full_name), 3000, "success")
        end
    end

    TriggerClientEvent("Weed:RefreshAppParts", -1, name)

    exports.oxmysql:execute('UPDATE weed_laboratories SET data = @data WHERE name = @name',
    {
        ['@name'] = name,
        ['@data'] = json.encode(Lab[name].data)
    })
end)
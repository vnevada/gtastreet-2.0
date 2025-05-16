RegisterNetEvent("Weed:Send_Offer", function(name, data)
    if Lab[name].player ~= Get_Citizen(source) then serverNotify(source, translate("server", "notify_sellLab_error_1"), 3000, "error") return end

    if data.type == "toCity" then
        local tax = Lab[name].price * (cfg.sell_lab_tax / 100)
        local price = math.floor(Lab[name].price - tax)
        local args = {
            data = {name = name, action = "SellToCity"},
            title = translate("server", "modal_sellLab_title_1"),
            message = translate("server", "modal_sellLab_text_1", reformatInt(price))
        }

        TriggerClientEvent("Weed:ShowModal", source, args)
    elseif data.type == "toPlayer" then
        if not onlinePlayers["id:"..data.playerId] then serverNotify(source, translate("server", "notify_keys_error_2"), 3000, "error") return end
        if onlinePlayers["id:"..data.playerId].inInterior ~= name then serverNotify(source, translate("server", "notify_sellLab_error_2"), 3000, "error") return end
        if tonumber(data.playerId) == source then serverNotify(source, translate("server", "notify_sellLab_error_3"), 3000, "error") return end

        local args = {
            data = {name = name, action = "SellToPlayer", price = data.price, seller = source, buyer = data.playerId},
            title = translate("server", "modal_sellLab_title_2", Get_Name(source)),
            message = translate("server", "modal_sellLab_text_2", reformatInt(data.price))
        }

        TriggerClientEvent("Weed:ShowModal", data.playerId, args)
    end
end)

RegisterNetEvent("Weed:Sell_Laboratory", function(data)
    local name = data.name
    local playersKeys = Lab[name].lab_keys

    if data.action == "SellToCity" then
        local tax = Lab[name].price * (cfg.sell_lab_tax / 100)
        local price = math.floor(Lab[name].price - tax)

        Add_Bank_Cash(source, price)
        Lab[name].player = nil
        Lab[name].lab_keys = {}
        Lab[name].laptop_password = nil

        exports.oxmysql:execute('UPDATE weed_laboratories SET player = @player, lab_keys = @lab_keys, laptop_password = @laptop_password WHERE name = @name',
        {
            ['@name'] = name,
            ['@player'] = Lab[name].player,
            ['@lab_keys'] = json.encode(Lab[name].lab_keys),
            ['@laptop_password'] = Lab[name].laptop_password
        })

        serverNotify(source, translate("server", "notify_sellLab_success_1", reformatInt(price)), 5000, "success")
        TriggerEvent("Weed:Toggle_Door", name)
        TriggerClientEvent("Weed:Sell_Laboratory_City", -1, name, playersKeys)

        for id, v in pairs(onlinePlayers) do
            local playerId = string.sub(id, 4, #id)
            for i, value in ipairs(v.keys) do
                if value == name then
                    table.remove(onlinePlayers[id].keys, i)
                    break
                end
            end
        end

        local Players = GetPlayersInInterior(name)

        for k, v in pairs(Players) do
            onlinePlayers["id:"..v].inInterior = false
            TriggerClientEvent("Weed:Leave_Interior", v, name)
        end
    elseif data.action == "SellToPlayer" then
        local buyer = tonumber(data.buyer)
        local seller = tonumber(data.seller)
        local price = tonumber(data.price)

        if not onlinePlayers["id:"..seller] then serverNotify(buyer, translate("server", "notify_sellLab_error_4"), 3000, "error") return end
        if not onlinePlayers["id:"..buyer] then serverNotify(seller, translate("server", "notify_sellLab_error_5"), 3000, "error") return end

        local Buyer_Money = Check_Bank_Cash(buyer)

        if Buyer_Money >= price then
            Add_Bank_Cash(seller, price)
            Remove_Bank_Cash(buyer, price)

            local full_name = Get_Name(buyer)
            local CID = Get_Citizen(buyer)

            Lab[name].player = CID
            Lab[name].lab_keys = {
                [1] = {Name = full_name, CID = CID}
            }
            Lab[name].laptop_password = nil

            exports.oxmysql:execute('UPDATE weed_laboratories SET player = @player, lab_keys = @lab_keys, laptop_password = @laptop_password WHERE name = @name',
            {
                ['@name'] = name,
                ['@player'] = Lab[name].player,
                ['@lab_keys'] = json.encode(Lab[name].lab_keys),
                ['@laptop_password'] = Lab[name].laptop_password
            })

            serverNotify(seller, translate("server", "notify_sellLab_success_1", reformatInt(price)), 5000, "success")
            serverNotify(buyer, translate("server", "notify_sellLab_success_2", reformatInt(price)), 5000, "success")
            TriggerEvent("Weed:Toggle_Door", name)
            TriggerClientEvent("Weed:Sell_Laboratory_Player", -1, name, CID, playersKeys)

            for id, v in pairs(onlinePlayers) do
                local playerId = string.sub(id, 4, #id)
                for i, value in ipairs(v.keys) do
                    if value == name then
                        table.remove(onlinePlayers[id].keys, i)
                        break
                    end
                end
            end

            table.insert(onlinePlayers["id:"..buyer].keys, name)

            local Players = GetPlayersInInterior(name)

            for k, v in pairs(Players) do
                onlinePlayers["id:"..v].inInterior = false
                TriggerClientEvent("Weed:Leave_Interior", v, name)
            end
        else
            local missingMoney = math.floor(price - Buyer_Money)

            serverNotify(buyer, translate("server", "notify_sellLab_error_6", reformatInt(missingMoney)), 5000, "error")
            serverNotify(seller, translate("server", "notify_sellLab_error_7", Get_Name(buyer)), 5000, "error")
        end
    end
end)

RegisterNetEvent("Weed:Player_Cancel_Offer", function(data)
    local buyer = tonumber(data.buyer)
    local seller = tonumber(data.seller)

    if not onlinePlayers["id:"..seller] then serverNotify(source, translate("server", "notify_sellLab_error_4"), 3000, "error") return end

    serverNotify(seller, translate("server", "notify_sellLab_error_8", Get_Name(buyer)), 5000, "error")
end)
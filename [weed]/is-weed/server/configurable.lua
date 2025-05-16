Wait(0)
cfg.Prefix.RegisterCommand('weed-create', 'admin', function(xPlayer, args)
    TriggerClientEvent("Weed:CreatorNUI", xPlayer.source)
end, {help = translate("server", "command_creator_info")})

function CreateUsableItems()
    for k, v in pairs(cfg.Seed) do
        cfg.Prefix.RegisterUsableItem(k, function(source)
            if onlinePlayers["id:"..source].isBuilding then serverNotify(source, translate("server", "notify_config_error_1"), 3000, "error") return end
            if onlinePlayers["id:"..source].hasWateringCan then serverNotify(source, translate("server", "notify_config_error_2"), 3000, "error") return end
            local freePots = 0
            local inLab = onlinePlayers["id:"..source].inInterior
            local gotKeys = false

            if inLab then
                if Lab[inLab].data.cleaning then serverNotify(source, translate("server", "notify_config_info_1"), 3000, "info") return end
                for _, labName in pairs(onlinePlayers["id:"..source].keys) do
                    if labName == inLab then
                        gotKeys = true
                        break
                    end
                end

                if not gotKeys then serverNotify(source, translate("server", "notify_config_error_3"), 3000, "error") return end

                for k, v in pairs(Lab[inLab].data.pots) do
                    if v.item and not v.seed then
                        freePots = freePots + 1
                    end
                end

                if freePots == 0 then serverNotify(source, translate("server", "notify_config_error_4"), 3000, "error") return end

                TriggerClientEvent("Weed:Get_Nearest_Pot", source, inLab, k)
            else
                serverNotify(source, translate("server", "notify_config_info_2"), 3000, "info")
            end
        end)
    end

    for k, v in pairs(cfg.Parts) do
        cfg.Prefix.RegisterUsableItem(k, function(source)
            if onlinePlayers["id:"..source].isBuilding then serverNotify(source, translate("server", "notify_config_error_1"), 3000, "error") return end
            if onlinePlayers["id:"..source].hasWateringCan then serverNotify(source, translate("server", "notify_config_error_2"), 3000, "error") return end
            local inLab = onlinePlayers["id:"..source].inInterior
            local gotKeys = false

            if inLab then
                if Lab[inLab].data.cleaning then serverNotify(source, translate("server", "notify_config_info_1"), 3000, "info") return end
                for _, labName in pairs(onlinePlayers["id:"..source].keys) do
                    if labName == inLab then
                        gotKeys = true
                        break
                    end
                end

                if not gotKeys then serverNotify(source, translate("server", "notify_config_error_3"), 3000, "error") return end

                if k == "ventilation" or k == "ventilation_plus" then
                    local canMontage = Lab[inLab].data.ventilation.item == nil

                    if canMontage then
                        serverNotify(source, translate("server", "notify_config_info_3"), 3000, "info")
                        onlinePlayers["id:"..source].isBuilding = k
                        TriggerClientEvent("Weed:Montage_Ventilation", source, inLab)
                    else
                        serverNotify(source, translate("server", "notify_config_error_5"), 3000, "error")
                    end
                elseif k == "heater" or k == "heater_plus" then
                    local canMontage = Lab[inLab].data.heater.item == nil

                    if canMontage then
                        serverNotify(source, translate("server", "notify_config_info_4"), 3000, "info")
                        onlinePlayers["id:"..source].isBuilding = k
                        TriggerClientEvent("Weed:Montage_Heater", source, inLab)
                    else
                        serverNotify(source, translate("server", "notify_config_error_6"), 3000, "error")
                    end
                elseif k == "pot" or k == "pot_plus" then
                    local freePlaces = 0

                    for k, v in pairs(Lab[inLab].data.pots) do
                        if not v.item then
                            freePlaces = freePlaces + 1
                        end
                    end

                    if freePlaces == 0 then serverNotify(source, translate("server", "notify_config_error_7"), 3000, "error") return end

                    serverNotify(source, translate("server", "notify_config_info_5"), 3000, "info")
                    onlinePlayers["id:"..source].isBuilding = k
                    TriggerClientEvent("Weed:Montage_Pot", source, inLab)
                elseif k == "watering_can" then
                    local canMontage = Lab[inLab].data.watering_can.capacity == nil

                    if canMontage then
                        serverNotify(source, translate("server", "notify_config_info_6"), 3000, "info")
                        onlinePlayers["id:"..source].isBuilding = k
                        TriggerClientEvent("Weed:Montage_Watering_Can", source, inLab)
                    else
                        serverNotify(source, translate("server", "notify_config_error_8"), 3000, "error")
                    end
                elseif k == "water_bottle_big" then
                    local canFill = Lab[inLab].data.water_tank.capacity < cfg.Parts["water_tank"].capacity

                    if canFill and not Lab[inLab].fillingTank then
                        TriggerClientEvent("Weed:Fill_Water_Tank", source, inLab, k)
                    elseif not canFill then
                        serverNotify(source, translate("server", "notify_config_error_9"), 3000, "error")
                    elseif Lab[inLab].fillingTank then
                        serverNotify(source, translate("server", "notify_config_info_7"), 3000, "info")
                    end
                end
            else
                serverNotify(source, translate("server", "notify_config_info_2"), 3000, "info")
            end
        end)
    end
end

function Check_Item(id, itemName)
    local xPlayer = cfg.Prefix.GetPlayerFromId(id)

    if xPlayer then
        local item = xPlayer.getInventoryItem(itemName)

        if item ~= nil and item.count > 0 then
            return {name = itemName, amount = item.count, label = item.label}
        else
            return nil
        end
    end
end

function Get_Name(id)
    local xPlayer = cfg.Prefix.GetPlayerFromId(id)

    if xPlayer then
        return xPlayer.variables.firstName.." "..xPlayer.variables.lastName
    end
end

function Get_Citizen(id)
    local xPlayer = cfg.Prefix.GetPlayerFromId(id)

    if xPlayer then
        return xPlayer.identifier
    end
end

function Check_Cash(id)
    local xPlayer = cfg.Prefix.GetPlayerFromId(id)

    if xPlayer then
        return xPlayer.getAccount('money').money
    end
end

function Check_Bank_Cash(id)
    local xPlayer = cfg.Prefix.GetPlayerFromId(id)

    if xPlayer then
        return xPlayer.getAccount('bank').money
    end
end

function Add_Cash(id, amount)
    local xPlayer = cfg.Prefix.GetPlayerFromId(id)

    if xPlayer then
        xPlayer.addAccountMoney('money', amount)
    end
end

function Remove_Cash(id, amount)
    local xPlayer = cfg.Prefix.GetPlayerFromId(id)

    if xPlayer then
        xPlayer.removeAccountMoney('money', amount)
    end
end

function Add_Bank_Cash(id, amount)
    local xPlayer = cfg.Prefix.GetPlayerFromId(id)

    if xPlayer then
        xPlayer.addAccountMoney('bank', amount)
    end
end

function Remove_Bank_Cash(id, amount)
    local xPlayer = cfg.Prefix.GetPlayerFromId(id)

    if xPlayer then
        xPlayer.removeAccountMoney('bank', amount)
    end
end

function Add_Item(id, itemName, amount)
    local xPlayer = cfg.Prefix.GetPlayerFromId(id)
    
    if xPlayer then
        xPlayer.addInventoryItem(itemName, amount)
    end
end

function Remove_Item(id, itemName, amount)
    local xPlayer = cfg.Prefix.GetPlayerFromId(id)
    
    if xPlayer then
        xPlayer.removeInventoryItem(itemName, amount)
    end
end


RegisterNetEvent("Weed:Buy_Interaction", function(name)
    if Lab[name].player ~= nil then serverNotify(source, translate("server", "notify_buyLab_error_1"), 2500, "error") return end

    local paid = false

    local Bank = tonumber(Check_Bank_Cash(source))
    local Cash = tonumber(Check_Cash(source))

    if Cash >= Lab[name].price then
        paid = true
        Remove_Cash(source, Lab[name].price)
    elseif Bank >= Lab[name].price then
        paid = true
        Remove_Bank_Cash(source, Lab[name].price)
    end

    if not paid then return serverNotify(source, translate("server", "notify_buyLab_error_2"), 2500, "error") end

    serverNotify(source, translate("server", "notify_buyLab_success_1", reformatInt(Lab[name].price)), 5000, "success")

    local playerName = Get_Name(source)
    local playerCID = Get_Citizen(source)

    table.insert(onlinePlayers["id:"..source].keys, name)
    Lab[name].player = playerCID
    Lab[name].lab_keys = {[1] = {Name = playerName, CID = playerCID}}

    exports.oxmysql:execute('UPDATE weed_laboratories SET player = @player, lab_keys = @lab_keys WHERE name = @name',
    {
        ['@name'] = name,
        ['@player'] = Lab[name].player,
        ['@lab_keys'] = json.encode(Lab[name].lab_keys)
    })

    TriggerClientEvent("Weed:Bought_Laboratory", -1, name, playerCID)
end)

RegisterNetEvent("Weed:Buy_Offer", function(name)
    local v = Lab[name]
    local Clean, Ventilation, Heater

    if v.data.cleaning then
        Clean = translate("server", "chat_buyLab_1")
    else
        Clean = translate("server", "chat_buyLab_2")
    end

    if v.data.ventilation.item then
        Ventilation = translate("server", "chat_buyLab_3", v.data.ventilation.item) 
    else
        Ventilation = translate("server", "chat_buyLab_4")
    end

    if v.data.heater.item then
        Heater = translate("server", "chat_buyLab_5", v.data.heater.item)
    else
        Heater = translate("server", "chat_buyLab_6")
    end

    TriggerClientEvent("Weed:Chat_Message", source, translate("server", "chat_business_man"), translate("server", "chat_buyLab_7", reformatInt(v.price)), vector3(v.coords.Main.x, v.coords.Main.y, v.coords.Main.z))
    TriggerClientEvent("Weed:Chat_Message", source, translate("server", "chat_business_man"), Clean..""..Ventilation..""..Heater, vector3(v.coords.Main.x, v.coords.Main.y, v.coords.Main.z))
end)
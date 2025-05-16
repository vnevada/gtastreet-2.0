RegisterNetEvent("Weed:Toggle_Door", function(name)
    if not Lab[name].door then
        Lab[name].door = true
        TriggerClientEvent("Weed:Create_Door", -1, name)
        if source then
            serverNotify(source, translate("server", "notify_keys_open"), 2500, "info")
        end
    else
        Lab[name].door = false
        TriggerClientEvent("Weed:Remove_Door", -1, name)
        if source then
            serverNotify(source, translate("server", "notify_keys_close"), 2500, "info")
        end
    end
end)

RegisterServerCallback("Weed:Add_Keys", function(source, cb, name, player)
    local playerCID = Get_Citizen(tonumber(player))
    local playerName = Get_Name(tonumber(player))

    if (playerCID and playerName) then
        local gotKeys = false

        for i, v in ipairs(onlinePlayers["id:"..player].keys) do
            if v == name then
                gotKeys = true
                break
            end
        end

        if gotKeys then cb({status = false, message = translate("server", "notify_keys_error_1")}) return end

        local inInterior = onlinePlayers["id:"..player].inInterior == name
        
        cb({status = true, message = translate("server", "notify_keys_info_1", playerName), CID = playerCID, Name = playerName})
        serverNotify(player, translate("server", "notify_keys_info_2", Get_Name(source)), 5000, "success")
        TriggerClientEvent("Weed:Create_Key", player, name, inInterior)
        table.insert(Lab[name].lab_keys, {CID = playerCID, Name = playerName})
        table.insert(onlinePlayers["id:"..player].keys, name)
        exports.oxmysql:execute('UPDATE weed_laboratories SET lab_keys = @lab_keys WHERE name = @name',
        {
            ['@name'] = name,
            ['@lab_keys'] = json.encode(Lab[name].lab_keys)
        })
        TriggerClientEvent("Weed:RefreshAppKeys", -1, name)
    else
        cb({status = false, message = translate("server", "notify_keys_error_2")})
    end
end)

RegisterServerCallback("Weed:Remove_Keys", function(source, cb, name, player)
    local PlayerID = nil

    local Players = GetPlayersWithKeys(name)

    for k, v in pairs(Players) do
        if k == player.CID then
            PlayerID = v
            break
        end
    end

    if PlayerID then
        for i, v in ipairs(onlinePlayers["id:"..PlayerID].keys) do
            if v == name then
                table.remove(onlinePlayers["id:"..PlayerID].keys, i)
                serverNotify(PlayerID, translate("server", "notify_keys_error_3", Get_Name(source)), 5000, "error")
                TriggerClientEvent("Weed:Remove_Key", PlayerID, name)
                break
            end
        end
    end

    for i, v in ipairs(Lab[name].lab_keys) do
        if v.CID == player.CID then
            table.remove(Lab[name].lab_keys, i)
            break
        end
    end

    exports.oxmysql:execute('UPDATE weed_laboratories SET lab_keys = @lab_keys WHERE name = @name',
    {
        ['@name'] = name,
        ['@lab_keys'] = json.encode(Lab[name].lab_keys)
    })

    TriggerClientEvent("Weed:RefreshAppKeys", -1, name)

    cb({status = true, message = translate("server", "notify_keys_info_3", player.Name)})
end)
RegisterNetEvent("Weed:Cleaning_Took_Trash", function(name, obj)
    onlinePlayers["id:"..source].carryTrash = obj

    TriggerClientEvent("Weed:Cleaning_Took_Trash", -1, name, obj, Get_Citizen(source))
end)

RegisterNetEvent("Weed:Cleaning_Delete_Trash", function(name)
    local trash = onlinePlayers["id:"..source].carryTrash
    onlinePlayers["id:"..source].carryTrash = false

    for i, v in ipairs(Lab[name].data.cleaning) do
        if v == trash then
            table.remove(Lab[name].data.cleaning, i)
            break
        end
    end

    exports.oxmysql:execute('UPDATE weed_laboratories SET data = @data WHERE name = @name',
    {
        ['@name'] = name,
        ['@data'] = json.encode(Lab[name].data)
    })

    TriggerEvent("Weed:Cleaning_Check_Progress", name)
end)

RegisterNetEvent("Weed:Cleaning_Check_Progress", function(name)
    local amount = 0

    for _, __ in pairs(Lab[name].data.cleaning) do
        amount = amount + 1
    end

    if amount == 0 then
        Lab[name].data.cleaning = nil

        exports.oxmysql:execute('UPDATE weed_laboratories SET data = @data WHERE name = @name',
        {
            ['@name'] = name,
            ['@data'] = json.encode(Lab[name].data)
        })
    end

    local Players = GetPlayersInInterior(name)

    for k, v in pairs(Players) do
        if amount > 0 then
            serverNotify(v, translate("server", "notify_cleaning_1", amount), 3000, "info")
        else
            serverNotify(v, translate("server", "notify_cleaning_2"), 3000, "success")
        end
    end
end)
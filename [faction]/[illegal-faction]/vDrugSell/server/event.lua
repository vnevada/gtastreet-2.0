Citizen.CreateThread(function()
    while true do
        local Sleep = 60000
        local ZoneData = MySQL.query.await('SELECT * FROM DrugSell')

        if ZoneData[1] then
            for i, v in pairs(ZoneData) do
                if v.timestamp < os.time() and v.count == 0 then
                    MySQL.query.await('UPDATE DrugSell SET count = ? WHERE zone = ?', {Config.ZoneData[v.hood or 0].Count, v.zone})
                    local logs = {
                        color = 'green',
                        title = ('%s đã được cập nhật lại số lượng giao dịch'):format(v.zone),
                    }
                    TriggerEvent('AdminLog:server:AddLog', 'drugsell', logs.color, logs.title)
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

local allEvents = {
    ["DrugSell:server:SetServerData"]          = false,
    ["DrugSell:server:CompleteDeal"]           = false,
    ["DrugSell:server:CreateNewZone"]          = false,
    ["DrugSell:server:EditZone"]               = false,
}

local fiveguard_resource = ""
AddEventHandler("fg:ExportsLoaded", function(fiveguard_res, res)
    if res == "*" or res == GetCurrentResourceName() then
        fiveguard_resource = fiveguard_res
        for event,cross_scripts in pairs(allEvents) do
            local retval, errorText = exports[fiveguard_res]:RegisterSafeEvent(event, {
                ban = true,
                log = true
            }, cross_scripts)
            if not retval then
                print("[fiveguard safe-events] "..errorText)
            end
        end
    end
end)

RegisterNetEvent('DrugSell:server:SetServerData', function(inZone, type)
    local source = source
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    if type == 'count' then        
        local ZoneData = MySQL.query.await('SELECT * FROM DrugSell WHERE zone = ?', {inZone})
        ZoneData[1].count = ZoneData[1].count - 1
        MySQL.query.await('UPDATE DrugSell SET count = ? WHERE zone = ?', {ZoneData[1].count, inZone})

        if ZoneData[1].count == 0 then
            ZoneData[1].timestamp = os.time() + Config.ZoneData[ZoneData[1].hood or 0].Cooldown
            MySQL.query.await('UPDATE DrugSell SET timestamp = ? WHERE zone = ?', {ZoneData[1].timestamp, inZone})
        end
    end
end)

RegisterNetEvent('DrugSell:server:CompleteDeal', function(data)
    local source = source
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end
    Wait(2000)
    local xPlayer = ESX.GetPlayerFromId(source)
    if exports.ox_inventory:GetItemCount(source, data.item) > tonumber(data.amount) then

        local ZoneData = MySQL.query.await('SELECT * FROM DrugSell WHERE zone = ?', {data.zone})

        -------------------------- LOGS CODE --------------------------
        local playerInventory = exports.ox_inventory:GetInventory(source, true)
        local before = '\n\n[**Before** Inventory]'
        for _, inv in pairs(playerInventory.items) do
            if string.match(inv.name, 'weed') or string.match(inv.name, 'money') then
                before = ('%s\nItem: %s (%s)\t\tCount:%s'):format(before, inv.label, inv.name, inv.count)
            end
        end

        -------------------------- MAIN CODE --------------------------
        exports.ox_inventory:RemoveItem(source, data.item, data.amount)
        exports.ox_inventory:AddItem(source, 'dirty_money', data.amount*data.cash)

        -------------------------- LOGS CODE --------------------------
        playerInventory = exports.ox_inventory:GetInventory(source, true)
        local after = '\n\n[**After** Inventory]'
        for _, inv in pairs(playerInventory.items) do
            if string.match(inv.name, 'weed') or string.match(inv.name, 'money') then
                after = ('%s\nItem: %s (%s)\t\tCount:%s'):format(after, inv.label, inv.name, inv.count)
            end
        end
        local logs = {
            color = 'yellow',
            title = ('%s đã bán cho Citizen #%s'):format(xPlayer.getName(), data.entity),
            content = ('**%s** đã bán **%s Weed (%s)** và nhận được **$%s**.\nCoords: %s\nZone: %s\nCurrent Count: %s\n%s%s'):format(
                xPlayer.getName(), data.amount, data.label, Until.Function.FormatNumber(data.amount * data.cash), data.coords, data.zone, ZoneData[1].count, before, after
            )
        }
        TriggerEvent('AdminLog:server:AddLog', 'drugsell', logs.color, logs.title, logs.content)
    else
        local logs = {
            color = 'red',
            title = ('%s đang cố mua hàng'):format(xPlayer.getName()),
            content = ('**%s** đang cố bán **%s Weed** với giá **$%s** nhưng không thành công đủ số Weed trong người (Inv: %s weed)\nCoords: %s\nZone: %s'):format(xPlayer.getName(), data.amount, Until.Function.FormatNumber(data.cash * data.amount), data.coords, data.zone, exports.ox_inventory:GetItemCount(source, data.item))
        }
        TriggerEvent('AdminLog:server:AddLog', 'drugsell', logs.color, logs.title, logs.content)
    end

end)

RegisterNetEvent('DrugSell:server:CreateNewZone', function(input, data)
    local source = source
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    local properties = {MinZ = input[2] or -36, MaxZ = input[3] or 50}
    MySQL.insert.await('INSERT INTO DrugSell (zone, count, timestamp, properties, coords) VALUES (?, ?, ?, ?, ?)', {
        input[1], Config.ZoneData[0].Count, os.time(), json.encode(properties), json.encode(data.Coords)
    })
    TriggerClientEvent('DrugSell:client:RefreshZone', -1)
end)

RegisterNetEvent('DrugSell:server:EditZone', function(zone, input)
    local source = source
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    if input[1] and input[1] ~= '' then
        MySQL.query.await('UPDATE DrugSell SET zone = ? WHERE zone = ?', {input[1], zone})
        TriggerClientEvent('DrugSell:client:RefreshZone', -1)
    end

    if input[2] then
        MySQL.query.await('UPDATE DrugSell SET hood = 1 WHERE zone = ?', {zone})
    else
        MySQL.query.await('UPDATE DrugSell SET hood = 0 WHERE zone = ?', {zone})
    end

    if input[3] then
        local ZoneData = MySQL.query.await('SELECT * FROM DrugSell WHERE zone = ?', {zone})
        MySQL.query.await('UPDATE DrugSell SET count = ?,  timestamp = ? WHERE zone = ?', {Config.ZoneData[ZoneData[1].hood or 0].Count, os.time(), zone})
    end

end)
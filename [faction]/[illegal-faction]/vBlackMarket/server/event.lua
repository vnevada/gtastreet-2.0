local allEvents = {
    ["vBlackMarket:server:RandomCoords"]   = false,
    ["vBlackMarket:server:AddItem"]        = false,
    ["vBlackMarket:server:RemoveRequest"]  = false,
    ["vBlackMarket:server:UpdateItems"]    = false,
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

RegisterNetEvent('vBlackMarket:server:RandomCoords', function(cooldown, reason)
    local source = source
    if Client.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end
    
    RandomCoords(cooldown, reason)
end)

RegisterNetEvent('vBlackMarket:server:AddItem', function(item, count, durability, code)
    local source = source
    if Client.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    local xPlayer = ESX.GetPlayerFromId(source)

    if Client.Function.HasResource(Config.Inventory) then
        if Config.Inventory == 'ox_inventory' then
            local metadata = {}
            if durability > 0 then
                metadata.durability = durability
            end
            exports.ox_inventory:AddItem(source, item, count, metadata)
            if Config.Logs.Enable then
                TriggerEvent('vBlackMarket:server:SendDiscordEmbed', 'order', 'green', ('[%s] %s đã nhận từ kho x%s %s'):format(code, xPlayer.getName(), count, item), '')
            end
        else
            -- Your code...
        end
    end
end)

RegisterNetEvent('vBlackMarket:server:RemoveRequest', function(code)
    local source = source
    if Client.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end
    local xPlayer = ESX.GetPlayerFromId(source)

    MySQL.query.await('DELETE FROM bm_request WHERE code = ?', {code})
    if Config.Logs.Enable then
        TriggerEvent('vBlackMarket:server:SendDiscordEmbed', 'order', 'yellow', ('%s hủy bỏ đơn hàng %s'):format(xPlayer.getName(), code), '')
    end
end)

RegisterNetEvent('vBlackMarket:server:UpdateItems', function(type, item, stock, dType)
    local source = source
    if Client.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    local response = MySQL.query.await('SELECT * FROM bm_items WHERE item = ? AND type = ?', {item, dType})
    local xPlayer = ESX.GetPlayerFromId(source)

    if json.encode(response) ~= '[]' then
        if type == 'add' then
            MySQL.update('UPDATE bm_items SET stock = ? WHERE item = ?', {response[1].stock + stock, item})
            if Config.Logs.Enable then
                TriggerEvent('vBlackMarket:server:SendDiscordEmbed', 'order', 'yellow', ('%s đã trả lại x%s %s từ giỏ hàng'):format(xPlayer.getName(), stock, item), '')
            end
        elseif type == 'remove' then
            if response[1].stock < stock then return { code = 2 } end
            if (response[1].stock - stock) < 0 then return { code = 3 } end
            MySQL.update('UPDATE bm_items SET stock = ? WHERE item = ?', {response[1].stock - stock, item})
            if Config.Logs.Enable then
                TriggerEvent('vBlackMarket:server:SendDiscordEmbed', 'order', 'yellow', ('%s đã thêm vào giỏ hàng x%s %s'):format(xPlayer.getName(), stock, item), '')
            end
        end
    end
end)
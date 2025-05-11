local allEvents = {
    ["WeaponManu:server:AddItem"]   = false,
    ["WeaponManu:server:RemoveItem"] = false,
    ["WeaponManu:server:UpdateSkill"] = false,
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

RegisterNetEvent('WeaponManu:server:AddItem', function(item, count, durability)
    local source = source
    if Client.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    if Client.Function.HasResource(Config.Inventory) then
        if Config.Inventory == 'ox_inventory' then
            local metadata = {}
            if durability > 0 then
                metadata.durability = durability
            end
            exports.ox_inventory:AddItem(source, item, count or 1, metadata)
        else
            -- Your code...
        end
    end
end)

RegisterNetEvent('WeaponManu:server:RemoveItem', function(item, count)
    local source = source
    if Client.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    if Client.Function.HasResource(Config.Inventory) then
        if Config.Inventory == 'ox_inventory' then
            exports.ox_inventory:RemoveItem(source, item, count)
        else
            -- Your code...
        end
    end
end)

RegisterNetEvent('WeaponManu:server:UpdateSkill', function(item, count)
    local source = source
    if Client.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    local xPlayer  = ESX.GetPlayerFromId(source)
    if xPlayer then
        local response = MySQL.query.await('SELECT WeaponCraft FROM users WHERE identifier = ?', {xPlayer.identifier})
        MySQL.update('UPDATE users SET WeaponCraft = ? WHERE identifier = ?', {response[1].WeaponCraft + 1, xPlayer.identifier})
    end
end)
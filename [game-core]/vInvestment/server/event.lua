RegisterNetEvent('vInvestment:server:SendServerDebug', function(string)
    print(string)
end)

local allEvents = {
    ["vInvestment:server:AddItem"]           = false,
    ["vInvestment:server:RemoveItem"]        = false,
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


RegisterNetEvent('vInvestment:server:AddItem', function(item, count, durability)
    local source = source
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    local xPlayer = ESX.GetPlayerFromId(source)
    if Until.Function.HasResource(Config.Inventory) then
        if Config.Inventory == 'ox_inventory' then
            local metadata = {}
            if durability > 0 then
                metadata.durability = durability
            end
            exports.ox_inventory:AddItem(source, item, count, metadata)

            local data = {}
            MySQL.query.await('UPDATE users SET Investment = ? WHERE identifier = ?', {json.encode(data), xPlayer.identifier})
        else
            -- Your code...
        end
    end
end)

RegisterNetEvent('vInvestment:server:RemoveItem', function(item, count)
    local source = source
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    if Until.Function.HasResource(Config.Inventory) then
        if Config.Inventory == 'ox_inventory' then
            exports.ox_inventory:RemoveItem(source, item, count)
        else
            -- Your code...
        end
    end
end)


RegisterNetEvent('vInvestment:server:UpdateHistory', function(data, status)
    local source = source
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        local PlayerData = MySQL.query.await('SELECT id FROM users WHERE identifier = ?', {xPlayer.identifier})
        
        MySQL.insert('INSERT INTO investment_history (pID, type, profit, date, status) VALUES (?, ?, ?, ?, ?)', {PlayerData[1].id, data.type, data.profit, os.date("%X - %d/%m/%Y") or 'Không xác định', status})
    end
end)


RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    local response = MySQL.query.await('SELECT Investment FROM users WHERE identifier = ?', {xPlayer.identifier})

    if json.encode(response[1].Investment) ~= '[]' then
        local data = json.decode(response[1].Investment)
        if data.timestamp and type(data.timestamp) == 'number' then
            if data.timestamp < os.time() then
                local nData = {}
                MySQL.query.await('UPDATE users SET Investment = ? WHERE identifier = ?', {json.encode(nData), xPlayer.identifier})
            else
                TriggerClientEvent('vInvestment:client:UpdateInvestment', player, data)
            end
        end
    end
end)

AddEventHandler('esx:playerDropped', function(playerId, reason)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local data = Player(playerId).state.Investment

    if json.encode(data) ~= '[]' or data ~= nil then
        if data then
            if data.type then
                if xPlayer then
                    data['timestamp'] = os.time()+7200
                    MySQL.query.await('UPDATE users SET Investment = ? WHERE identifier = ?', {json.encode(data), xPlayer.identifier})
                end
            end
        end
    end
end)
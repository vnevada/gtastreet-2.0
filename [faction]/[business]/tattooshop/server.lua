local allEvents = {
    ["TattooShop:server:UpdateTattoo"]   = false,
    ["TattooShop:server:AddPedDecorationFromHashes"]   = false,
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

RegisterServerEvent('TattooShop:server:AddPedDecorationFromHashes', function(entity, collection, hash)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    AddPedDecorationFromHashes(NetworkGetEntityFromNetworkId(entity), joaat(collection), joaat(hash))
end)

RegisterServerEvent('TattooShop:server:UpdateTattoo', function(type, tattoo, price)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    local xPlayer = ESX.GetPlayerFromId(source)

    local response = MySQL.query.await('SELECT tattoo FROM users WHERE identifier = ?', {xPlayer.identifier})
    local data = json.decode(response[1].tattoo)

    if type == 'added' then
        if json.encode(data) == '[]' then
            table.insert(data, tattoo)
        else
            local valid = false
            for i, v in pairs(data) do
                if tattoo == v then
                    valid = true
                end
            end
            if not valid then
                table.insert(data, tattoo)
            end
            local money = exports.ox_inventory:GetItemCount(source, 'money')
            local LogData = {
                color = 'green',
                title = ('%s - Add Tatto %s'):format(xPlayer.getName(), tattoo),
                content = ('**%s** đã mua Tattoo %s với giá là $%s \nTiền trước khi giao dịch: $%s\nTiền sau khi giao dịch: $%s'):format(xPlayer.getName(), tattoo, price, money, money-price)
            }
            TriggerEvent('AdminLog:server:AddLog', 'tattooshop', LogData.color, LogData.title, LogData.content)
        end
    elseif type == 'removed' then
        if json.encode(data) ~= '[]' then
            for i, v in pairs(data) do
                if tattoo == v then
                    table.remove(data, i)

                    local money = exports.ox_inventory:GetItemCount(source, 'money')
                    local LogData = {
                        color = 'red',
                        title = ('%s - Remove Tatto %s'):format(xPlayer.getName(), tattoo),
                        content = ('**%s** đã xóa Tattoo %s với giá là $%s \nTiền trước khi giao dịch: $%s\nTiền sau khi giao dịch: $%s'):format(xPlayer.getName(), tattoo, price, money, money-price)
                    }
                    TriggerEvent('AdminLog:server:AddLog', 'tattooshop', LogData.color, LogData.title, LogData.content)
                end
            end
        end
    end

    exports.ox_inventory:RemoveItem(source, 'money', price)
    MySQL.query.await('UPDATE users SET tattoo = ? WHERE identifier = ?', {json.encode(data), xPlayer.identifier})
end)

lib.callback.register('TattooShop:server:GetPlayerTattoo', function()
    local xPlayer = ESX.GetPlayerFromId(source)

    local response = MySQL.query.await('SELECT tattoo FROM users WHERE identifier = ?', {xPlayer.identifier})
    local data = json.decode(response[1].tattoo)
    return data
end)

RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    MySQL.Async.fetchAll('SELECT * FROM users WHERE identifier = @identifier', {
        ['@identifier'] = xPlayer.identifier
    }, function(results)
        local data = json.decode(results[1].tattoo)
        if json.encode(data) ~= '[]' then
            TriggerClientEvent('TattooShop:client:ReloadTattoo', player)
        end
    end)
end)

RegisterNetEvent('TattooShop:server:ReloadTattoo', function()
    local xPlayer = ESX.GetPlayerFromId(source)

    MySQL.Async.fetchAll('SELECT * FROM users WHERE identifier = @identifier', {
        ['@identifier'] = xPlayer.identifier
    }, function(results)
        local data = json.decode(results[1].tattoo)
        if json.encode(data) ~= '[]' then
            TriggerClientEvent('TattooShop:client:ReloadTattoo', xPlayer.playerId)
        end
    end)
end)
local allEvents = {
    ["Trucker:server:SetPlayerCrateCount"]   = false,
    ["Trucker:server:BuyCrate"]   = false,
    ["Trucker:server:UpdateData"] = false,
    -- ["Trucker:server:SetEntityStatebag"] = false,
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

RegisterNetEvent('Trucker:server:UpdateData', function(type, to)
    local source = source
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    TriggerClientEvent('Trucker:client:UpdateData', to or -1, type)
end)

RegisterNetEvent('Trucker:server:SetPlayerCrateCount', function(count)
    local source = source
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    local xPlayer = ESX.GetPlayerFromId(source)

    if xPlayer then
        local PlayerData = MySQL.query.await('SELECT trucker FROM users WHERE identifier = ?', {xPlayer.identifier})

        if PlayerData[1]then
            TruckerData = json.decode(PlayerData[1].trucker)
            TruckerData.crateCount += count
            MySQL.query.await('UPDATE users SET trucker = ? WHERE identifier = ?', {json.encode(TruckerData), xPlayer.identifier})
        end
    end
end)

RegisterNetEvent('Trucker:server:BuyCrate', function(id)
    local source = source
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    local xPlayer = ESX.GetPlayerFromId(playerId)

    if xPlayer then
        local response = MySQL.query.await('SELECT * FROM truck_supply WHERE id = ?', {id})

        while not response[1] do
            response = MySQL.query.await('SELECT * FROM truck_supply WHERE id = ?', {id})
            Wait(100)
        end

        response = response[1]

        if response.stock then
            if response.stock < 1 then
                return {success = false, type = 'error', title = 'Không thể mua thùng hàng', content = 'Nơi này không còn thùng hàng nào để bán cho bạn.'}
            end
            MySQL.query.await('UPDATE truck_supply SET stock = ? WHERE id = ?', {response.stock - 1, id})
        end
    end
end)

-- RegisterNetEvent('Trucker:server:SetEntityStatebag', function(entity, statebag, data)
--     local source = source
--     if Until.Function.HasResource(Config.TriggerSecurity) then
--         if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
--             if not exports[fiveguard_resource]:VerifyToken(source) then return end
--         end
--     end

--     entity = NetworkGetEntityFromNetworkId(entity)
--     if DoesEntityExist(entity) then
--         Entity(entity).state:set(statebag, data, true)
--     end
-- end)
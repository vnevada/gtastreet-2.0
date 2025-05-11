local allEvents = {
    ["if-robbery:server:SendRequestRob"] = false,
    ["if-robbery:server:AcceptRequestRob"] = false,
    ["if-robbery:server:DeniedRequestRob"] = false,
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

RegisterServerEvent('if-robbery:server:SendRequestRob', function(playerId, targetId, boolen)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end
    
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local xTarget = ESX.GetPlayerFromId(targetId)
    if xTarget and xPlayer then 
        if boolen then
            TriggerClientEvent('if-robbery:client:AcceptRequestRob', playerId, targetId, xTarget.getName(), playerId, xPlayer.getName())
            exports.ox_inventory:forceOpenInventory(playerId, 'player', targetId)
        else
            TriggerClientEvent('if-robbery:client:SendRequestRob', targetId, targetId, xTarget.getName(), playerId, xPlayer.getName())
        end
    end
end)

RegisterServerEvent('if-robbery:server:AcceptRequestRob', function(targetId, robberyBy)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    local xPlayer = ESX.GetPlayerFromId(robberyBy)
    local xTarget = ESX.GetPlayerFromId(targetId)

    Player(targetId).state:set('isRansack', true, true)
    TriggerClientEvent('if-robbery:client:AcceptRequestRob', robberyBy, targetId, xTarget.getName(), robberyBy, xPlayer.getName())
    exports.ox_inventory:forceOpenInventory(robberyBy, 'player', targetId)
end)

RegisterServerEvent('if-robbery:server:DeniedRequestRob', function(targetId, robberyBy)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    local xPlayer = ESX.GetPlayerFromId(robberyBy)
    local xTarget = ESX.GetPlayerFromId(targetId)
    TriggerClientEvent('if-robbery:client:DeniedRequestRob', robberyBy, targetId, xTarget.getName(), robberyBy, xPlayer.getName())
end)


AddEventHandler('ox_inventory:closedInventory', function(playerId, inventoryId)
    local xPlayer = ESX.GetPlayerFromId(inventoryId)

    if xPlayer then
        if Player(inventoryId).state.isRansack then
            Player(inventoryId).state:set('isRansack', false, true)
            TriggerClientEvent('if-robbery:client:CancelRansack', inventoryId)
        end
    end
end)

RegisterNetEvent('esx:playerDropped', function(playerId, reason)
    if Player(playerId).state.Ransack then
        local ransackId = Player(playerId).state.Ransack
        Player(ransackId).state:set('isRansack', false, true)
        TriggerClientEvent('if-robbery:client:CancelRansack', ransackId)
    end
end)

RegisterServerEvent('if-robbery:server:CancelRansack', function(playerId)
    TriggerClientEvent('if-robbery:client:CancelRansack', playerId)
end)
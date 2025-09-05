local allEvents = {
    ["core_function:server:GivePlayerCash"] = false,
    ["core_function:server:FinePlayerCash"] = false,
}

local fiveguard_resource = "fiveguard"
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

RegisterNetEvent('core_function:server:ShowBubble')
AddEventHandler('core_function:server:ShowBubble', function(source, text, x, y, z)
	TriggerClientEvent('3dme:shareDisplay', -1, text, source, 194, 163, 218, x, y, z, 4000, 15.0)
end)

RegisterServerEvent('core_function:server:GivePlayerCash', function(playerId, count)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end
    exports.ox_inventory:AddItem(playerId, 'money', count)
end)

RegisterServerEvent('core_function:server:FinePlayerCash', function(playerId, count)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end    exports.ox_inventory:RemoveItem(playerId, 'money', count)
end)

function SendClientMessage(playerId, r, g, b, message)
    TriggerEvent('CoreFunction:server:SendClientMessage', playerId, r, g, b, message)
end

exports('SendClientMessage', SendClientMessage)

RegisterServerEvent('CoreFunction:server:SendClientMessage', function(serverId, r, g, b, message)
    if serverId == nil then print('[1] ERROR MESSAGE:', message) end
    if serverId ~= 0 then
        TriggerClientEvent('CoreFunction:client:SendClientMessage', serverId, serverId, r, g, b, message)
    end
end)

RegisterServerEvent('CoreFunction:server:SendAdminMessage', function(message)
    local player = GetPlayers()
    for i = 1, #player do
        TriggerClientEvent('CoreFunction:client:SendAdminMessage', player[i], message)
    end
end)

RegisterServerEvent('CoreFunction:server:SendErrorMessage', function(serverId, message)
    if serverId == nil then print('[2] ERROR MESSAGE:', message) end
    if serverId ~= 0 then
        TriggerClientEvent('CoreFunction:client:SendErrorMessage', serverId, serverId, message)
    end
end)

RegisterServerEvent('CoreFunction:server:AdvancedNotify', function(serverId, data)
    if serverId == nil then print('[2] ERROR NOTIFY:', json.encode(data)) end
    if serverId ~= 0 then
        TriggerClientEvent('CoreFunction:client:AdvancedNotify', serverId, data)
    end
end)

function Notify(serverId, duration, type, title, message)
    TriggerEvent('CoreFunction:server:Notify', serverId, duration, type, title, message)
end

exports('Notify', Notify)

RegisterServerEvent('CoreFunction:server:Notify', function(serverId, duration, type, title, message)
    if serverId == nil then print('[2] ERROR NOTIFY:', type, title, message) end
    if serverId ~= 0 then
        TriggerClientEvent('CoreFunction:client:Notify', serverId, duration, type, title, message)
    end
end)

RegisterServerEvent('CoreFunction:server:SetPlayerRountingBucket', function(playerId, routingBucket)
    SetPlayerRoutingBucket(playerId, routingBucket)
    Player(playerId).state:set('RoutingBucket', routingBucket, true)
end)

ESX.RegisterServerCallback('CoreFunction:server:GetPlayerRoutingBucket', function(src, cb, playerId)
    routingBucket = GetPlayerRoutingBucket(playerId)
    cb({results = routingBucket})
end)

ESX.RegisterServerCallback('CoreFunction:server:FindPlayer', function(src, cb, name)
    
    local players = {}
    for i, v in pairs(GetPlayers()) do
        local xPlayer = ESX.GetPlayerFromId(v)
        if xPlayer then
            local charName = xPlayer.getName()
            if string.match(charName:lower(), name:lower()) then
                table.insert(players, {
                    id = v,
                    name = xPlayer.getName(),
                    afk = Player(v).state.isAFK,
                    min = Player(v).state.isAFK_Min,
                    sec = Player(v).state.isAFK_Sec,
                })
            end
        end
    end

    cb(players)
end)

lib.callback.register('CoreFunction:callback:GetSeed', function(source)
    return os.time() + math.floor(GetGameTimer() * 1000) or os.time() + math.floor(GetGameTimer() / 1000)
end)
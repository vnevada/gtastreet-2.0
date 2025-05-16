ESX = exports["es_extended"]:getSharedObject()

-- RegisterCommand('mybug', function(source)
--     print('Current Health (Debug)' .. GetEntityHealth(GetPlayerPed(source)))
-- 	TriggerClientEvent("client:debugHealth", -1)
-- end, false)


-- RegisterCommand('debug', function(source)
--     TriggerClientEvent('vcore:client:playerConnected', source)
-- end, false)


-------
-- Saved Health & Armour
-------


-- RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
--     -- MySQL.Async.fetchAll('SELECT health FROM users WHERE identifier = @identifier', {
-- 	-- 	['@identifier'] = xPlayer.identifier
-- 	-- }, function(results)
--     --     -- print('[server] Load Health:' .. results[1].health)
--     --     -- print('Đã cập nhật Health & Armour cho ' .. xPlayer.getName())
--     --     local health = results[1].health;
--     --     TriggerClientEvent("playerData:client:updatePlayerHealth", player, health)
-- 	-- end)

--     MySQL.Async.fetchAll('SELECT whitelist FROM users WHERE identifier = @identifier', {
--         ['@identifier'] = xPlayer.identifier
--     }, function(results)
--         if results[1].whitelist ~= 'true' then
--             xPlayer.kick("🌙 GTA:Street - Bạn chưa được thêm vào Whitelist của máy chủ, hãy liên hệ tieulongbao hoặc v.cartier...")
--         else
--             TriggerClientEvent('vcore:client:playerConnected', player)
--         end
--     end)
-- end)

RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    
    local response = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
    local data = {
        name = xPlayer.getName(),
        lastLogin = response[1].lastLogin
    }
    TriggerClientEvent('vcore:client:playerConnected', player, data)

    local pHours = json.decode(response[1].playHours)
    local playHours = {
        hours   = pHours.hours   or 0,
        minutes = pHours.minutes or 0,
        seconds = pHours.seconds or 0,
    }
    print(json.encode(playHours))
    TriggerClientEvent('CharacterData:client:UpdatePlayHours', player, playHours)
end)

function GetPlayerPlayHours(playerId)
    local results = {
        hours   = Player(playerId).state.PlayHours.Hours,
        minutes = Player(playerId).state.PlayHours.Minutes,
        seconds = Player(playerId).state.PlayHours.Seconds
    }
    return results
end

RegisterNetEvent('esx:playerDropped', function(playerId, reason)
    local PlayHours = GetPlayerPlayHours(playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    if not xPlayer then return end

    local pHours = {
        hours   = PlayHours.hours,
        minutes = PlayHours.minutes,
        seconds = PlayHours.seconds
    }

    MySQL.query.await('UPDATE users SET lastLogin = ?, playHours = ? WHERE identifier = ?', {
                        os.date("%X - %d/%m/%Y"), json.encode(pHours),
                        xPlayer.identifier})

    local playerName = xPlayer.getName()
    local coords     = xPlayer.getCoords()

    for i, v in pairs(GetPlayers()) do
        local xTarget = ESX.GetPlayerFromId(v)
        if xTarget then
            local xCoords   = xTarget.getCoords()
            local dist      = #(vector3(xCoords.x, xCoords.y, xCoords.z) - vector3(coords.x, coords.y, coords.z))
            if dist < 10 then
                return TriggerClientEvent('CharacterData:client:NotifyDisconnect', v, playerName, reason)
            end
        end
    end
end)

-------------------------------------------------------------------


ESX.RegisterServerCallback('playerData:server:getDamageInfo', function(src, name, victim, attacker)
    local xVictim = ESX.GetPlayerFromId(src)
    local xAttacker = ESX.GetPlayerFromId(attacker)
    name({victim = xVictim.getName(), attacker = xAttacker.getName()})
end)

ESX.RegisterServerCallback('playerData:server:getPlayerName', function(src, info, src)
    local xPlayer = ESX.GetPlayerFromId(src)

    info({pName = xPlayer.getName})
end)
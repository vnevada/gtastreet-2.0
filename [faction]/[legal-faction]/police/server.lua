------------------------------------------------------------------------------------------
--------------------------------------- UPDATE DATA --------------------------------------
------------------------------------------------------------------------------------------

function UpdatePlayerStateBag(playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    MySQL.Async.fetchAll('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier}, function(results)
        local playerFaction = json.decode(results[1].faction)
        local data = nil
        MySQL.Async.fetchAll('SELECT * FROM faction WHERE name = name', {playerFaction.name}, function(results)
            local factionData

            for i = 1, #results do
                if results[i].name == playerFaction.name then
                    factionData = results[i]
                end
            end
            if factionData then
                if playerFaction.name == factionData.name then
                    local div = json.decode(factionData.division)
                    for d = 1, #div do
                        if tonumber(div[d].id) == tonumber(playerFaction.division) then
                            division = div[d].id
                        end
                    end
                    local rank = 'nil'
                    for i, v in pairs(json.decode(factionData.rank)) do
                        if v.id == tonumber(playerFaction.rank) then
                            rank = v.name
                        end
                    end
                    data = {
                        pName  = xPlayer.getName(),
                        name   = factionData.name,
                        tag    = factionData.tag,
                        type   = factionData.type,
                        category = factionData.category,
                        colour = factionData.colour,
                        div    = division,
                        rank   = rank,
                        badgeNum = playerFaction.badgeNum
                    }
                end
            end
            TriggerClientEvent('playerFaction:client:UpdateStateBag', playerId, data)
        end)
    end)
end

RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    -- MySQL.Async.fetchAll('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier}, function(results)
    --     local playerFaction = json.decode(results[1].faction)
    --     local data = nil
    --     MySQL.Async.fetchAll('SELECT * FROM faction WHERE name = name', {playerFaction.name}, function(results)
    --         local factionData = results[1]

    --         if playerFaction.name == factionData.name then
    --             local div = json.decode(results[1].division)
    --             for d = 1, #div do
    --                 if tonumber(div[d].id) == tonumber(playerFaction.division) then
    --                     division = div[d].name
    --                 end
    --             end
    --             local rank = json.decode(results[1].rank)
    --             for r = 1, #rank do
    --                 if rank[r].id == playerFaction.rank then
    --                     rank = rank[r].name
    --                 end
    --             end

    --             data = {
    --                 pName  = xPlayer.getName(),
    --                 name   = factionData.name,
    --                 tag    = factionData.tag,
    --                 type   = factionData.type,
    --                 category = factionData.category,
    --                 colour = factionData.colour,
    --                 div    = division,
    --                 rank   = rank,
    --                 badgeNum = playerFaction.badgeNum
    --             }
    --         end
    --         TriggerClientEvent('playerFaction:client:UpdateStateBag', player, data)
    --         print(player, json.encode(data))
    --     end)
    -- end)
    UpdatePlayerStateBag(player)
end)

RegisterServerEvent('FactionEvent:server:UpdatePlayerStatebag', function(playerId)
    UpdatePlayerStateBag(playerId)
end)

------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------

RegisterServerEvent('FactionEvent:server:ProxMessage', function(playerId, message)
    TriggerClientEvent('FactionEvent:client:ProxMessage', playerId, playerId, message)
end)

RegisterServerEvent('FactionEvent:server:RadioMessage', function(playerId, factionName, rgb, message, message2)
    TriggerClientEvent("pd_cmds:client:RadioMessage", -1, playerId, factionName, rgb, message)
end)

RegisterServerEvent('FactionEvent:server:RadioMessage_Tactical', function(playerId, tacticalRoom, factionName, colour, message, message2)
    TriggerClientEvent("FactionEvent:client:RadioMessage_Tactical", -1, playerId, tacticalRoom, factionName, colour, message)
end)

RegisterServerEvent('FactionEvent:server:RadioMessage_Division', function(playerId, division, factionName, colour, message, message2)
    TriggerClientEvent("FactionEvent:client:RadioMessage_Division", -1, playerId, division, factionName, colour, message)
end)


RegisterServerEvent('FactionEvent:server:message', function(playerId, factionName, rgb, message)
    TriggerClientEvent("pd_cmds:client:message", -1, playerId, factionName, rgb, message)
end)

RegisterServerEvent('FactionEvent:server:FactionOOCChat', function(playerId, factionName, rgb, message)
    TriggerClientEvent("pd_cmds:client:FactionOOCChat", -1, playerId, factionName, rgb, message)
end)


RegisterServerEvent('FactionEvent:server:department-message', function(playerId, factionType, r, g, b, message)
    local player = GetPlayers()
    for i = 1, #player do
        if Player(player[i]).state.factionType == factionType then
            TriggerClientEvent("pd_cmds:client:department-message", player[i], r, g, b, message)
        end
    end
end)

ESX.RegisterServerCallback('FactionEvent:server:InvitePlayerToFaction', function(src, cb, targetId, factionName)
    local xPlayer = ESX.GetPlayerFromId(src)
    local xTarget = ESX.GetPlayerFromId(targetId)
    if xTarget then
        MySQL.Async.fetchAll('SELECT * FROM users WHERE identifier = ?', {xTarget.identifier}, function(results)
            data = json.decode(results[1].faction)
            if data.name ~= 'Không có' then
                return cb('inFaction')
            end
            TriggerClientEvent('FactionEvent:client:SendInviteRequest', targetId, targetId, src, xPlayer.getName(), factionName)
            cb({name = xTarget.getName()})
        end)
    else
        cb('Không tồn tại')
    end
end)

RegisterServerEvent('FactionEvent:server:AcceptInviteRequest', function(playerId, inviteBy, factionName)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local xInviteBy = ESX.GetPlayerFromId(inviteBy)
    if xPlayer then
        MySQL.Async.fetchAll('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier}, function(results)
            data = json.decode(results[1].faction)
            data.name = factionName
            data.rank = 1
            data.division = 1
            data.badgeNum = math.random(100000, 999999)
            MySQL.Async.fetchAll('UPDATE users SET faction = ? WHERE identifier = ?', {json.encode(data), xPlayer.identifier})
            UpdatePlayerStateBag(playerId)
            TriggerClientEvent('FactionEvent:client:AcceptInviteRequest', inviteBy, inviteBy, xPlayer.getName())
        end)
    end
end)

ESX.RegisterServerCallback('FactionEvent:server:SetPlayerStateBag', function(src, cb, targetId, statebag, value)
    local xTarget = ESX.GetPlayerFromId(targetId)
    if xTarget then
        TriggerClientEvent('FactionEvent:client:SetPlayerStateBag', targetId, statebag, value)
        local response = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xTarget.identifier})
        local data = json.decode(response[1].faction)

        if statebag == 'factionBadgeNum' then
            data.badgeNum = value
            MySQL.query.await('UPDATE users SET faction = ? WHERE identifier = ?', {json.encode(data), xTarget.identifier})
        elseif statebag == 'factionDiv' then
            data.division = value
            MySQL.Async.fetchAll('UPDATE users SET faction = ? WHERE identifier = ?', {json.encode(data), xTarget.identifier})
        elseif statebag == 'factionRank' then
            data.rank = value
            MySQL.Async.fetchAll('UPDATE users SET faction = ? WHERE identifier = ?', {json.encode(data), xTarget.identifier})
        end

        cb({name = xTarget.name})
    else
        cb('Không tồn tại')
    end
end)
RegisterServerEvent('FactionEvent:server:PlayerKicked', function(playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    if xPlayer then
        MySQL.Async.fetchAll('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier}, function(results)
            data = {name = "Không có", rank = 1, division = 1, badgeNum = 0}
            MySQL.Async.fetchAll('UPDATE users SET faction = ? WHERE identifier = ?', {json.encode(data), xPlayer.identifier})
        end)
    end
end)

local Backup = {}
RegisterServerEvent('FactionEvent:server:SendBackupToAll', function(data, factionName)
    local xPlayer = ESX.GetPlayerFromId(data.playerId)
    table.insert(Backup, {playerId = data.playerId,  code = data.code, faction = factionName, name = xPlayer.getName()})
    local player = GetPlayers()
    for i, p in pairs(player) do
        if Player(p).state.factionName == factionName then
            TriggerClientEvent('FactionEvent:client:SyncBackup', p, Backup)
        end
    end
end)

RegisterServerEvent('FactionEvent:server:StopBackup', function(factionName)
    local xPlayer = ESX.GetPlayerFromId(source)

    for i, v in pairs(Backup) do
        if tonumber(v.playerId) == tonumber(source) then
            table.remove(Backup, i)
        end
    end
    for i, p in pairs(GetPlayers()) do
        if Player(p).state.factionName == factionName then
            TriggerClientEvent('FactionEvent:client:SyncBackup', p, Backup)
            TriggerClientEvent('FactionEvent:client:StopBackup', p, source)
        end
    end
end)

RegisterServerEvent('FactionEvent:server:SyncBackup', function(data, factionName)
    Backup = data
    local player = GetPlayers()
    for i, p in pairs(player) do
        if Player(p).state.factionName == factionName then
            TriggerClientEvent('FactionEvent:client:SyncBackup', p, Backup)
        end
    end
end)

lib.callback.register('FactionCallback:server:GetPlayerFromBackup', function(source, id)
    local coords
    for i, v in pairs(GetPlayers()) do
        if tonumber(id) == tonumber(v) then
            local xPlayer = ESX.GetPlayerFromId(v)
            coords = xPlayer.getCoords(true)
        end
    end
    return coords
end)

local Radar = {}
RegisterServerEvent('FactionEvent:server:SendRadarToAll', function(data)
    local xPlayer = ESX.GetPlayerFromId(data.playerId)
    table.insert(Radar, {playerId = data.playerId, coords = data.coords, limit = data.limit, name = xPlayer.getName()})
    local player = GetPlayers()
    for i, p in pairs(player) do
        TriggerClientEvent('FactionEvent:client:SyncRadar', p, Radar)
    end
end)

RegisterServerEvent('FactionEvent:server:RemoveRadar', function(playerId)
    local player = GetPlayers()
    for i = 1, #Radar do
        if Radar[i].playerId == playerId then
            table.remove(Radar, i)
            for d, p in pairs(player) do
                TriggerClientEvent('FactionEvent:client:SyncRadar', p, Radar)
            end
            break
        end
    end
end)

RegisterServerEvent('FactionEvent:server:SendPlayerMessage', function(playerId, r, g, b, message)
    local player = GetPlayers()
    for i, p in pairs(player) do
        if tonumber(p) == tonumber(playerId) then
            TriggerClientEvent('FactionEvent:client:SendPlayerMessage', p, r, g, b, message)
        end
    end
end)

RegisterServerEvent('FactionEvent:server:CheckFactionOnline', function(playerId, factionTag)
    local player = GetPlayers()
    for i, p in pairs(player) do
        if Player(player[i]).state.factionTag == factionTag then
            local message = ('[#%s] %s'):format(Player(player[i]).state.factionBadgeNum, Player(player[i]).state.playerName)
            TriggerClientEvent('FactionEvent:client:CheckFactionOnline', playerId, message)      
        end
    end
end)

-- local blacklistPay = {
--     {firstname = 'Dab', lastname = 'Sebastian'},
--     {firstname = 'Hidan', lastname = 'Sebastian'}
-- }

-- Citizen.CreateThread(function()
--     local response = MySQL.query.await('SELECT * FROM users')

--     for i, v in pairs(response) do
--         local faction = json.decode(v.faction)
--         if faction then
--             if faction.name == 'Los Santos Police Department' and tonumber(faction.rank) > 1 then
--                 if not CheckBlackList(v.firstname, v.lastname) then
--                     local money = json.decode(v.accounts)
--                     current = money.bank
--                     money.bank += 8000

--                     print(('%s %s - Tiền ngân hàng trước khi nhận: $%s - Tiền ngân hàng sau khi nhận: $%s'):format(v.firstname, v.lastname, current, money.bank))
--                 end
--             end
--         end
--     end
-- end)

-- function CheckBlackList(firstname, lastname)
--     local results = false
--     for id = 1, #blacklistPay do
--         if blacklistPay[id].firstname == firstname and blacklistPay[id].lastname == lastname then
--             results = true
--         end
--     end
--     return results
-- end

RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    
    local response = MySQL.query.await('SELECT DutyStatus FROM users WHERE identifier = ?', {xPlayer.identifier})

    if response[1].DutyStatus == 1 then
        MySQL.query.await('UPDATE users SET DutyStatus = ? WHERE identifier = ?', {0, xPlayer.identifier})
        TriggerClientEvent('FactionEvent:client:BackDuty', player)
    end
end)

RegisterNetEvent('esx:playerDropped', function(playerId, reason)
    local playerName    = Player(playerId).state.playerName
    local playerRank    = Player(playerId).state.factionRank
    local pDuty         = Player(playerId).state.factionDuty
    local colour        = Player(playerId).state.factionColour
    local factionName   = Player(playerId).state.factionName

    local xPlayer = ESX.GetPlayerFromId(playerId)
    if not xPlayer then return end

    if pDuty then
        MySQL.query.await('UPDATE users SET DutyStatus = ? WHERE identifier = ?', {1, xPlayer.identifier})
        
        for i, v in pairs(GetPlayers()) do
            if Player(v).state.factionName == factionName then
                message = ('%s %s is went off duty! (Crash/Disconnect)'):format(playerRank, playerName)
                TriggerClientEvent("pd_cmds:client:message", v, v, factionName, colour, message)
            end
        end
    end
end)

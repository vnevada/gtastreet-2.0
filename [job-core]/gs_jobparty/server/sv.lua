ESX = exports["es_extended"]:getSharedObject()

---
-- State:
-- 1. partyLeader   - boolen
-- 2. partyID       - number
-- 3. partyInvite   - boolen
-- 4. partyInviteBy - number
---

----
-- COMMANDS
----

-- RegisterCommand('party', function (source, args)
--     local type = tostring(args[1])

--     if not type then
--         TriggerClientEvent("party:client:message", -1, playerid, "Sử dụng: ~r~/party [lựa chọn] [id]")
--         TriggerClientEvent("party:client:message", -1, playerid, "~r~Lựa chọn dành cho Leader:~w~ ~r~create~w~, ~r~invite~w~, ~r~uninvite~w~.")
--         return TriggerClientEvent("party:client:message", -1, playerid, "~r~Lựa chọn có sẵn khác:~w~ ~r~accept~w~, ~r~denied~w~, ~r~leave~w~.")
--     end

    
--     if type == 'create' then
--         local xPlayer = ESX.GetPlayerFromId(source)
--         local playerid = source;

--         if Player(playerid).state.partyID ~= nil then
--             return TriggerClientEvent("party:client:message", -1, source, "~r~Warning~w~: Bạn đang trong một Party nào đó, hãy rời Party trước bằng lệnh ~r~/party leave~w~.")
--         end

--         TriggerClientEvent("party:client:message", -1, playerid, ("~b~[Party Created]~w~ - Bạn đã tạo ~y~Party #%s~w~ thành công."):format(playerid))
--         TriggerClientEvent("party:client:message", -1, playerid, "Quyền hạn của Leader Party là: ~r~/party invite~w~, ~r~/party uninvite~w~")
--         Player(playerid).state:set('partyID', playerid)
--         Player(playerid).state:set('partyLeader', true)

--     elseif type == 'invite' then
--         local xPlayer = ESX.GetPlayerFromId(source)
--         local xTarget = ESX.GetPlayerFromId(tonumber(args[2]))

--         local playerid = source;
--         local targetid = tonumber(args[2]);
        
--         if not Player(playerid).state.partyLeader then
--             return TriggerClientEvent("party:client:message", -1, source, "~r~Warning~w~: Bạn không phải là ~r~Leader Party~w~.")
--         end

--         if xTarget == nil then
--             return TriggerClientEvent("party:client:message", -1, source, "~r~Warning~w~: Người chơi ~r~không tồn tại~w~, vui lòng kiểm tra lại ~r~ID Player~w~.")
--         end

--         if Player(targetid).state.partyID then
--             return TriggerClientEvent("party:client:message", -1, source, "~r~Warning~w~: Người này ~r~đã tham gia~w~ Party khác.")
--         end

--         local targetName = xTarget.getName()
--         local playerName = xPlayer.getName()
--         TriggerClientEvent("party:client:message", -1, playerid, ("~b~[Party Invite]~w~ - Bạn đã mời ~b~%s~w~ (~b~%s~w~) vào ~y~Party #%s~w~ của bạn."):format(targetName, targetid, playerid))
--         TriggerClientEvent("party:client:message", -1, targetid, ("~b~[Party Invite]~w~ - Bạn đã được ~b~%s~w~ (~b~%s~w~) mời vào ~y~Party #%s~w~ của họ."):format(playerName, playerid, playerid))
--         TriggerClientEvent("party:client:message", -1, targetid, ("Sử dụng lệnh ~g~/party accept~w~ để tham gia hoặc ~r~/party denied~w~ để từ chối lời mời."):format(playerName, playerid, playerid))   

--         Player(targetid).state:set('partyInvite', true) -- Set giá trị: đang được mời tham gia Party.
--         Player(targetid).state:set('partyInviteBy', playerid) -- Set giá tri: được mời tham gia Party bởi.
--     elseif type == 'uninvite' then
--         local xPlayer = ESX.GetPlayerFromId(source)
--         local xTarget = ESX.GetPlayerFromId(tonumber(args[2]))

--         local playerid = source;
--         local targetid = tonumber(args[2]);

--         if not Player(playerid).state.partyLeader then
--             return TriggerClientEvent("party:client:message", -1, source, "~r~Warning~w~: Bạn không phải là ~r~Leader Party~w~.")
--         end

--         if xTarget == nil then
--             return TriggerClientEvent("party:client:message", -1, source, "~r~Warning~w~: Người chơi ~r~không tồn tại~w~, vui lòng kiểm tra lại ~r~ID Player~w~.")
--         end

--         if Player(targetid).state.partyID == Player(playerid).state.partyID then
--             TriggerClientEvent("party:client:message", -1, playerid, ("~b~[Party Uninvite]~w~ - Bạn đã ~r~đuổi~w~ ~b~%s~w~ (~b~%s~w~) ra khỏi ~y~Party #%s~w~."):format(xTarget.getName(), targetid, playerid))
--             TriggerClientEvent("party:client:message", -1, targetid, ("~b~[Party Uninvite]~w~ - Bạn đã ~r~bị đuổi~w~ ra khỏi ~y~Party #%s~w~ bởi ~b~%s~w~ (~b~%s~w~)."):format(playerid, xPlayer.getName(), playerid))
--             Player(targetid).state:set('partyID', nil)
--         else
--             TriggerClientEvent("party:client:message", -1, source, "~r~Warning~w~: Người này ~r~không có trong~w~ Party của bạn.")
--         end

--     elseif type == 'accept' then
--         local xPlayer = ESX.GetPlayerFromId(source)
--         local playerid = source;

--         if Player(playerid).state.partyID then
--             return TriggerClientEvent("party:client:message", -1, source, "~r~Warning~w~: Bạn đang trong một Party nào đó, hãy rời Party trước bằng lệnh ~r~/party leave~w~.")
--         end

--         local partyID = Player(playerid).state.partyInviteBy
--         local partyLeader = partyID
--         local inviteBy = ESX.GetPlayerFromId(partyID)
        
--         if Player(playerid).state.partyInvite then
--             TriggerClientEvent("party:client:message", -1, playerid, ("~b~[Party Invited]~w~ - Bạn đã ~g~chấp nhận~w~ lời đề nghị tham gia ~y~Party #%s~w~ của ~c~%s~w~ (~b~%s~w~)."):format(partyID, inviteBy.getName(), partyLeader))
--             TriggerClientEvent("party:client:message", -1, partyLeader, ("~b~[Party Invited]~w~ - ~b~%s~w~ (~b~%s~w~) đã ~g~chấp nhận~w~ lời đề nghị tham gia Party của bạn."):format(xPlayer.getName(), playerid))
--             Player(playerid).state:set('partyInvite', false)
--             Player(playerid).state:set('partyID', partyID)
--             Player(playerid).state:set('partyInviteBy', nil)
--         else
--             TriggerClientEvent("party:client:message", -1, playerid, "~r~Warning~w~: Bạn ~r~không có lời mời~w~ tham gia Party nào cả.")
--         end

--     elseif type == 'denied' then
--         local xPlayer = ESX.GetPlayerFromId(source)
--         local playerid = source;

--         local partyID = Player(playerid).state.partyInviteBy
--         local partyLeader = partyID
--         local inviteBy = ESX.GetPlayerFromId(partyID)
        
--         if Player(playerid).state.partyInvite then
--             TriggerClientEvent("party:client:message", -1, playerid, ("~b~[Party Denied]~w~ - Bạn đã ~r~từ chối~w~ lời đề nghị tham gia Party #%s của ~b~%s~w~ (~b~%s~w~)."):format(partyID, inviteBy.getName(), partyLeader))
--             TriggerClientEvent("party:client:message", -1, partyLeader, ("~b~[Party Denied]~w~ - ~b~%s~w~ (~b~%s~w~) đã ~r~từ chối~w~ lời đề nghị tham gia Party của bạn."):format(xPlayer.getName(), playerid))
--             Player(playerid).state:set('partyInvite', false)
--             Player(playerid).state:set('partyInviteBy', nil)
--         else
--             TriggerClientEvent("party:client:message", -1, playerid, "~r~Warning~w~: Bạn ~r~không có lời mời~w~ tham gia Party nào cả.")
--         end
--     elseif type == 'leave' then
--         local xPlayer = ESX.GetPlayerFromId(source)
--         local playerid = source;

--         if Player(playerid).state.partyLeader then
--             for _, i in ipairs(GetPlayers()) do
--                 if Player(i).state.partyID == Player(playerid).state.partyID then
--                     TriggerClientEvent("party:client:message", -1, i, ("~b~[Party Dissolution]~w~ - ~y~Party #%s~w~ đã bị ~b~%s~w~ (~b~%s~w~) giải tán, hiện tại bạn không trong Party nào cả."):format(playerid, xPlayer.getName(), playerid))
--                     Player(i).state:set('partyID', nil);
--                 end
--             end

--             TriggerClientEvent("party:client:message", -1, playerid, ("~b~[Party Dissolution]~w~ - Bạn đã giải tán ~y~Party #%s~w~."):format(playerid))
--             Player(playerid).state:set('partyID', nil);
--             Player(playerid).state:set('partyLeader', false);
--         else
--             if Player(playerid).state.partyID == nil then
--                 return TriggerClientEvent("party:client:message", -1, source, "~r~Warning~w~: Bạn ~r~không có trong~w~ Party nào cả.")
--             end
--             local partyLeaderID = Player(playerid).state.partyID
--             TriggerClientEvent("party:client:message", -1, playerid, ("~b~[Party Leave]~w~ - Bạn đã ~r~rời khỏi~w~ ~y~Party #%s~w~."):format(partyLeaderID))
--             TriggerClientEvent("party:client:message", -1, partyLeaderID, ("~b~[Party Leave]~w~ - ~b~%s~w~ (~b~%s~w~) đã ~r~rời khỏi~w~ Party của bạn."):format(xPlayer.getName(), playerid))
--             Player(playerid).state:set('partyID', nil);
--         end
--     end
-- end, false)

-- RegisterCommand('party', function (source)
--     print(source)
--     TriggerClientEvent("party:client:menu", -1, source)
-- end, false)

-- RegisterCommand('partyclose', function (source)
--     TriggerClientEvent("party:client:closed", -1, source)
-- end, false)


----
-- EVENTS
----

RegisterNetEvent('party:createParty')
AddEventHandler('party:createParty', function()
    local playerid = source
    local xPlayer = ESX.GetPlayerFromId(playerid)

    if Player(playerid).state.partyID ~= nil then
        return TriggerClientEvent("party:client:message", -1, source, "~r~Warning~w~: Bạn đang trong một Party nào đó, hãy rời Party trước bằng lệnh ~r~/party leave~w~.")
    end

    TriggerClientEvent("party:client:message", -1, playerid, ("~b~[Party Created]~w~ - Bạn đã tạo ~y~Party #%s~w~ thành công."):format(playerid))
    TriggerClientEvent("party:client:message", -1, playerid, "Quyền hạn của Leader Party là: ~r~/party invite~w~, ~r~/party uninvite~w~")
    Player(playerid).state:set('partyID', playerid)
    Player(playerid).state:set('partyLeader', true)
end)

RegisterNetEvent('party:inviteParty')
AddEventHandler('party:inviteParty', function(value)
    local xPlayer = ESX.GetPlayerFromId(source)
    local xTarget = ESX.GetPlayerFromId(value)
    local playerid = source;
    local targetid = tonumber(value);

    if not Player(playerid).state.partyLeader then
        return TriggerClientEvent("party:client:message", -1, source, "~r~Warning~w~: Bạn không phải là ~r~Leader Party~w~.")
    end

    if xTarget == nil then
        return TriggerClientEvent("party:client:message", -1, source, "~r~Warning~w~: Người chơi ~r~không tồn tại~w~, vui lòng kiểm tra lại ~r~ID Player~w~.")
    end

    if Player(targetid).state.partyID then
        return TriggerClientEvent("party:client:message", -1, source, "~r~Warning~w~: Người này ~r~đã tham gia~w~ Party khác.")
    end

    local targetName = xTarget.getName()
    local playerName = xPlayer.getName()
    TriggerClientEvent("party:client:message", -1, playerid, ("~b~[Party Invite]~w~ - Bạn đã mời ~b~%s~w~ (~b~%s~w~) vào ~y~Party #%s~w~ của bạn."):format(targetName, targetid, playerid))
    TriggerClientEvent("party:client:message", -1, targetid, ("~b~[Party Invite]~w~ - Bạn đã được ~b~%s~w~ (~b~%s~w~) mời vào ~y~Party #%s~w~ của họ."):format(playerName, playerid, playerid))
    TriggerClientEvent("party:client:message", -1, targetid, ("Sử dụng lệnh ~g~/party accept~w~ để tham gia hoặc ~r~/party denied~w~ để từ chối lời mời."):format(playerName, playerid, playerid))   

    Player(targetid).state:set('partyInvite', true) -- Set giá trị: đang được mời tham gia Party.
    Player(targetid).state:set('partyInviteBy', playerid) -- Set giá tri: được mời tham gia Party bởi.
end)

ESX.RegisterServerCallback('client:server:getName', function(src, cb, id)
    local xPlayer = ESX.GetPlayerFromId(id)
    if xPlayer then
        local fullName = xPlayer.getName()
        cb(fullName)
    else
        cb(false)
    end
end)

ESX.RegisterServerCallback('client:server:deleteParty', function(src, cb, id, own)
    if id then
        if Player(id).state.partyID == own then
            Player(id).state:set('partyID', nil);

            TriggerClientEvent("party:client:message", -1, id, "~b~[Party Remove]~w~ - Party của bạn đã bị giải tán bởi Leader Party.")
            cb(true)
        end
    else
        cb(false)
    end
end)

ESX.RegisterServerCallback('client:server:checkParty', function(src, cb, id)
    if id then
        if Player(id).state.partyID then
            cb(true)
        end
    else
        cb(false)
    end
end)

ESX.RegisterServerCallback('client:server:kickoutParty', function(src, cb, playerid, targetid)
    if targetid then
        if playerid == Player(targetid).state.partyID then
            Player(targetid).state:set('partyID', nil)

            local xPlayer = ESX.GetPlayerFromId(playerid)
            local xTarget = ESX.GetPlayerFromId(targetid)

            local playerName = xPlayer.getName()
            local targetName = xTarget.getName()

            TriggerClientEvent("party:client:message", -1, playerid, ("~b~[Party Kick]~w~ - Bạn đã kick ~b~%s~w~ (~b~%s~w~) ra khỏi ~y~Party #%s~w~."):format(targetName, targetid, playerid))
            TriggerClientEvent("party:client:message", -1, targetid, ("~b~[Party Kick]~w~ - Bạn đã bị ~b~%s~w~ (~b~%s~w~) kick ra khỏi ~y~Party #%s~w~."):format(playerName, playerid, playerid))
            cb(true)
        end
    else
        cb(false)
    end
end)
local v = exports.core_function

-- if v:GetPlayerAdmin() > 0 then
--     TriggerEvent('chat:addSuggestion', '/a', 'Dùng để trò chuyện kênh OOC với các Admin khác', {{ name="nội dung", help="Nhập nội dung muốn gửi vào kênh Admin."}})
--     TriggerEvent('chat:addSuggestion', '/ahelp', 'Dùng để xem các lệnh của Admin theo Rank', {{ name="Admin Rank", help="Nhập tên Rank hoặc số Rank. E.g: Junior, Admin, Senior... hoặc 1, 2, 3... (tương ứng với số Rank)."}})
-- end

RegisterCommand('ahelp', function(source, args)
    playerId = cache.serverId
    if v:GetPlayerAdmin() < 1 then return v:noAccess(1) end

    if args[1] == nil then return v:ArgsNull('/ahelp [Admin Rank]', 'Dùng để xem các lệnh của Admin theo Rank.') end

    if args[1] == 'Junior' or args[1] == 'junior' or  args[1] == '1' then
        if v:GetPlayerAdmin() > 0 then
            v:SendClientMessage(playerId, 95, 144, 161,   "------------------- Junior Admin (1) - Commands -------------------")
            v:SendClientMessage(playerId, 255, 255, 255,  "/a, /ahelp, /aspray")
            v:SendClientMessage(playerId, 95, 144, 161,   "-----------------------------------------------------------------------------------")
        end
    elseif args[1] == 'Admin' or args[1] == 'admin' or  args[1] == '2' then
        if v:GetPlayerAdmin() > 1 then
            v:SendClientMessage(playerId, 95, 144, 161,   "------------------------ Admin (2) - Commands ------------------------")
            v:SendClientMessage(playerId, 255, 255, 255,  "Chưa có")
            v:SendClientMessage(playerId, 95, 144, 161,   "----------------------------------------------------------------------------------")
        end
    elseif args[1] == 'Senior' or args[1] == 'senior' or  args[1] == '3' then
        if v:GetPlayerAdmin() > 2 then
            v:SendClientMessage(playerId, 95, 144, 161,   "------------------- Senior Admin (3) - Commands -------------------")
            v:SendClientMessage(playerId, 255, 255, 255,  "Chưa có")
            v:SendClientMessage(playerId, 95, 144, 161,   "-----------------------------------------------------------------------------------")
        end
    elseif args[1] == 'Head' or args[1] == 'head' or  args[1] == '4' then
        if v:GetPlayerAdmin() > 3 then
            v:SendClientMessage(playerId, 95, 144, 161,   "-------------------- Head Admin (4) - Commands --------------------")
            v:SendClientMessage(playerId, 255, 255, 255,  "Chưa có")
            v:SendClientMessage(playerId, 95, 144, 161,   "----------------------------------------------------------------------------------")
        end
    elseif args[1] == 'Manager' or args[1] == 'manager' or  args[1] == '5' then
        if v:GetPlayerAdmin() > 4 then
            v:SendClientMessage(playerId, 95, 144, 161,   "---------------------- Manager (5) - Commands ----------------------")
            v:SendClientMessage(playerId, 255, 255, 255,  "Chưa có")
            v:SendClientMessage(playerId, 95, 144, 161,   "----------------------------------------------------------------------------------")
        end
    end
end, false)


RegisterCommand("aspray", function(source, args)

    -- if v:GetPlayerAdmin() < 1 then return v:noAccess(1) end

    if LocalPlayer.state.factionCategory ~= 'police' and v:GetPlayerAdmin() < 1 then
        return v:noAccess(1)
    end

    -- if LocalPlayer.state.factionCategory ~= 'police' then
    --     return v:noAccess(1)
    -- end

     exports['mechanic-business']:applySpray()
end)

RegisterNetEvent('AdminCore:client:StartCountdown', function(count, msg)
    Citizen.CreateThread(function()
        while count > 0 do
            PlaySoundFrontend(-1, "CHECKPOINT_NORMAL", "HUD_MINI_GAME_SOUNDSET", true)
            TriggerEvent('chat:addMessage', {
                color = {255, 215, 0},
                args = {'[Countdown] ', tostring(count) .. '...'}
            })
            Citizen.Wait(1000)
            count = count - 1
        end
        
        PlaySoundFrontend(-1, "CHECKPOINT_UNDER_THE_BRIDGE", "HUD_MINI_GAME_SOUNDSET", true)
        TriggerEvent('chat:addMessage', {
            color = {50, 205, 50},
            args = {'[Countdown] ', msg}
        })
    end)
end)
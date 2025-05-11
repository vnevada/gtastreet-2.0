local vlib = exports.core_function
local playerId = GetPlayerServerId(PlayerId())

RegisterCommand('br', function(source, args)
    local len = string.len(tostring(table.concat(args, " ")))
    local PlayerData = GetPlayerData()
    if not PlayerData.name then return Notify(6000, 'error', 'Bạn không phải là thành viên thuộc 1 doanh nghiệp.') end
    if len == 0 then return vlib:ArgsNull('/bc(hat) [nội dung]', 'Radio IC dành cho các doanh nghiệp.') end
    
    local message     = ('**[CH: %s, S: 2] %s: %s'):format(PlayerData.tag, LocalPlayer.state.playerName, table.concat(args, " "))
    TriggerNetEvent('BusinessCore:server:SendBusinessMessage', 'br', PlayerData.tag, message)
end)

-- RegisterCommand('bo', function(source, args)
--     local len = string.len(tostring(table.concat(args, " ")))
--     local PlayerData = GetPlayerData()
--     if not PlayerData.name then return Notify(6000, 'error', 'Bạn không phải là thành viên thuộc 1 doanh nghiệp.') end
--     if len == 0 then return vlib:ArgsNull('/bo(oc) [nội dung]', 'Radio OOC dành cho các doanh nghiệp.') end
    
--     local RankData = GetRank(PlayerData.rank)
--     local message     = ('(( %s %s (%s): %s ))'):format(RankData.name, LocalPlayer.state.playerName, playerId, table.concat(args, " "))
--     TriggerNetEvent('BusinessCore:server:SendBusinessMessage', 'bo', PlayerData.tag, message)
-- end)

RegisterCommand('bset', function(source, args)
    local len = string.len(tostring(table.concat(args, " ")))
    local permission = GetPlayerPermission(LocalPlayer.state.playerName)
    if not permission.leader then return Notify(6000, 'error', 'Bạn không phải là Leader của 1 doanh nghiệp.') end
    if len == 0 then return vlib:ArgsNull('/bset [lựa chọn] [giá trị]', 'Lựa chọn: invite, uninvite, rank.') end

    local option = args[1]:lower()

    if option == 'invite' then
        if not args[2] then return vlib:ArgsNull('/bset invite [PlayerID]', 'Hãy nhập ID của người chơi mà bạn muốn mời vào doanh nghiệp.') end
        local targetId = tonumber(args[2])
        if type(targetId) ~= 'number' then return Notify(6000, 'error', 'Vui lòng nhập PlayerID là chữ số.') end

        local res = lib.callback.await('BusinessCore:callback:InvtePlayer', source, tonumber(args[2]))

        if res then Notify(6000, res.type, res.title, res.content)
        else Notify(6000, 'error', 'Có lỗi xảy ra...')
        end

    end
end)

RegisterCommand('baccept', function(source, args)
    TriggerEvent('BusinessCore:client:PlayerAcceptInvite')
end)

RegisterCommand('bdenied', function(source, args)
    TriggerEvent('BusinessCore:client:PlayerDeniedInvite')
end)
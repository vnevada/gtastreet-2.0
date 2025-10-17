local v = exports.core_function

RegisterCommand('prison', function(source)
    local playerId = GetPlayerServerId(PlayerId())
    if v:GetPlayerAdmin() < 2 then return v:noAccess(2) end

    local input = lib.inputDialog('Prison Character', {
        { type = 'input',       label = 'Firstname',    description = 'Firstname của nhân vật', required = true, min = 1, max = 16 },
        { type = 'input',       label = 'Lastname',     description = 'Lastname của nhân vật', required = true, min = 1, max = 16 },
        { type = 'input',       label = 'Lý do',        description = 'Hãy nhập lý do để người chơi biết.', required = true },
        { type = 'number',      label = 'Giờ',          description = 'Hãy nhập số giờ bạn muốn phạt người chơi.', icon = {'far', 'clock'}}

    })
    if not input then return end

    if input[4] > 0 and input[3] ~= '' then
        local response = lib.callback.await('vOOCPrison:server:PrisonPlayer', source, input)

        if response == 'done' then
            v:SendAdminMessage(('~r~Nhân vật %s %s đã bị phạt %s giờ (OOC Prison) bởi Admin %s [Lý do: %s]'):format(input[1], input[2], input[4], LocalPlayer.state.AdminOnDuty or LocalPlayer.state.playerName, input[3]))
        else
            v:Notify(playerId, 6000, 'error', 'Người chơi không hợp lệ', 'Hãy kiểm tra lại Firstname & Lastname của người chơi sở hữu phương tiện vì nó không có trong hệ thống máy chủ.')
        end
    end
end)

RegisterCommand('prisonaccount', function(source)
    local playerId = GetPlayerServerId(PlayerId())
    if v:GetPlayerAdmin() < 2 then return v:noAccess(2) end

    local input = lib.inputDialog('Prison Character', {
        { type = 'input',       label = 'Firstname',    description = 'Firstname của nhân vật', required = true, min = 1, max = 16 },
        { type = 'input',       label = 'Lastname',     description = 'Lastname của nhân vật', required = true, min = 1, max = 16 },
        { type = 'input',       label = 'Lý do',        description = 'Hãy nhập lý do để người chơi biết.', required = true },
        { type = 'number',      label = 'Giờ',          description = 'Hãy nhập số giờ bạn muốn phạt người chơi.', icon = {'far', 'clock'}}

    })
    if not input then return end

    if input[4] > 0 and input[3] ~= '' then
        local response = lib.callback.await('vOOCPrison:server:PrisonPlayerOffline', source, input)

        if response == 'done' then
            v:SendAdminMessage(('~r~Nhân vật %s %s đã bị phạt Offline %s giờ (OOC Prison) bởi Admin %s [Lý do: %s]'):format(input[1], input[2], input[4], LocalPlayer.state.AdminOnDuty or LocalPlayer.state.playerName, input[3]))
        else
            v:Notify(playerId, 6000, 'error', 'Người chơi không hợp lệ', 'Hãy kiểm tra lại Firstname & Lastname của người chơi sở hữu phương tiện vì nó không có trong hệ thống máy chủ.')
        end
    end
end)

RegisterCommand('ck', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())
    if v:GetPlayerAdmin() < 2 then return v:noAccess(2) end

    local input = lib.inputDialog('Character Kill', {
        { type = 'input',       label = 'Firstname',    description = 'Firstname của nhân vật', required = true, min = 1, max = 16 },
        { type = 'input',       label = 'Lastname',     description = 'Lastname của nhân vật', required = true, min = 1, max = 16 },

    })
    if not input then return end

    local response = lib.callback.await('vOOCPrison:server:CharacterKilled', source, input)

    if response == 'done' then
        v:SendAdminMessage(('~r~Nhân vật %s %s đã chết [Lý do: Character Killed]'):format(input[1], input[2]))
    else
        v:Notify(playerId, 6000, 'error', 'Người chơi không hợp lệ', 'Hãy kiểm tra lại Firstname & Lastname của người chơi sở hữu phương tiện vì nó không có trong hệ thống máy chủ.')
    end
    
end)


RegisterCommand('release', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())
    if v:GetPlayerAdmin() < 2 then return v:noAccess(2) end

    local input = lib.inputDialog('Release Prison', {
        { type = 'input',       label = 'Firstname',    description = 'Firstname của nhân vật', required = true, min = 1, max = 16 },
        { type = 'input',       label = 'Lastname',     description = 'Lastname của nhân vật', required = true, min = 1, max = 16 },
        { type = 'input',       label = 'Lý do',        description = 'Hãy nhập lý do để người chơi biết.', required = true },

    })
    if not input then return end

    local response = lib.callback.await('vOOCPrison:server:ReleasePlayer', source, input)

    if response == 'done' then
        v:SendAdminMessage(('~r~Nhân vật %s %s đã được thả tù (OOC Prison) bởi Admin %s [Lý do: %s]'):format(input[1], input[2], LocalPlayer.state.AdminOnDuty or LocalPlayer.state.playerName, input[3]))
    else
        v:Notify(playerId, 6000, 'error', 'Người chơi không hợp lệ', 'Hãy kiểm tra lại Firstname & Lastname của người chơi sở hữu phương tiện vì nó không có trong hệ thống máy chủ.')
    end
    
end)
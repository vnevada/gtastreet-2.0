local v = exports.core_function

local ESX = exports['es_extended']:getSharedObject()

local vCore

CreateThread(function()
    while GetResourceState('vCore') ~= 'started' do
        Wait(100)
    end

    repeat
        vCore = exports['vCore']:getCore()
        Wait(100)
    until vCore ~= nil

    print('[v] vCore loaded successfully!')
end)

Citizen.CreateThread(function()
    GlobalState.OOCChanel = false

    -- LocalPlayer.state:set('BOOCChannel', true, true)
    -- LocalPlayer.state:set('PMChannel', true, true)

    -- for i, data in pairs(Config.Commands) do
    --     if data.suggestion.command then
    --         TriggerEvent('chat:addSuggestion', tostring(data.suggestion.command), tostring(data.suggestion.description), json.encode(data.suggestion.object))
    --         print(data.suggestion.command, data.suggestion.description, json.encode(data.suggestion.object))
    --     end
    -- end


    -- for i, data in pairs(Config.Commands) do
    --     data.suggestion()
    -- end

    TriggerEvent('chat:addSuggestion', '/togooc', 'Dùng để bật/tắt kênh Global OOC toàn máy chủ.', {})
    TriggerEvent('chat:addSuggestion', '/togpooc', 'Dùng để bật/tắt nhận tin nhắn từ toàn bộ kênh OOC trong máy chủ.', {})
    TriggerEvent('chat:addSuggestion', '/togpm', 'Dùng để bật/tắt kênh Private Message.', {})
end)

RegisterNetEvent('RoleplayCommands:client:TogChannel', function(type, boolen)
    if type == 'OOC' then
        GlobalState.OOCChanel = boolen
    end
end)

RegisterNetEvent('RoleplayCommands:client:SendErrorMessage', function(playerId, message)
    v:SendErrorMessage(playerId, message) 
end)

RegisterNetEvent('RoleplayCommands:client:SendClientMessage', function(playerId, r, g, b, message)
    v:SendClientMessage(playerId, r, g, b, message) 
end)

RegisterNetEvent('RoleplayCommands:client:ProxMessage', function(playerId, type, message)
    local r, g, b = 255, 255, 255
    if Config.Commands[type] then r, g, b = Config.Commands[type].color.r or 255, Config.Commands[type].color.g or 255, Config.Commands[type].color.b or 255 end
    v:SendClientMessage(playerId, r, g, b, message)
end)

RegisterNetEvent('RoleplayCommands:client:ProxMessageMax', function(type, message)
    local r, g, b = 255, 255, 255
    if Config.Commands[type] then r, g, b = Config.Commands[type].color.r or 255, Config.Commands[type].color.g or 255, Config.Commands[type].color.b or 255 end
    v:SendClientMessage(GetPlayerServerId(PlayerId()), r, g, b, message)
end)

RegisterCommand('b', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())
    local distance = 10.0

    if LocalPlayer.state.ToggleOOC == 0 then return v:SendErrorMessage(playerId, 'Bạn đang ~r~tắt kênh OOC~w~, hãy ~r~/caidat~w~ để mở lại kênh này.') end
    if string.len(tostring(table.concat(args, " "))) == 0 then return v:SendClientMessage(playerId, 255, 255, 255, "Sử dụng: ~r~/b [nội dung]~w~ - Dùng để trò chuyện nội dung OOC với những người chơi ở gần.") end

    TriggerServerEvent('vRoleplayCommands:server:SendDiscordLogs', Config.Commands['b'].hook, ('**[/b]** %s (%s): %s'):format(LocalPlayer.state.playerName, playerId, table.concat(args, " ")))

    for i, v in pairs(ESX.Game.GetPlayers()) do
        local id = GetPlayerServerId(v)
        local anyCoords = GetEntityCoords(GetPlayerPed(v))
        if #(anyCoords - GetEntityCoords(PlayerPedId())) < distance then
            TriggerServerEvent('RoleplayCommands:server:ProxMessage', playerId, id, 'b', table.concat(args, " "))
        end
    end
end)

RegisterCommand('ooc', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())

    if v:GetPlayerAdmin() < 1 then
        if not GlobalState.OOCChanel then
            return v:SendErrorMessage(playerId, 'Hiện tại kênh ~r~Global OOC đã bị đóng~w~ bởi Admin.')
        end
    end

    if string.len(tostring(table.concat(args, " "))) == 0 then return v:SendClientMessage(playerId, 255, 255, 255, "Sử dụng: ~r~/ooc [nội dung]~w~ - Dùng để trò chuyện nội dung OOC toàn máy chủ.") end

    TriggerServerEvent('vRoleplayCommands:server:SendDiscordLogs', Config.Commands['ooc'].hook, ('**[/ooc]** %s (%s): %s'):format(LocalPlayer.state.playerName, playerId, table.concat(args, " ")))
    TriggerServerEvent('RoleplayCommands:server:ProxMessageMax', playerId, 'ooc', table.concat(args, " "))
end)

RegisterCommand('news', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())

    if v:GetPlayerAdmin() < 1 then return end

    if string.len(tostring(table.concat(args, " "))) == 0 then return v:SendClientMessage(playerId, 255, 255, 255, "Sử dụng: ~r~/news [nội dung]~w~ - Để dùng kênh thông báo IC toàn thành phố của News.") end

    TriggerServerEvent('vRoleplayCommands:server:SendDiscordLogs', Config.Commands['news'].hook, ('**[/news]** %s (%s): %s'):format(LocalPlayer.state.playerName, playerId, table.concat(args, " ")))
    TriggerServerEvent('RoleplayCommands:server:ProxMessageMax', playerId, 'news', table.concat(args, " "))
end)

RegisterCommand('gov', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())

    local perm = exports.faction_panel:GetPlayerPermission(LocalPlayer.state.playerName)
    if not perm.leader then return v:SendErrorMessage(playerId, 'Bạn ~r~không có quyền hạn~w~ để thực hiện lệnh này.') end

    if string.len(tostring(table.concat(args, " "))) == 0 then return v:SendClientMessage(playerId, 255, 255, 255, "Sử dụng: ~r~/gov [nội dung]~w~ - Để dùng kênh thông báo IC toàn thành phố của Faction.") end

    TriggerServerEvent('vRoleplayCommands:server:SendDiscordLogs', Config.Commands['gov'].hook, ('**[/gov]** %s (%s): %s'):format(LocalPlayer.state.playerName, playerId, table.concat(args, " ")))
    TriggerServerEvent('RoleplayCommands:server:ProxMessageMax', playerId, 'gov', table.concat(args, " "))
end)

RegisterCommand('lw', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())

    local perm = exports.faction_panel:GetPlayerPermission(LocalPlayer.state.playerName)
    if not perm.leader then return v:SendErrorMessage(playerId, 'Bạn ~r~không có quyền hạn~w~ để thực hiện lệnh này.') end

    if string.len(tostring(table.concat(args, " "))) == 0 then return v:SendClientMessage(playerId, 255, 255, 255, "Sử dụng: ~r~/lw [nội dung]~w~ - Để dùng kênh cảnh báo IC toàn thành phố của Faction.") end

    TriggerServerEvent('vRoleplayCommands:server:SendDiscordLogs', Config.Commands['gov'].hook, ('**[/lw]** %s (%s): %s'):format(LocalPlayer.state.playerName, playerId, table.concat(args, " ")))
    TriggerServerEvent('RoleplayCommands:server:ProxMessageMax', playerId, 'lw', table.concat(args, " "))
end)


RegisterCommand('bads', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())

    local allowedJobs = {
        dwcardealer = true,
        tuner = true,
        electricity = true,
        upnatom = true,
        hayesmechanic = true,
        bennymechanic = true,
        casino = true,
        police = true,
        ambulance = true,
        ems = true,
        carwash = true,
        ['953mechanic'] = true,
        pearls = true,
    }

    local xPlayer = ESX.GetPlayerData()
    local job = ESX.GetPlayerData().job
    local isJobAllowed = false

    -- vCore.Util.dumpTable(job)

    -- print('Is Job allow ' .. job.name .. ' with grade ' .. job.grade)
    if job and allowedJobs[job.name] and job.grade >= 1 then
        isJobAllowed = true
        
    end

    if LocalPlayer.state.Moderator < 1 and not isJobAllowed then
        -- print('Player is not a moderator and does not have an allowed job for /bads command')
        return
    end

    if string.len(tostring(table.concat(args, " "))) == 0 then
        return v:SendClientMessage(playerId, 255, 255, 255,
            "Sử dụng: ~r~/bads [nội dung]~w~ - Để quảng cáo cho doanh nghiệp toàn thành phố.")
    end

    TriggerServerEvent('vRoleplayCommands:server:SendDiscordLogs',
        Config.Commands['bads'].hook,
        ('**[/bads]** %s (%s): %s'):format(LocalPlayer.state.playerName, playerId, table.concat(args, " "))
    )

    TriggerServerEvent('RoleplayCommands:server:Advertisement',
        playerId, 'bads', table.concat(args, " ")
    )
end)



RegisterCommand('me', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())
    local distance = 10.0

    if string.len(tostring(table.concat(args, " "))) == 0 then return v:SendClientMessage(playerId, 255, 255, 255, "Sử dụng: ~r~/me [hành động]~w~ - Miêu tả hành động bạn sắp làm.") end

    TriggerServerEvent('vRoleplayCommands:server:SendDiscordLogs', Config.Commands['me'].hook, ('**[/me]** %s (%s): %s'):format(LocalPlayer.state.playerName, playerId, table.concat(args, " ")))

    for i, v in pairs(ESX.Game.GetPlayers()) do
        local id = GetPlayerServerId(v)
        local anyCoords = GetEntityCoords(GetPlayerPed(v))
        if #(anyCoords - GetEntityCoords(PlayerPedId())) < distance then
            TriggerServerEvent('RoleplayCommands:server:ProxMessage', playerId, id, 'me', table.concat(args, " "))
        end
    end
end)

RegisterCommand('melow', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())
    local distance = 4.0

    if string.len(tostring(table.concat(args, " "))) == 0 then return v:SendClientMessage(playerId, 255, 255, 255, "Sử dụng: ~r~/me [hành động]~w~ - Miêu tả hành động bạn sắp làm.") end

    TriggerServerEvent('vRoleplayCommands:server:SendDiscordLogs', Config.Commands['melow'].hook, ('**[/melow]** %s (%s): %s'):format(LocalPlayer.state.playerName, playerId, table.concat(args, " ")))

    for i, v in pairs(ESX.Game.GetPlayers()) do
        local id = GetPlayerServerId(v)
        local anyCoords = GetEntityCoords(GetPlayerPed(v))
        if #(anyCoords - GetEntityCoords(PlayerPedId())) < distance then
            TriggerServerEvent('RoleplayCommands:server:ProxMessage', playerId, id, 'melow', table.concat(args, " "))
        end
    end
end)

RegisterCommand('do', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())
    local distance = 10.0

    if string.len(tostring(table.concat(args, " "))) == 0 then return v:SendClientMessage(playerId, 255, 255, 255, "Sử dụng: ~r~/do [hành động]~w~ - Miêu tả hành động bạn sắp làm.") end

    TriggerServerEvent('vRoleplayCommands:server:SendDiscordLogs', Config.Commands['do'].hook, ('**[/do]** %s (%s): %s'):format(LocalPlayer.state.playerName, playerId, table.concat(args, " ")))

    for i, v in pairs(ESX.Game.GetPlayers()) do
        local id = GetPlayerServerId(v)
        local anyCoords = GetEntityCoords(GetPlayerPed(v))
        if #(anyCoords - GetEntityCoords(PlayerPedId())) < distance then
            TriggerServerEvent('RoleplayCommands:server:ProxMessage', playerId, id, 'do', table.concat(args, " "))
        end
    end
end)

RegisterCommand('dolow', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())
    local distance = 4.0

    if string.len(tostring(table.concat(args, " "))) == 0 then return v:SendClientMessage(playerId, 255, 255, 255, "Sử dụng: ~r~/me [hành động]~w~ - Miêu tả hành động bạn sắp làm.") end

    TriggerServerEvent('vRoleplayCommands:server:SendDiscordLogs', Config.Commands['dolow'].hook, ('**[/dolow]** %s (%s): %s'):format(LocalPlayer.state.playerName, playerId, table.concat(args, " ")))

    for i, v in pairs(ESX.Game.GetPlayers()) do
        local id = GetPlayerServerId(v)
        local anyCoords = GetEntityCoords(GetPlayerPed(v))
        if #(anyCoords - GetEntityCoords(PlayerPedId())) < distance then
            TriggerServerEvent('RoleplayCommands:server:ProxMessage', playerId, id, 'dolow', table.concat(args, " "))
        end
    end
end)


RegisterCommand('pm', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())

    if LocalPlayer.state.TogglePM == 0 then return v:SendErrorMessage(playerId, 'Bạn đang ~r~tắt kênh PM~w~, hãy ~r~/caidat~w~ để mở lại kênh này.') end

    if string.len(tostring(table.concat(args, " "))) == 0 then return v:SendClientMessage(playerId, 255, 255, 255, "Sử dụng: ~r~/pm [playerId] [nội dung]~w~ - Dùng để nhắn tin riêng từ xa với người chơi khác bằng nội dung OOC.") end

    
    local targetId = tonumber(args[1])
    table.remove(args, 1)
    local message = table.concat(args, " ")

    if type(targetId) ~= 'number' then return v:SendErrorMessage(playerId, "Vui lòng nhập ID người nhận là số.") end

    TriggerServerEvent('RoleplayCommands:server:PrivateMessage', playerId, targetId, 'pmto', message)
    TriggerServerEvent('RoleplayCommands:server:PrivateMessage', playerId, targetId, 'pmby', message)
end)

RegisterCommand('togpm', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())

    LocalPlayer.state:set('PMChannel', not LocalPlayer.state.PMChannel, true)
    if LocalPlayer.state.PMChannel then
        v:SendClientMessage(playerId, 255, 255, 255, "Private Message ~s~- Bạn đã ~g~bật~s~ hiển thị kênh /pm.")
    else
        v:SendClientMessage(playerId, 255, 255, 255, "Private Message ~s~- Bạn đã ~r~tắt~s~ hiển thị kênh /pm.")
    end
end)

RegisterCommand('cw', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())

    if GetVehiclePedIsIn(PlayerPedId()) == 0 then return v:SendErrorMessage(playerId, 'Bạn ~r~cần phải ngồi trên xe~w~ để thực hiện lệnh này.') end

    local message = table.concat(args, " ")
    if string.len(tostring(message)) == 0 then return v:SendClientMessage(playerId, 255, 255, 255, "Sử dụng: ~r~/cw [nội dung]~w~ - Dùng để trò chuyện  thì thầm trong xe (IC).") end

    TriggerServerEvent('vRoleplayCommands:server:SendDiscordLogs', Config.Commands['cw'].hook, ('**[/cw - %s]** %s (%s): %s'):format(GetVehicleNumberPlateText(GetVehiclePedIsIn(PlayerPedId())), LocalPlayer.state.playerName, playerId, table.concat(args, " ")))

    for i, d in pairs(ESX.Game.GetPlayers()) do
        local id = GetPlayerServerId(d)
        if GetVehiclePedIsIn(GetPlayerPed(d)) == GetVehiclePedIsIn(PlayerPedId()) then
            TriggerServerEvent('RoleplayCommands:server:ProxMessage', playerId, id, 'cw', message)
        end
    end
end)
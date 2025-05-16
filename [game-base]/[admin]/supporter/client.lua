local Moderator = {
    { level = 1, label = 'Game Tester'       },
    { level = 2, label = 'Supporter'         },
    { level = 3, label = 'Quality Assurance' },
}

local playerId = GetPlayerServerId(PlayerId())
local v        = exports.core_function

RegisterCommand('makemoderator', function(source, args)
    local targetId = tonumber(args[1])
    local modlevel = tonumber(args[2])

    if v:GetPlayerAdmin() < 5 then return v:noAccess(5) end

    local response = lib.callback.await('Supporter:server:SetPlayerModerator', source, targetId, modlevel)
    if response == 'player-offline' then
        return v:Notify(playerId, 6000, 'error', 'Người chơi không tồn tại', 'Player ID bạn vừa nhập không tồn tại hoặc chưa tham gia vào máy chủ.')
    else
        local label = nil
        for i, v in pairs(Moderator) do
            if v.level == modlevel then
                label = v.label
            end
        end
        return v:SendClientMessage(playerId, 255, 255, 255, ('~b~[Moderator]~w~ Bạn đã set cho ~b~%s~w~ trở thành ~b~%s~w~.'):format(response, label))
    end
end)

RegisterNetEvent('Supporter:server:LoadPlayerModerator', function(level)
    LocalPlayer.state:set('Moderator', level, true)
end)
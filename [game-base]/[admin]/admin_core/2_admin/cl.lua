local v = exports.core_function
local playerId = GetPlayerServerId(PlayerId())

function DispTime(sec)
    local days = math.floor(sec/86400)
    local hours = math.floor(math.fmod(sec, 86400)/3600)
    local minutes = math.floor(math.fmod(sec,3600)/60)
    local seconds = math.floor(math.fmod(sec,60))
    local time = ''
    local d, h, m, s = days, hours, minutes, seconds
    if d ~= 0 then time = ('%d ngày '):format(d) end
    if h ~= 0 then time = ('%s%d giờ '):format(time, h) end
    if m ~= 0 then time = ('%s%d phút '):format(time, m) end
    if s ~= 0 then time = ('%s%d giây '):format(time, s) end
    return time
end

RegisterCommand('ban', function(source)
    local playerId = GetPlayerServerId(PlayerId())
    if v:GetPlayerAdmin() < 2 then return v:noAccess(2) end
    if not LocalPlayer.state.AdminOnDuty then return v:SendErrorMessage(playerId, 'Bạn ~r~cần phải bật Duty~w~ của Admin trước khi thực hiện lệnh này.') end

    local response = lib.callback.await('AdminCore:server:GetPlayerOnline')
    local input = lib.inputDialog('Ban Character', {
        { type = 'select',   label = 'Người chơi',  options = response, required = true },
        { type = 'input',    label = 'Lý do',       description = 'Hãy nhập lý do để người chơi biết.', required = true },
        { type = 'date',     label = 'Thời hạn',  description = 'Hãy để trống nếu muốn khóa vô thời hạn.', icon = {'far', 'calendar'}, format = "DD/MM/YYYY"}

    })
    if not input then return end
    local countDay = lib.callback.await('AdminCore:client:MapToTime', source, input[3])
    if input[1] then
        local date = 'vô thời hạn'
        if input[3] then date = ('trong %s ngày'):format(countDay) end 

        for _, res in pairs(response) do
            if res.value == input[1] then
                v:SendAdminMessage(('~r~Nhân vật %s (%s) đã bị khóa %s bởi Admin %s [Lý do: %s]'):format(res.name, input[1], date, LocalPlayer.state.AdminOnDuty, input[2]))
            end
        end

        Wait(2000)
        if GetConvar('fiveguard_enable', 'true') == 'true' then
            exports["fiveguard"]:ExecuteServerEvent("AdminCore:server:BannedPlayer", input)
        else TriggerServerEvent("AdminCore:server:BannedPlayer", input)
        end
    end
end)

RegisterCommand('kick', function(source)
    local playerId = GetPlayerServerId(PlayerId())
    if v:GetPlayerAdmin() < 2 then return v:noAccess(2) end
    if not LocalPlayer.state.AdminOnDuty then return v:SendErrorMessage(playerId, 'Bạn ~r~cần phải bật Duty~w~ của Admin trước khi thực hiện lệnh này.') end

    local response = lib.callback.await('AdminCore:server:GetPlayerOnline')
    local input = lib.inputDialog('Ban Character', {
        { type = 'select',   label = 'Người chơi',  options = response, required = true },
        { type = 'input', label = 'Lý do',       description = 'Hãy nhập lý do để người chơi biết.', required = true },
    })
    if not input then return end
        
    if input[1] then
        for _, res in pairs(response) do
            if res.value == input[1] then
                v:SendAdminMessage(('~r~Nhân vật %s (%s) đã bị kick khỏi máy chủ bởi Admin %s [Lý do: %s]'):format(res.name, input[1], LocalPlayer.state.AdminOnDuty, input[2]))
            end
        end
        Wait(1000)
        if GetConvar('fiveguard_enable', 'true') == 'true' then
            exports["fiveguard"]:ExecuteServerEvent("AdminCore:server:KickPlayer", input, LocalPlayer.state.AdminOnDuty or LocalPlayer.state.playerName)
        else TriggerServerEvent("AdminCore:server:KickPlayer", input, LocalPlayer.state.AdminOnDuty or LocalPlayer.state.playerName)
        end
    end
end)
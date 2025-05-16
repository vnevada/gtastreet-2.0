local vlib = exports.core_function

function TriggerNetEvent(event, ...)
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if GetConvar('fiveguard_enable', 'true') == 'true' and Config.TriggerSecurity == 'fiveguard' then
            exports["fiveguard"]:ExecuteServerEvent(event, ...)
        else TriggerServerEvent(event, ...)
        end
    end
end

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

RegisterNetEvent('vOOCPrison:client:SetPlayerJailed', function(data)
    local playerId = GetPlayerServerId(PlayerId())
    LocalPlayer.state:set('OOCPrison', true, true)
    LocalPlayer.state:set('OOCTimeLeft', tonumber(data.timeleft), true)
    local time = DispTime(data.timeleft)
    vlib:SendClientMessage(playerId, 255, 255, 255, ('~bl~(( Bạn đã bị giam trong vòng %sbởi Admin %s, lý do: %s ))'):format(time, data.admin, data.reason))
    SetPlayerInPrison()
end)

RegisterNetEvent('vOOCPrison:client:ReleasePlayer', function()
    ReleasePlayer()
end)
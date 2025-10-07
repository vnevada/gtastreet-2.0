local vlib = exports.core_function
local playerId = GetPlayerServerId(PlayerId())
-------------------- COMMAND: HEADMOVE --------------------
local headmove = false
RegisterCommand('headmove', function(source)
    if not headmove then
        headmove = true
    else 
        headmove = false
    end
end)

Citizen.CreateThread(function()
    while true do
        local sleep = 1000
        
        if headmove then
            local playerPed = PlayerPedId()
            SetPedCanHeadIk(playerPed, false)
            sleep = 5
        end
        Wait(sleep)
    end
end)
------------------------------------------------------------

RegisterCommand('admins', function(source)
    local res, count = lib.callback.await('PlayerCommand:callback:GetAdminOnline', source)
    vlib:SendClientMessage(playerId, 255, 255, 255, ('~s~-------------------------------~g~ Admin Online (%s) ~s~-------------------------------'):format(count))
    if count > 0 then
        for i, v in pairs(res) do
            if v.Roleplaying then
                vlib:SendClientMessage(playerId, 255, 255, 255, ('~s~[~g~Roleplaying~s~] ~s~%s - Đang tham gia IC.'):format(i))
            end
            if v.OnDuty then
                vlib:SendClientMessage(playerId, 255, 255, 255, ('~s~[~o~Admin Duty~s~] ~o~%s~s~ (%s) - Sẵn sàng hỗ trợ người chơi.'):format(v.OnDuty, i))
            end
        end
    else vlib:SendClientMessage(playerId, 255, 255, 255,  '~s~Hiện tại không có Admin nào đang trực tuyến.')
    end
    vlib:SendClientMessage(playerId, 255, 255, 255,  '~s~---------------------------------------------------------------------------------------')
end)
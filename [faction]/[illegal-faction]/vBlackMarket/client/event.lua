local playerId = GetPlayerServerId(PlayerId())
local vlib = exports.core_function

function TriggerNetEvent(event, ...)
    if Client.Function.HasResource(Config.TriggerSecurity) then
        if GetConvar('fiveguard_enable', 'true') == 'true' and Config.TriggerSecurity == 'fiveguard' then
            exports["fiveguard"]:ExecuteServerEvent(event, ...)
        else TriggerServerEvent(event, ...)
        end
    end
end

RegisterNetEvent('vBlackMarket:client:SendClientMessage', function(message)
    vlib:SendClientMessage(playerId, 255, 255, 255, message)
end)
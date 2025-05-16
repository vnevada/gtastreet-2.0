local JobFunc   = exports['job_function']
local vlib      = exports['core_function']

local playerId  = GetPlayerServerId(PlayerId()) or cache.serverId

function TriggerNetEvent(event, ...)
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        exports["fiveguard"]:ExecuteServerEvent(event, ...)
    else TriggerServerEvent(event, ...)
    end
end
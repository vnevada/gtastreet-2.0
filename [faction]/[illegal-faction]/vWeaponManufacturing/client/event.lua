local vlib      = exports.core_function
local playerId  = GetPlayerServerId(PlayerId())

function TriggerNetEvent(event, ...)
    if Client.Function.HasResource(Config.TriggerSecurity) then
        if GetConvar('fiveguard_enable', 'true') == 'true' and Config.TriggerSecurity == 'fiveguard' then
            exports["fiveguard"]:ExecuteServerEvent(event, ...)
        else TriggerServerEvent(event, ...)
        end
    end
end

RegisterNetEvent('WeaponManu:client:CheckPlayerSkill', function()
    local response = lib.callback.await('WeaponManu:callback:GetPlayerSkill', source)
    vlib:SendClientMessage(playerId, 255, 255, 255, ('~y~[Weapon Factory - Skill]~s~ - ~y~%s ~s~Factory Point.'):format(response[1].WeaponCraft))
end)

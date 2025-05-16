local vlib = exports.core_function

function TriggerNetEvent(event, ...)
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if GetConvar('fiveguard_enable', 'true') == 'true' and Config.TriggerSecurity == 'fiveguard' then
            exports["fiveguard"]:ExecuteServerEvent(event, ...)
        else TriggerServerEvent(event, ...)
        end
    end
end

RegisterNetEvent('vSociety:client:SetVIPMember', function()
    TriggerServerEvent("Casino:BecomeVIP")
end)
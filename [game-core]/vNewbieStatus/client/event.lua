local vlib = exports.core_function

function TriggerNetEvent(event, ...)
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if GetConvar('fiveguard_enable', 'true') == 'true' and Config.TriggerSecurity == 'fiveguard' then
            exports["fiveguard"]:ExecuteServerEvent(event, ...)
        else TriggerServerEvent(event, ...)
        end
    end
end

RegisterNetEvent('vNewbieStatus:client:UpdateStateBag', function(status, cooldown)
    LocalPlayer.state:set('IsNewbie', status, true)
    local NewbieTag = cooldown
    if type(cooldown) == 'number' then
        if cooldown == 1 then NewbieTag = true
        else NewbieTag = false end
    end
    LocalPlayer.state:set('NewbieTag', NewbieTag, true)
end)

RegisterNetEvent('vNewbieStatus:client:Notify', function(type, title, content)
    Notify(6000, type, title, content)
end)
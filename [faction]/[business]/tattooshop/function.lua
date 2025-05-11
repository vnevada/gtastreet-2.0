function TriggerNetEvent(event, ...)
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        exports["fiveguard"]:ExecuteServerEvent(event, ...)
    else TriggerServerEvent(event, ...)
    end
end

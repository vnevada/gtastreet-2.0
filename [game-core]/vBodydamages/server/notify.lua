if Client.Function.HasResource(Config.Lib) then
    if Config.Lib == 'ox_lib' then    
        function Notify(serverId, duration, type, title, message)
            TriggerClientEvent('vBodydamages:client:Notify', serverId or source, duration, type, title, message )
        end
    else
        -- Your code...
    end
end
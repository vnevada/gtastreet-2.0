if Until.Function.HasResource(Config.Lib) then
    if Config.Lib == 'ox_lib' then    
        function Notify(serverId, duration, type, title, message)
            TriggerClientEvent('vInvestment:client:Notify', serverId or source, duration, type, title, message )
        end
    else
        -- Your code...
    end
end
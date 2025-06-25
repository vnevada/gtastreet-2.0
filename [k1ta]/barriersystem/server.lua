RegisterCommand("barrier", function(source)
    TriggerClientEvent("barrier:place", source)
end)

RegisterCommand("clearbarrier", function(source)
    TriggerClientEvent("barrier:clear", source)
end)

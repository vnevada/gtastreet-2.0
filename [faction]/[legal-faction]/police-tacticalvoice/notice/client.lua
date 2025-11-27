RegisterNetEvent('TacticalRoom:client:ShowNotice', function(message)
    SendNUIMessage({
        action = "notification",
        message = message
    })
end)
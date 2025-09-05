local AddEventHandler, PlayerPedId, PlayerId, GetEntityType, NetworkGetPlayerIndexFromPed, IsEntityDead, ClearPedTasks, SetNuiFocus, SendNUIMessage = AddEventHandler, PlayerPedId, PlayerId, GetEntityType, NetworkGetPlayerIndexFromPed, IsEntityDead, ClearPedTasks, SetNuiFocus, SendNUIMessage

AddEventHandler('gameEventTriggered', function(event, args)
    local playerPed = PlayerPedId()
    local playerId = PlayerId()

    if event ~= "CEventNetworkEntityDamage" or GetEntityType(args[1]) ~= 1 or NetworkGetPlayerIndexFromPed(args[1]) ~= playerId then return end
    if not IsEntityDead(playerPed) then return end

    ClearPedTasks(playerPed)
    SetNuiFocus(false, false)

    SendNUIMessage({
        action = 'setVisible',
        data = false
    })

    CLIENT.open = false
end)
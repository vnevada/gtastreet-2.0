local function ApplyCombatSettings()
    local playerId = PlayerId()
    local playerPed = PlayerPedId()
    if not DoesEntityExist(playerPed) then return end
    SetCanAttackFriendly(playerPed, true, true)
    NetworkSetFriendlyFireOption(true)
    SetPlayerTargetingMode(0)
    SetPlayerLockon(playerId, false)
    SetPlayerLockonRangeOverride(playerId, 0.0)
    DisablePlayerVehicleRewards(playerId)
end
AddEventHandler('playerSpawned', function()
    Wait(1000)
    ApplyCombatSettings()
end)
AddEventHandler('onClientResourceStart', function(resourceName)
    if (GetCurrentResourceName() ~= resourceName) then return end
    Wait(1000)
    ApplyCombatSettings()
end)
CreateThread(function()
    while true do
        Wait(60000)
        local playerPed = PlayerPedId()
        if DoesEntityExist(playerPed) then
            ApplyCombatSettings()
        end
    end
end)
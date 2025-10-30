local function ApplyCombatSettings()
    local playerId = PlayerId()
    local playerPed = PlayerPedId()
    if not DoesEntityExist(playerPed) then return end
    SetCanAttackFriendly(playerPed, true, true)
    NetworkSetFriendlyFireOption(true)
    SetPlayerLockon(playerId, false)                  
    DisablePlayerVehicleRewards(playerId)             
    DisplayHud(true)
    DisplayRadar(true)
    for i = 0, 22 do ShowHudComponentThisFrame(i) end
end
AddEventHandler('playerSpawned', function()
    Wait(1000)
    ApplyCombatSettings()
end)
AddEventHandler('onClientResourceStart', function(resourceName)
    if GetCurrentResourceName() ~= resourceName then return end
    Wait(1000)
    ApplyCombatSettings()
end)
CreateThread(function()
    while true do
        Wait(60000)
        if DoesEntityExist(PlayerPedId()) then
            ApplyCombatSettings()
        end
    end
end)
CreateThread(function()
    while true do
        local chance = math.random(1, 10)
        if chance > 2 then
            DisableControlAction(0, 140, true)
            DisableControlAction(0, 141, true)
            DisableControlAction(0, 142, true)
        end
        Wait(0)
    end
end)
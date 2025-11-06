Citizen.CreateThread(function()
    while true do
        local wait = 1000

        local playerPed = PlayerPedId()

        if DoesEntityExist(playerPed) then
            if IsPedInAnyVehicle(playerPed, false) or IsPedSwimming(playerPed) then
                wait = 5000
            else
                SetPlayerLockon(PlayerId(), false)
                SetPlayerTargetingMode(3)
            end
        end
        Citizen.Wait(wait)
    end
end)
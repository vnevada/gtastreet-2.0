Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        SetPlayerLockon(PlayerId(), false)
    end
end)
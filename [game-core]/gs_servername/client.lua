local isVisible = true

Citizen.CreateThread(function()
    Citizen.Wait(1000)
    SendNUIMessage({
        action = "toggle",
        show = true
    })

    while true do
        Citizen.Wait(1000) 
        
        local shouldShow = not LocalPlayer.state.HideHUD
        
        if shouldShow ~= isVisible then
            isVisible = shouldShow
            SendNUIMessage({
                action = "toggle",
                show = isVisible
            })
        end
    end
end)
local CrosshairCustom = false

CreateThread(function()
    while true do
        local Sleep = 1500
        local shouldHideDefault = false

        if ESX.IsPlayerLoaded() and LocalPlayer.state.Premium and LocalPlayer.state.Crosshair and LocalPlayer.state.Crosshair ~= 'default' then
            local ped = PlayerPedId()
            if IsPedArmed(ped, 4 | 2) then
                shouldHideDefault = true
                Sleep = 0

                local isAiming = IsPlayerFreeAiming(PlayerId())
                local isShooting = IsPedShooting(ped)
                local aimingInput = IsControlPressed(0, 25) -- Right mouse / LT
                local camMode = GetFollowPedCamViewMode()

                if (isAiming or isShooting or aimingInput) and (camMode ~= 3 and camMode ~= 4) then
                    if not CrosshairCustom then
                        SendNUIMessage({
                            display = "crosshairShow",
                            type = LocalPlayer.state.Crosshair or 'crosshair_gtasa',
                        })
                        CrosshairCustom = true
                    end
                    Sleep = 5
                else
                    if CrosshairCustom then
                        SendNUIMessage({ display = "crosshairHide" })
                        CrosshairCustom = false
                    end
                end
            else
                if CrosshairCustom then
                    SendNUIMessage({ display = "crosshairHide" })
                    CrosshairCustom = false
                end
                Sleep = 1000
            end
        else
            if CrosshairCustom then
                SendNUIMessage({ display = "crosshairHide" })
                CrosshairCustom = false
            end
        end

        if shouldHideDefault then
            HideHudComponentThisFrame(14)
        end

        Wait(Sleep)
    end
end)

RegisterCommand('crosshair', function()
    if LocalPlayer.state.Premium then
        exports['vCrosshair']:SelectCrosshair()
    else
        Notify(6000, 'error', 'Bạn không có premium để sử dụng tính năng này')
    end 
end, false)

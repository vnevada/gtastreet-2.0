local CrosshairCustom = false

CreateThread(function()
    while true do
        local Sleep = 500
        if ESX.IsPlayerLoaded() then
            if LocalPlayer.state.Premium then
                if LocalPlayer.state.Crosshair and LocalPlayer.state.Crosshair ~= 'default' then
                    local ped = PlayerPedId()
                    if IsPedArmed(ped, 4 | 2) then
                        -- ✅ Fix: Khi combat script tắt lockon, ta dựa thêm vào control input
                        local isAiming = IsPlayerFreeAiming(PlayerId())
                        local isShooting = IsPedShooting(ped)
                        local aimingInput = IsControlPressed(0, 25) -- chuột phải / LT (nhắm)
                        local camMode = GetFollowPedCamViewMode()

                        if (isAiming or isShooting or aimingInput)
                        and (camMode ~= 3 and camMode ~= 4) then
                            -- ✅ Hiển thị crosshair custom
                            SendNUIMessage({
                                display = "crosshairShow",
                                type = LocalPlayer.state.Crosshair or 'crosshair_gtasa',
                            })
                            CrosshairCustom = true
                            Sleep = 100
                        else
                            if CrosshairCustom then
                                SendNUIMessage({display = "crosshairHide"})
                                CrosshairCustom = false
                            end
                            Sleep = 300
                        end
                    else
                        if CrosshairCustom then
                            SendNUIMessage({display = "crosshairHide"})
                            CrosshairCustom = false
                        end
                        Sleep = 1000
                    end
                else
                    if CrosshairCustom then
                        SendNUIMessage({display = "crosshairHide"})
                        CrosshairCustom = false
                    end
                    Sleep = 1500
                end
            end
        end
        Wait(Sleep)
    end
end)

-- 🔧 Ẩn crosshair mặc định GTA khi custom đang bật
CreateThread(function()
    while true do
        local Sleep = 1000
        if LocalPlayer.state.Premium and LocalPlayer.state.Crosshair and LocalPlayer.state.Crosshair ~= 'default' then
            if CrosshairCustom then
                HideHudComponentThisFrame(14)
            end
            Sleep = 1
        else
            ShowHudComponentThisFrame(14)
            Sleep = 1000
        end
        Wait(Sleep)
    end
end)
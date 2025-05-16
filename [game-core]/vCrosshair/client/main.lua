local CrosshairCustom = false

CreateThread(function()
    while true do
        local Sleep = 5000
        local IsLoaded = ESX.IsPlayerLoaded()
		if IsLoaded then
            if LocalPlayer.state.Premium then
                if LocalPlayer.state.Crosshair and LocalPlayer.state.Crosshair ~= 'default' then
                    if IsPedArmed(PlayerPedId(), 4 | 2) then
                        if (IsPlayerFreeAiming(PlayerId())) and GetFollowPedCamViewMode() ~= 3 | 4 then
                            SendNUIMessage({
                                display = "crosshairShow",
                                type    = LocalPlayer.state.Crosshair or 'crosshair_gtasa',
                            })
                            CrosshairCustom = true
                            Sleep = 100
                        else
                            SendNUIMessage({display = "crosshairHide"})
                            CrosshairCustom = false
                            Sleep = 100
                        end
                    else
                        SendNUIMessage({display = "crosshairHide"})
                        CrosshairCustom = false
                        Sleep = 100
                    end
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

CreateThread(function()
    while true do
        local Sleep = 5000
        if LocalPlayer.state.Premium then
            if LocalPlayer.state.Crosshair and LocalPlayer.state.Crosshair ~= 'default' then
                HideHudComponentThisFrame(14)
                Sleep = 1
            else
                if CrosshairCustom then
                    SendNUIMessage({display = "crosshairHide"})
                    CrosshairCustom = false
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)


-- local fontId

-- Citizen.CreateThread(function()
--     -- RegisterFontFile('Roboto')
--     -- fontId = RegisterFontId('Roboto')
--     while true do
--         Wait(0)

--         SetTextColour(255, 255, 255, 255)
--         SetTextScale(0.4, 0.3)
--         SetTextFont(8)
--         SetTextDropshadow(0, 0, 0, 0, 255)
--         SetTextDropShadow()
--         SetTextOutline()
--         SetTextCentre(true)

--         BeginTextCommandDisplayText("STRING")
--         AddTextComponentSubstringPlayerName("<FONT FACE = 'Roboto'>".."Việt Hoá nè!")
--         SetDrawOrigin(-480.930, -644.893, 32.736, 0)
--         EndTextCommandDisplayText(0.0, 0.0)
--         ClearDrawOrigin()
--     end
-- end)
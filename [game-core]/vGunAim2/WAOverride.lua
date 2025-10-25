local GunAim = false

RegisterCommand('ngunaim2', function(source)
    if LocalPlayer.state.Premium then
        if GunAim then
            SetWeaponAnimationOverride(PlayerPedId(), "Default")
            print('Gun Aim 2 Debug: Disable')
        else
            SetWeaponAnimationOverride(PlayerPedId(), "GangFemale")
            print('Gun Aim 2 Debug: Enable')
        end
        GunAim = not GunAim
    end
end)
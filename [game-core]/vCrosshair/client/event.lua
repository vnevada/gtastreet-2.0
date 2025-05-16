RegisterNetEvent('vCrosshair:client:SetPlayerStateBag', function(name)
    LocalPlayer.state:set('Crosshair', name, true)
end)
Citizen.CreateThread(function()
    while true do
        Wait(0)

        -- Tắt lock-on với người chơi khác
        SetPlayerLockon(PlayerId(), false)

        -- Không tắt tấn công
        NetworkSetFriendlyFireOption(true)
        SetCanAttackFriendly(PlayerPedId(), true, true)

        -- Tắt hỗ trợ tấn công bằng phím cận chiến (tránh bị lock)
        DisableControlAction(0, 140, true) -- R
        DisableControlAction(0, 141, true) -- Q

        -- Tắt aim assist hoàn toàn (cho cả tay cầm)
        SetAiWeaponDamageModifier(0.0)
        SetAiMeleeWeaponDamageModifier(0.0)
        SetPlayerTargetingMode(0) -- Free Aim mode
    end
end)

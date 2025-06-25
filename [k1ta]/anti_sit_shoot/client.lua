local isCrouched = false

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)

        local playerPed = PlayerPedId()

        -- Nhấn phím X để bật/tắt crouch
        if IsControlJustReleased(0, 73) then -- phím X
            if not isCrouched then
                -- Bật crouch
                RequestAnimSet("move_ped_crouched")
                while not HasAnimSetLoaded("move_ped_crouched") do
                    Citizen.Wait(10)
                end
                SetPedMovementClipset(playerPed, "move_ped_crouched", 0.25)
                SetPedStrafeClipset(playerPed, "move_ped_crouched_strafing")
                isCrouched = true
            else
                -- Tắt crouch
                ResetPedMovementClipset(playerPed, 0.25)
                ResetPedStrafeClipset(playerPed)
                isCrouched = false
            end
        end

        -- Khi đang crouch
        if isCrouched then
            -- Chặn toàn bộ bắn và ngắm
            DisableControlAction(0, 24, true) -- Chuột trái
            DisableControlAction(0, 25, true) -- Chuột phải
            DisablePlayerFiring(playerPed, true) -- Ngăn nhân vật bắn
            BlockWeaponWheelThisFrame() -- Ngăn mở weapon wheel

            -- Nếu cố tình nhấn chuột phải để ngắm -> đứng dậy
            if IsControlPressed(0, 25) then
                ResetPedMovementClipset(playerPed, 0.25)
                ResetPedStrafeClipset(playerPed)
                isCrouched = false
            end
        end
    end
end)

local vlib = exports.core_function

function IsPremium()
    return LocalPlayer.state.Premium
end

-- RegisterCommand('gunaim', function(source, args)
--     if not IsPremium() then return Notify(6000, 'error', 'Không phải Premium Account.', 'Bạn cần kích hoạt Premium Account để sử dụng tính năng này.') end
--     if not args[1] then vlib:ArgsNull('/gunaim [lựa chọn]', 'Lựa chọn: ~r~default~w~, ~r~gang~w~, ~r~hillbilly~w~.') end
--     exports.vGunAim:setAimAnim(args[1])
-- end)

-- RegisterCommand('moveclip', function(source, args)
--     if not IsPremium() then return Notify(6000, 'error', 'Không phải Premium Account.', 'Bạn cần kích hoạt Premium Account để sử dụng tính năng này.') end
--     if not args[1] then vlib:ArgsNull('/moveclip [lựa chọn]', 'Lựa chọn: ~r~default~w~, ~r~gang~w~.') end
--     local option = args[1]:lower()

--     if option == 'default' then
--         SetPedMovementClipset(PlayerPedId(), ``, 5000)
--         Notify(6000, 'success', 'Đã cập nhật Movement Clip', 'Bạn đã điều chỉnh Movement Clip của nhân vật mình về Default.')
--     elseif option == 'gang' then
--         SetPedMovementClipset(PlayerPedId(), `move_ped_wpn_jerrycan_generic`, 5000)
--         Notify(6000, 'success', 'Đã cập nhật Movement Clip', 'Bạn đã điều chỉnh Movement Clip của nhân vật mình sang Style Gang.')
--     else
--         SetPedMovementClipset(PlayerPedId(), ``, 5000)
--         Notify(6000, 'success', 'Đã cập nhật Movement Clip', 'Bạn đã điều chỉnh Movement Clip của nhân vật mình về Default.')
--     end
-- end)

-- RegisterCommand('crosshair', function(source)
--     if not IsPremium() then return Notify(6000, 'error', 'Không phải Premium Account.', 'Bạn cần kích hoạt Premium Account để sử dụng tính năng này.') end
--     exports.vCrosshair:SelectCrosshair()
-- end)

RegisterCommand('wam', function()
    if not IsPremium() then
        return Notify(6000, 'error', 'Không phải Premium Account.',
            'Bạn cần kích hoạt Premium Account để sử dụng tính năng này.')
    end
    TriggerEvent('Andyyy:OpenWAM')
end, false)
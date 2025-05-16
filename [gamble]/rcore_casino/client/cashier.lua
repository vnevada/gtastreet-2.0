local time = 0

Citizen.CreateThread(function()
    exports['is_interaction']:addInteractionCoords('CallCashier', vec3(966.692, 24.918, 81.003), {
        hideSquare = false,
        checkVisibility = false,
        showInVehicle = false,
        distance = 4.0,
        distanceText = 2.0,
        offset = {
            text = {x = 0.0, y = 0.0, z = 0.3},
            target = {x = 0.0, y = 0.0, z = 0.0}
        },
        options = {
            {
                name = "CasinoCashierCall",
                label = "Gọi Cashier",
                icon = 'fa-solid fa-phone',
                key = "E",
                duration = 1000,
                onSelect = function()
                    if time > 0 then
                        return Notify(6000, 'error', ('Bạn cần chờ %s nữa để tiếp tục gọi Cashier.'):format(time))
                    end
                    TriggerServerEvent('RCoreCasino:server:SendEmbedToDiscord', 'green', ('%s yêu cầu Cashier'):format(LocalPlayer.state.playerName))
                    time = 30
                end
            }
        }
    })

    while true do
        local Sleep = 10000
        if time > 0 then
            time -= 1
            Sleep = 1000 
        end
        Wait(Sleep)
    end
end)

RegisterNetEvent('RCoreCasino:client:SendClientMessage', function()
    exports.core_function:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255, '~y~[Cashier Call]~s~ Đang có người cần mua Chip!')
end)
local vlib = exports.core_function

Config = {}

Config.Logs = {
    Enable = true,
    Name   = 'v.youngnigga',
    Hooks  = 'https://discord.com/api/webhooks/1255052617919234079/eKbUARfcU8x4zXFFdCouSZ79eSS9VLDSinL7V7oNk0iNc2kYrlvM7F6Ww4AwZ0aD88mM'
}

Config.Option = {
    ['Invisible'] = {
        Enable = true,
        Content = '**%s. Invisible Bug**: Hãy sử dụng khi nhân vật của bạn bị tàng hình, tàng hình là khi bạn thấy mọi người, nhưng mọi người không thể thấy bạn. Hãy nhớ rằng, trên 3-4 người và nhiều người không thấy bạn thì mới nên sử dụng.',
        onFunction = function()
            SetEntityVisible(PlayerPedId(), true, 0)
        end
    },
    ['Virtual World'] = {
        Enable = true,
        Content = '**%s. Virtual World**: Hãy sử dụng khi nhân vật của bạn ở thế giới ảo như: Không thấy phương tiện, Local hay người chơi khác...',
        onFunction = function()
            local response = lib.callback.await('vFixbug:callback:SetPlayerRoutingBucket', source)
            vlib:Notify(GetPlayerServerId(PlayerId()), 6000, 'success', 'Fixed Virtual World', ('Hiện tại bạn đang ở Virtual World: %s.'):format(response))
        end
    },
    ['Vehicle'] = {
        Enable = true,
        Content = '**%s. Vehicle Bug**: Hãy sử dụng khi bánh xe của phương tiện mắc kẹt ở dưới đường, động cơ ổn định nhưng không thể di chuyển.',
        onFunction = function()
            local vehicleId = lib.getClosestVehicle(GetEntityCoords(PlayerPedId()), 5, true)
            if vehicleId then
                local pCoords = GetEntityCoords(PlayerPedId())
                local vCoords = GetEntityCoords(vehicleId)   
                local found, groundZ = GetGroundZFor_3dCoord(vCoords.x, vCoords.y, vCoords.z+4, false)
                SetEntityCoords(vehicleId, vCoords.x, vCoords.y, pCoords.z+2)
                SetEntityAlpha(vehicleId, 150, false)
                SetEntityCollision(vehicleId, false)
                FreezeEntityPosition(vehicleId, true)
                SetEntityInvincible(vehicleId, true)

                SetEntityDrawOutline(vehicleId, true)
                SetEntityDrawOutlineColor(255, 255, 255, 55)
                Wait(1000)
                if found then SetEntityCoords(vehicleId, pCoords.x, pCoords.y, groundZ)
                else SetEntityCoords(vehicleId, pCoords.x, pCoords.y, pCoords.z)
                end
                SetEntityDrawOutline(vehicleId, false)
                ResetEntityAlpha(vehicleId)
                SetEntityCollision(vehicleId, true)
                FreezeEntityPosition(vehicleId, false)
                SetEntityInvincible(vehicleId, false)
            else
                vlib:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Bạn không ngồi trên phương tiện', 'Bạn cần phải ngồi trên phương tiện để thực hiện thao tác này.')
            end
        end
    },
    ['Bike'] = {
        Enable = true,
        Content = '**%s. Bike Bug**: Hãy sử dụng khi xe 2 bánh của bạn không thể lên hoặc không thể lái.',
        onFunction = function()
            local vehicle = lib.getClosestVehicle(GetEntityCoords(PlayerPedId()), 5)
            if vehicle then
                if GetVehicleClass(vehicle) == 13 or GetVehicleClass(vehicle) == 8 then
                    SetVehicleEngineHealth(vehicle, 1000.0)
                    SetVehicleBodyHealth(vehicle, 1000.0)
                    SetVehiclePetrolTankHealth(vehicle, 1000.0)
                    SetVehicleUndriveable(vehicle, false)
                else
                    vlib:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Loại phương tiện không phù hợp', 'Phương tiện này không thể sử dụng tính năng này. Việc lạm dụng lệnh này sẽ bị khóa tài khoản, thông báo này đã được gửi về Admin.')
                end
            else
                vlib:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Không ở gần phương tiện', 'Bạn cần ở gần các loại phương tiện Cycles hoặc Motorcycles để thực hiện lệnh này.')
            end
        end
    },
}
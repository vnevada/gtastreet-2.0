local playerId = GetPlayerServerId(PlayerId())

function CloseNUI()
    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false
    })
end

RegisterNUICallback("focus", function(data, cb)
    SetNuiFocus(data.focus, data.focus)
    cb({})
end)

RegisterNUICallback('CloseMenu', function(data, cb)
    CloseNUI()
    cb('ok')
end)

RegisterNUICallback('trucker-selected-supply', function(data, cb)
    local VehicleEntity = GetVehiclePedIsIn(PlayerPedId(), false)

    if VehicleEntity ~= 0 then
        local pCratecount = lib.callback.await('Trucker:callback:GetPlayerCrateCount', source)
        if not CheckVehicleFromCount(pCratecount, VehicleEntity) then
            CloseNUI()
            return vlib:Notify(playerId, 6000, 'error', 'Không thể Start Shipment', 'Phương tiện này không phù hợp để sử dụng vận chuyện đối với bạn.')
        end

        ShowListOrder(data.item)
    else
        vlib:Notify(playerId, 6000, 'error', 'Không thể Start Shipment', 'Bạn cần phải ở trên phương tiện mới có thể sử dụng lệnh này.')
        return CloseNUI()
    end
    cb('ok')
end)

RegisterNUICallback('trucker-selected-order', function(data, cb)
    SendNUIMessage({
        display = false,
    })
    SetNuiFocus(false, false)
    SetPlayerSupplyPoint(data.id)
    cb('ok')
end)

function CheckShipments(type)
    -- if type == 'supply' then
    --     local SupplyData = lib.callback.await('Trucker:callback:GetSupplies')
    --     SendNUIMessage({
    --         display = true,
    --         check = true,
    --         nav = true,
    --         type = 'supply',
    --     })
    --     SetNuiFocus(true, true)
    --     for _, data in ipairs(SupplyData) do
    --         local pCoords = GetEntityCoords(PlayerPedId())
    --         local sCoords = vector3(data.posX, data.posY, data.posZ)
    --         local distance = #(pCoords - sCoords)
    --         SendNUIMessage({
    --             display = true,
    --             check = true,
    --             nav = false,
    --             type = 'supply',
    --             id = data.id,
    --             name        = ('%s #%s'):format(data.name, data.id),
    --             item        = data.items,
    --             stock       = data.stock,
    --             price       = data.price,
    --             location    = ('%s (%sm)'):format(data.streetzone, math.floor(distance))
    --         })
    --     end
    -- else
    --     local OrderData = lib.callback.await('Trucker:callback:GetOrders')
    --     SendNUIMessage({
    --         display = true,
    --         check = true,
    --         nav = true,
    --         type = 'order',
    --     })
    --     SetNuiFocus(true, true)

    --     for _, data in ipairs(OrderData) do
    --         local pCoords = GetEntityCoords(PlayerPedId())
    --         local oCoords = vector3(data.posX, data.posY, data.posZ)
    --         local distance = #(pCoords - oCoords)
    --         SendNUIMessage({
    --             display = true,
    --             check = true,
    --             nav = false,
    --             type = 'order',
    --             id = data.id,
    --             name        = ('%s #%s'):format(data.name, data.id),
    --             item        = data.items,
    --             stock       = data.stock,
    --             price       = data.price,
    --             location    = ('%s (%sm)'):format(data.streetzone, math.floor(distance))
    --         })
    --     end
    -- end
end

RegisterNUICallback('check-shipment', function(data, cb)
    SendNUIMessage({
        clear = true
    })
    SetNuiFocus(false, false)
    CheckShipments(data.type)
    cb('ok')
end)

RegisterNUICallback('find-shipment', function(data, cb)
    
    local type, btype = 'Đang bán mặt hàng:', 'Kho hàng'
    local response = lib.callback.await('Trucker:callback:GetDataSupplyFromId', source, data.id)
    if data.type == 'order' then
        type = 'Đang cần mặt hàng:'
        btype = 'Doanh nghiệp'
        response = lib.callback.await('Trucker:callback:GetDataOrderFromId', source, data.id)
    end
    response = response[1]

    local pCoords = GetEntityCoords(PlayerPedId())
    local oCoords = vector3(response.posX, response.posY, response.posZ)
    local distance = #(pCoords - oCoords)
    local alert = lib.alertDialog({
        header = 'Bạn có muốn đánh dấu vị trí địa điểm này?',
        content = ('Địa điểm: %s.\n\n%s: %s.\n\n\n\n%s %s.\n\nGiá thu mua/bán: $%s/1 thùng\n\nSố lượng đang cần/bán: %s thùng.\n\nKhu vực: %s (%sm).'):format(
                    
                    Until.Function.FirstToUpper(data.type),
                    btype, response.name,
                    type, response.items,
                    Until.Function.FormatNumber(response.price),
                    response.stock,
                    response.streetzone, math.floor(distance)
                ),
        centered = true,
        cancel = true,
        labels = {
            confirm = 'Đánh dấu',
            cancel  = 'Hủy bỏ'
        }
    })
     
    if alert == 'confirm' then
        SendNUIMessage({
            display = false,
            clear = true,
        })
        SetNuiFocus(false, false)
        
        SetBlips(('%s Point - %s'):format(Until.Function.FirstToUpper(data.type), response.streetzone), oCoords)
    end
 
    cb('ok')
end)

RegisterNUICallback("takeRoute", function(data, cb)
    local route = data.route
    if not route then return end

    SetNuiFocus(false, false)

    -- Gửi thông tin cho client (có thể là chính mình)
    TriggerEvent("vTrucker:client:StartRoute", {
        supply = {
            name = route.supply.name,
            x = route.supply.x or 0.0,
            y = route.supply.y or 0.0,
            z = route.supply.z or 0.0
        },
        order = {
            name = route.order.name,
            x = route.order.x or 0.0,
            y = route.order.y or 0.0,
            z = route.order.z or 0.0
        }
    })

    local VehicleEntity = GetVehiclePedIsIn(PlayerPedId())
    VehicleData = {
        Carrier = LocalPlayer.state.playerName,
        Status = true
    }
    Entity(VehicleEntity).state:set('Trucker', VehicleData, true)

    cb("ok")
end)


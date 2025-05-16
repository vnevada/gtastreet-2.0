local self = GetSelf()
AddEventHandler('baseevents:client:enteredVehicle', function(vehicle, seat, vehicleName, netId)
    if IsPlayerStarting() then
        if GetEntityModel(vehicle) == `boxville2` or GetEntityModel(vehicle) == `pony` then
            EnteredVehicle(vehicle)
        end
    end
end)

EnteredVehicle = function(vehicle)
    local vData = Entity(vehicle).state.GoPostal
    if vData then
        if vData.Parcel < 1 then
            return vlib:Notify(self.id, 6000, 'hint', 'Không có bưu kiện trên xe', 'Hãy di chuyển đến Địa điểm lấy bưu kiện để chất bưu kiện lên xe của bạn.')
        end
        -- print('vData.Task', vData.Task)
        -- print('not vData.Task', not vData.Task)
        -- print('json == []', json.encode(vData.Task) == '[]')
        -- print(not vData.Task or json.encode(vData.Task) == '[]')
        if not vData.Task or json.encode(vData.Task) == '[]' then
            vData.Task = Config.Task[math.random(#Config.Task)]

            if Config.DeliveredToEachHouse then
                vData.Delivery = vData.Task[#vData.Task]
                
                for i, v in pairs(vData.Task) do
                    if vData.Delivery == v then
                        table.remove(vData.Task, i)
                    end
                end
            end

            lib.callback.await('GoPostal:callback:SetEntityStateBag', source, GetVehicleNumberPlateText(vehicle), 'GoPostal', vData)
        end

        if Config.DeliveredToEachHouse then
            if not vData.Delivery then
                vData.Delivery = vData.Task[#vData.Task]

                for i, v in pairs(vData.Task) do
                    if vData.Delivery == v then
                        table.remove(vData.Task, i)
                    end
                end

                lib.callback.await('GoPostal:callback:SetEntityStateBag', source, GetVehicleNumberPlateText(vehicle), 'GoPostal', vData)
            end
        end
        Wait(1000)
        SetPlayerDelivery(vehicle)
    end

end

AddEventHandler('baseevents:client:leftVehicle', function(vehicle, seat, vehicleName, netId)
    if IsPlayerStarting() then
        LeftVehicle(vehicle)
    end
end)

LeftVehicle = function(vehicle)
end
AddEventHandler('onResourceStart', function(resourceName)
    if (GetCurrentResourceName() ~= resourceName) then
        return
    end
    for i, v in pairs(GetAllVehicles()) do
        if GetEntityModel(v) == `foodbike` then
            DeleteEntity(v)
        end
    end
end)

lib.callback.register('PizzaDelivery:callback:SetEntityStateBag', function(source, entity, statebag, data)
    local xPlayer = ESX.GetPlayerFromId(source)

    if xPlayer then
        if type(entity) == 'number' then
            entity = NetworkGetEntityFromNetworkId(entity)
            if DoesEntityExist(entity) then
                Entity(entity).state:set(statebag, data, true)
                return true
            end
        end
        
        if type(entity) == 'string' then
            local plate = entity
            for i, v in pairs(GetAllVehicles()) do
                if string.match(GetVehicleNumberPlateText(v), plate) then
                    Entity(v).state:set(statebag, data, true)
                    return true
                end 
            end
        end

    end
    return false
end)

lib.callback.register('PizzaDelivery:callback:CheckVehicleRental', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)

    if xPlayer then
        for i, v in pairs(GetAllVehicles()) do
            local VehicleData = Entity(v).state.PizzaDelivery
            if VehicleData then
                if string.match(GetVehicleNumberPlateText(v), ('PIZZA%s'):format(source)) or VehicleData.Starter == Player(source).state.playerName then
                    return true
                end
            end
        end
    end
    return false
end)

lib.callback.register('PizzaDelivery:callback:RemoveVehicle', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)

    if xPlayer then
        for i, v in pairs(GetAllVehicles()) do
            local VehicleData = Entity(v).state.PizzaDelivery
            if VehicleData then
                if string.match(GetVehicleNumberPlateText(v), ('PIZZA%s'):format(source)) or VehicleData.Starter == Player(source).state.playerName then
                    TriggerClientEvent('VehicleControl:client:RemoveKey', source, GetVehicleNumberPlateText(v))
                    DeleteEntity(v)
                    return true
                end
            end
        end
    end
end)


lib.callback.register('PizzaDelivery:callback:AddItem', function(source, count)
    if exports.ox_inventory:CanCarryItem(source, Config.PizzaBox.Item, count) then
        if exports.ox_inventory:GetItemCount(source, 'money') < Config.PizzaBox.Price*count then
            return { type = 'error', title = 'Không thể chứa thêm', content = ('Bạn không có đủ $%s để lấy %s Pizza Box.'):format(Config.PizzaBox.Price * count, count)}
        end

        exports.ox_inventory:RemoveItem(source, 'money', Config.PizzaBox.Price*count)

        exports.ox_inventory:AddItem(source, Config.PizzaBox.Item, count)
        -- for i = 1, count do exports.ox_inventory:AddItem(source, Config.PizzaBox.Item, count) end

        return { type = 'success', title = ('Đã lấy %s Pizza Box'):format(count), content = ('Bạn đã trả $%s để lấy %s Pizza Box.'):format(Config.PizzaBox.Price*count, count)}
    else
        return { type = 'error', title = 'Không thể chứa thêm', content = ('Túi đồ của bạn không có đủ sức để chứa thêm %s Pizza Box.'):format(count)}
    end
end)

lib.callback.register('PizazDelivery:callback:Delivered', function(source, price)
    if exports.ox_inventory:GetItemCount(source, Config.PizzaBox.Item) < 1 then
        return { type = 'error', title = 'Bạn không có Pizza Box nào trên tay.'}
    end

    exports.ox_inventory:RemoveItem(source, Config.PizzaBox.Item, 1)
    exports.ox_inventory:AddItem(source, 'money', Config.PizzaBox.Price + math.floor(price))
    return  { type = 'success' }
end)

lib.callback.register('PizzaDelivery:callback:GetPizzaCountFromInventory', function(source, plate)
    return exports.ox_inventory:GetItemCount('glove'..plate, Config.PizzaBox.Item)
end)


lib.callback.register('PizzaDelivery:callback:RemovePlayerPizza', function(source)
    if exports.ox_inventory:GetItemCount(source, Config.PizzaBox.Item) < 1 then
        return { type = 'error', title = 'Không có bánh Pizza trên người', content = 'Bạn cần có bánh Pizza trên người để thực hiện lệnh này.'}
    end

    local PizzaCount = exports.ox_inventory:GetItemCount(source, Config.PizzaBox.Item)
    exports.ox_inventory:RemoveItem(source, Config.PizzaBox.Item, PizzaCount)
    return { type = 'success', title = 'Đã vứt toàn bộ Pizza', content = ('Bạn đã vứt %s Pizza Box có trên người.'):format(Config.PizzaBox.Item)}
end)

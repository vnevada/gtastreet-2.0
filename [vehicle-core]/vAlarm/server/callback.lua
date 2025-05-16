lib.callback.register('VehicleAlarm:server:GetStorageFromPassKey', function(source, passkey)
    local response = MySQL.query.await('SELECT * FROM mechanic_order WHERE passkey = ?', {passkey})
    return response[1]
end)

lib.callback.register('VehicleAlarm:server:AddItemFromStorage', function(source, data)
    exports.ox_inventory:AddItem(source, data.item, data.count)
    return true
end)

lib.callback.register('vAlarm:callback:CheckVehiclePlate', function(source, plate)
    local response = MySQL.query.await('SELECT * FROM vehicle_core WHERE plate = ? or fakeplate = ?', {plate, plate})
    return response[1]
end)

lib.callback.register('vAlarm:callback:SetVehicleAlarm', function(source, entity, plate, level)
    local vData = MySQL.query.await('SELECT * FROM vehicle_core WHERE plate = ? or fakeplate = ?', {plate, plate})

    if not vData[1] then return {durration = 6000, type = 'error', title = 'Phương tiện này không tồn tại trong dữ liệu.'} end

    local insurance = json.decode(vData[1].insurance)

    entity = NetworkGetEntityFromNetworkId(entity)
    if DoesEntityExist(entity) then
        Entity(entity).state:set('Alarm', level, true)
    end

    if tonumber(insurance.alarm) == level then
        return {durration = 6000, type = 'error', title = ('Phương tiện này đã có %s.'):format(Config.Alarm[level].Name)}
    end

    insurance.alarm = level

    MySQL.query.await('UPDATE vehicle_core SET insurance = ? WHERE plate = ? or fakeplate = ?', {json.encode(insurance), plate, plate})
    return {durration = 6000, type = 'success', title = 'Lắp đặt thành công', content= ('Bạn đã lắp đặt thành công %s vào phương tiện %s (%s).'):format(Config.Alarm[level].Name, Until.Function.FirstToUpper(vData[1].name), vData[1].plate)}
end)

lib.callback.register('vAlarm:callback:SetVehicleLock', function(source, entity, plate, level)
    local vData = MySQL.query.await('SELECT * FROM vehicle_core WHERE plate = ? or fakeplate = ?', {plate, plate})

    if not vData[1] then return {durration = 6000, type = 'error', title = 'Phương tiện này không tồn tại trong dữ liệu.'} end

    local insurance = json.decode(vData[1].insurance)

    entity = NetworkGetEntityFromNetworkId(entity)
    if DoesEntityExist(entity) then
        Entity(entity).state:set('LockLevel', level, true)
    end

    if tonumber(insurance.lock) == level then
        return {durration = 6000, type = 'error', title = ('Phương tiện này đã có %s.'):format(Config.Lock[level].Name)}
    end

    insurance.lock = level


    MySQL.query.await('UPDATE vehicle_core SET insurance = ? WHERE plate = ? or fakeplate = ?', {json.encode(insurance), plate, plate})
    return {durration = 6000, type = 'success', title = 'Lắp đặt thành công', content= ('Bạn đã lắp đặt thành công %s vào phương tiện %s (%s).'):format(Config.Lock[level].Name, Until.Function.FirstToUpper(vData[1].name), vData[1].plate)}
end)
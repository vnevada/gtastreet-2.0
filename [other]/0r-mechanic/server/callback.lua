function StringTrim(value)
    return (string.gsub(value, "^%s*(.-)%s*$", "%1"))
end

lib.callback.register('Tunershop:callback:SaveComponentFromPlate', function(source, plate, data)
    plate = StringTrim(plate)
    local VehicleData = MySQL.query.await('SELECT * FROM vehicle_core WHERE plate = ?', {plate})

    if VehicleData[1] then
        MySQL.query.await('UPDATE vehicle_core SET tuner_data = ? WHERE plate = ?', {json.encode(data), plate})
        return {type = 'success', title = 'Thao tác thành công', content = ('Phương tiện %s đã được cập nhật Mod vào dữ liệu hệ thống.'):format(plate)}
    else
        return {type = 'error', title = 'Thao tác không thành công', content = ('Phương tiện %s không tồn tại trong dữ liệu của hệ thống.'):format(plate)}
    end
end)
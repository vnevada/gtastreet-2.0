ESX.RegisterServerCallback('PoliceDMV:server:CheckVehicle', function(src, cb)
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then
        print('[DMV][CheckVehicle] Không tìm thấy xPlayer cho source:', src)
        return cb({})
    end

    local identifierString = xPlayer.getIdentifier()
    print(('[DMV][CheckVehicle] Lấy user id từ identifier string: %s'):format(identifierString))

    MySQL.Async.fetchScalar('SELECT id FROM users WHERE identifier = ?', {identifierString}, function(userId)
        if not userId then
            print('[DMV][CheckVehicle] Không tìm thấy user id cho identifier: ' .. identifierString)
            return cb({})
        end

        print(('[DMV][CheckVehicle] Tìm xe của user id: %s'):format(userId))

        MySQL.Async.fetchAll([[
            SELECT * FROM vehicle_core
            WHERE identifier = ?
            AND impound IS NOT NULL
            AND impound != '[]'
        ]], {userId}, function(results)
            print(('[DMV][CheckVehicle] Trả về %d phương tiện bị giam cho user id %s'):format(#results, userId))
            for i, veh in ipairs(results) do
                veh.plate = veh.plate and veh.plate:gsub("%s+", "") or veh.plate
                print(('[DMV][CheckVehicle] Xe %d: Plate: %s, Impound: %s'):format(i, veh.plate, tostring(veh.impound)))
            end
            cb(results)
        end)
    end)
end)

ESX.RegisterServerCallback('PoliceDMV:server:Payment', function(src, cb, data)
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then
        print('[DMV][Payment] Không tìm thấy xPlayer cho source:', src)
        return cb({results = false})
    end

    if not data or not data.plate then
        print('[DMV][Payment] Dữ liệu truyền lên không hợp lệ:', data)
        return cb({results = false})
    end

    local trimmedPlate = data.plate:gsub("%s+", "")
    print(('[DMV][Payment] Yêu cầu đóng phạt từ %s cho xe %s, số tiền $%s'):format(xPlayer.getName(), trimmedPlate, data.price))

    local playerMoney = exports.ox_inventory:GetItem(src, 'money', nil, true)
    print(('[DMV][Payment] Tiền người chơi %s hiện có: %s'):format(xPlayer.getName(), tostring(playerMoney)))
    if playerMoney < tonumber(data.price) then
        print(('[DMV][Payment] Người chơi %s không đủ tiền, còn thiếu $%s'):format(xPlayer.getName(), data.price - playerMoney))
        return cb({results = 'false-money', money = data.price - playerMoney})
    end

    local identifierString = xPlayer.getIdentifier()
    MySQL.Async.fetchScalar('SELECT id FROM users WHERE identifier = ?', {identifierString}, function(userId)
        if not userId then
            print('[DMV][Payment] Không tìm thấy user id cho identifier: ' .. identifierString)
            return cb({results = false})
        end

        MySQL.Async.fetchAll('SELECT * FROM vehicle_core WHERE plate = ? AND identifier = ?', {
            trimmedPlate, userId
        }, function(results)
            if not results[1] then
                print(('[DMV][Payment] Xe %s không thuộc về người chơi %s!'):format(trimmedPlate, xPlayer.getName()))
                return cb({results = false})
            end

            print(('[DMV][Payment] Xác nhận xe %s thuộc về %s, tiến hành cập nhật trạng thái.'):format(trimmedPlate, xPlayer.getName()))

            local coords = {
                posX = 405.486023,
                posY = -1652.922363,
                posZ = 29.292471,
                heading = 322.6965637207,
            }

            MySQL.Async.execute('UPDATE vehicle_core SET impound = ?, status = 1, coords = ? WHERE plate = ?', {
                '[]',
                json.encode(coords),
                trimmedPlate
            }, function(rowsChanged)
                if rowsChanged > 0 then
                    exports.ox_inventory:RemoveItem(src, 'money', data.price)
                    print(('[DMV][Payment] Người chơi %s đã chuộc xe %s với giá $%s thành công.'):format(xPlayer.getName(), trimmedPlate, data.price))
                    cb({results = true})
                else
                    print(('[DMV][Payment] Không cập nhật được phương tiện %s trong DB cho người chơi %s.'):format(trimmedPlate, xPlayer.getName()))
                    cb({results = false})
                end
            end)
        end)
    end)
end)

ESX.RegisterServerCallback('PoliceImpound:server:CheckVehiclePersonal', function(src, callback, plate, data)
    local ok, err = pcall(function()
        if not plate or not data then
            print('[Impound] Thiếu plate hoặc dữ liệu impound.')
            return callback({ results = 'error' })
        end

        local xPlayer = ESX.GetPlayerFromId(src)
        if not xPlayer then
            print('[Impound] Không tìm thấy xPlayer với src: ' .. tostring(src))
            return callback({ results = 'error' })
        end

        MySQL.Async.fetchAll('SELECT * FROM vehicle_core WHERE plate = ?', {plate}, function(results)
            -- Kiểm tra kết quả trả về
            if not results or #results == 0 then
                print('[Impound] Không tìm thấy phương tiện: ' .. tostring(plate))
                return callback({ results = 'false1' })
            end

            local vehicle = results[1]
            -- Kiểm tra loại xe
            if vehicle.type ~= 'personal' and vehicle.type ~= 'business' then
                print('[Impound] Phương tiện không hợp lệ (type = ' .. tostring(vehicle.type) .. ')')
                return callback({ results = 'false2' })
            end

            local impoundData = {
                officer = xPlayer.getName() or 'UNKNOWN',
                price   = tonumber(data.price) or 0,
                reason  = tostring(data.reason or 'Không rõ'),
                date    = os.date("%d/%m/%Y | %X"),
            }

            MySQL.Async.execute('UPDATE vehicle_core SET status = 0, impound = ? WHERE plate = ?', {
                json.encode(impoundData),
                plate
            }, function(rowsChanged)
                if type(rowsChanged) ~= 'number' or rowsChanged <= 0 then
                    print('[Impound] Cập nhật thất bại cho plate: ' .. tostring(plate))
                    return callback({ results = 'error' })
                end

                -- Xoá entity ngoài thế giới nếu có
                for _, veh in ipairs(GetAllVehicles()) do
                    if DoesEntityExist(veh) and GetVehicleNumberPlateText(veh) == plate then
                        DeleteEntity(veh)
                        print('[Impound] Đã xoá phương tiện ngoài thế giới: ' .. plate)
                        break
                    end
                end

                return callback({ results = 'success' })
            end)
        end)
    end)

    if not ok then
        print('[Impound] Lỗi không xác định: ' .. tostring(err))
        callback({ results = 'error' })
    end
end)

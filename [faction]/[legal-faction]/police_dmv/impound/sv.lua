ESX.RegisterServerCallback('PoliceImpound:server:CheckVehiclePersonal', function(src, callback, plate, data)
    local xPlayer = ESX.GetPlayerFromId(src)
    if not plate or not data then
        print('[Impound] ❌ Thiếu plate hoặc dữ liệu impound.')
        return callback({ results = 'error' })
    end

    MySQL.Async.fetchAll('SELECT * FROM vehicle_core WHERE plate = ?', {plate}, function(results)
        if not results or not results[1] then
            print('[Impound] ❌ Không tìm thấy phương tiện: ' .. tostring(plate))
            return callback({ results = 'false1' })
        end

        local vehicle = results[1]
        if vehicle.type ~= 'personal' and vehicle.type ~= 'business' then
            print('[Impound] ❌ Phương tiện không hợp lệ: ' .. tostring(vehicle.type))
            return callback({ results = 'false2' })
        end

        local impoundData = {
            officer = xPlayer.getName(),
            price   = tonumber(data.price) or 0,
            reason  = tostring(data.reason or 'Không rõ'),
            date    = os.date("%d/%m/%Y | %X"),
        }

        MySQL.Async.execute('UPDATE vehicle_core SET status = 0, impound = ? WHERE plate = ?', {
            json.encode(impoundData),
            plate
        }, function(rowsChanged)
            if rowsChanged > 0 then
                for _, veh in ipairs(GetAllVehicles()) do
                    if GetVehicleNumberPlateText(veh) == plate then
                        DeleteEntity(veh)
                        print('[Impound] ✅ Đã xoá phương tiện ngoài thế giới: ' .. plate)
                        break
                    end
                end
                return callback({ results = 'success' })
            else
                print('[Impound] ❌ Cập nhật thất bại cho plate: ' .. tostring(plate))
                return callback({ results = 'error' })
            end
        end)
    end)
end)

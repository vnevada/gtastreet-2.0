local DMV = {}
DMV.Location = vec3(409.058594, -1622.738525, 29.291927)
DMV.InPoint = false

function GetPlayerFromDistance(playerPed, coords)
    return #(GetEntityCoords(playerPed) - coords)
end

function format_int(amount)
    local formatted = tostring(amount)
    while true do
        formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1,%2')
        if k == 0 then break end
    end
    return formatted
end


-- Marker + Hint 
CreateThread(function()
    while true do
        local sleep = 2000

        if ESX.IsPlayerLoaded() then
            local ped = PlayerPedId()
            local dist = #(GetEntityCoords(ped) - DMV.Location)

            if dist < 20 then
                DrawMarker(
                    1,
                    DMV.Location - vec3(0, 0, 1),
                    0.0, 0.0, 0.0,
                    0.0, 0.0, 0.0,
                    1.0, 1.0, 1.0,
                    255, 255, 255, 255,
                    false, false, 2, true, false, false, false
                )
                sleep = 0

                if dist > 5 then
                    DMV.InPoint = false
                end

                if dist < 2 and not DMV.InPoint then
                    lib.notify({
                        title = 'DMV',
                        description = 'Dùng lệnh /dmv để kiểm tra phương tiện bị giam',
                        type = 'inform'
                    })
                    DMV.InPoint = true
                elseif dist >= 2 and DMV.InPoint then
                    DMV.InPoint = false
                end
            end
        end

        Wait(sleep)
    end
end)




RegisterCommand('dmv', function()
    if GetPlayerFromDistance(PlayerPedId(), DMV.Location) > 2 then
        return lib.notify({ title = 'Lỗi', description = 'Bạn không ở gần trung tâm DMV.', type = 'error' })
    end
    DMV:ShowMenu()
end)

function DMV:ShowMenu()
    print('[DMV] Gọi server callback lấy danh sách xe bị giam...')
    local ok, err = pcall(function()
        ESX.TriggerServerCallback('PoliceDMV:server:CheckVehicle', function(data)
            if type(data) ~= 'table' then
                print('[DMV] Dữ liệu callback không hợp lệ!')
                return lib.notify({ title = 'Lỗi', description = 'Không nhận được dữ liệu hợp lệ từ server.', type = 'error' })
            end

            print('[DMV] Nhận dữ liệu từ server:')
            print(json.encode(data))

            local elements = {
                head = {'Phương tiện', 'Bị giam lúc', 'Officer Impound', 'Phí đóng phạt', ''},
                rows = {}
            }

            local impoundsExist = false

            for _, veh in pairs(data) do
                if veh and veh.impound and veh.impound ~= '[]' then
                    local success, imp = pcall(json.decode, veh.impound)
                    if success and type(imp) == 'table' then
                        impoundsExist = true
                        table.insert(elements.rows, {
                            data = {
                                plate = veh.plate or '',
                                reason = imp.reason or 'Không rõ',
                                price = imp.price or 0
                            },
                            cols = {
                                string.upper(veh.name or "UNKNOWN") .. (' (%s)'):format(veh.plate or "???"),
                                imp.date or 'Không rõ',
                                imp.officer or 'Không rõ',
                                '$' .. format_int(imp.price or 0),
                                '{{Lý do|view_results}} {{Đóng phạt|payment}}',
                            }
                        })
                    else
                        print(('[DMV] Lỗi decode JSON impound cho xe %s'):format(veh.plate or 'UNKNOWN'))
                    end
                else
                    print(('[DMV] Xe %s không có impound hợp lệ'):format(veh.plate or 'UNKNOWN'))
                end
            end

            if not impoundsExist then
                print('[DMV] Không tìm thấy phương tiện nào bị giam!')
                return lib.notify({ title = 'DMV', description = 'Bạn không có phương tiện nào bị giam.', type = 'error' })
            end

            ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'DMV_MainMenu', elements, function(data, menu)
                local plate = (data.data and data.data.plate and data.data.plate:gsub("%s+", "")) or ""
                local reason = data.data and data.data.reason or "Không rõ"
                local price = data.data and data.data.price or 0

                if data.value == 'view_results' then
                    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'DMV_ViewReason', {
                        head = {'Lý do bị giam'},
                        rows = {
                            { data = {}, cols = { reason } }
                        }
                    }, function(data2, menu2)
                        -- không làm gì khi chọn
                    end, function(menu2)
                        ESX.UI.Menu.CloseAll()
                        DMV:ShowMenu()
                    end)

                elseif data.value == 'payment' then
                    print(('[DMV] Yêu cầu đóng phạt cho xe %s với số tiền %s'):format(plate, tostring(price)))
                    local ok2, err2 = pcall(function()
                        ESX.TriggerServerCallback('PoliceDMV:server:Payment', function(callback)
                            if type(callback) ~= 'table' then
                                return lib.notify({ title = 'Lỗi', description = 'Phản hồi server không hợp lệ.', type = 'error' })
                            end

                            if callback.results == 'false-money' then
                                return lib.notify({ title = 'Thiếu tiền', description = 'Bạn không đủ tiền, còn thiếu $' .. format_int(callback.money or 0), type = 'error' })
                            elseif callback.results == true then
                                lib.notify({ title = 'DMV', description = 'Đã đóng phạt thành công. Dùng ~g~/myveh~s~ để lấy lại xe.', type = 'success' })
                                ESX.UI.Menu.CloseAll()
                            else
                                lib.notify({ title = 'Lỗi', description = 'Không xác định từ server.', type = 'error' })
                            end
                        end, { plate = plate, price = price })
                    end)

                    if not ok2 then
                        print('[DMV] Lỗi khi xử lý đóng phạt:', err2)
                        lib.notify({ title = 'Lỗi', description = 'Lỗi không xác định khi đóng phạt.', type = 'error' })
                    end
                end
            end, function(data, menu)
                ESX.UI.Menu.CloseAll()
            end)
        end)
    end)

    if not ok then
        print('[DMV] Lỗi không xác định khi gọi ShowMenu:', err)
        lib.notify({ title = 'Lỗi nghiêm trọng', description = 'Đã xảy ra lỗi khi hiển thị menu DMV.', type = 'error' })
    end
end


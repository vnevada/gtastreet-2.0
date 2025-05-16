local inv = exports.ox_inventory

lib.callback.register('VehicleSell:callback:GetPlayerVehicles', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)

    local PlayerData = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
    local response = MySQL.query.await('SELECT * FROM vehicle_core WHERE identifier = ? AND type = "personal"', {PlayerData[1].id})

    for i, v in pairs(response) do
        local vData = MySQL.query.await('SELECT * FROM vehicle_sell WHERE vSQL = ?', {v.id})
        if vData[1] ~= nil then
            response[i].selling = true
        else
            response[i].selling = false
        end
    end
    return response
end)

lib.callback.register('VehicleSell:callback:CheckPlateOwned', function(source, plate)
    local xPlayer = ESX.GetPlayerFromId(source)

    local PlayerData = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
    local VehicleData = MySQL.query.await('SELECT * FROM vehicle_core WHERE plate = ?', {plate})

    if VehicleData[1] then
        if tonumber(VehicleData[1].identifier) == tonumber(PlayerData[1].id) then
            return { results = true, model = VehicleData[1].name}
        else
            return { results = false, type = 'error', title = 'Bạn không phải chủ sở hữu', content = ('Bạn không phải là chủ sở hữu phương tiện %s (Plate: %s).'):format(Until.Function.FirstToUpper(VehicleData[1].name), plate)}
        end
    else
        return { results = false, type = 'error', title = ('Biển số %s không tồn tại'):format(plate), content = ('Không có phương tiện nào mang biển số %s trong dữ liệu máy chủ.'):format(plate)}
    end

end)

lib.callback.register('VehicleSell:callback:AcceptTrading', function(source, data)
    local xPlayer = ESX.GetPlayerFromId(data.seller.id)
    local xTarget = ESX.GetPlayerFromId(source)

    if not xPlayer then return { seconds = 6000, type = 'error', title = 'Người chơi không tồn tại', content = 'Người chơi đã thoát khỏi game hoặc không ở gần bạn.' } end
    if xPlayer.getName() ~= data.seller.name then return { seconds = 6000, type = 'error', title = 'Người chơi không hợp lệ', content = ('Người chơi giao dịch tên %s, nhưng trong dữ liệu hiện tại họ tên %s.'):format(data.seller.name, xPlayer.getName()) } end

    local xPlayerData = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
    local xTargetData = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xTarget.identifier})

    local VehicleData = MySQL.query.await('SELECT * FROM vehicle_core WHERE plate = ?', {data.vehicle.plate})

    if VehicleData[1] then
        if tonumber(VehicleData[1].identifier) ~= tonumber(xPlayerData[1].id) then

            ------------------- LOGS -------------------
            local title = ('%s và %s không giao dịch thành công %s (%s)'):format(data.seller.name, data.buyer.name, data.vehicle.name, data.vehicle.plate)
            local content = ('Vì %s không phải là chủ phương tiện %s (%s)'):format(data.seller.name, data.vehicle.name, data.vehicle.plate)
            TriggerEvent('VehicleSell:server:SendDiscordEmbed', 'red', title, content)
            --------------------------------------------
            ---
            return {
                [source] = { seconds = 15000, type = 'error', title = 'Phương tiện không đúng chủ sở hữu', content = ('%s không phải là chủ sở hữu phương tiện %s (Biển số: %s).'):format(data.seller.name, Until.Function.FirstToUpper(VehicleData[1].name), data.vehicle.plate) },
                [data.seller.id] = { seconds = 15000, type = 'error', title = 'Phương tiện không đúng chủ sở hữu', content = ('Bạn không phải là chủ sở hữu phương tiện %s (Biển số: %s).'):format(Until.Function.FirstToUpper(VehicleData[1].name), data.vehicle.plate) }
            }        
        end
        
        if inv:GetItemCount(source, 'money') < data.price.sell then

            ------------------- LOGS -------------------
            local title = ('%s và %s không giao dịch thành công %s (%s)'):format(data.seller.name, data.buyer.name, data.vehicle.name, data.vehicle.plate)
            local content = ('Vì %s không có đủ $%s để tiến hành giao dịch.'):format(data.buyer.name, Until.Function.FormatNumber(data.price.sell))
            TriggerEvent('VehicleSell:server:SendDiscordEmbed', 'red', title, content)
            --------------------------------------------

            return {
                [source] = { seconds = 15000, type = 'error', title = 'Bạn không có đủ tiền', content = ('Hiện tại bạn chỉ có $%s trong người và thiếu $%s để tiến hành giao dịch.'):format(inv:GetItemCount(source, 'money'), Until.Function.FormatNumber(data.price.sell - inv:GetItemCount(source, 'money'))) },
                [data.seller.id] = { seconds = 15000, type = 'error', title = 'Họ không có đủ tiền', content = ('Hiện tại họ chỉ có $%s trong người và thiếu $%s để tiến hành giao dịch.'):format(inv:GetItemCount(source, 'money'), Until.Function.FormatNumber(data.price.sell - inv:GetItemCount(source, 'money'))) },
            }
        end

        local pData = {
            seller = {before = inv:GetItemCount(data.seller.id, 'money'), after = inv:GetItemCount(data.seller.id, 'money')+data.price.sell},
            buyer  = {before = inv:GetItemCount(data.buyer.id, 'money'), after = inv:GetItemCount(data.buyer.id, 'money')-data.price.sell},
        }

        local reduceTax = {
            seller = '',
            buyer  = '',
        }

        local PayTax = source
        if data.price.payTax == 'Người mua' then
            PayTax = source
            pData.buyer.after -= data.price.reduceTax
            reduceTax.buyer = ('(-$%s thuế)'):format(Until.Function.FormatNumber(data.price.reduceTax))
            if inv:GetItemCount(source, 'money') < data.price.reduceTax then

                ------------------- LOGS -------------------
                local title = ('%s và %s không giao dịch thành công %s (%s)'):format(data.seller.name, data.buyer.name, data.vehicle.name, data.vehicle.plate)
                local content = ('Vì %s không có đủ $%s để tiến hành trả thuế cho giao dịch.'):format(data.buyer.name, Until.Function.FormatNumber(data.price.reduceTax))
                TriggerEvent('VehicleSell:server:SendDiscordEmbed', 'red', title, content)
                --------------------------------------------
                
                return { 
                    [source] = {seconds = 15000, type = 'error', title = 'Bạn không có đủ tiền để trả thuế', content = ('Hiện tại bạn chỉ có $%s trong người và thiếu $%s để tiến hành trả thuế cho giao dịch.'):format(inv:GetItemCount(source, 'money'), Until.Function.FormatNumber(data.price.reduceTax - inv:GetItemCount(source, 'money')))},
                    [data.seller.id] = {seconds = 15000, type = 'error', title = 'Họ không có đủ tiền để trả thuế', content = ('Hiện tại họ chỉ có $%s trong người và thiếu $%s để tiến hành trả thuế cho giao dịch.'):format(inv:GetItemCount(source, 'money'), Until.Function.FormatNumber(data.price.reduceTax - inv:GetItemCount(source, 'money')))}
                }
            end
        else
            PayTax = data.seller.id
            pData.seller.after -= data.price.reduceTax
            reduceTax.seller = ('(-$%s thuế)'):format(Until.Function.FormatNumber(data.price.reduceTax))
            if inv:GetItemCount(data.seller.id, 'money') < data.price.reduceTax then

                ------------------- LOGS -------------------
                local title = ('%s và %s không giao dịch thành công %s (%s)'):format(data.seller.name, data.buyer.name, data.vehicle.name, data.vehicle.plate)
                local content = ('Vì %s không có đủ $%s để tiến hành trả thuế cho giao dịch.'):format(data.seller.name, Until.Function.FormatNumber(data.price.reduceTax))
                TriggerEvent('VehicleSell:server:SendDiscordEmbed', 'red', title, content)
                --------------------------------------------
                
                return { 
                    [source] = {seconds = 15000, type = 'error', title = 'Họ không có đủ tiền để trả thuế', content = ('Hiện tại họ chỉ có $%s trong người và thiếu $%s để tiến hành trả thuế cho giao dịch.'):format(inv:GetItemCount(data.seller.id, 'money'), Until.Function.FormatNumber(data.price.reduceTax - inv:GetItemCount(data.seller.id, 'money')))},
                    [data.seller.id] = {seconds = 15000, type = 'error', title = 'Bạn không có đủ tiền để trả thuế', content = ('Hiện tại bạn chỉ có $%s trong người và thiếu $%s để tiến hành trả thuế cho giao dịch.'):format(inv:GetItemCount(data.seller.id, 'money'), Until.Function.FormatNumber(data.price.reduceTax - inv:GetItemCount(data.seller.id, 'money')))},
                }
            end
        end

        inv:RemoveItem(PayTax, 'money', data.price.reduceTax)
        inv:RemoveItem(source, 'money', data.price.sell)
        inv:AddItem(data.seller.id, 'money', data.price.sell)

        if Config.ApproveRequest then
            MySQL.insert.await('INSERT INTO vehicle_sell (seller, buyer, vSQL, data, timestamp) VALUES\n\
                                                         (?, ?, ?, ?, ?)', {xPlayerData[1].id, xTargetData[1].id, VehicleData[1].id, json.encode(data), os.time()})
            
            local RequestData = MySQL.query.await('SELECT * FROM vehicle_sell WHERE vSQL = ?', {VehicleData[1].id})

            ------------------- LOGS -------------------
            local title = ('%s và %s đã tạo yêu cầu giao dịch %s (%s)'):format(data.seller.name, data.buyer.name, data.vehicle.name, data.vehicle.plate)
            local content = ('Yêu cầu giao dịch đã đưa vào danh sách chờ xử lý (Yêu cầu #%s).\n\n\
                              [Tiền của 2 người chơi trước khi giao dịch]\n\
                              **(Seller)** %s - Money: $%s\n\
                              **(Buyer)** %s - Money: $%s\n\
                              \n\
                              [Tiền của 2 người chơi sau khi giao dịch]\n\
                              **(Seller)** %s - Money: $%s (+$%s) %s\n\
                              **(Buyer)** %s - Money: $%s (-$%s) %s'):format(RequestData[1].id,
                              data.seller.name, Until.Function.FormatNumber(math.floor(pData.seller.before)),
                              data.buyer.name, Until.Function.FormatNumber(math.floor(pData.buyer.before)),
                              data.seller.name, pData.seller.after, Until.Function.FormatNumber(data.price.sell), Until.Function.FormatNumber(math.floor(reduceTax.seller)),
                              data.buyer.name, pData.buyer.after, Until.Function.FormatNumber(data.price.sell), Until.Function.FormatNumber(math.floor(reduceTax.buyer)))
            TriggerEvent('VehicleSell:server:SendDiscordEmbed', 'green', title, content)
            --------------------------------------------
            local results = {
                [source] = { seconds = 15000, type = 'success', title = 'Yêu cầu giao dịch đã được gửi đi', content = 'Hãy chờ Admin kiểm duyệt yêu cầu giao dịch phương tiện của bạn. Vui lòng không tạo ticket để yêu cầu xử lý vấn đề này.' },
                [data.seller.id] = { seconds = 15000, type = 'success', title = 'Yêu cầu giao dịch đã được gửi đi', content = 'Hãy chờ Admin kiểm duyệt yêu cầu giao dịch phương tiện của bạn. Vui lòng không tạo ticket để yêu cầu xử lý vấn đề này.' }
            }
            return results
        else
            MySQL.query.await('UPDATE vehicle_core SET identifier = ? WHERE plate = ?', {xTargetData[1].id, data.vehicle.plate})

            ------------------- LOGS -------------------
            local title = ('%s và %s đã giao dịch thành công %s (%s)'):format(data.seller.name, data.buyer.name, data.vehicle.name, data.vehicle.plate)
            local content = ('[Tiền của 2 người chơi trước khi giao dịch]\n\
                              **(Seller)** %s - Money: $%s\n\
                              **(Buyer)** %s - Money: $%s\n\
                              \n\
                              [Tiền của 2 người chơi sau khi giao dịch]\n\
                              **(Seller)** %s - Money: $%s (+$%s) %s\n\
                              **(Buyer)** %s - Money: $%s (-$%s) %s'):format(
                              data.seller.name, Until.Function.FormatNumber(math.floor(pData.seller.before)),
                              data.buyer.name, Until.Function.FormatNumber(math.floor(pData.buyer.before)),
                              data.seller.name, pData.seller.after, Until.Function.FormatNumber(data.price.sell), Until.Function.FormatNumber(math.floor(reduceTax.seller)),
                              data.buyer.name, pData.buyer.after, Until.Function.FormatNumber(data.price.sell), Until.Function.FormatNumber(math.floor(reduceTax.buyer)))
            TriggerEvent('VehicleSell:server:SendDiscordEmbed', 'green', title, content)
            --------------------------------------------
            
            return {
                [source] = { seconds = 15000, type = 'success', title = 'Hoàn thành giao dịch', content = ('Giao dịch đã hoàn thành, bây giờ bạn là chủ phương tiện %s (Biển số: %s)'):format(data.vehicle.name, data.vehicle.plate) },
                [data.seller.id] = { seconds = 15000, type = 'success', title = 'Hoàn thành giao dịch', content = ('Giao dịch đã hoàn thành, bây giờ %s là chủ phương tiện %s (Biển số: %s)'):format(xTarget.getName(), data.vehicle.name, data.vehicle.plate)}

            }
        end
    end
end)

lib.callback.register('VehicleSell:callback:GetVehicleSells', function(source)
    local res = MySQL.query.await('SELECT * FROM vehicle_sell')
    return res
end)

lib.callback.register('VehicleSell:callback:GetVehicleSellFromId', function(source, id)
    local res = MySQL.query.await('SELECT * FROM vehicle_sell WHERE id = ?', {id})
    if res[1] then
        return res[1]
    else
        return { type = 'error', title = 'Không tìm thấy dữ liệu', content = ('Không thể tìm thấy dữ liệu yêu cầu Vehicle Sell #%s.'):format(id)}
    end
end)

lib.callback.register('VehicleSell:callback:RemoveVehicleSellFromId', function(source, id)
    MySQL.query.await('DELETE FROM vehicle_sell WHERE id = ?', {id})
    local res = MySQL.query.await('SELECT * FROM vehicle_sell WHERE id = ?', {id})

    if res[1] then
        return { type = 'error', title = 'Không thể xóa bỏ giao dịch', content = ('Hệ thống chưa thể xóa bỏ giao dịch #%s, vui lòng thử lại...'):format(id)}
    else
        return { type = 'success', title = ('Đã xóa bỏ giao dịch #%s'):format(id), content = ('Hệ thống đã xóa bỏ giao dịch #%s thành công.'):format(id)}
    end
end)

lib.callback.register('VehicleSell:callback:ApproveVehicleSell', function(source, id)
    local res = MySQL.query.await('SELECT * FROM vehicle_sell WHERE id = ?', {id})

    if res[1] then
        local data = json.decode(res[1].data)

        local xPlayerData = MySQL.query.await('SELECT * FROM users WHERE id = ?', {res[1].seller})
        local xTargetData = MySQL.query.await('SELECT * FROM users WHERE id = ?', {res[1].buyer})

        MySQL.query.await('UPDATE vehicle_core SET identifier = ? WHERE id = ?', {xTargetData[1].id, res[1].vSQL})
        MySQL.query.await('DELETE FROM vehicle_sell WHERE id = ?', {id})

        local notify = {}
        for i, v in pairs(GetPlayers()) do
            if Player(v).state.playerName == ('%s %s'):format(xPlayerData[1].firstname, xPlayerData[1].lastname) then
                notify[v] = { seconds = 15000, type = 'success', title = 'Yêu cầu giao dịch đã xử lý', content = ('Giao dịch phương tiện %s của bạn và %s đã được Admin %s phê duyệt.'):format(data.vehicle.name, data.buyer.name, Player(source).state.playerName)}
            end
            if Player(v).state.playerName == ('%s %s'):format(xTargetData[1].firstname, xTargetData[1].lastname) then
                notify[v] = { seconds = 15000, type = 'success', title = 'Yêu cầu giao dịch đã xử lý', content = ('Giao dịch phương tiện %s của bạn và %s đã được Admin %s phê duyệt.'):format(data.vehicle.name, data.seller.name, Player(source).state.playerName)}
            end
        end
        notify[source] = { seconds = 15000, type = 'success', title = ('Đã phê duyệt yêu cầu #%s'):format(id), content = ('Bạn đã phê duyệt yêu cầu giao dịch phương tiện #%s thành công.'):format(id)}
        return notify
    else
        return { type = 'error', title = 'Không tìm thấy dữ liệu', content = ('Không thể tìm thấy dữ liệu yêu cầu Vehicle Sell #%s.'):format(id)}
    end
end)

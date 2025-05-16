local vlib = exports.core_function
local playerId  = GetPlayerServerId(PlayerId()) or cache.serverId

if Config.ApproveRequest then
    RegisterCommand('avsell', function(source, args)
        if vlib:GetPlayerAdmin() < 5 then return vlib:noAcess(5) end
        local option = tostring(args[1]):lower()
        if string.len(option) < 4 then 
            vlib:ArgsNull('/avsell [lựa chọn]', 'Lệnh liên quan đến tính năng Vehicle Sell của Admin.') 
            return vlib:SendClientMessage(playerId, 255, 255, 255, '~s~Các lựa chọn: list, view.')
        end

        if option == 'list' then
            local res = lib.callback.await('VehicleSell:callback:GetVehicleSells', source)
            for i, v in pairs(res) do
                local data = json.decode(v.data)
                vlib:SendClientMessage(playerId, 255, 255, 255, ('~s~[~b~%s~s~] [Vehicle Name: ~b~%s~s~] - [Seller: ~b~%s~s~] [Buyer: ~b~%s~s~] - [Price: ~b~$%s~s~]'):format(v.id, data.vehicle.name, data.seller.name, data.buyer.name, Until.Function.FormatNumber(data.price.sell)))
            end
        elseif option == 'view' then
            
            local input = lib.inputDialog('Nhập mã yêu cầu', {
                {type = 'number', label = 'Number input', description = 'Mã yêu cầu là số đầu tiên ở trong /avsell list', icon = 'barcode'},
            })
            if not input then return end

            local res = lib.callback.await('VehicleSell:callback:GetVehicleSellFromId', source, input[1])

            if not res then return vlib:Notify(playerId, 6000, 'error', 'Đã có lỗi xảy ra') end
            if res.type == 'error' then  return vlib:Notify(playerId, 6000, res.type, res.title, res.content) end

            local data = json.decode(res.data)

            local alert = lib.alertDialog({
                header = ('Giao dịch #%s giữa %s và %s'):format(input[1], data.seller.name, data.buyer.name),
                content = ('Tên phương tiện: %s  \n Biển số phương tiện: %s  \n Giá thị trường: $%s  \n Giá người bán đưa ra: $%s  \n   \n Người bán: %s  \n Người mua: %s  \n %s sẽ trả phí thuế $%s'):format(data.vehicle.name, data.vehicle.plate, Until.Function.FormatNumber(data.price.market), Until.Function.FormatNumber(data.price.sell), data.seller.name, data.buyer.name, data.price.payTax, Until.Function.FormatNumber(math.floor(data.price.reduceTax))),
                centered = true,
                cancel = true,
                labels = {
                    confirm = 'Cho phép giao dịch',
                    cancel  = 'Từ chối hoặc Đóng'
                }
            })

            if alert == 'confirm' then
                res = lib.callback.await('VehicleSell:callback:ApproveVehicleSell', source, input[1])
                if not res then return vlib:Notify(playerId, 6000, 'error', 'Đã có lỗi xảy ra') end
                if res.type ~= nil then return vlib:Notify(playerId, res.seconds or 6000, res.type, res.title, res.content) end
                for i, v in pairs(res) do
                    print(i or playerId, v.seconds, v.type, v.title, v.content)
                    vlib:Notify(i or playerId, v.seconds or 6000, v.type, v.title, v.content)
                end
            else
                alert = lib.alertDialog({
                    header = 'Từ chối giao dịch này?',
                    content = 'Bạn có muốn từ chối giao dịch và xóa bỏ giao dịch này của người chơi không?',
                    centered = true,
                    cancel = true,
                    labels = {
                        confirm = 'Có, xóa bỏ giao dịch',
                        cancel  = 'Không, giữ giao dịch này'
                    }
                })

                if alert == 'confirm' then
                    res = lib.callback.await('VehicleSell:callback:RemoveVehicleSellFromId', source, input[1])

                    if not res then return vlib:Notify(playerId, 6000, 'error', 'Đã có lỗi xảy ra') end
                    if res then return vlib:Notify(playerId, 6000, res.type, res.title, res.content) end
                end
            end

        end
    end)
end
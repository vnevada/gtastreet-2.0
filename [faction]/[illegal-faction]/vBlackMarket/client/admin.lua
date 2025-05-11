local vlib = exports.core_function

RegisterCommand('abm', function(source, args)
    if exports.core_function:GetPlayerAdmin() < 5 then return exports.core_function:noAccess(5) end

    local playerId = GetPlayerServerId(PlayerId())
    local option = tostring(args[1]):lower()
    if json.encode(args) == '[]' then 
        vlib:ArgsNull('/abm [lựa chọn]', 'Lệnh dùng để thao tác các chức năng của Black Market.') 
        return vlib:SendClientMessage(playerId, 255, 255, 255, '~s~Các lựa chọn: list, view, reject, items, add, remove, edit, debug.')
    end
    
    if option == 'debug' then
        GetClientDebug()
    elseif option == 'list' then
        local response = lib.callback.await('vBlackMarket:callback:GetAllRequest', source)

        if json.encode(response) == '[]' then
            return Notify(6000, 'error', 'Không có đơn hàng')
        else
            vlib:SendClientMessage(playerId, 255, 255, 255, '~s~[=========== ~y~BLACK MARKET - REQUEST~s~ ===========]')
            for i, v in pairs(response) do
                local status = 'Chưa chấp nhận'
                if v.status == 1 then status = 'Đã chấp nhận' end
                vlib:SendClientMessage(playerId, 255, 255, 255, (('~y~%s~s~ - Auth: ~y~%s~s~ - Status: ~y~%s~s~ - Code: ~y~%s~s~'):format(i, v.auth, status, v.code)))
            end
        end
    elseif option == 'reject' then
        local response = lib.callback.await('vBlackMarket:callback:GetRequestFromCode', source, args[2]:upper())

        if json.encode(response) == '[]' then
            return Notify(6000, 'error', 'Mã đơn hàng không hợp lệ')
        else
            local alert = lib.alertDialog({
                header = ('Đơn hàng %s'):format(args[2]:upper()),
                content = 'Bạn có muốn từ chối đơn hàng này?',
                centered = true,
                cancel = true,
                labels = {
                    confirm = 'Đồng ý',
                    cancel  = 'Hủy bỏ'
                }
            })

            if alert == 'confirm' then
                results = lib.callback.await('vBlackMarket:callback:RemoveRequest', source, args[2]:upper())
                if results.code == 0 then
                    vlib:Notify(playerId, 6000, 'success', 'Từ chối đơn hàng', ('Bạn đã từ chối đơn hàng %s thành công'):format(args[2]:upper()))
                else
                    vlib:Notify(playerId, 6000, 'error', ('Có lỗi xảy ra (#%s)'):format(results.code))
                end
            end
        end
    elseif option == 'view' then
        local input = lib.inputDialog('Kiểm tra đơn hàng', {
            {type = 'input', password = true, label = 'Mã đơn hàng'}
        })
        if not input then return end

        local response = lib.callback.await('vBlackMarket:callback:GetRequestFromCode', source, input[1])

        if json.encode(response) == '[]' then
            return Notify(6000, 'error', 'Mã đơn hàng không hợp lệ')
        else
            local data = json.decode(response[1].item)
            local item = ''
            local PayItem = ''
            local TotalPay = {}
            for i, v in pairs(data) do
                if v.item then
                    item = ('%s%s. %s (Số lượng: %s | Chi trả: x%s %s)\n'):format(item, i, v.label, v.count, Client.Function.FormatNumber(math.floor(v.required.count*v.count)), Until.Function.FirstToUpper(v.required.item))

                    if TotalPay[v.required.item] then
                        TotalPay[v.required.item] += tonumber(v.required.count*v.count)
                    else
                        TotalPay[v.required.item] = tonumber(v.required.count*v.count)
                    end
                end
            end
            
            for i, count in pairs(TotalPay) do
                PayItem = ('%sx%s %s\n\n'):format(PayItem, Client.Function.FormatNumber(count), Until.Function.FirstToUpper(i))
            end
            
            local button = 'Từ chối' 
            if response[1].status == 0 then button = 'Chấp nhận' end

            local alert = lib.alertDialog({
                header = ('Đơn hàng %s'):format(input[1]:upper()),
                content = ('Giỏ hàng của: %s\n\n%s\n\nHo đã chi trả:\n\n%s'):format(response[1].auth, item, PayItem),
                centered = true,
                cancel = true,
                labels = {
                    confirm = button,
                    cancel  = 'Hủy bỏ'
                }
            })

            if alert == 'confirm' then
                local status, res = 0, 'đang chờ xử lý'
                if response[1].status == 0 then status = 1 res = 'đã chấp nhận' end
                results = lib.callback.await('vBlackMarket:callback:SetRequestStatus', source, input[1]:upper(), status)
                if results.code == 0 then
                    vlib:Notify(playerId, 6000, 'success', 'Cập nhật tình trạng đơn hàng', ('Bạn đã cập nhật tình trạng đơn hàng %s thành %s'):format(input[1]:upper(), res))
                else
                    vlib:Notify(playerId, 6000, 'error', ('Có lỗi xảy ra (#%s)'):format(results.code))
                end
            end
            
        end
    elseif option == 'items' then
        local response = lib.callback.await('vBlackMarket:callback:GetItems')
        if json.encode(response) == '[]' then
            return Notify(6000, 'error', 'Chưa có vật phẩm nào trong Black Market.')
        else
            vlib:SendClientMessage(playerId, 255, 255, 255, '~s~[=========== ~y~BLACK MARKET - ITEMS~s~ ===========]')
            for i, v in pairs(response) do
                local required = json.decode(v.required)
                local message = ('[%s] ~s~Item: ~y~%s~s~ (~y~%s~s~) - Required: ~y~%s %s~s~ - Stock: ~y~%s~s~'):format(Until.Function.FirstToUpper(v.type), v.label, v.item, Client.Function.FormatNumber(required.count), required.item, v.stock)
                vlib:SendClientMessage(playerId, 255, 255, 255, message)
            end
        end
    elseif option == 'add' then
        local input = lib.inputDialog('Thêm vật phẩm vào Black Market', {
            {type = 'input', label = 'Item', description = 'Hãy nhập tên item: blueprint_glock19, weed, etc...', required = true},
            {type = 'input', label = 'Label', description = 'Hãy nhập tên hiển thị của vật phẩm', required = true},
            {type = 'input', label = 'Pay Item', description = 'Hãy nhập tên Item người chơi sẽ phải chi trả', required = true},
            {type = 'number', label = 'Pay Item Count', description = 'Hãy số lượng của Item người chơi sẽ phải chi trả', icon = 'hashtag', required = true},
            {type = 'number', label = 'Stock', description = 'Hãy nhập số lượng bán ra', icon = 'hashtag', required = true},
            {type = 'checkbox', label = 'Loại giao dich (Chọn nếu đây là item Trade thay vì Buy)'},
        })
        if not input then return end

        local response = lib.callback.await('vBlackMarket:callback:AddItem', source, input)
        if response.code == 0 then
            vlib:Notify(playerId, 6000, 'success', 'Thêm vật phẩm thành công', ('Bạn đã thêm vật phẩm: %s (Item: %s) (%s %s/1 stock) (Stock: %s)'):format(input[1], input[2], input[5], input[3], Client.Function.FormatNumber(input[4] or 0)))
        else
            vlib:Notify(playerId, 6000, 'error', ('Có lỗi xảy ra (#%s)'):format(response.code))
        end
    elseif option == 'remove' then
        local response = GetItems()
        local input = lib.inputDialog('Loại bỏ vật phẩm', {
            { type = 'select',   label = 'Vật phẩm',  options = response, required = true }
        })
        if not input then return end

        if input[1] ~= '[]' then
            response = lib.callback.await('vBlackMarket:callback:RemoveItem', source, input[1]) or {code = 2}
            if response.code == 0 then
                vlib:Notify(playerId, 15000, 'success', 'Xóa vật phẩm thành công', ('Bạn đã xóa vật phẩm: %s ra khỏi Black Market'):format(GetItemLabel(input[1])))
            else
                vlib:Notify(playerId, 6000, 'error', ('Có lỗi xảy ra (#%s)'):format(response.code))
            end
        end
    elseif option == 'edit' then
        local response = GetItems()
        local input = lib.inputDialog('Chỉnh sửa vật phẩm', {
            { type = 'select',   label = 'Vật phẩm',  options = response },
            {type = 'input', label = 'Item', description = 'Hãy nhập tên item: blueprint_glock19, weed, etc...'},
            {type = 'input', label = 'Label', description = 'Hãy nhập tên hiển thị của vật phẩm'},
            {type = 'input', label = 'Pay Item', description = 'Hãy nhập tên Item người chơi sẽ phải chi trả'},
            {type = 'number', label = 'Pay Item Count', description = 'Hãy số lượng của Item người chơi sẽ phải chi trả', icon = 'hashtag'},
            {type = 'number', label = 'Stock', description = 'Hãy nhập số lượng bán ra', icon = 'hashtag'},
            {type = 'checkbox', label = 'Loại giao dich (Chọn nếu đây là item Trade thay vì Buy)'},
        })
        if not input or not input[1] then return end

        if input[1] ~= '[]' then
            local data = {label = GetItemLabel(input[1])}
            response = lib.callback.await('vBlackMarket:callback:EditItem', source, input[1], input) or {code = 2}
            if response.code == 0 then
                vlib:Notify(playerId, 15000, 'success', 'Điều chỉnh vật phẩm thành công', ('Bạn đã điều chỉnh vật phẩm %s thành %s (R: %s %s - S: %s)'):format(data.label, response.label, response.required.item, Client.Function.FormatNumber(response.required.count), response.stock))
            else
                vlib:Notify(playerId, 6000, 'error', ('Có lỗi xảy ra (#%s)'):format(response.code))
            end
        end
    end
end)

function GetItems()
    local object = {}
    local response = lib.callback.await('vBlackMarket:callback:GetItems')
    for i, v in pairs(response) do
        local required = json.decode(v.required)
        table.insert(object, i, { label = ('[%s] %s (S: %s - R: %s %s)'):format(Until.Function.FirstToUpper(v.type), v.label, v.stock, Client.Function.FormatNumber(required.count), required.item), value = v.item})
    end
    return object
end

function GetItemLabel(item)
    local results
    local response = lib.callback.await('vBlackMarket:callback:GetItems')
    for i, v in pairs(response) do
        if v.item == item then
            results = v.label
        end
    end
    return results
end


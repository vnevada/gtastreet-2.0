-- local PurchaseItem = {
--     -- {name = 'Bản vẽ Glock-19', item = 'blueprint_glock19',    price = 1500, stock = 10},
--     -- {name = 'Bản vẽ Glock-19 Gen 1', item = 'blueprint_glock19g1',  price = 1500, stock = 10},
-- }

local CartItem = {
    -- {name = 'Bản vẽ Glock-19', item = 'blueprint_glock19', price = 1500, count = 10, total = 15000},
    -- {name = 'Bản vẽ Glock-19 Gen 1', item = 'blueprint_glock19g1', price = 1500, count = 5, total = 15000}
}

local MenuStatus = false

function PurchaseMenu()
    MenuStatus = true
	SetNuiFocus(true, true)
    local data = lib.callback.await('vBlackMarket:callback:GetItemFromType', source, 'buy')
    for i, v in pairs(data) do
        local required = json.decode(v.required)
        data[i].required = { item = required.item, count = required.count }
    end
	SendNUIMessage({
		display = true,
        type    = 'purchase',
        item    = data,
	})
end

function TradeMenu()
    MenuStatus = true
	SetNuiFocus(true, true)
    local data = lib.callback.await('vBlackMarket:callback:GetItemFromType', source, 'trade')
    for i, v in pairs(data) do
        local required = json.decode(v.required)
        data[i].required = { item = required.item, count = required.count }
    end
	SendNUIMessage({
		display = true,
        type    = 'trade',
        item    = data,
	})
end

function CartMenu()
    MenuStatus = true
	SetNuiFocus(true, true)
	SendNUIMessage({
		display = true,
        type    = 'cart',
        item    = CartItem,
	})
end

RegisterNUICallback('select-menu', function(data, cb)
    SendNUIMessage({
		clear = true,
	})
	if data.type == 'purchase' then
		PurchaseMenu()
    elseif data.type == 'trade' then
        TradeMenu()
    elseif data.type == 'cart' then
        CartMenu()
	end
end)

local AddingToCart = false

RegisterNUICallback('add-to-cart', function(data, cb)
    local input = lib.inputDialog('Nhập số lượng cần mua', {
        {type = 'number', label = 'Số lượng', icon = 'hashtag'},
    })
    
    if AddingToCart then return Notify(6000, 'error', 'Bạn đang thêm 1 vật phẩm vào giỏ hàng, vui lòng chờ...') end

    if not input then return end
    local response = lib.callback.await('vBlackMarket:callback:GetItemFromType', source, data.type)

    for i, v in pairs(response) do
        if v.item == data.item  then
            if v.stock >= input[1] then
                AddingToCart = true
                local ItemMatch = false
                local required = json.decode(v.required)

                for _, value in pairs(CartItem) do
                    if value.item == data.item and value.type == data.type then
                        ItemMatch = true
                        TriggerNetEvent('vBlackMarket:server:UpdateItems', 'remove', data.item, input[1], data.type)
                        AddingToCart = false

                        value.count += input[1]
                        value.total = value.count * required.count
                    end
                end
                if not ItemMatch then
                    TriggerNetEvent('vBlackMarket:server:UpdateItems', 'remove', data.item, input[1], data.type)

                    AddingToCart = false
                    table.insert(CartItem, #CartItem+1, {type = data.type, label = v.label, item = data.item, required = { item = required.item, count = required.count }, count = input[1], total = input[1] * required.count})
                end
                break
            else
                AddingToCart = false
                Notify(6000, 'error', 'Black Market không có đủ số lượng bạn vừa nhập')
                return PurchaseMenu()
            end
        end
    end
    AddingToCart = false
    SendNUIMessage({
		display = false,
	})
    SetNuiFocus(false, false)
    Notify(2000, 'info', 'Đang thêm vào giỏ hàng...')
    Wait(2000)
	CartMenu()
end)

RegisterNUICallback('remove-from-cart', function(data, cb)
    local input = lib.inputDialog('Nhập số lượng cần loại bỏ', {
        {type = 'number', label = 'Số lượng', icon = 'hashtag'},
        {type = 'checkbox', label = 'Xóa bỏ tất cả'},
    })
       
    if not input then return end
    local response = lib.callback.await('vBlackMarket:callback:GetItemFromType', source, data.type)
    for i, v in pairs(response) do
        if v.item == data.item then
            for _, value in pairs(CartItem) do
                if value.item == data.item and value.type == data.type then
                    if (input[1] or 0) > value.count or input[2] then
                        TriggerNetEvent('vBlackMarket:server:UpdateItems', 'add', data.item, value.count, data.type)
                        table.remove(CartItem, _)
                    else
                        value.count -= input[1]
                        TriggerNetEvent('vBlackMarket:server:UpdateItems', 'add', data.item, input[1], data.type)
                        if value.count <= 0 then
                            table.remove(CartItem, _)
                        end
                    end
                end
            end
            break
        end
    end
	CartMenu()
end)

RegisterNUICallback('pay-from-cart', function(data, cb)
    local total = GetPriceFromCart(CartItem)

    -- if Client.Function.HasResource(Config.Inventory) then
    --     if Config.Inventory == 'ox_inventory' then
    --         for item, count in pairs(total) do
    --             if exports[Config.Inventory]:GetItemCount(item) < count then
    --                 return Notify(6000, 'error', 'Không có đủ tiền', ('Bạn không có đủ x%s %s để thanh toán cho hóa đơn này.'):format(Client.Function.FormatNumber(count), Until.Function.FirstToUpper(item)))
    --             end
    --         end
    --     else
    --         -- Your code...
    --     end
    -- end

    if #CartItem < 1 then return Notify(6000, 'error', 'Giỏ hàng trống', 'Hệ thống cho thấy vật phẩm trong giỏ hàng bạn ít hơn $1.')
    end

    local item = ''
    local PayItem = ''
    local TotalPay = {}
    for i, v in pairs(CartItem) do
        if v.item then
            item = ('%s%s. %s (Số lượng: %s | Chi trả: x%s %s)\n'):format(item, i, v.label, v.count, Client.Function.FormatNumber(math.floor(v.required.count*v.count)), Until.Function.FirstToUpper(v.required.item))

            if not TotalPay[v.required.item] then
                TotalPay[v.required.item] = v.required.count*v.count
            else
                TotalPay[v.required.item] += v.required.count*v.count
            end
        end
    end

    for i, count in pairs(TotalPay) do
        PayItem = ('%sx%s %s\n\n'):format(PayItem, Client.Function.FormatNumber(count), Until.Function.FirstToUpper(i))
    end

    local alert = lib.alertDialog({
        header = 'Xác nhận đặt hàng',
        content = ('Giỏ hàng của bạn:\n\n%s\n\nBạn sẽ phải trả:\n\n%s'):format(item, PayItem),
        centered = true,
        cancel = true,
        labels = {
            confirm = 'Đặt hàng',
            cancel  = 'Hủy bỏ'
        }
    })
     
    if alert == 'confirm' then
        local Response = lib.callback.await('vBlackMarket:callback:NewRequest', source, CartItem, TotalPay)
        if Response.Code then

            SendNUIMessage({
                display = false,
            })
            SetNuiFocus(false, false)

            alert = lib.alertDialog({
                header = 'Đơn hàng gửi đi thành công',
                content = ('Mã lấy hàng: %s'):format(Response.Code),
                centered = true,
                cancel = true,
                labels = {
                    confirm = 'Copy Code',
                    cancel  = 'Hủy bỏ',
                }
            })
            if alert then
                lib.setClipboard(Response.Code)

                Notify(15000, 'success', 'Đơn hàng đã được gửi đi', ('Đơn hàng của bạn đã được gửi đi thành công, hãy lưu trữ mã để lấy hàng.'):format(Response.Code))
                TriggerNetEvent('vBlackMarket:server:RandomCoords', 3600 * 3, ('%s đã thanh toán hóa đơn %s.'):format(LocalPlayer.state.playerName, Response.Code))
            end

            CartItem = {}
            return
        else
            return Notify(6000, 'error', 'Có lỗi xảy ra', ('Đơn hàng của bạn chưa thể gửi đi (Lỗi #%s).'):format(Response.ErrorCode))
        end
    end
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        if MenuStatus then
            if LocalPlayer.state.isRansack then
                SendNUIMessage({
                    display = false,
                })
                SetNuiFocus(false, false)
            
                if json.encode(CartItem) ~= '[]' then
                    lib.callback.await('vBlackMarket:callback:ReturnStock', source, CartItem)
                    CartItem = {}
                end
            
                local reason = ('%s đã hủy bỏ giao dịch với Black Market (vì có người lục soát)'):format(LocalPlayer.state.playerName)
                TriggerNetEvent('vBlackMarket:server:RandomCoords', 3600 * 1, reason)
                MenuStatus = false
            end
            Sleep = 1000
        end
        Citizen.Wait(Sleep)
    end
end)

RegisterNUICallback('exit-from-menu', function(data, cb)
	SendNUIMessage({
		display = false,
	})
	SetNuiFocus(false, false)

    if json.encode(CartItem) ~= '[]' then
        lib.callback.await('vBlackMarket:callback:ReturnStock', source, CartItem)
        CartItem = {}
    end

    local reason = ('%s đã hủy bỏ giao dịch với Black Market'):format(LocalPlayer.state.playerName)
    TriggerNetEvent('vBlackMarket:server:RandomCoords', 3600 * 1, reason)
end)

function GetPriceFromCart(object)
    local results = {}
    for i, v in pairs(object) do
        if v.item then
            results[v.required.item] = tonumber(results[v.required.item]) or 0 + tonumber(v.required.count) or 0
        end
    end
    return results
end
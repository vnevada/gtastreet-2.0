local inv = exports.ox_inventory

function GetItemName(label)
    local itemNames = {}
    for item, data in pairs(exports.ox_inventory:Items()) do
        itemNames[item] = data.label
    end
    return itemNames[label]
end

lib.callback.register('Miner:callback:SmeltingItem', function(source, item, price, required)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        if price > 0 then
            if inv:GetItemCount(source, 'money') < count then
                return { type = 'error', durration = 6000, title = 'Không thành công', content =  ('Dữ liệu cho thấy bạn không có $%s để trả chi phí mà xưởng nung yêu cầu.'):format(price)}
            end
        end
        for i, count in pairs(required) do
            if inv:GetItemCount(source, i) < count then
                return { type = 'error', durration = 6000, title = 'Không thành công', content = ('Dữ liệu cho thấy bạn không có x%s %s mà xưởng nung yêu cầu.'):format(count, GetItemName(i))}
            end
        end
        for i, count in pairs(required) do
            inv:RemoveItem(source, i, count)
        end

        inv:AddItem(source, item, 1)
        if price > 0 then
            inv:RemoveItem(source, 'money', price)
        end

        return { type = 'success', durration = 10000, title = 'Thành công', content = ('Bạn đã nhận được 1 %s sau khi nung nấu khoáng sản.'):format(GetItemName(item))}
    end
end)

lib.callback.register('Miner:callback:CanCarryWeight', function(source, weight)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        local canCarryWeight, freeWeight = exports.ox_inventory:CanCarryWeight(source, weight)

        return canCarryWeight
    end
end)

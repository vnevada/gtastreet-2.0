lib.callback.register('Crafting:callback:StartCrafting', function(source, item, count, data, skill)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        for i, v in pairs(data) do
            for _, k in pairs(v) do
                if exports.ox_inventory:GetItemCount(source, k.Item) < k.Count*count then
                    return { type = 'error', title = 'Không đủ nguyên liệu yêu cầu',  content = ('Bạn cần có x%s %s để tiến hành chế tạo x%s %s'):format(k.Count, GetItemName(k.Item), count, GetItemName(item)) }
                end
            end
        end

        local res = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
        local pData = json.decode(res[1].crafting)

        local Inventory = exports.ox_inventory:GetInventory(source, true)
        local BeforeLogs = '**[Trước khi chế tạo]**\n'
        for i, v in pairs(Inventory.items) do
            if ItemValid(v.name) then
                BeforeLogs = ('%s[%s] %s (Item: %s - Count: %s)\n'):format(BeforeLogs, v.slot, v.label, v.name, v.count)
            end
        end

        local RemoveItem = '\n**[Vật phẩm đã bỏ ra]**\n'
        for i, v in pairs(data) do
            for _, k in pairs(v) do
                if exports.ox_inventory:GetItemCount(source, k.Item) >= k.Count*count then
                    exports.ox_inventory:RemoveItem(source, k.Item, k.Count*count)
                    RemoveItem = ('%s%s (Item: %s - Count: %s)\n'):format(RemoveItem, GetItemName(k.Item), k.Item, k.Count*count)
                end
            end
        end

        exports.ox_inventory:AddItem(source, item, count)

        Inventory = exports.ox_inventory:GetInventory(source, true)
        local AfterLogs = '**[Sau khi chế tạo]**\n'
        for i, v in pairs(Inventory.items) do
            if ItemValid(v.name) then
                AfterLogs = ('%s[%s] %s (Item: %s - Count: %s)\n'):format(AfterLogs, v.slot, v.label, v.name, v.count)
            end
        end

        local color 	= 16763661
        local title 	= ('%s (Skill: %s) - Đã chế tạo x%s %s'):format(xPlayer.getName(), pData.jewelry, count, GetItemName(item))
        local content 	= ('%s\n\
                            %s\n%s'):format(RemoveItem, BeforeLogs, AfterLogs)

        TriggerEvent('vCrafting:server:SendDiscordEmbed', color, title, content)
        if skill then
            pData['jewelry'] += count
            MySQL.query.await('UPDATE users SET crafting = ? WHERE identifier = ?', {json.encode(pData), xPlayer.identifier})
        end
        return { type = 'success', title = 'Chế tạo thành công',  content = ('Bạn đã chế tạo thành công x%s %s.'):format(count, GetItemName(item)) }
    end

end)

lib.callback.register('Crafting:callback:GetPlayerSkill', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        local res = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
        local data = json.decode(res[1].crafting)
        return data.jewelry
    end
end)

lib.callback.register('Crafting:callback:CheckInventory', function(source, item, count)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        -- Checks if the player calling the event can carry 3 water items
        if exports.ox_inventory:CanCarryItem(source, item, count) then
            return true
        else
            return false
        end
    end
end)

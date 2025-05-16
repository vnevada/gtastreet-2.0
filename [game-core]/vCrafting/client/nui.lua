local MenuStatus = false

function CraftAccessoryMenu(type, mats)
    CraftingMenu(type, mats)
end

function CheckMenu()
    return MenuStatus
end

function CraftingMenu(type, mats)
    MenuStatus = true

    local CanAccess, Count = CanAccessMats(mats)
    if not CanAccess then
        MenuStatus = false
        return Notify(6000, 'error', 'Không đủ kỹ năng', ('Bạn cần chế tạo hơn %s trang sức để có thể chế tạo các vật phẩm liên quan đến %s.'):format(Count, mats))
    end

    local data = {}
    for i, v in pairs(Config.ListItem[type].Crafting[mats]) do
        local required = ''
        for _, k in pairs(v.RequiredItem) do
            required = ('%sx%s %s, '):format(required, k.Count, GetItemName(k.Item))
        end
        required = required:sub(0, string.len(required)-2)
        table.insert(data, #data+1, {item = i, label = GetItemName(i), required = required })
    end

	SendNUIMessage({
		display = true,
        type    = mats,
        item    = data,
        skill   = GetPlayerSkill()
	})
    SetNuiFocus(true, true)

end

RegisterNUICallback('craft-item', function(data, cb)
    SendNUIMessage({
        clear = true,
		display = false,
	})
	SetNuiFocus(false, false)
    if Config.Maintenance then
        MenuStatus = false
        return Notify(6000, 'hint', 'Tính năng đang được phát triển')
    end

    local level = GetPlayerLevel()
    local count = 1
    if Config.Level[level].CraftedLimit then
        local input = lib.inputDialog('Nhập số lượng', {
            {type = 'number', label = 'Số lượng cần chế tạo', description = ('Bạn có thể chế tạo tối đa %s cái cùng 1 thời điểm.'):format(Config.Level[level].CraftedLimit or 1), icon = 'hashtag', min = 1, max = Config.Level[level].CraftedLimit},
        })
        count = tonumber(input[1]) or 1
    end

    local results = {}
    for item, iData in pairs(Config.ListItem['Craft'].Crafting[data.type]) do
        if item == data.item then
            results = iData
        end
    end

    if json.encode(results) == '[]' then
        MenuStatus = false
        return Notify(6000, 'error', 'Đã có lỗi xảy ra', ('Vật phẩm %s không tồn tại trong dữ liệu chế tạo.'):format(GetItemName(data.item)))
    end

    for i, v in pairs(results) do
        for _, k in pairs(v) do
            if exports.ox_inventory:GetItemCount(k.Item) < k.Count*count then
                MenuStatus = false
                return Notify(6000, 'error', 'Không đủ nguyên liệu yêu cầu', ('Bạn cần có x%s %s để tiến hành chế tạo x%s %s'):format(k.Count*count, GetItemName(k.Item), count, GetItemName(data.item)))
            end
        end
    end

    local res = lib.callback.await('Crafting:callback:CheckInventory', source, data.item, count)
    if not res then
        MenuStatus = false
        return Notify(6000, 'error', 'Túi đồ đã đầy', ('Bạn không chế chứa thêm x%s %s vì túi đồ của bạn đã đầy.'):format(count, GetItemName(data.item)))
    end

    SetEntityCoords(PlayerPedId(), 1070.849, -2006.293, 31.083)
    SetEntityHeading(PlayerPedId(), 323.322)

    if lib.progressBar({
        duration = Config.Level[GetPlayerLevel()].CraftDurrantion or Config.Level[1].CraftDurrantion,
        label = 'Đang tiến hành chế tạo...',
        useWhileDead = false,
        canCancel = false,
        disable = {
            car = true,
            move = true,
            combat = true,
        },
        anim = {
            dict = 'mini@repair',
            clip = 'fixing_a_ped'
        },
    }) then
        local success = exports['rm_minigames']:typingGame("normal", 20)

        local response = lib.callback.await('Crafting:callback:StartCrafting', source, data.item, count, results, success)
        if response then
            Notify(6000, response.type, response.title, response.content)
        else
            Notify(6000, 'error', 'Đã có lỗi xảy ra...')
        end
        MenuStatus = false
    else
        MenuStatus = false
    end

    MenuStatus = false
    cb('ok')
end)

RegisterNUICallback('select-menu', function(data, cb)
    SendNUIMessage({
		clear = true,
	})
    CraftingMenu('Craft', data.type)
    cb('ok')
end)

RegisterNUICallback('exit-from-menu', function(data, cb)
    MenuStatus = false
	SendNUIMessage({
		display = false,
	})
	SetNuiFocus(false, false)
    MenuStatus = false
    cb('ok')
end)
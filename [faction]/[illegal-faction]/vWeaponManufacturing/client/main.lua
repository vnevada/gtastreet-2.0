local vlib      = exports.core_function
local playerId  = GetPlayerServerId(PlayerId())

function SelectMenu(type)
    SendNUIMessage({
        display = true,
        type    = type,
        nav     = true,
    })

    for i, v in pairs(Config.CraftItem[type:gsub('Craft', '')]) do
        local required = ''
        for mats, data in pairs(v.Materials) do
            required = ('%sx%s %s<br>'):format(required, data.Count, data.Label)
        end
        SendNUIMessage({
            display = true,
            type    = type,
            nav     = false,

            name    = v.Label,
            required = required:sub(0, string.len(required)-2),
            skill   = v.Skill,
            item    = i,
            price   = v.Price,
        })
    end
    SetNuiFocus(true, true)
end

RegisterNUICallback('close-menu', function(data, cb)
    SendNUIMessage({ display = false })
    SetNuiFocus(false, false)
    cb('ok')
end)

RegisterNUICallback('selected-item', function(data, cb)
    local fCraftType = data.type:gsub('Craft', '')
    for item, v in pairs(Config.CraftItem[fCraftType]) do
        if item == data.item then

            local response = lib.callback.await('WeaponManu:callback:GetPlayerSkill', source)
            if response[1].WeaponCraft < v.Skill then
                return Notify(6000, 'error', 'Không đủ kỹ năng chế tạo', ('Bạn cần đạt %s Factory Point hoặc cao hơn để chế tạo vật phẩm này, hãy kiểm tra qua /my wpfactory.'):format(v.Skill))
            end

            if Config.Factory.Limit then
                for CraftType, _ in pairs(Config.Factory.Include) do
                    if fCraftType == CraftType then
                        local res = lib.callback.await('WeaponManu:callback:GetCountFromFactory', source, GetInFactory(), CraftType)
                        if not res then
                            return Notify(6000, 'error', 'Factory không thể sử dụng', 'Hiện tại Factory này không thể sử dụng vì vượt quá số lần chế tạo vũ khí.')
                        end
                    end
                end
            end
            if v.Enable then
                for mats, cData in pairs(v.Materials) do
                    if not CheckItemFromCount(mats, cData.Count) then
                        return Notify(6000, 'error', 'Thiếu vật phẩm chế tạo', ('Hiện tại bạn đang thiếu %s (%s) để tiến hành chế tạo.'):format(cData.Label, mats))
                    end
                end
                if not CheckItemFromCount('money', v.Price) then
                    return Notify(6000, 'error', 'Không đủ tiền tra phí', ('Bạn không đủ $%s để trả cho phí chế tạo tại Factory.'):format(v.Price))
                end
                TriggerNetEvent('WeaponManu:server:RemoveItem', 'money', v.Price)

                for mats, cData in pairs(v.Materials) do
                    TriggerNetEvent('WeaponManu:server:RemoveItem', mats, cData.Count)
                end
                SendNUIMessage({ display = false })
                SetNuiFocus(false, false)

                if fCraftType == 'Weapons' then
                    if lib.progressBar({
                        duration = Config.CraftItem[fCraftType][data.item].Duration,
                        label = 'Chuẩn bị tiến hành chế tạo ...',
                        useWhileDead = false,
                        canCancel = true,
                        disable = {
                            car = true,
                        },
                        anim = {
                            dict = 'mini@repair',
                            clip = 'fixing_a_ped'
                        },
                    }) then
                        ExecuteCommand('e mechanic1')
                        lib.callback.await('WeaponManu:callback:UpdateFactoryData', source, GetInFactory(), 'Weapons', 1)
                        StartWeaponCraft(data.item)
                    end
                elseif fCraftType == 'Frame' or fCraftType == 'Ammo' then
                    if lib.progressBar({
                        duration = v.Duration,
                        label = ('Đang chế tạo %s ...'):format(v.Label),
                        useWhileDead = false,
                        canCancel = true,
                        disable = {
                            car = true,
                        },
                        anim = {
                            dict = 'mini@repair',
                            clip = 'fixing_a_ped'
                        },
                    }) then
                        if fCraftType == 'Frame' then
                            lib.callback.await('WeaponManu:callback:UpdateFactoryData', source, GetInFactory(), 'Frame', 1)
                        end
                        TriggerNetEvent('WeaponManu:server:AddItem', data.item, v.Count, 0)
                        if Config.Logs.Enable then
                            TriggerServerEvent('WeaponManu:server:SendDiscordEmbed', 'count', 'green', ('%s đã chế tạo x1 %s'):format(LocalPlayer.state.playerName, data.item), '')
                        end
                    end
                end
            else
                Notify(6000, 'error', 'Vật phẩm không hợp lệ', ('Vật phậm %s chưa thể chế tạo tại Factory.'):format(data.item))
            end
        end
    end
    cb(true)
end)

CheckItemFromCount = function(item, count)
    if Client.Function.HasResource(Config.Inventory) then
        if Config.Inventory == 'ox_inventory' then
            if exports.ox_inventory:GetItemCount(item) >= count then
                return true
            end
        else
            -- Your code...
        end
    end
end

GetInFactory = function()
    local results = nil
    local pCoords = GetEntityCoords(PlayerPedId())
    for ZoneName, Data in pairs(Config.Manufacturing) do
        for i, v in pairs(Config.Manufacturing) do
            for CraftName, Data in pairs(v.Position) do
                for id, Coords in pairs(Data.Coords) do
                    local fCoords = vec3(Coords.x, Coords.y, Coords.z)
                    if #(pCoords - fCoords) < 15 then
                        results = ZoneName
                    end
                end
            end
        end
    end
    return results
end
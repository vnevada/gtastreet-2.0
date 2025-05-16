local self = GetSelf()

local Timing = 0
local OpenMenu = false

Citizen.CreateThread(function()
    while true do
        local Sleep = 1
        if IsPlayerSmelting() then
            Sleep = 1000

            for i, v in pairs(Config.Smelting) do
                local Coords    = vec3(v.Coords.x, v.Coords.y, v.Coords.z)
                local pCoords   = GetEntityCoords(PlayerPedId())
                local Dist      = #(pCoords - Coords)
    
                if Dist < 10 then
                    if Dist < 2 then
                        if Timing > 0 then
                            Draw3DText(Coords, '~w~Khu vực ~y~lò nung~w~ khoáng sản')
                            Draw3DText(Coords, ('~w~~n~Phải đợi ~o~%s giây~w~ nữa mới có thể thực hiện'):format(Timing))
                        else
                            Draw3DText(Coords, '~w~Khu vực ~y~lò nung~w~ khoáng sản')
                            Draw3DText(Coords, '~w~~n~Bấm phím ~y~[E]~w~ để thực hiện')
                            if IsControlPressed(0, 38) and not OpenMenu then
                                SmeltingMenu()
                            end
                        end
                    else
                        DrawMarker(1, Coords-vector3(0.0,0.0,1.0), 0, 0, 0, 0.0, 0, 0, 1.0, 1.0, 1.0, 255, 210, 64, 100, false, true, 2, false, nil, nil, false)
                    end
                    Sleep = 1
                end
            end
        else
            if Until.Function.HasResource('vCrafting') then
                local Coords    = vec3(Config.CraftCoords.x, Config.CraftCoords.y, Config.CraftCoords.z)
                local pCoords   = GetEntityCoords(PlayerPedId())
                local Dist      = #(pCoords - Coords)

                if Dist < 50 then
                    Sleep = 5000
                    if Dist < 10 then
                        if Dist < 2 then
                            if exports.vCrafting:CheckMenu() then
                                Draw3DText(Coords, '~w~Khu vực ~y~chế tạo~w~ trang sức')
                            else
                                Draw3DText(Coords, '~w~Khu vực ~y~chế tạo~w~ trang sức')
                                Draw3DText(Coords, '~w~~n~Bấm phím ~y~[E]~w~ để thực hiện')
                                if IsControlPressed(0, 38) and not exports.vCrafting:CheckMenu() then
                                    exports.vCrafting:CraftAccessoryMenu('Craft', 'Silver')
                                end
                            end
                        else
                            DrawMarker(1, Coords-vector3(0.0,0.0,1.0), 0, 0, 0, 0.0, 0, 0, 1.0, 1.0, 1.0, 255, 210, 64, 100, false, true, 2, false, nil, nil, false)
                        end
                        Sleep = 1
                    end
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

function SmeltingMenu(type)
    OpenMenu = true
    SendNUIMessage({
        display = true,
        nav     = true,
    })
    local itemNames = {}

    for item, data in pairs(exports.ox_inventory:Items()) do
        itemNames[item] = data.label
    end

    for item, data in pairs(Config.SmeltingItems) do
        local required = ''

        if data then
            for _, v in pairs(data) do
                required = ('%sx%s %s<br>'):format(required, v.Count, itemNames[v.Item])
            end
            SendNUIMessage({
                display = true,
                nav     = false,

                label    = Until.Function.FirstToUpper(item),
                required = required:sub(0, string.len(required)-2),
                item     = item,
                price    = data.Price or 0,
            })
        end
    end
    SetNuiFocus(true, true)
end

RegisterNUICallback('close-menu', function(data, cb)
    SendNUIMessage({ display = false })
    SetNuiFocus(false, false)
    OpenMenu = false
    cb('ok')
end)

RegisterNUICallback('selected-item', function(data, cb)
    
    SendNUIMessage({ display = false })
    SetNuiFocus(false, false)

    local RequiredItem = {}
    local Price = 0
    for item, nData in pairs(Config.SmeltingItems) do
        if data.item == item then
            for _, v in pairs(nData) do
                RequiredItem[v.Item] = v.Count
            end
            Price = data.price or 0
        end
    end

    if lib.progressBar({
        duration = 5000,
        label = 'Đang tiến hành nung',
        useWhileDead = false,
        canCancel = true,
        disable = {
            car = true,
            combat = true,
            move = true,
        },
    }) then
        local response = lib.callback.await('Miner:callback:SmeltingItem', source, data.item, Price, RequiredItem)

        if response.type then
            vlib:Notify(self.id, response.durration, response.type or 'error', response.title or '', response.content or '')
        else
            vlib:Notify(self.id, 6000, 'error', 'Đã có lỗi xảy ra...')
        end
    end
    TriggerEvent('Miner:client:SmeltingCountdown')
    OpenMenu = false
    cb(true)
end)

RegisterNetEvent('Miner:client:SmeltingCountdown', function()
    Timing = 10
    while Timing > 0 do
        local Sleep = 1000
        Timing -= 1
        Wait(Sleep)
    end
end)
local v = exports.core_function
local playerId = GetPlayerServerId(PlayerId())

local NUI = {}

local command = {
    panel   = 'psedit',
    main    = 'pawnshop'
}

local ItemValid = {
    { name = 'Binoculars',  value = 'binoculars',         },
    { name = 'Iron',        value = 'iron',               },
    { name = 'Metal Scrap', value = 'scrapmetal',         },
    { name = 'Steel',       value = 'steel',              },
    { name = 'Aluminum',    value = 'aluminum',           },
    { name = 'Copper',      value = 'copper',             },
    { name = 'Plastic',     value = 'plastic',            },
    { name = 'Rubber',      value = 'rubber',             },
    { name = 'Toolkit',     value = 'toolkit',            },

    { name = 'Large Drill',   value = 'large_drill'       },
    { name = 'Angle Grinder', value = 'angle_grinder'     },

    { name = 'Phone',       value = 'phone',              },
    { name = 'Lockpick',    value = 'lockpick',           },
    { name = 'KNUCKLE',     value = 'WEAPON_KNUCKLE'      },
    { name = 'HAMMER',      value = 'WEAPON_HAMMER'       },
    { name = 'MACHETE',     value = 'WEAPON_MACHETE'      },
    { name = 'BOTTLE',      value = 'WEAPON_BOTTLE'       },
    { name = 'SWITCHBLADE', value = 'WEAPON_SWITCHBLADE'  },
    { name = 'BATTLEAXE',   value = 'WEAPON_BATTLEAXE'    },
    { name = 'BAT',         value = 'WEAPON_BAT'          },
    { name = 'Pickaxe',     value = 'pickaxe'             },

    { name = 'Diamond Chains',  value = 'diamond_chains'  },
    { name = 'Diamond Earring', value = 'diamond_earring' },
    { name = 'Emerald Chains',  value = 'emerald_chains'  },
    { name = 'Emerald Earring', value = 'emerald_earring' },
    { name = 'Gold Chains',     value = 'gold_chains'     },
    { name = 'Gold Earring',    value = 'gold_earring'    },
    { name = 'Gold Ring',       value = 'gold_ring'       },
    { name = 'Ruby Chains',     value = 'ruby_chains'     },
    { name = 'Ruby Ring',       value = 'ruby_ring'       },
    { name = 'Sapphire Chains', value = 'sapphire_chains' },
    { name = 'Silver Chains',   value = 'silver_chains'   },
    { name = 'Silver Earring',  value = 'silver_earring'  },
    { name = 'Silver Ring',     value = 'silver_ring'     },
}

local PawnshopBlip

Citizen.CreateThread(function()
    local response = lib.callback.await('PawnShop:server:GetData')
    for i, data in pairs(response) do
        local coords = json.decode(data.coords)

        PawnshopBlip = AddBlipForCoord(vector3(coords.x, coords.y, coords.z))
        SetBlipSprite(PawnshopBlip, 267)
        SetBlipDisplay(PawnshopBlip, 4)
        SetBlipScale(PawnshopBlip, 0.5)
        SetBlipColour(PawnshopBlip, 0)
        SetBlipAsShortRange(PawnshopBlip, true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString("Pawnshop")
        EndTextCommandSetBlipName(PawnshopBlip)
    end
end)

function GetItemLabel(item)
    local itemNames = {}
 
    for i, data in pairs(exports.ox_inventory:Items()) do
        itemNames[i] = data.label
    end
    return itemNames[item]
end

RegisterCommand(command.panel, function(source, args)
    local option = tostring(args[1]):lower()
    local pshopId = tonumber(args[2])

    if v:GetPlayerAdmin() < 5 then return v:noAccess(5) end

    if option == 'create' then
        local coords = GetEntityCoords(PlayerPedId())
        local data = {
            x = coords.x,
            y = coords.y,
            z = coords.z,
            heading = GetEntityHeading(PlayerPedId())
        }
        lib.callback.await('PawnShop:server:Create', source, data)
        local response = lib.callback.await('PawnShop:server:GetData')
        if response ~= 1 then response = response[#response].id end
        return v:SendClientMessage(playerId, 255, 255, 255, ('~r~[SYSTEM]~w~ Bạn đã tạo ra Pawn Shop (PSID: %s).'):format(response))

    end

    if type(pshopId) ~= 'number' then
        v:SendErrorMessage(playerId, 'Giá trị của Pawn Shop ID phải là ~r~chữ số~w~.')
        return v:SendClientMessage(playerId, 255, 255, 255, '~s~Nếu bạn cần tạo Pawn Shop mới hãy dùng ~r~/psedit create.')
    end

    if option == 'spawn' then
        if GetConvar('fiveguard_enable', 'true') == 'true' then
            exports["fiveguard"]:ExecuteServerEvent("PawnShop:server:Status", 'spawn', pshopId)
        else TriggerServerEvent('PawnShop:server:Status', 'spawn', pshopId)
        end
    elseif option == 'valid' then
        local response = lib.callback.await('PawnShop:server:GetDataFromId', pshopId)
        if not response then return v:SendErrorMessage(playerId, ('Không thể ~r~tìm thấy dữ liệu~w~ Pawn Shop (PSID: %s).'):format(pshopId)) end
        v:SendClientMessage(playerId, 255, 255, 255, ('~r~[SYSTEM]~w~ Hệ thống có thể tìm thấy dữ liệu Pawn Shop (PSID: %s).'):format(pshopId))
    elseif option == 'item' then
        local response = lib.callback.await('PawnShop:server:GetDataFromId', source, pshopId)

        if not response then
            v:SendErrorMessage(playerId, ('Không thể ~r~tìm thấy dữ liệu~w~ Pawn Shop (PSID: %s).'):format(pshopId))
            return v:SendClientMessage(playerId, 255, 255, 255, ('~s~Sử dụng ~r~/%s valid %s~w~ để kiểm tra dữ liệu.'):format(pshopId))
        end

        local alert = lib.alertDialog({
            header = 'Pawnshop Edit Item',
            content = 'Bạn muốn thêm Item hay điều chỉnh Item?',
            centered = true,
            cancel = true,
            labels = {
                confirm = 'Thêm',
                cancel  = 'Điều chỉnh'
            }
        })
        

        if alert == 'confirm' then
            local item = {}
            local itemData = json.decode(response[1].item)
            if not json.encode(itemData) == '[]' then
                for i = 1, #ItemValid do
                    for _, data in pairs(itemData) do
                        if ItemValid[i].value ~= data.name then
                            table.insert(item, { value = ItemValid[i].value, label = ItemValid[i].name })
                        end
                    end
                end
            else
                for i = 1, #ItemValid do
                    table.insert(item, { value = ItemValid[i].value, label = ItemValid[i].name })
                end
            end
            
            local input = lib.inputDialog('Pawn Shop - Add Item', {
                { type = 'select', label = 'Lựa chọn vật phẩm', options = item, required = true },
                { type = 'number', label = 'Số lượng bán', icon = 'hashtag' },
                { type = 'number', label = 'Số tiền bán', icon = 'dollar' },
                { type = 'number', label = 'Số lượng mua', icon = 'hashtag' },
                { type = 'number', label = 'Số tiền mua', icon = 'dollar' },
            })

            if not input or not input[1] then return end

            if GetConvar('fiveguard_enable', 'true') == 'true' then
                exports["fiveguard"]:ExecuteServerEvent("PawnShop:server:AddItem", pshopId, input)
            else TriggerServerEvent("PawnShop:server:AddItem", pshopId, input)
            end
        else
            local item = {}
            local itemData = json.decode(response[1].item)
            if itemData then
                for i, data in pairs(itemData) do
                    table.insert(item, { value = data.name, label = data.name })
                end
            end
            local input = lib.inputDialog('Pawn Shop - Edit Item', {
                { type = 'select', label = 'Lựa chọn vật phẩm', options = item  },
                { type = 'number', label = 'Số lượng bán', icon = 'hashtag' },
                { type = 'number', label = 'Số tiền bán', icon = 'dollar' },
                { type = 'number', label = 'Số lượng mua', icon = 'hashtag' },
                { type = 'number', label = 'Số tiền mua', icon = 'dollar' },
            })
            
            if not input or not input[1] then return end
            if GetConvar('fiveguard_enable', 'true') == 'true' then
                exports["fiveguard"]:ExecuteServerEvent("PawnShop:server:EditItem", pshopId, input)
            else TriggerServerEvent("PawnShop:server:EditItem", pshopId, input)
            end

        end
    end
end)

RegisterCommand(command.main, function(source)
    local response = lib.callback.await('PawnShop:server:GetData')
    for i, data in pairs(response) do
        local playerCoords = GetEntityCoords(PlayerPedId())
        local coords = json.decode(data.coords)
        coords = vector3(coords.x, coords.y, coords.z)

        local dist = #(playerCoords - coords)
        if dist < 5 then
            NUI:Pawnshop('sell', data.id)
            break
        end
    end
end)

local PawnShop = {}

RegisterNetEvent('PawnShop:client:UpdateData', function(data)
    PawnShop = data
end)

function Draw3DText(coords, text)
    SetTextColour(95, 123, 153, 255)
    SetTextScale(0.4, 0.3)
    SetTextFont(8)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(coords.x, coords.y, coords.z+0.4, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

function formatInt(amount)
	local formatted = amount
	while true do  
		formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1,%2')
		if (k==0) then
			break
		end
	end
	return formatted
end

Citizen.CreateThread(function()
    while true do
        Wait(0)
        if json.encode(PawnShop) == '[]' then
            PawnShop = lib.callback.await('PawnShop:server:GetData')
        else
            for i, data in pairs(PawnShop) do
                local playerCoords = GetEntityCoords(PlayerPedId())
                local coords = json.decode(data.coords)
                coords = vector3(coords.x, coords.y, coords.z)

                local dist = #(playerCoords - coords)
                if dist < 5 then
                    Draw3DText(coords, ('~w~Pawn Shop #%s~n~~b~/%s'):format(data.id, command.main))
                    DrawMarker(1, coords-vector3(0.0,0.0,1.0), 0, 0, 0, 0.0, 0, 0, 1.0, 1.0, 1.0, 66, 135, 245, 120, false, true, 2, false, nil, nil, false)
                end
            end
        end
    end
end)

-----------------------------------------------------------------------------
------------------------------------ NUI ------------------------------------
-----------------------------------------------------------------------------

local openMenu = false

function NUI:Pawnshop(type, id)
    local playerId = GetPlayerServerId(PlayerId())
    if LocalPlayer.state.isRansack then return v:SendErrorMessage(playerId, 'Bạn ~r~không thể thực hiện~w~ hành động này khi đang bị lục soát.') end
    local response = lib.callback.await('PawnShop:server:GetData')
    for _, data in pairs(response) do
        if data.id == id then
            SendNUIMessage({
                display = true,
                type   = type,
                reset   = true,
            })
            SetNuiFocus(true, true)
            openMenu = true
        
            local items = json.decode(data.item)
            local count = 0
            if items then
                local createId = 1
                for i = 1, #items do
                    if type == 'sell' then
                        if tonumber(items[i].sell.stock) > 0 and tonumber(items[i].sell.price) > 0 then
                            count = 1
                            if createId == 1 then
                                SendNUIMessage({
                                    display = true,
                                    type   = type,
                                    results = true,
                                    reset = true,
                                    id          = id,
                                    item        = items[i].name,
                                    itemName    = GetItemLabel(items[i].name),
                                    itemPrice   = items[i].sell.price,
                                    itemStock   = items[i].sell.stock,
                                })
                                createId = 2
                            else
                                SendNUIMessage({
                                    display = true,
                                    type   = type,
                                    results = true,
                                    id          = id,
                                    item        = items[i].name,
                                    itemName    = GetItemLabel(items[i].name),
                                    itemPrice   = items[i].sell.price,
                                    itemStock   = items[i].sell.stock,
                                })
                            end
                        end
                    end
                    if type == 'buy' then
                        if tonumber(items[i].buy.stock) > 0 and tonumber(items[i].buy.price) > 0 then
                            count = 1
                            if createId == 1 then
                                SendNUIMessage({
                                    display = true,
                                    type   = type,
                                    results = true,
                                    reset = true,
                                    id          = id,
                                    item        = items[i].name,
                                    itemName    = GetItemLabel(items[i].name),
                                    itemPrice   = items[i].buy.price,
                                    itemStock   = items[i].buy.stock,
                                })
                                createId = 2
                            else
                                SendNUIMessage({
                                    display = true,
                                    type   = type,
                                    results = true,
                                    id          = id,
                                    item        = items[i].name,
                                    itemName    = GetItemLabel(items[i].name),
                                    itemPrice   = items[i].buy.price,
                                    itemStock   = items[i].buy.stock,
                                })
                            end
                        end
                    end
                end
            end
            if not items or count == 0 then
                SendNUIMessage({
                    display = true,
                    id          = id,
                    type   = type,
                    results = false,
                })
            end

            local invOpen = LocalPlayer.state.invOpen
            if invOpen then exports.ox_inventory:closeInventory() end

            break
        end
    end
end

RegisterNUICallback('SelectMenu', function(data, cb)
    SendNUIMessage({
        clear = true
    })
    NUI:Pawnshop(data.type, data.id)
    cb('ok')
end)

RegisterNUICallback('CloseMenu', function(data, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false
    })
    openMenu = false
    cb('ok')
end)

RegisterNUICallback('SellItem', function(data, cb)
    local playerId = GetPlayerServerId(PlayerId())

    local amount = data.amount
    if tonumber(amount) < 1 then return v:SendErrorMessage(playerId, 'Số lượng ~r~phải lớn hơn 1~w~.') end
    if LocalPlayer.state.isRansack then return v:SendErrorMessage(playerId, 'Bạn ~r~không thể thực hiện~w~ hành động này khi đang bị lục soát.') end

    local response = lib.callback.await('PawnShop:server:GetData')
    for _, data2 in pairs(response) do
        if data2.id == data.id then
            local playerCoords = GetEntityCoords(PlayerPedId())
            local coords = json.decode(data2.coords)
            coords = vector3(coords.x, coords.y, coords.z)

            local dist = #(playerCoords - coords)
            if dist < 5 then
                SetNuiFocus(false, false)
                SendNUIMessage({
                    display = false
                })
                openMenu = false
                local items = json.decode(data2.item)
                if items then
                    for i = 1, #items do
                        if items[i].name == data.item then
                            if items[i].sell.stock < amount then return end  -- het stock

                            if exports.ox_inventory:GetItemCount(data.item) < tonumber(amount) then
                                v:SendErrorMessage(playerId, ('Bạn ~r~không có đủ %s %s~w~ để bán.'):format(amount, data.item))
                            else
                                local data = {
                                    id = data.id,
                                    playerId = playerId,
                                    item = data.item,
                                    price = items[i].sell.price,
                                    amount = amount,
                                    type = data.type,
                                }
                                if GetConvar('fiveguard_enable', 'true') == 'true' then
                                    exports["fiveguard"]:ExecuteServerEvent("PawnShop:server:SellItem", data)
                                else TriggerServerEvent("PawnShop:server:SellItem", data)
                                end
                            end
                            break
                        end
                    end
                end
            end
        end
    end
    cb('ok')
end)

RegisterNUICallback('BuyItem', function(data, cb)
    local playerId = GetPlayerServerId(PlayerId())

    local amount = data.amount
    if tonumber(amount) < 1 then return v:SendErrorMessage(playerId, 'Số lượng ~r~phải lớn hơn 1~w~.') end
    if LocalPlayer.state.isRansack then return v:SendErrorMessage(playerId, 'Bạn ~r~không thể thực hiện~w~ hành động này khi đang bị lục soát.') end

    local response = lib.callback.await('PawnShop:server:GetData')
    for _, data2 in pairs(response) do
        if data2.id == data.id then
            local playerCoords = GetEntityCoords(PlayerPedId())
            local coords = json.decode(data2.coords)
            coords = vector3(coords.x, coords.y, coords.z)

            local dist = #(playerCoords - coords)
            if dist < 5 then
                SetNuiFocus(false, false)
                SendNUIMessage({
                    display = false
                })
                openMenu = false
                local items = json.decode(data2.item)
                if items then
                    for i = 1, #items do
                        if items[i].name == data.item then
                            if items[i].buy.stock < amount then return end  -- het stock

                            if exports.ox_inventory:GetItemCount('money') < tonumber(amount * items[i].buy.price) then
                                v:SendErrorMessage(playerId, ('Bạn ~r~không có đủ $%s~w~ để mua vật phẩm này.'):format(formatInt(items[i].buy.price)))
                            else
                                local data = {
                                    id = data.id,
                                    playerId = playerId,
                                    item = data.item,
                                    price = items[i].buy.price,
                                    amount = amount,
                                    type = data.type,
                                }
                                if GetConvar('fiveguard_enable', 'true') == 'true' then
                                    exports["fiveguard"]:ExecuteServerEvent("PawnShop:server:BuyItem", data)
                                else TriggerServerEvent("PawnShop:server:BuyItem", data)
                                end
                            end
                            break
                        end
                    end
                end
            end
        end
    end
    cb('ok')
end)

Citizen.CreateThread(function()
    while true do
        Wait(1000)
        if openMenu then
            local invOpen = LocalPlayer.state.invOpen
            if invOpen then exports.ox_inventory:closeInventory() end
        end
    end
end)
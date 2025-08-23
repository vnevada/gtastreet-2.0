local v = exports.core_function
local Client = {}

local businessId

local ItemPermanent = {
    ['mart'] = {
        ['water']       = {minPrice = 18},
        ['burger']      = {minPrice = 30},

        ['milkbox']     = {minPrice = 18},
        ['hotdog']      = {minPrice = 30},
        ['onigiri']     = {minPrice = 30},
        ['bread']       = {minPrice = 30},
        ['breadmeat']   = {minPrice = 30},
        ['sandwich']    = {minPrice = 30},

        ['rope'] = {minPrice = 20},
        ['spraycan'] = {minPrice = 100},
        ['vrow'] = {minPrice = 10},
        ['casualfishingrod'] = {minPrice = 200},
        ['midfishingrod'] = {minPrice = 310},
        ['topfishingrod'] = {minPrice = 470},
        ['baitlura'] = {minPrice = 10},
        ['phone'] = {minPrice = 500},
        ['bandage'] = {minPrice = 500},
        ['dice'] = {minPrice = 500},
        ['backpack'] = {minPrice = 500},
        ['purple-lean'] = {minPrice = 500},
        ['cigarettes_pack'] = {minPrice = 500},
        ['umbrella'] = {minPrice = 500},
        ['spray_graffiti'] = {minPrice = 500},
        ['tie'] = {minPrice = 500},

    },
    ['electronic'] = {
        ['radio'] = {minPrice = 900},
    },
}

RegisterCommand('bizedit', function()
    local AdminLevel = v:GetPlayerAdmin()
	if v:GetPlayerAdmin() < 5  then return v:noAccess(5) end
    Client.SelectBusiness(AdminLevel)
end)

function Client.SelectBusiness(AdminLevel)
    SetNuiFocus(true, true)
    SendNUIMessage({
        display = true,
        edit    = 'bizSelect',
        reset   = true,
    })

    ESX.TriggerServerCallback('FactionPanel:server:GetFactionType', function(cb)
        for i = 1, #cb do
            local data = cb[i]
            bizData = json.decode(cb[1].data)
            SendNUIMessage({
                display = true,
                edit    = 'bizSelect',
                category    = data.category,
                tag     = data.tag,
                logo    = data.image,
                name    = data.name,
                id      = data.id,
                owner   = bizData[1].owner
            })
        end
    end, 'business')
end

RegisterNUICallback('SelectBusiness', function(data, cb)
    print(data.id)
    Client.EditBusiness(data.id)
    cb('ok')
end)

function Client.EditBusiness(id)
    ESX.TriggerServerCallback('FactionPanel:server:GetFactionFromId', function(cb) 
        bizData = cb
        SendNUIMessage({
            display = true,
            edit    = 'bizEdit',
            type    = 'item',
            reset   = true,
        })
        local items = json.decode(bizData[1].items)
        if #items > 0 then
            for i = 1, #items do
                if i == 1 then
                    SendNUIMessage({
                        display = true,
                        edit    = 'bizEdit',
                        type    = 'item',
                        results = true,
                        reset = true,
                        id          = bizData[1].id,
                        itemName    = items[i].name,
                        itemPrice   = items[i].price,
                        itemStock   = items[i].stock,
                    })
                else
                    SendNUIMessage({
                        display = true,
                        edit    = 'bizEdit',
                        type    = 'item',
                        results = true,
                        id          = bizData[1].id,
                        itemName    = items[i].name,
                        itemPrice   = items[i].price,
                        itemStock   = items[i].stock,
                    })
                end
            end
        else
            SendNUIMessage({
                display = true,
                edit    = 'bizEdit',
                type    = 'item',
                results = false,
            })
        end

    end, id)
    businessId = id
end

function Client.AdvancedEditBusiness(id)
    ESX.TriggerServerCallback('FactionPanel:server:GetFactionFromId', function(cb) 
        bizData = json.decode(cb[1].data)

        local buyPoint
        if bizData[1].buyPoint == 0 then buyPoint = 'Chưa được thiết lập'
        else
            buyPoint = ('%0.4f | %0.4f | %0.4f'):format(bizData[1].buyPoint.x, bizData[1].buyPoint.y, bizData[1].buyPoint.z)
        end

        local orderPoint
        if bizData[1].orderPoint == 0 then orderPoint = 'Chưa được thiết lập'
        else
            orderPoint = ('%0.4f | %0.4f | %0.4f'):format(bizData[1].orderPoint.x, bizData[1].orderPoint.y, bizData[1].orderPoint.z)
        end

        local SafePoint
        if bizData[1].SafePoint == 0 or not bizData[1].SafePoint then SafePoint = 'Chưa được thiết lập'
        else
            SafePoint = 'Đã được thiết lập'
        end

        SendNUIMessage({
            display = true,
            edit    = 'bizEdit',
            type    = 'advanced',

            Owner   = bizData[1].owner or 'Không có',
            BuyPoint = buyPoint,
            OrderPoint = orderPoint,
            SafePoint = SafePoint,
        })

    end, id)
end

RegisterNUICallback('SelectBizMenu', function(data, cb)
    if data.type == 'item' then
        Client.EditBusiness(businessId)
    elseif data.type == 'advanced' then
        Client.AdvancedEditBusiness(businessId)
    end
    cb('ok')
end)

RegisterNUICallback('AddItem', function(data, cb)
    local AdminLevel = v:GetPlayerAdmin()
    ESX.TriggerServerCallback('FactionPanel:server:GetFactionFromId', function(cb)
        bizData = cb

        local itemValid = false
        local itemHad   = false

        for category, itemObject in pairs(ItemPermanent) do
            for name, object in pairs(itemObject) do
                if string.lower(data.itemName) == name then
                    itemValid = true
                    if bizData[1].category ~= category then
                        return print(('Category của bạn là %s, nhưng Category của Items là %s'):format(bizData[1].category, category))
                    end

                    local bizItem = json.decode(bizData[1].items)
                    for i = 1, #bizItem do
                        if bizItem[i].name == data.itemName then
                            itemHad = true
                            print('Vật phẩm này đã được thêm vào danh sach của cửa hàng này.')
                        end
                    end

                    if not itemHad then
                        print(('Đã thêm vật phẩm %s vào cửa hàng.'):format(data.itemName))
                        TriggerServerEvent('BusinessPanel:server:AddItem', data.itemName, businessId)
                        Wait(500)
                        return Client.EditBusiness(businessId)
                    end
                    break
                end
            end
        end

        if not itemValid then
            print(data.itemName + ' không tồn tại trong dữ liệu vật phẩm cố định.')
        end

    end, businessId)
    cb('ok')
end)

RegisterNUICallback('EditItemPrice', function(data, cb)
    ESX.TriggerServerCallback('BusinessPanel:server:EditItemPrice', function(cb)
        if cb then
            Client.EditBusiness(businessId)
        end
    end, data, businessId)
    cb('ok')
end)

RegisterNUICallback('RemoveItem', function(data, cb)
    ESX.TriggerServerCallback('BusinessPanel:server:RemoveItem', function(cb)
        if cb then
            Client.EditBusiness(businessId)
        end
    end, data.itemName, businessId)
    cb('ok')
end)


RegisterNUICallback('RestockItem', function(data, cb)

    local input = lib.inputDialog('Restock Item', {
        {type = 'number', label = 'Số lượng cần Restock', icon = 'hashtag'},
    })
       
    if not input then return end

    ESX.TriggerServerCallback('BusinessPanel:server:RestockItem', function(cb)
        if cb then
            Client.EditBusiness(businessId)
        end
    end, data.itemName, input[1], businessId)
    cb('ok')
end)


RegisterNUICallback('GotoPoint', function(data, cb)
    ESX.TriggerServerCallback('FactionPanel:server:GetFactionFromId', function(cb) 
        bizData = json.decode(cb[1].data)

        if data.type == 'orderPoint' then
            SetEntityCoords(PlayerPedId(), bizData[1].orderPoint.x, bizData[1].orderPoint.y, bizData[1].orderPoint.z)
            print(GetEntityCoords(PlayerPedId()))
        elseif data.type == 'buyPoint' then
            SetEntityCoords(PlayerPedId(), bizData[1].buyPoint.x, bizData[1].buyPoint.y, bizData[1].buyPoint.z)
        elseif data.type == 'SafePoint' then
            print(bizData[1].SafePoint.position.x, bizData[1].SafePoint.position.y, bizData[1].SafePoint.position.z)
            SetEntityCoords(PlayerPedId(), bizData[1].SafePoint.position.x, bizData[1].SafePoint.position.y, bizData[1].SafePoint.position.z)
        end
    end, businessId)
    cb('ok')
end)

RegisterNUICallback('EditBizOwner', function(data, cb)
    ESX.TriggerServerCallback('BusinessPanel:server:EditData', function(cb)
        Client.AdvancedEditBusiness(businessId)
    end, 'owner', data, businessId)
    cb('ok')
end)

RegisterNUICallback('SetBuyPoint', function(data, cb)
    local data = {coords = GetEntityCoords(PlayerPedId())}
    ESX.TriggerServerCallback('BusinessPanel:server:EditData', function(cb)
        Client.AdvancedEditBusiness(businessId)
        TriggerServerEvent('Business:server:UpdateData')
    end, 'buyPoint', data, businessId)
    cb('ok')
end)

RegisterNUICallback('SetOrderPoint', function(data, cb)
    local data = {coords = GetEntityCoords(PlayerPedId())}
    ESX.TriggerServerCallback('BusinessPanel:server:EditData', function(cb)
        Client.AdvancedEditBusiness(businessId)
    end, 'orderPoint', data, businessId)
    cb('ok')
end)

RegisterNUICallback('SetSafePoint', function(data, cb)

    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false
    })

    local model = `prop_ld_int_safe_01`
    local offset = GetEntityCoords(PlayerPedId()) + GetEntityForwardVector(PlayerPedId()) * 3
    lib.requestModel(model)
    local obj = CreateObject(model, offset.x, offset.y, offset.z, false, false, false)
    local data = exports.object_gizmo:useGizmo(obj)
    DeleteObject(obj)

    local alert = lib.alertDialog({
        header = 'Xác nhận thay đổi',
        content = 'Bạn có muốn thay đổi Coords của Safe?',
        centered = true,
        cancel = true,
        labels = {
            confirm = 'Thay đổi',
            cancel  = 'Hủy bỏ'
        }
    })
     
    if alert == 'confirm' then
        ESX.TriggerServerCallback('BusinessPanel:server:EditData', function(cb)
            Client.AdvancedEditBusiness(businessId)
        end, 'SafePoint', data, businessId)
    else
        Client.AdvancedEditBusiness(businessId)
    end
    SetNuiFocus(true, true)
    cb('ok')
end)


local BusinessData = {}
RegisterNetEvent('Business:client:UpdateData', function(data)
    BusinessData = data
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
    AddTextComponentSubstringPlayerName('<font face="Roboto">' .. text .. '</font>')
    SetDrawOrigin(coords.x, coords.y, coords.z+0.4, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

-- ========= Business targets via ox_target (IndicatorDot + SphereZone) =========

-- Mỗi businessId lưu một cặp { dotId = string, zoneId = number }
local businessTargets = {}   -- [businessId] = { dotId=..., zoneId=... }

local function promptByCategory(name, category)
    if category == 'clothing'   then return ('%s\nBấm để mua quần áo'):format(name) end
    if category == 'barbershop' then return ('%s\nBấm để cắt tóc'):format(name) end
    if category == 'tattooshop' then return ('%s\nBấm để xăm hình'):format(name) end
    if category == 'mart'       then return ('%s\nBấm để mua hàng'):format(name) end
    return ('%s\nBấm để tương tác'):format(name)
end

local function openByCategory(biz)
    local cat = biz.category
    if     cat == 'clothing'   then exports['clothing-store']:OpenClothingStore()
    elseif cat == 'barbershop' then exports['barbershop']:OpenBarbershop()
    elseif cat == 'tattooshop' then exports['tattooshop']:OpenTattooShop()
    elseif cat == 'mart'       then exports['buyPoint']:OpenMartStore(biz.id)
    end
end

local function makeStableId(prefix, v3)
    return (("%s_%.2f_%.2f_%.2f"):format(prefix, v3.x, v3.y, v3.z)):gsub("%-","_")
end

local function removeAllBusinessTargets()
    for bizId, pair in pairs(businessTargets) do
        if pair then
            if pair.dotId  then pcall(function() exports.ox_target:RemoveIndicatorDot(pair.dotId) end) end
            if pair.zoneId then pcall(function() exports.ox_target:removeZone(pair.zoneId) end) end
            businessTargets[bizId] = nil
        end
    end
end

local function ensureBusinessTargets()
    -- Reload nếu chưa có data
    if not BusinessData or json.encode(BusinessData) == '[]' then
        TriggerServerEvent('Business:server:UpdateData', GetPlayerServerId(PlayerId()))
        return
    end

    -- Nếu đang cướp/phá (ransack) thì ẩn toàn bộ
    if LocalPlayer.state.isRansack then
        removeAllBusinessTargets()
        return
    end

    for i = 1, #BusinessData do
        local biz  = BusinessData[i]
        local data = json.decode(biz.data)
        local bp   = data[1] and data[1].buyPoint or 0

        if bp ~= 0 then
            local bizId = biz.id
            if not businessTargets[bizId] then
                local pos    = vector3(bp.x, bp.y, bp.z)
                local prompt = promptByCategory(biz.name or 'Cửa hàng', biz.category)
                local baseId = makeStableId(('biz_%s'):format(bizId), pos)

                -- 1) DOT hiển thị
                pcall(function() exports.ox_target:RemoveIndicatorDot(baseId) end)
                exports.ox_target:AddIndicatorDot(baseId, pos, {
                    distance = 3.0,
                    zOffset  = 0.35, -- thấp hơn 1 chút cho hợp cửa hàng
                })

                -- 2) ZONE target (ẩn sprite vì đã có dot)
                local zoneId = exports.ox_target:addSphereZone({
                    coords      = pos,
                    radius      = 2.5,    -- khoảng cách bấm
                    debug       = false,
                    drawSprite  = false,
                    showRadius  = false,
                    zOffset     = 0.35,
                    options     = {
                        {
                            name     = baseId .. ':open',
                            icon     = 'fa-solid fa-store',
                            label    = prompt,
                            distance = 2.8,
                            onSelect = function()
                                openByCategory(biz)
                            end
                        }
                    }
                })

                businessTargets[bizId] = { dotId = baseId, zoneId = zoneId }
            end
        end
    end
end

-- Luồng chính: đảm bảo targets tồn tại / làm mới dữ liệu
CreateThread(function()
    while true do
        local sleep = 1500
        if ESX.IsPlayerLoaded() then
            ensureBusinessTargets()
            sleep = 5000
        else
            removeAllBusinessTargets()
        end
        Wait(sleep)
    end
end)

-- Dọn dẹp khi resource dừng
AddEventHandler('onResourceStop', function(res)
    if res ~= GetCurrentResourceName() then return end
    removeAllBusinessTargets()
end)


-- Nếu bạn có sự kiện cập nhật BusinessData từ server, rebuild lại anchors:
RegisterNetEvent('Business:client:SetData', function(newData)
    BusinessData = newData
    removeAllBusinessAnchors()
    ensureBusinessAnchors()
end)


local OutfitCoords = {
    {coords = vector3(-1381.745, -626.022, 30.248)},
    {coords = vector3(268.542, -1802.564, 31.057)},
    {coords = vector3(153.042, -3010.563, 7.040)}
}

RegisterCommand('outfit', function(source)
    if exports.core_function:GetPlayerAdmin() > 1 then
        return exports['advanced_outfit']:ShowPlayerOutfit(GetPlayerServerId(PlayerId()), 'current')
    end

    if LocalPlayer.state.factionCategory == 'police' or LocalPlayer.state.factionCategory == 'medic' then
        exports['advanced_outfit']:ShowPlayerOutfit(GetPlayerServerId(PlayerId()), 'current')
    else
        local Outfit = true
        local playerCoords = GetEntityCoords(PlayerPedId())
        for i = 1, #OutfitCoords do
            if #(OutfitCoords[i].coords - playerCoords) < 3 then
                exports['advanced_outfit']:ShowPlayerOutfit(GetPlayerServerId(PlayerId()), 'current')
                Outfit = false
                break
            end
        end
        if Outfit then
            PlayerInteractBusiness('clothing', 'outfit')
        end
    end
end)

RegisterCommand('buyclothes', function()
    PlayerInteractBusiness('clothing')
end)

RegisterCommand('buy', function()
    PlayerInteractBusiness('mart')
end)

RegisterCommand('barbershop', function()
    PlayerInteractBusiness('barbershop')
end)

function PlayerInteractBusiness(type, seconds)
    if json.encode(BusinessData) == '[]' then
        return TriggerServerEvent('Business:server:UpdateData', GetPlayerServerId(PlayerId()))
    end
    for i=1, #BusinessData, 1 do
        local playerPed = PlayerPedId()
        local coords = GetEntityCoords(playerPed)
        
        local data = json.decode(BusinessData[i].data)
        if data[1].buyPoint ~= 0 then
            local BuyCoords = vector3(data[1].buyPoint.x, data[1].buyPoint.y, data[1].buyPoint.z)
            local distance = #(coords - BuyCoords)
            if distance < 50 then
                if distance < 4 then
                    local category = BusinessData[i].category
                    if category == type then
                        if category == 'clothing' then
                            if seconds == 'outfit' then return exports['advanced_outfit']:ShowPlayerOutfit(GetPlayerServerId(PlayerId()), 'current') end
                            return exports['clothing-store']:OpenClothingStore()
                        elseif category == 'barbershop' then
                            return exports['barbershop']:OpenBarbershop()
                        elseif category == 'mart' then
                            return exports.buyPoint:OpenMartStore(BusinessData[i].id)
                        end 
                    end
                end 
            end
        end
    end
end

local BusinessBlip = {}

function FirstToUpper(str)
    return (str:gsub("^%l", string.upper))
end

Citizen.CreateThread(function()
    ESX.TriggerServerCallback('BusinessBlip:server:GetBusiness', function(cb)
        if cb then
            for i = 1, #cb do
                local category = cb[i].category
                if category == 'clothing' or category == 'mart' or category == 'barbershop' or category == 'tattooshop' then
                    
                    local data = json.decode(cb[i].data)
                    local coords = data[1].buyPoint

                    local blipIcon = 1
                    if      category == 'clothing'   then blipIcon = 73
                    elseif  category == 'mart'       then blipIcon = 59
                    elseif  category == 'barbershop' then blipIcon = 71
                    elseif  category == 'tattooshop' then blipIcon = 75
                    end
                    if coords ~= 0 then
                        BusinessBlip[cb[i].id] = AddBlipForCoord(vector3(coords.x, coords.y, coords.z))
                        SetBlipSprite(BusinessBlip[cb[i].id], blipIcon)
                        SetBlipColour(BusinessBlip[cb[i].id], 0)
                        SetBlipScale(BusinessBlip[cb[i].id], 0.8)
                        SetBlipDisplay(BusinessBlip[cb[i].id], 4)
                        SetBlipAsShortRange(BusinessBlip[cb[i].id], true)
                        BeginTextCommandSetBlipName("STRING")
                        AddTextComponentString(FirstToUpper(category))
                        EndTextCommandSetBlipName(BusinessBlip[cb[i].id])
                    end
                end
            end
            
        end
    end)
end)

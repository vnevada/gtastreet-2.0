local v = exports.core_function
local Client = {}
local businessId

local ShowMenu = false

local itemNames = {}
for item, data in pairs(exports.ox_inventory:Items()) do
    itemNames[item] = data.label
end

RegisterCommand('buy', function()
    Client.BuyPoint(businessId)
end)

function OpenMartStore(bizId)
    businessId = bizId
    exports.ox_inventory:closeInventory()
    Client.BuyPoint(businessId) 
end

function Client.BuyPoint(businessId)
    local playerId = GetPlayerServerId(PlayerId())
    if LocalPlayer.state.isRansack then return v:SendErrorMessage(playerId, 'Bạn ~r~không thể thực hiện~w~ hành động này khi đang bị lục soát.') end
    ESX.TriggerServerCallback('FactionPanel:server:GetFactionFromId', function(cb) 
        bizData = cb
        local data = json.decode(bizData[1].data)

        local coords = vector3(data[1].buyPoint.x, data[1].buyPoint.y, data[1].buyPoint.z)
        if #(coords - GetEntityCoords(PlayerPedId())) < 3 then
            SendNUIMessage({
                display = true,
                edit    = 'buyPoint',
                reset   = true,
            })
            ShowMenu = true
            SetNuiFocus(true, true)
            exports.ox_inventory:closeInventory()

            local items = json.decode(bizData[1].items)
            if #items > 0 then
                local createId = 1
                for i = 1, #items do
                    if createId == 1 then
                        if tonumber(items[i].stock) > 0 and tonumber(items[i].price) > 0 then
                            SendNUIMessage({
                                display = true,
                                edit    = 'buyPoint',
                                results = true,
                                reset = true,
                                id          = bizData[1].id,
                                itemName    = items[i].name,
                                itemLabel   = itemNames[items[i].name],
                                itemPrice   = items[i].price,
                                itemStock   = items[i].stock,
                            })
                            createId = 2
                        end
                    else
                        if tonumber(items[i].stock) > 0 and tonumber(items[i].price) > 0 then
                            SendNUIMessage({
                                display = true,
                                edit    = 'buyPoint',
                                results = true,
                                id          = bizData[1].id,
                                itemName    = items[i].name,
                                itemLabel   = itemNames[items[i].name],
                                itemPrice   = items[i].price,
                                itemStock   = items[i].stock,
                            })
                        end
                    end
                end
            else
                SendNUIMessage({
                    display = true,
                    edit    = 'buyPoint',
                    results = false,
                })
            end
        end

    end, businessId)
    businessId = businessId
end

RegisterNUICallback('BuyItem', function(data, cb)
    local amount = data.amount
    if tonumber(amount) < 1 then return v:SendErrorMessage(GetPlayerServerId(PlayerId()), 'Số lượng ~r~phải lớn hơn 1~w~.') end

    ESX.TriggerServerCallback('FactionPanel:server:GetFactionFromId', function(cb) 
        bizData = cb
        SendNUIMessage({
            display = true,
            edit    = 'buyPoint',
            reset   = true,
        })
        local items = json.decode(bizData[1].items)
        if #items > 0 then
            for i = 1, #items do
                if items[i].name == data.item then
                    local data = {
                        item = data.item,
                        price = items[i].price,
                        businessId = businessId,
                        playerId = GetPlayerServerId(PlayerId())
                    }

                    if exports.ox_inventory:GetItemCount('money') < tonumber(data.price)*tonumber(amount) then
                        v:SendErrorMessage(data.playerId, 'Bạn ~r~không đủ tiền~w~ để mua vật phẩm này.')
                    else
                        if data.item == 'backpack' and exports.ox_inventory:GetItemCount('backpack') > 0 then
                            v:SendErrorMessage(data.playerId, 'Bạn ~r~không thể sở hữu nhiều balo~w~ trong Inventory.')
                        else
                            TriggerServerEvent('BuyPoint:server:PlayerBuyItem', data, amount)
                            if GetResourceState('vTutorial'):find("start") ~= nil and not exports.vTutorial:CheckPlayerTask('kd2') then
                                exports.vTutorial:SetPlayerTask('kd2', true)
                                TriggerEvent('vTutorial:client:StartTutorial')
                            end
                        end
                        
                    end
                    break
                end
            end
        end

    end, businessId)
    TriggerScreenblurFadeOut(500)
    Client.BuyPoint(businessId)
    cb('ok')
end)

RegisterNUICallback('CloseMenu', function(data, cb)
    SetNuiFocus(false, false)
    TriggerScreenblurFadeOut(500)
    SendNUIMessage({
        display = false
    })
    ShowMenu = false
    cb('ok')
end)


Citizen.CreateThread(function()
    while true do
        Wait(1000)
        if ShowMenu and LocalPlayer.state.isRansack then
            SetNuiFocus(false, false)
            TriggerScreenblurFadeOut(500)
            SendNUIMessage({
                display = false
            })
            ShowMenu = false
        end
    end
end)
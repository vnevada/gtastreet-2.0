local ox_inventory = exports.ox_inventory

function SelectTrade(entity)

    local player = lib.getClosestPlayer(GetEntityCoords(entity), 5)

    if player then
        return Notify(6000, 'error', 'Không thể giao dịch', 'Bạn chỉ có thể giao dịch với Citizen khi xung quanh bạn không có người chơi khác.')
    end

    EntityFaceEntity(PlayerPedId(), GetEntityCoords(PlayerPedId()), GetEntityCoords(entity))
    EntityFaceEntity(entity, GetEntityCoords(ped), GetEntityCoords(PlayerPedId()))

    TaskLookAtEntity(entity, PlayerPedId(), 5500.0, 2048, 3)
    TaskTurnPedToFaceEntity(entity, PlayerPedId(), 5500)
    TaskStartScenarioInPlace(entity, "WORLD_HUMAN_STAND_IMPATIENT_UPRIGHT", 0, false)
    SetPedKeepTask(entity, false)
    SetEntityAsNoLongerNeeded(entity)

    local NumRand = math.random(100)
    local results

    for i, v in pairs(Config.Rate[ZoneIsHood()].Interact) do
        if v.Chance >= NumRand then
            if v.Status then
                results = i                

                if i == 'Trade' then
                    EntityFaceEntity(PlayerPedId(), GetEntityCoords(PlayerPedId()), GetEntityCoords(entity))
                    EntityFaceEntity(entity, GetEntityCoords(entity), GetEntityCoords(PlayerPedId()))
                    exports['envi-interact']:PedInteraction(entity, {
                        title = 'Show off y\'drug',
                        speech = 'Mày có gì!? Show tao xem thử nào!',
                        menuID = 'DrugSell_SelectDrug',
                        position = 'center',
                        greeting = 'GENERIC_HI',
                        focusCam = false,
                        options = {
                            {
                                key = 'I',
                                label = 'Indoor Weed',
                                reaction = 'GENERIC_SHOCKED_HIGH',
                                selected = function(data) 
                                    exports['envi-interact']:CloseMenu(data.menuID)
                                    StartTrade(entity, 'Indoor Weed', 'indoor_weed')
                                end,
                            },
                            {
                                key = 'K',
                                label = 'OG Kush',
                                reaction = 'GENERIC_SHOCKED_HIGH',
                                selected = function(data)
                                    exports['envi-interact']:CloseMenu(data.menuID)
                                    StartTrade(entity, 'OG Kush', 'weed')
                                end
                            }
                        }
                    })
                    break
                end

                if i == 'Criticize' then
                    StopDeal(entity, true, true)
                    break
                end
            end
        end
    end

    if not results then
        StopDeal(entity, true, true)
    end
end

function CheckItemDura(item)
    local results = true
    for i, v in pairs(exports.ox_inventory:GetPlayerItems()) do
        if v.name == item then
            if v.metadata.durability == 0 then
                results = false
            end
        end
    end
    return results
end


function StartTrade(entity, label, item)

    if ox_inventory:GetItemCount(item) < 1 then
        StopDeal(entity, true, false)
        return Notify(6000, 'error', 'Không có vật phẩm', ('Bạn không có bất kỳ %s nào trong người cả.'):format(label))
    end

    local res = CheckItemDura(item)
    if not res then return Notify(6000, 'error', 'Thao tác không thành công', 'Bạn hãy loại bỏ cần sa hết hạn trước khi giao dịch.') end

    local Zone = IsPlayerInZone()
    if GetZoneLimit(Zone) < 1 then
        StopDeal(entity, false, false)
        return Notify(6000, 'error', 'Không thể giao dịch', 'Khu vực này đã đạt tối đa giao dịch trong thời điểm hiện tại.')
    end

    if LocalPlayer.state.Ransack or LocalPlayer.state.isRansack then
        return Notify(6000, 'error', 'Không thể thực hiện thao tác', 'Bạn không thể thực hiện thao tác này khi đang bị lục soát người.')
    end
    
    ExecuteCommand('ame dang dua thu gi do cho nguoi la mat xem.')
    
    local DealData = {
        Entity = entity,
        Label  = label,
        Item   = item,
    }

    EntityFaceEntity(PlayerPedId(), GetEntityCoords(PlayerPedId()), GetEntityCoords(entity))
    EntityFaceEntity(entity, GetEntityCoords(ped), GetEntityCoords(PlayerPedId()))
    exports['envi-interact']:PedInteraction(entity, {
        title = 'Show off y\'drug',
        speech = Config.Speech['how_much'][math.random(#Config.Speech['how_much'])],
        menuID = 'DrugSell_HowMuch',
        position = 'center',
        greeting = 'GENERIC_HI',
        focusCam = false,
        options = {
            {
                key = 'E',
                label = 'Nhập mức giá',
                reaction = 'GENERIC_SHOCKED_HIGH',
                selected = function(data)
                    exports['envi-interact']:CloseMenu(data.menuID)
                    SendPrice(DealData)
                end,
            },
            {
                key = 'G',
                label = 'Yêu cầu Citizen ra giá',
                reaction = 'GENERIC_SHOCKED_HIGH',
                selected = function(data)
                    exports['envi-interact']:CloseMenu(data.menuID)
                    RequestPrice(DealData)
                end
            }
        }
    })
end

function SendPrice(DealData)
    local input = lib.inputDialog('Nhập mức giá', {
        {type = 'number', label = 'Giá tiền', description = 'Hãy nhập giá tiền muốn bán/1 gram.', icon = 'dollar'},
    })

    if not input then return end

    if type(input[1]) ~= 'number' then
        SendPrice(DealData)
        return Notify(6000, 'error', 'Nhập sai giá trị', 'Giá trị bạn nhập không phải là chữ số, ví dụ: 5000, 200, 8.') 
    end

    if tonumber(input[1]) < Config.Rate[ZoneIsHood()].Cash.Offer then
        local Interact = Config.Rate[ZoneIsHood()]
        local random = math.random(100)
        if random > Interact.Interact.Criticize.Chance and input[1] > Interact.Cash.Max then
            if DealData.Entity then Entity(DealData.Entity).state:set('DrugSelled', true, true) end
            StopDeal(DealData.Entity, true, true)
            return ProxMessage(GetEntityCoords(DealData.Entity), 6, ('Citizen #%s nói: %s'):format(DealData.Entity, Config.Speech['criticize'][math.random(1, #Config.Speech['criticize'])]))

        else
            local Cash = tonumber(input[1])
            local Amount = math.random(Config.Rate[ZoneIsHood()].Amount.Min, Config.Rate[ZoneIsHood()].Amount.Max)
            EntityFaceEntity(PlayerPedId(), GetEntityCoords(PlayerPedId()), GetEntityCoords(DealData.Entity))
            EntityFaceEntity(DealData.Entity, GetEntityCoords(ped), GetEntityCoords(PlayerPedId()))
            exports['envi-interact']:PedInteraction(DealData.Entity, {
                title = ('Đôi phương sẽ mua %s gram %s'):format(Amount, DealData.Label),
                speech = (Config.Speech['need_to_buy'][math.random(1, #Config.Speech['need_to_buy'])]):format(Amount),
                menuID = 'DrugSell_NeedToBuy',
                position = 'center',
                greeting = 'GENERIC_HI',
                focusCam = false,
                options = {
                    {
                        key = 'E',
                        label = 'Chốt deal!',
                        reaction = 'GENERIC_SHOCKED_HIGH',
                        selected = function(data)
                            exports['envi-interact']:CloseMenu(data.menuID)
        
                            local pCoords = GetEntityCoords(PlayerPedId())
                            local cCoords = GetEntityCoords(DealData.Entity)
                            if #(pCoords - cCoords) > 3 or IsEntityDead(DealData.Entity) then
                                StopDeal(DealData.Entity, false, false)
                                return Notify(6000, 'error', 'Giao dịch thất bại', ('Citizen #%s đã chết hoặc ở quá xa bạn.'):format(DealData.Entity))
                            end
                            
                            local Zone = IsPlayerInZone()
                            if GetZoneLimit(Zone) < 1 then
                                StopDeal(DealData.Entity, false, false)
                                return Notify(6000, 'error', 'Không thể giao dịch', 'Khu vực này đã đạt tối đa giao dịch trong thời điểm hiện tại.')
                            end
        
                            local count = ox_inventory:GetItemCount(DealData.Item)
                            if count < Amount then
                                StopDeal(DealData.Entity, false, false)
                                return Notify(6000, 'error', 'Không có đủ số lượng', ('Bạn cần có %s gram %s để tiến hành giao dịch với Citizen %s.'):format(Amount, DealData.Label, DealData.Entity))
                            end
                            
                            if #(pCoords - cCoords) > 3 then
                                StopDeal(DealData.Entity, false, false)
                                return Notify(6000, 'error', 'Giao dịch thất bại', ('Citizen #%s đã chết hoặc ở quá xa bạn.'):format(DealData.Entity))
                            end
        
                            DealData = {
                                entity = DealData.Entity,
                                label  = DealData.Label,
                                item   = DealData.Item,
                                amount = Amount,
                                cash   = Cash,
                                coords = GetEntityCoords(DealData.Entity) or GetEntityCoords(PlayerPedId()),
                                zone   = IsPlayerInZone()
                            }
                            TriggerNetEvent("DrugSell:server:SetServerData", Zone, 'count')
                            
                            TriggerNetEvent('DrugSell:server:CompleteDeal', DealData)
        
                            Notify(6000, 'success', 'Giao dịch thành công',('Bạn đã giao dịch %s %s và nhận được $%s từ Citizen %s.'):format(Amount, DealData.label, tonumber(Cash*Amount), DealData.entity))
        
                            StopDeal(DealData.entity, true, false)
                        end,
                    },
                    {
                        key = 'C',
                        label = 'Hủy giao dịch',
                        reaction = 'GENERIC_SHOCKED_HIGH',
                        selected = function(data)
                            exports['envi-interact']:CloseMenu(data.menuID)
                            StopDeal(DealData.Entity, true, true)
                        end
                    }
                }
            })
        end
    else
        StopDeal(DealData.Entity, true, true)
    end
end

function RequestPrice(DealData)
    local Cash = math.random(Config.Rate[ZoneIsHood()].Cash.Min, Config.Rate[ZoneIsHood()].Cash.Max)
    local Amount = math.random(Config.Rate[ZoneIsHood()].Amount.Min, Config.Rate[ZoneIsHood()].Amount.Max)

    exports['envi-interact']:PedInteraction(DealData.Entity, {
        title = ('Đôi phương sẽ mua %s gram %s'):format(Amount, DealData.Label),
        speech = (Config.Speech['offer_price'][math.random(1, #Config.Speech['offer_price'])]):format(Cash),
        menuID = 'DrugSell_OfferPrice',
        position = 'center',
        greeting = 'GENERIC_HI',
        focusCam = false,
        options = {
            {
                key = 'E',
                label = 'Chốt deal!',
                reaction = 'GENERIC_SHOCKED_HIGH',
                selected = function(data)
                    exports['envi-interact']:CloseMenu(data.menuID)

                    local pCoords = GetEntityCoords(PlayerPedId())
                    local cCoords = GetEntityCoords(DealData.Entity)
                    if #(pCoords - cCoords) > 3 or IsEntityDead(DealData.Entity) then
                        StopDeal(DealData.Entity, false, false)
                        return Notify(6000, 'error', 'Giao dịch thất bại', ('Citizen #%s đã chết hoặc ở quá xa bạn.'):format(DealData.Entity))
                    end
                    
                    local Zone = IsPlayerInZone()
                    if GetZoneLimit(Zone) < 1 then
                        StopDeal(DealData.Entity, false, false)
                        return Notify(6000, 'error', 'Không thể giao dịch', 'Khu vực này đã đạt tối đa giao dịch trong thời điểm hiện tại.')
                    end

                    local count = ox_inventory:GetItemCount(DealData.Item)
                    if count < Amount then
                        StopDeal(DealData.Entity, false, false)
                        return Notify(6000, 'error', 'Không có đủ số lượng', ('Bạn cần có %s gram %s để tiến hành giao dịch với Citizen %s.'):format(Amount, DealData.Label, DealData.Entity))
                    end
                    
                    if #(pCoords - cCoords) > 3 then
                        StopDeal(DealData.Entity, false, false)
                        return Notify(6000, 'error', 'Giao dịch thất bại', ('Citizen #%s đã chết hoặc ở quá xa bạn.'):format(DealData.Entity))
                    end

                    DealData = {
                        entity = DealData.Entity,
                        label  = DealData.Label,
                        item   = DealData.Item,
                        amount = Amount,
                        cash   = Cash,
                        coords = GetEntityCoords(DealData.Entity) or GetEntityCoords(PlayerPedId()),
                        zone   = IsPlayerInZone()
                    }
                    TriggerNetEvent("DrugSell:server:SetServerData", Zone, 'count')

                    TriggerNetEvent('DrugSell:server:CompleteDeal', DealData)

                    Notify(6000, 'success', 'Giao dịch thành công',('Bạn đã giao dịch %s %s và nhận được $%s từ Citizen %s.'):format(Amount, DealData.label, tonumber(Cash*Amount), DealData.entity))

                    StopDeal(DealData.entity, true, false)
                end,
            },
            {
                key = 'C',
                label = 'Hủy giao dịch',
                reaction = 'GENERIC_SHOCKED_HIGH',
                selected = function(data)
                    exports['envi-interact']:CloseMenu(data.menuID)
                    StopDeal(DealData.Entity, true, true)
                end
            }
        }
    })
end
local self = GetSelf()

local PlayerData = {
    Parcel = false,
    ParcelBox = nil,
}

function IsPlayerHaveParcel()
    return PlayerData.Parcel
end

function TakeParcelFromStorage()
    if IsPlayerHaveParcel() then return vlib:Notify(self.id, 6000, 'error', 'Không thể thực hiện hành động', 'Bạn đang cầm 1 bưu kiện trên tay, hãy chất lên phương tiện trước.') end

    ESX.Streaming.RequestAnimDict('anim@heists@box_carry@')
    ClearPedTasksImmediately(PlayerPedId())
    
    RemoveParcelObject('prop_cs_cardbox_01')

    PlayerData.Parcel = true
    PlayerData.ParcelBox = CreateObject(GetHashKey('prop_cs_cardbox_01'), 0, 0, 0, true, true, true)
    AttachEntityToEntity(PlayerData.ParcelBox, PlayerPedId(), GetPedBoneIndex(PlayerPedId(), 57005), 0.05, 0.1, -0.3, 300.0, 250.0, 20.0, true, true, false, true, 1, true)
    TaskPlayAnim(PlayerPedId(), 'anim@heists@box_carry@', "idle", 8.0, 8.0, -1, 50, 0, false, false, false)
end

function ReturnParcelToStorage()
    if not IsPlayerHaveParcel() then return vlib:Notify(self.id, 6000, 'error', 'Không thể thực hiện hành động', 'Bạn cần cầm 1 bưu kiện trên tay, hãy lấy bưu kiện từ kho trước.') end

    ClearPedTasksImmediately(PlayerPedId())
    PlayerData.Parcel = false
    RemoveParcelObject('prop_cs_cardbox_01')
end

function PlaceParcelToVehicle(entity)
    if not IsPlayerHaveParcel() then return vlib:Notify(self.id, 6000, 'error', 'Không thể thực hiện hành động', 'Bạn cần cầm 1 bưu kiện trên tay, hãy lấy bưu kiện từ kho trước.') end

    local vData = Entity(entity).state.GoPostal
    if not vData then
        return vlib:Notify(self.id, 6000, 'error', 'Không thể thực hiện hành động', 'Phương tiện này không phải của công ty Go Postal.')
    end
    if vData.Parcel >= vData.MaxParcel then
        return vlib:Notify(self.id, 6000, 'error', 'Không thể thực hiện hành động', 'Phương tiện này đã chất đủ 10 bưu kiện, hãy lên phương tiện và đi giao...')
    end

    vData.Parcel += 1
    local res = lib.callback.await('GoPostal:callback:SetEntityStateBag', source, GetVehicleNumberPlateText(entity), 'GoPostal', vData)

    if res then
        ClearPedTasksImmediately(PlayerPedId())
        PlayerData.Parcel = false
        RemoveParcelObject('prop_cs_cardbox_01')
    else return
    end
end

function TakeParcelFromVehicle(entity)
    if IsPlayerHaveParcel() then return vlib:Notify(self.id, 6000, 'error', 'Không thể thực hiện hành động', 'Bạn đang cầm 1 bưu kiện trên tay, hãy chất lên phương tiện trước.') end

    local vData = Entity(entity).state.GoPostal
    if not vData then
        return vlib:Notify(self.id, 6000, 'error', 'Không thể thực hiện hành động', 'Phương tiện này không phải của công ty Go Postal.')
    end
    if vData.Parcel < 1 then
        return vlib:Notify(self.id, 6000, 'error', 'Không thể thực hiện hành động', 'Phương tiện này không có bưu kiện nào để có thể lấy.')
    end

    vData.Parcel -= 1
    local res = lib.callback.await('GoPostal:callback:SetEntityStateBag', source, GetVehicleNumberPlateText(entity), 'GoPostal', vData)

    if res then
        ESX.Streaming.RequestAnimDict('anim@heists@box_carry@')
        ClearPedTasksImmediately(PlayerPedId())
        
        RemoveParcelObject('prop_cs_cardbox_01')

        PlayerData.Parcel = true
        PlayerData.ParcelBox = CreateObject(`prop_cs_cardbox_01`, 0, 0, 0, true, true, true)
        AttachEntityToEntity(PlayerData.ParcelBox, PlayerPedId(), GetPedBoneIndex(PlayerPedId(), 57005), 0.05, 0.1, -0.3, 300.0, 250.0, 20.0, true, true, false, true, 1, true)
        TaskPlayAnim(PlayerPedId(), 'anim@heists@box_carry@', "idle", 8.0, 8.0, -1, 50, 0, false, false, false)
    else return
    end
end

function RemoveParcelObject(model)
    for _, v in pairs(GetGamePool("CObject")) do
        if IsEntityAttachedToEntity(PlayerPedId(), v) and GetEntityModel(v) == GetHashKey(model) then
            SetEntityAsMissionEntity(v, true, true)
            DeleteObject(v)
            DeleteEntity(v)
        end
    end
end

function ParcelDelivered(entity, coords)
    if not IsPlayerHaveParcel() then return vlib:Notify(self.id, 6000, 'error', 'Không thể thực hiện hành động', 'Bạn cần cầm 1 bưu kiện trên tay để giao.') end

    local vData = Entity(entity).state.GoPostal

    if Config.DeliveredToEachHouse then
        vData.Delivery = nil
        local res = lib.callback.await('GoPostal:callback:SetEntityStateBag', source, GetVehicleNumberPlateText(entity), 'GoPostal', vData)

        if res then
            vlib:GivePlayerCash(self.id, math.random(Config.Rewards.Cash.Min, Config.Rewards.Cash.Max))

            ClearPedTasksImmediately(PlayerPedId())
            PlayerData.Parcel = false
            RemoveParcelObject('prop_cs_cardbox_01')
        end
    else
        vData = Entity(entity).state.GoPostal
        for i, v in pairs(vData.Task) do
            if v == coords then
                table.remove(vData.Task, i)
            end
        end
        local res = lib.callback.await('GoPostal:callback:SetEntityStateBag', source, GetVehicleNumberPlateText(entity), 'GoPostal', vData)

        if res then
            vlib:GivePlayerCash(self.id, math.random(Config.Rewards.Cash.Min, Config.Rewards.Cash.Max))
            
            ClearPedTasksImmediately(PlayerPedId())
            PlayerData.Parcel = false
            RemoveParcelObject('prop_cs_cardbox_01')
        end
    end
end
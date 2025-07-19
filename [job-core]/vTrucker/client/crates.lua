local playerId = GetPlayerServerId(PlayerId())

local PlayerData = {
    Crates = nil,
    PropCrates = nil,
    Code   = nil,
}

-- RegisterCommand('setbox', function(source)
--     PlayerData.Crates = 'Drink'
--     PlayerData.Code   = Until.Function.RandomString(5)

--     RequestAnimDict('anim@heists@box_carry@')
--     while not HasAnimDictLoaded('anim@heists@box_carry@') do
--         Citizen.Wait(0)
--     end

--     ClearPedSecondaryTask(PlayerPedId())

--     if PlayerData.PropCrates then
--         DeleteEntity(PlayerData.PropCrates)
--         DeleteObject(PlayerData.PropCrates)
--     end

--     PlayerData.PropCrates = CreateObject(GetHashKey('prop_cs_cardbox_01'), 0, 0, 0, true, true, true)
--     AttachEntityToEntity(PlayerData.PropCrates, PlayerPedId(), GetPedBoneIndex(PlayerPedId(), 57005), 0.05, 0.1, -0.3, 300.0, 250.0, 20.0, true, true, false, true, 1, true)
--     TaskPlayAnim(PlayerPedId(), 'anim@heists@box_carry@', "idle", 8.0, 8.0, -1, 50, 0, false, false, false)
-- end)


Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        if PlayerData.Crates then
            Sleep = 100
            if GetVehiclePedIsIn(PlayerPedId(), false) ~= 0 then
                TaskLeaveVehicle(PlayerPedId(), GetVehiclePedIsIn(PlayerPedId(), false), 16)
            end
        end
        Citizen.Wait(Sleep)
    end
end)

function IsPlayerMenuInteract(boolen)
    while exports.vTruckCrates:IsPlayerCrateMenu() do
        if boolen then
            exports.vTruckCrates:CloseMenu()
        end
        Wait(1000)
    end
end

function IsPlayerPickupCrate()
    return PlayerData.Crates
end

function VehicleClosest(coords, dist, data)
    local results
    local vehicles = lib.getNearbyVehicles(coords, dist)
    for i, v in pairs(vehicles) do
        if data.bone then
            local TrunkCoords = GetWorldPositionOfEntityBone(v.vehicle, GetEntityBoneIndexByName(v.vehicle, data.bone))

            if #(coords - TrunkCoords) < data.dist then
                results = true
            end
        else
            results += 1
        end
    end
    return results
end


function BackCrate(data)
    IsPlayerMenuInteract()
    local sCoords = vec3(data.posX, data.posY, data.posZ)

    if VehicleClosest(sCoords, 10, { dist = 6, bone = 'platelight'}) then
        return vlib:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Không thể trả thùng hàng', 'Bạn không thể trả hàng khi có phương tiện ở gần kho hàng này.')
    end

    if not PlayerData.Crates then
        return vlib:Notify(playerId, 6000, 'error', 'Không thể bán thùng hàng', 'Bạn không có thùng hàng nào ở trên tay.')
    end

    local response = lib.callback.await('Trucker:callback:GetDataSupplyFromId', source, data.id)

    while not response do
        response = lib.callback.await('Trucker:callback:GetDataSupplyFromId', source, data.id)
        -- print('Trucker Debug: Get Supply Data (#1) From ID:', data.id)
        Wait(100)
    end

    response = response[1]

    if PlayerData.Crates ~= data.items then
        return vlib:Notify(playerId, 6000, 'error', 'Không thể trả thùng hàng', ('Nơi này chỉ có thùng hàng %s, thùng hàng trên tay bạn là %s.'):format(data.items, PlayerData.Crates))
    end

    local res = lib.callback.await('Trucker:callback:BackCrate', source, response)

    while not res do
        res = lib.callback.await('Trucker:callback:BackCrate', source, response)
        Wait(100)
    end

    IsPlayerMenuInteract(true)

    if res.success then

        local title = ('%s đã trả lại thùng hàng (#%s)'):format(LocalPlayer.state.playerName, PlayerData.Code)
        local content = ('Đã trả lại thùng hàng %s (#%s) và nhận lại $%s.'):format(PlayerData.Crates, PlayerData.Code, Until.Function.FormatNumber(data.price))
        TriggerServerEvent('vTrucker:server:SendDiscordEmbed', 'yellow', title, content)

        if PlayerData.PropCrates then
            DeleteEntity(PlayerData.PropCrates)
            DeleteObject(PlayerData.PropCrates)
        end
        ClearPedSecondaryTask(PlayerPedId())
        PlayerData.Crates = nil
        PlayerData.Code   = nil
        
        exports['vteam_2dtext']:Show2DText('+$'.. math.floor(data.price))
        vlib:GivePlayerCash(playerId, math.floor(data.price))

        LoadData()
        -- RemoveInteract()
        Wait(500)
        exports['vteam_2dtext']:Show2DText(('~r~-1 thung hang %s'):format(data.items))

    else
        if res.type and res.title and res.content then
            vlib:Notify(playerId, 6000, res.type, res.title, res.content)
        end
    end
end

function BuyCrate(data)
    IsPlayerMenuInteract()

    local sCoords = vec3(data.posX, data.posY, data.posZ)
    if VehicleClosest(sCoords, 10, { dist = 6, bone = 'platelight'})  then
        return vlib:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Không thể mua thùng hàng', 'Bạn không thể mua hàng khi có phương tiện ở gần kho hàng này.')
    end

    if PlayerData.Crates then
        return vlib:Notify(playerId, 6000, 'error', 'Không thể mua thùng hàng', 'Bạn đang cầm một thùng hàng trên tay.')
    end

    local response = lib.callback.await('Trucker:callback:GetDataSupplyFromId', source, data.id)

    while not response do
        response = lib.callback.await('Trucker:callback:GetDataSupplyFromId', source, data.id)
        -- print('Trucker Debug: Get Supply Data (#2) From ID:', data.id)
        Wait(100)
    end
    response = response[1]

    if response.stock < 1 then
        if response.stock ~= data.stock then LoadData() end
        return vlib:Notify(playerId, 6000, 'error', 'Không thể mua thùng hàng', 'Nơi này không còn thùng hàng nào để bán cho bạn.')
    end
    
    if vlib:GetPlayerCash(playerId) < response.price then
        return vlib:Notify(playerId, 6000, 'error', 'Không thể mua thùng hàng', ('Bạn không có đủ $%s để mua thùng hàng này.'):format(response.price))
    end

    local res = lib.callback.await('Trucker:callback:BuyCrate', source, response)
    while not res do
        res = lib.callback.await('Trucker:callback:BuyCrate', source, response)
        Wait(100)
    end

    IsPlayerMenuInteract(true)

    if res.success then
        PlayerData.Crates = response.items
        PlayerData.Code   = Until.Function.RandomString(5)

        RequestAnimDict('anim@heists@box_carry@')
        while not HasAnimDictLoaded('anim@heists@box_carry@') do
            Citizen.Wait(0)
        end

        vlib:FinePlayerCash(playerId, response.price)
        exports['vteam_2dtext']:Show2DText('~r~-$'.. math.floor(data.price))

        ClearPedSecondaryTask(PlayerPedId())

        if PlayerData.PropCrates then
            DeleteEntity(PlayerData.PropCrates)
            DeleteObject(PlayerData.PropCrates)
        end

        PlayerData.PropCrates = CreateObject(GetHashKey('prop_cs_cardbox_01'), 0, 0, 0, true, true, true)
        AttachEntityToEntity(PlayerData.PropCrates, PlayerPedId(), GetPedBoneIndex(PlayerPedId(), 57005), 0.05, 0.1, -0.3, 300.0, 250.0, 20.0, true, true, false, true, 1, true)
        TaskPlayAnim(PlayerPedId(), 'anim@heists@box_carry@', "idle", 8.0, 8.0, -1, 50, 0, false, false, false)
        LoadData()
        -- RemoveInteract()

        local title = ('%s đã mua thùng hàng (#%s)'):format(LocalPlayer.state.playerName, PlayerData.Code)
        local content = ('Đã mua thùng hàng %s (#%s) với giá $%s.'):format(PlayerData.Crates, PlayerData.Code, Until.Function.FormatNumber(data.price))
        TriggerServerEvent('vTrucker:server:SendDiscordEmbed', 'green', title, content)
    else
        if res.type and res.title and res.content then
            vlib:Notify(playerId, 6000, res.type, res.title, res.content)
        end
    end

end

function SellCrate(data)
    IsPlayerMenuInteract()
    local oCoords = vec3(data.posX, data.posY, data.posZ)
    if VehicleClosest(oCoords, 10, { dist = 6, bone = 'platelight'})  then
        return vlib:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Không thể bán thùng hàng', 'Bạn không thể bán thùng hàng khi có phương tiện ở gần nơi mua hàng này.')
    end

    if not PlayerData.Crates then
        return vlib:Notify(playerId, 6000, 'error', 'Không thể bán thùng hàng', 'Bạn không có thùng hàng nào ở trên tay.')
    end

    local response = lib.callback.await('Trucker:callback:GetDataOrderFromId', source, data.id)

    while not response do
        response = lib.callback.await('Trucker:callback:GetDataOrderFromId', source, data.id)
        -- print('Trucker Debug: Get Order Data (#1) From ID:', data.id)
        Wait(100)
    end
    response = response[1]

    if PlayerData.Crates ~= data.items then
        return vlib:Notify(playerId, 6000, 'error', 'Không thể bán thùng hàng', ('Nơi này chỉ yêu cầu thùng hàng %s, thùng hàng trên tay bạn là %s.'):format(data.items, PlayerData.Crates))
    end
    
    if response.stock < 1 then
        if response.stock ~= data.stock then LoadData() end
        return vlib:Notify(playerId, 6000, 'error', 'Không thể bán thùng hàng', ('Nơi này không có yêu cầu thêm mặt hàng %s.'):format(data.items))
    end

    local res = lib.callback.await('Trucker:callback:SellCrate', source, response)

    while not res do
        res = lib.callback.await('Trucker:callback:SellCrate', source, response)
        Wait(100)
    end

    IsPlayerMenuInteract(true)

    if res.success then
        local title = ('%s đã bán thùng hàng (#%s)'):format(LocalPlayer.state.playerName, PlayerData.Code)
        local content = ('Đã bán thùng hàng %s (#%s) với giá $%s.'):format(PlayerData.Crates, PlayerData.Code, Until.Function.FormatNumber(data.price))
        TriggerServerEvent('vTrucker:server:SendDiscordEmbed', 'red', title, content)

        if PlayerData.PropCrates then
            DeleteEntity(PlayerData.PropCrates)
            DeleteObject(PlayerData.PropCrates)
        end
        ClearPedSecondaryTask(PlayerPedId())
        PlayerData.Crates = nil
        PlayerData.Code   = nil
        
        vlib:SendClientMessage(playerId, 255, 255, 255, ("~b~TRUCKER~w~: Bạn sẽ phải trả ~r~%s~w~/~g~$%s~w~ cho ~b~Trucking Company~w~."):format('30%', math.floor(response.price)))
        vlib:SendClientMessage(playerId, 255, 255, 255, ("~s~Bạn nhận được ~g~$%s~s~ sau khi bị trừ 30%s từ công ty."):format(math.floor(response.price*0.7), '%'))

        exports['vteam_2dtext']:Show2DText('+$'.. math.floor(data.price*0.7))
        vlib:GivePlayerCash(playerId, math.floor(data.price*0.7))

        TriggerNetEvent('Trucker:server:SetPlayerCrateCount', 1)
        LoadData()
        -- RemoveInteract()
    else
        if res.type and res.title and res.content then
            vlib:Notify(playerId, 6000, res.type, res.title, res.content)
        end
    end
end

function PlaceCrate(entity)
    IsPlayerMenuInteract()

    if not PlayerData.Crates then
        return vlib:Notify(playerId, 6000, 'error', 'Không thể chất thùng hàng', 'Bạn không có thùng hàng nào ở trên tay.')
    end

    local VehicleData = GetVehicleData(entity)
    if VehicleData and VehicleData.Crates then
        if #VehicleData.Crates > GetCountFromModel(entity) then
            return vlib:Notify(playerId, 6000, 'error', 'Không thể chất thùng hàng', 'Phương tiện này đã đạt đến giới hạn tối đa thùng hàng trên xe.')
        end
    end

    local CrateCode   = Until.Function.RandomString(5)

    if VehicleData then
        if VehicleData.Crates then
            table.insert(VehicleData.Crates, {name = PlayerData.Crates, code = PlayerData.Code or CrateCode})
        else

            VehicleData.Crates = { {name = PlayerData.Crates, code = PlayerData.Code or CrateCode} }
        end
    else
        VehicleData = {
            Crates = {
                {name = PlayerData.Crates, code = PlayerData.Code or CrateCode}
            }
        }
    end

    local res = lib.callback.await('Trucker:callback:SetEntityStateBag', source, VehToNet(entity), 'Trucker', VehicleData)
    if res.success == true then
        local title = ('%s đã đặt thùng hàng (#%s) lên xe'):format(LocalPlayer.state.playerName, PlayerData.Code)
        local content = ('Đã đặt thùng hàng %s (#%s) lên phương tiện %s (Plate: %s).'):format(PlayerData.Crates, PlayerData.Code, GetDisplayNameFromVehicleModel(GetEntityModel(entity)), GetVehicleNumberPlateText(entity))
        TriggerServerEvent('vTrucker:server:SendDiscordEmbed', 'yellow', title, content)

        ClearPedSecondaryTask(PlayerPedId())
        if PlayerData.PropCrates then
            DeleteEntity(PlayerData.PropCrates)
            DeleteObject(PlayerData.PropCrates)
        end
        PlayerData.Crates = nil
        PlayerData.Code   = nil
    else
        return vlib:Notify(playerId, 6000, 'error', 'Có lỗi xảy ra...', 'Hệ thống không thể tim thấy Entity, hãy tiếp tục thử lại thao tác.')
    end

end

function TakeCrate(entity, data)
    IsPlayerMenuInteract()

    if PlayerData.Crates then
        return vlib:Notify(playerId, 6000, 'error', 'Không thể lấy thùng hàng', 'Bạn đang cầm một thùng hàng trên tay.')
    end

    local VehicleData = GetVehicleData(entity)

    local CrateValid = false
    for i, v in pairs(VehicleData.Crates) do
        if v.code == data.code then
            table.remove(VehicleData.Crates, i)
            CrateValid = true
        end
    end

    if CrateValid then
        local res = lib.callback.await('Trucker:callback:SetEntityStateBag', source, VehToNet(entity), 'Trucker', VehicleData)
        if res.success == true then
            ClearPedSecondaryTask(PlayerPedId())

            if PlayerData.PropCrates then
                DeleteEntity(PlayerData.PropCrates)
                DeleteObject(PlayerData.PropCrates)
            end

            PlayerData.PropCrates = CreateObject(GetHashKey('prop_cs_cardbox_01'), 0, 0, 0, true, true, true)
            AttachEntityToEntity(PlayerData.PropCrates, PlayerPedId(), GetPedBoneIndex(PlayerPedId(), 57005), 0.05, 0.1, -0.3, 300.0, 250.0, 20.0, true, true, false, true, 1, true)
            TaskPlayAnim(PlayerPedId(), 'anim@heists@box_carry@', "idle", 8.0, 8.0, -1, 50, 0, false, false, false)

            PlayerData.Crates = data.name
            PlayerData.Code   = data.code

            local title = ('%s đã lấy thùng hàng (#%s) khỏi xe'):format(LocalPlayer.state.playerName, PlayerData.Code)
            local content = ('Đã lấy thùng hàng %s (#%s) khỏi phương tiện %s (Plate: %s).'):format(PlayerData.Crates, PlayerData.Code, GetDisplayNameFromVehicleModel(GetEntityModel(entity)), GetVehicleNumberPlateText(entity))
            TriggerServerEvent('vTrucker:server:SendDiscordEmbed', 'yellow', title, content) 
        else
            return vlib:Notify(playerId, 6000, 'error', 'Có lỗi xảy ra...', 'Hệ thống không thể tim thấy Entity, hãy tiếp tục thử lại thao tác.')
        end
    else
        vlib:Notify(playerId, 6000, 'error', 'Không thể lấy thùng hàng', 'Có lỗi xảy ra, Crate không hợp lệ.')
    end
end
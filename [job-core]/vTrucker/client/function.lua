local playerId = GetPlayerServerId(PlayerId())

--- @param hash: Ped Models
--- @param coords: vector4
--- @param isNetwork: boolen
--- @return PedId (and netId if isNetwork == true)

CreateNPC = function(model, coords, isNetwork)
    RequestModel(model)
    while not HasModelLoaded(model) do
        Wait(0)
    end

    RemoveNPC(ped)

    local ped = CreatePed(1, model, coords.x, coords.y, coords.z, coords.w, isNetwork, true)

    while not DoesEntityExist(ped) do
        Wait(5)
    end

    SetPedDefaultComponentVariation(ped)
    SetModelAsNoLongerNeeded(model)

    FreezeEntityPosition(ped, true)
    local Height = coords.z - GetEntityHeightAboveGround(ped)
    SetEntityCoords(ped, coords.x, coords.y, Height + 1.0)
    JobInteraction(ped)
    return ped
end

RemoveNPC = function(entity)
    if DoesEntityExist(entity) then
        if Config.Interaction == 'is_interaction' then
            exports["is_interaction"]:removeLocalEntity(entity, Config.NPC.Interaction)
        end
        DeleteEntity(entity)
    end
end

-- Lưu id anchor theo entity để còn xoá/refresh
local truckerAnchors = {}

-- Gọi khi cần gỡ anchor (khi despawn NPC/prop, stop job, v.v.)
function RemoveTruckerInteraction(entity)
    local id = truckerAnchors[entity]
    if id then
        exports['tom_interaction']:RemoveEAnchor(id)
        truckerAnchors[entity] = nil
    end
end

JobInteraction = function(entity)
    if not DoesEntityExist(entity) then return end

    if Config.Interaction == 'tom_interaction' then
        -- 🔁 Nếu entity đã có anchor, xoá trước để tránh trùng
        if truckerAnchors[entity] then
            exports['tom_interaction']:RemoveEAnchor(truckerAnchors[entity])
            truckerAnchors[entity] = nil
        end

        -- ➕ Tạo anchor bám theo entity (E sẽ bám đúng đầu NPC/prop)
        local id = exports['tom_interaction']:AddEAnchorAtEntity(entity, "Trucker Menu", {
            offset         = vector3(0.0, 0.0, 0.9),  -- E nổi lên 1m
            radius         = 2.0,                     -- bán kính bấm E
            maxVisibleDist = 12.0,                    -- xa hơn thì ẩn E
            requireLos     = false,                    -- chỉ hiện nếu nhìn thấy
            callback       = function()
                -- Người chơi nhấn E gần entity -> mở menu của bạn
                ShowTruckerMenu()
                -- Hoặc nếu muốn mở NUI interaction chung:
                -- exports['tom_interaction']:OpenInteractionMenu()
            end
        })

        truckerAnchors[entity] = id
        return
    end

    -- Fallback: vẫn hỗ trợ lib cũ nếu còn dùng
    if Config.Interaction == 'is_interaction' then
        exports["is_interaction"]:removeLocalEntity(entity, Config.NPC.Interaction)
        exports["is_interaction"]:addInteractionLocalEntity(Config.NPC.Interaction, entity, {
            hideSquare = false,
            checkVisibility = true,
            showInVehicle = false,
            distance = 5.0,
            offset = {
                text = {x = 0.0, y = 0.0, z = 1.0},
                target = {x = 0.0, y = 0.0, z = 0.0}
            },
            bone = nil,
            options = {
                {
                    name = "Trucker_Interact",
                    label = "Trucker Menu",
                    icon = 'fa-regular fa-circle-up',
                    key = "E",
                    duration = 500,
                    onSelect = function()
                        ShowTruckerMenu()
                    end
                },
            }
        })
    end
end


function ShowTruckerMenu()
    local playerJob = Player(playerId).state.mainJob

    exports.job_interact:JobInteract('main', Config.JobName, playerJob ~= Config.JobName, playerJob == Config.JobName, false, false, 'Công việc giao hàng',
    'Công việc cho phép người vận chuyển mua hàng hóa từ Supply Point và bán cho các nơi đang cần hàng hóa hay đang Order\
    <br><br>\
    Công việc có mức thu nhập cao nhưng đổi lại sẽ phải trả thêm thuế trên mỗi thùng hàng bán được.') 
end

AddEventHandler('JobInteract:client:Confirm', function(data)
    if data == Config.JobName then
        local playerId = GetPlayerServerId(PlayerId())

        if exports.ox_inventory:GetItemCount('phone') < 1 then
            return exports['core_function']:SendErrorMessage(playerId, 'Bạn ~r~cần có 1 chiếc điện thoại~w~ để làm công việc này.')
        end
        exports['job_function']:SetPlayerJob(playerId, 'main', Config.JobName)
        TriggerServerEvent('JobInteract:server:SendAmberAlert', 'trucker', 'Trucker Company', 'Bạn đã được nhận vào Trucker Company.')

        exports['core_function']:SendClientMessage(playerId, 255, 255, 255, '~b~TRUCKER:~s~ Hãy thuê hoặc sử dụng phương tiện cá nhân để làm việc.')
        exports['core_function']:SendClientMessage(playerId, 255, 255, 255, '~b~TRUCKER:~s~ Sử dụng lệnh ~b~/startshipment~s~ để bắt đầu công việc.')
        exports['core_function']:SendClientMessage(playerId, 255, 255, 255, '~b~TRUCKER:~s~ Sử dụng lệnh ~b~/shipments~s~ để xem thùng hàng đã bán và phương tiện phù hợp.')
        Wait(100)
    end
end)

AddEventHandler('JobInteract:client:Leave', function(data)
    if data == Config.JobName then
        local playerId = GetPlayerServerId(PlayerId())

        exports['job_function']:SetPlayerJob(playerId, 'main', 'Không có')
        TriggerServerEvent('JobInteract:server:SendAmberAlert', 'trucker', 'Trucker Company', 'Bạn đã nghỉ việc tại Trucker Company.')
    end
end)


function EntityIsTruckVehicle(entity)
    local VehicleData = Entity(entity).state.Trucker
    local results = false
    for vName, vData in pairs(Config.TruckVehicles) do
        if VehicleData then
            if GetEntityModel(entity) == vName and VehicleData.Status then
                results = true
                break
            end
        end
    end
    return results
end

function CheckVehicleFromCount(pCrateCount, Entity)
    local results = false
    for vName, vData in pairs(Config.TruckVehicles) do
        if GetEntityModel(Entity) == vName then
            if pCrateCount >= vData.CrateCount then
                results = true
                break
            end
        end
    end
    return results
end

function GetVehicleMaxCrate(pCrateCount, Entity)
    local results = false
    for vName, vData in pairs(Config.TruckVehicles) do
        if GetEntityModel(Entity) == vName then
            if pCrateCount < vData.MaxCrate then
                results = true
                break
            end
        end
    end
    return results
end

function GetCountFromModel(entity)
    local results = 3
    for vName, vData in pairs(Config.TruckVehicles) do
        if GetEntityModel(entity) == vName then
            results = vData.MaxCrate
            break
        end
    end
    return results
end

function GetVehicleData(entity)
    local VehicleData = Entity(entity).state.Trucker

    if not VehicleData or type(VehicleData) ~= 'table' then
        -- print(('Trucker Debug: Phương tiện (Plate: %s) này không có dữ liệu của Truck Shipment.'):format(GetVehicleNumberPlateText(entity) or 'Unknown'))
    end

    return VehicleData or {}
end

function SelecteRoute()
    SetNuiFocus(true, true)
    -- print("[DEBUG] Routes gửi về UI: " .. json.encode(routes))
    -- Gọi route trước, rồi gọi blip sau
    lib.callback('Trucker:callback:GetAvailableRoutes', false, function(routes)
        -- print("🔁 Nhận route từ server:", json.encode(routes))
        
        -- Gửi dữ liệu route lên UI và mở menu
        SendNUIMessage({
            action = "showShipmentUI",
            data = routes
        })

        -- Tiếp tục gọi blip sau khi UI mở
        lib.callback('vTrucker:getBlipPoints', false, function(blips)
            print("📍 Blip data nhận được:", json.encode(blips))
            SendNUIMessage({
                action = "loadBlips",
                data = blips
            })
        end)
    end)
end

function StartShipment()

    local pCratecount = lib.callback.await('Trucker:callback:GetPlayerCrateCount', source)
    local VehicleEntity = GetVehiclePedIsIn(PlayerPedId())

    if not CheckVehicleFromCount(pCratecount, VehicleEntity) then
        return vlib:Notify(playerId, 6000, 'error', 'Không thể Start Shipment', 'Phương tiện này không phù hợp để sử dụng vận chuyện đối với bạn.')
    end

    local VehicleData = Entity(VehicleEntity).state.Trucker
    if VehicleData then
        if VehicleData.Carrier then
            if VehicleData.Carrier == LocalPlayer.state.playerName then
                if VehicleData.Crates and #VehicleData.Crates > 0 then
                    local alert = lib.alertDialog({
                        header = 'Hủy bỏ chuyến hàng hiện tại',
                        content = ('Bạn đang có %s thùng hàng chưa được giao trên xe này, bạn có muốn hủy bỏ chúng không?'):format(#VehicleData.Crates),
                        centered = true,
                        cancel = true,
                        labels = {
                            confirm = 'Có',
                            cancel = 'Không'
                        }
                    })
                    
                    if alert == 'confirm' then
                        local content = ('%s đã xác nhận sẽ hủy bỏ chuyến hàng và mất đi %s thùng hàng trên xe.'):format(LocalPlayer.state.playerName, #VehicleData.Crates)
                        TriggerServerEvent('AdminLog:server:TruckerLog', 9843248, 'Hủy bỏ chuyến hàng', content)
                    else return
                    end
                else
                    SelecteRoute()
                end
            else
                return vlib:Notify(playerId, 6000, 'error', 'Không thể Start Shipment', 'Phương tiện này đang được sử dụng để vận chuyển hàng hóa, hãy /checkshipments để đánh dấu vị trí bạn muốn vận chuyển hoặc bán hàng.')
            end
        end    
    end


    SelecteRoute()

    -- ShowListSupply()
end

function ShowListSupply()
    local SupplyData = lib.callback.await('Trucker:callback:GetSupplies')

    SendNUIMessage({
        display = true,
        nav     = true,
        check   = false,
        type    = 'supply',
    })
    SetNuiFocus(true, true)

    for _, data in ipairs(SupplyData) do
        local coords = GetEntityCoords(PlayerPedId())
        local OrderCoords = vector3(data.posX, data.posY, data.posZ)
        local distance = #(coords - OrderCoords)
        if data.stock > 0 then
            SendNUIMessage({
                display     = true,
                check       = false,
                nav         = false,
                type        = 'supply',
                id          = data.id,
                name        = ('%s #%s'):format(data.name, data.id),
                item        = data.items,
                stock       = data.stock,
                price       = data.price,
                location    = ('%s (%sm)'):format(data.streetzone, math.floor(distance))
            })
        end
    end
end

function ShowListOrder(items)
    local OrderData = lib.callback.await('Trucker:callback:GetOrders')

    SendNUIMessage({
        display = true,
        nav = true,
        check = false,
        type = 'order',
    })
    SetNuiFocus(true, true)

    for _, data in ipairs(OrderData) do
        local coords = GetEntityCoords(GetPlayerPed(cache.playerId))
        local OrderCoords = vector3(data.posX, data.posY, data.posZ)
        local distance = #(coords - OrderCoords)
        if data.stock > 0 and data.items == items then
            SendNUIMessage({
                display = true,
                nav = false,
                check = false,
                type = 'order',
                id = data.id,
                name        = ('%s #%s'):format(data.name, data.id),
                item        = data.items,
                stock       = data.stock,
                price       = data.price,
                location    = ('%s (%sm)'):format(data.streetzone, math.floor(distance))
            })
        end
    end
end

function SetPlayerSupplyPoint(id)
    local SupplyPos = {x = nil, y = nil, z = nil}

    local VehicleEntity = GetVehiclePedIsIn(PlayerPedId())
    -- local VehicleData = GetVehicleData(VehicleEntity)
    
    local CountWhile = 0
    while not SupplyPos.X or not SupplyPos.Y or not SupplyPos.Z do
        local Sleep = 2000
        local response = lib.callback.await('Trucker:callback:GetDataSupplyFromId', source, id)
        SupplyPos.X = response[1].posX
        SupplyPos.Y = response[1].posY
        SupplyPos.Z = response[1].posZ
        CountWhile += 1
        if CountWhile > 5 then
            return print(('Trucker Debug: Không thể lấy giá trị của Supply Point (%s), hãy báo lại Developer để xử lý vấn đề này.'):format(id))
        end
        if SupplyPos.X and SupplyPos.Y and SupplyPos.Z then Sleep = 0 end
        Wait(Sleep)
    end

    TriggerServerEvent('JobInteract:server:SendAmberAlert', 'trucker', 'Trucker Company', 'Hệ thống đã định vị nơi giao hàng bạn đã lựa chọn.')
    SetBlips('Trucker - Dia diem lay hang', vec3(SupplyPos.X, SupplyPos.Y, SupplyPos.Z))
end

local pickupBlip = nil
local deliveryBlip = nil
RegisterNetEvent("vTrucker:client:StartRoute", function(data)
    local supply = data.supply
    local order = data.order
    print(json.encode(data))

    if pickupBlip then RemoveBlip(pickupBlip) end
    if deliveryBlip then RemoveBlip(deliveryBlip) end

    -- Vẽ blip lấy hàng
    
    pickupBlip = AddBlipForCoord(supply.x, supply.y, supply.z)
    SetBlipSprite(pickupBlip, 478)
    SetBlipColour(pickupBlip, 2) -- xanh lá
    SetBlipScale(pickupBlip, 0.85)
    SetBlipRoute(pickupBlip, true)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString("~g~Diem lay hang: " .. supply.name)
    EndTextCommandSetBlipName(pickupBlip)

    -- Theo dõi đến gần điểm thì tạo blip giao hàng
    CreateThread(function()
        while pickupBlip do
            local Sleep = 1000
            local ped = PlayerPedId()
            local coords = GetEntityCoords(ped)
            local dist = #(coords - vector3(supply.x, supply.y, supply.z))
            if dist < 20.0 then
                RemoveBlip(pickupBlip)
                deliveryBlip = AddBlipForCoord(order.x, order.y, order.z)
                SetBlipSprite(deliveryBlip, 478)
                SetBlipColour(deliveryBlip, 3) -- xanh dương
                SetBlipScale(deliveryBlip, 0.85)
                SetBlipRoute(deliveryBlip, true)
                BeginTextCommandSetBlipName("STRING")
                AddTextComponentString("~b~Diem giao hang: " .. order.name)
                EndTextCommandSetBlipName(deliveryBlip)
                break
            end
            Wait(Sleep)
        end
    end)
end)


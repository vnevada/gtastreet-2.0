local vlib = exports.core_function

local SupplyPoint = {}
local OrderPoint  = {}

local InteractData = {
    Name = nil,
    Coords = nil,
}

function LoadData()
    SupplyPoint = lib.callback.await('Trucker:callback:GetSupplies')
    OrderPoint = lib.callback.await('Trucker:callback:GetOrders')
end

Citizen.CreateThread(function()
    SupplyPoint = lib.callback.await('Trucker:callback:GetSupplies')
    OrderPoint = lib.callback.await('Trucker:callback:GetOrders')
end)

RegisterNetEvent('Trucker:client:UpdateData', function(type)
    if type == 'order' then
        OrderPoint = lib.callback.await('Trucker:callback:GetOrders')
    elseif type == 'supply' then
        SupplyPoint = lib.callback.await('Trucker:callback:GetSupplies')
    end
end)

-- Citizen.CreateThread(function()
--     while true do
--         local Sleep = 10000
--         if SupplyPoint then
--             local pCoords = GetEntityCoords(PlayerPedId())
--             Sleep = 1000
--             for i, data in pairs(SupplyPoint) do
--                 local sCoords = vec3(data.posX, data.posY, data.posZ)
--                 local distance = #(pCoords - sCoords)
--                 if distance < 20 then

--                     if distance < 5 then
--                         if InteractData.Coords and InteractData.Name then
--                             if InteractData.Name ~= data.name then
--                                 InteractData.Name = nil
--                                 InteractData.Coords = nil
--                                 exports["is_interaction"]:removeCoords(InteractData.Coords)
--                             end
--                         end
--                         if not InteractData.Name then
--                             InteractData.Name = data.name
--                             InteractData.Coords = sCoords
--                             exports["is_interaction"]:addInteractionCoords(data.name, sCoords, {
--                                 hideSquare = false,
--                                 checkVisibility = true,
--                                 showInVehicle = false,
--                                 distance = 5.0,
--                                 distanceText = 1.0,
--                                 offset = {
--                                     text = {x = 0.0, y = 0.0, z = 0.5},
--                                     target = {x = 0.0, y = 0.0, z = 0.0}
--                                 },
--                                 options = {
--                                     {
--                                         name = "ViewCrates",
--                                         label = ("Stock: %s - Price: $%s"):format(data.stock, Until.Function.FormatNumber(data.price)),
--                                         icon = "fa-solid fa-cart-shopping",
--                                         key = "E",
--                                         duration = 1000,
--                                         onSelect = function()
--                                         end
--                                     },
--                                     {
--                                         name = "BuyCrates",
--                                         label = ("Mua thùng hàng (%s)"):format(data.items),
--                                         icon = "fa-solid fa-cart-shopping",
--                                         key = "E",
--                                         duration = 1000,
--                                         onSelect = function()
--                                             BuyCrate(data)
--                                         end
--                                     },
--                                     {
--                                         name = "BackCrates",
--                                         label = ("Trả thùng hàng (%s)"):format(data.items),
--                                         icon = "fa-solid fa-rotate-left",
--                                         key = "E",
--                                         duration = 1000,
--                                         onSelect = function()
--                                             BackCrate(data)
--                                         end
--                                     },
--                                 }
--                             })
--                         end
--                     else
--                         RemoveInteract(data.name)
--                     end
--                     DrawMarker(1, sCoords-vector3(0.0,0.0,1.0), 0, 0, 0, 0.0, 0, 0, 1.0, 1.0, 1.0, 66, 135, 245, 120, false, true, 2, false, nil, nil, false)
--                     Sleep = 4
--                 end
--             end
--         end
--         Citizen.Wait(Sleep)
--     end
-- end)

-- Citizen.CreateThread(function()
--     while true do
--         local Sleep = 10000
--         if OrderPoint then
--             local pCoords = GetEntityCoords(PlayerPedId())
--             Sleep = 1000
--             for i, data in pairs(OrderPoint) do
--                 local oCoords = vec3(data.posX, data.posY, data.posZ)
--                 local distance = #(pCoords - oCoords)
--                 if distance < 20 then
--                     if distance < 5 then
--                         if InteractData.Name and InteractData.Coords then
--                             if InteractData.Name ~= data.name then
--                                 InteractData.Name = nil
--                                 InteractData.Coords = nil
--                                 exports["is_interaction"]:removeCoords(InteractData.Coords)
--                             end
--                         end

--                         if not InteractData.Name then
--                             InteractData.Name = data.name
--                             InteractData.Coords = oCoords
--                             exports["is_interaction"]:addInteractionCoords(data.name, oCoords, {
--                                 hideSquare = false,
--                                 checkVisibility = true,
--                                 showInVehicle = false,
--                                 distance = 5.0,
--                                 distanceText = 1.0,
--                                 offset = {
--                                     text = {x = 0.0, y = 0.0, z = 0.5},
--                                     target = {x = 0.0, y = 0.0, z = 0.0}
--                                 },
--                                 options = {
--                                     {
--                                         name = "ViewCrates",
--                                         label = ("Stock: %s - Price: $%s"):format(data.stock, Until.Function.FormatNumber(data.price)),
--                                         icon = "fa-solid fa-hashtag",
--                                         key = "E",
--                                         duration = 60000,
--                                         onSelect = function()
--                                         end
--                                     },
--                                     {
--                                         name = "SellCrates",
--                                         label = ("Bán thùng hàng (%s)"):format(data.items),
--                                         icon = "fa-solid fa-sack-dollar",
--                                         key = "E",
--                                         duration = 1000,
--                                         onSelect = function()
--                                             SellCrate(data)
--                                         end
--                                     },
--                                 }
--                             })
--                         end
--                         Sleep = 5
--                     else
--                         RemoveInteract(data.name)
--                     end
--                 end
--             end
--         end
--         Citizen.Wait(Sleep)
--     end
-- end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        if SupplyPoint then
            local pCoords = GetEntityCoords(PlayerPedId())
            Sleep = 1000
            for i, data in pairs(SupplyPoint) do
                local sCoords = vec3(data.posX, data.posY, data.posZ)
                local distance = #(pCoords - sCoords)
                if distance < 20 and distance > 1.5 then
                    Sleep = 4
                    DrawMarker(21, sCoords-vector3(0.0,0.0,0.4), 0, 0, 0, 0.0, 0, 0, 1.0, 1.0, 1.0, 224, 156, 20, 200, true, true, 2, false, nil, nil, false)
                end
                if distance <= 1.5 then
                    Sleep = 4
                    Client.Function.Draw3DText(('[~b~%s~w~]~n~Stock: ~y~%s~w~ - Price ~g~$%s~w~~n~Bam phim [~b~E~w~] de mua hang'):format(data.items, data.stock, Until.Function.FormatNumber(data.price)), sCoords)
                    Client.Function.Draw3DText(('Bam phim [~y~G~w~] de tra hang'):format(data.items, data.stock, Until.Function.FormatNumber(data.price)), sCoords-vec3(0.0, 0.0, 0.5))

                    if IsControlPressed(0, 38) then
                        BuyCrate(data)
                        Sleep = 1300
                    end
                    if IsControlPressed(0, 47) and not exports.vTruckCrates:IsPlayerCrateMenu() then
                        BackCrate(data)
                        Sleep = 1300
                    end
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        if OrderPoint then
            local pCoords = GetEntityCoords(PlayerPedId())
            Sleep = 1000
            for i, data in pairs(OrderPoint) do
                local oCoords = vec3(data.posX, data.posY, data.posZ)
                local distance = #(pCoords - oCoords)
                if distance < 20 and distance > 2 then
                    Sleep = 5
                    DrawMarker(29, oCoords-vector3(0.0,0.0,0.4), 0, 0, 0, 0.0, 0, 0, 1.0, 1.0, 1.0, 78, 156, 67, 200, true, true, 2, false, nil, nil, false)
                end
                if distance <= 2 then
                    Sleep = 5
                    Client.Function.Draw3DText(('[~b~%s~w~]~n~Stock: ~y~%s~w~ - Price ~g~$%s~w~~n~Bam phim [~b~E~w~] de ban hang'):format(data.items, data.stock, Until.Function.FormatNumber(data.price)), oCoords)
                    if IsControlPressed(0, 38) and not exports.vTruckCrates:IsPlayerCrateMenu() then
                        SellCrate(data)
                        Sleep = 1300
                    end
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

-- function RemoveInteract(name)
--     if name == InteractData.Name then
--         if not InteractData.Name then
--             exports["is_interaction"]:removeCoords(InteractData.Coords)
--             InteractData.Coords = nil
--         else
--             exports["is_interaction"]:removeCoords(InteractData.Coords, InteractData.Name)
--             InteractData.Coords = nil
--             InteractData.Name = nil
--         end
--     else
--         if InteractData.Coords then
--             if not InteractData.Name then
--                 exports["is_interaction"]:removeCoords(InteractData.Coords)
--                 InteractData.Coords = nil
--                 InteractData.Name = nil
--             else
--                 exports["is_interaction"]:removeCoords(InteractData.Coords, InteractData.Name)
--                 InteractData.Coords = nil
--                 InteractData.Name = nil
--             end
--         end
--     end
-- end

-------------------------------- VEHICLE INTERACT --------------------------------

local VehicleInteract = {
    Entity = nil,
    Name   = nil, -- không dùng với ox_target nhưng giữ cho tương thích nơi khác
}

local function RemoveVehicleInteract()
    if VehicleInteract.Entity and DoesEntityExist(VehicleInteract.Entity) then
        -- ox_target remove theo entity local
        exports.ox_target:removeLocalEntity(VehicleInteract.Entity)
    end
    VehicleInteract.Entity = nil
    VehicleInteract.Name   = nil
end

RegisterCommand('truckint', function(source)
    RemoveVehicleInteract()
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000

        if LocalPlayer.state.mainJob == 'Trucker' then
            Sleep = 5000

            local ped = PlayerPedId()
            local pedCoords = GetEntityCoords(ped)
            local entity = lib.getClosestVehicle(pedCoords, 15)

            Sleep = 1000

            -- chỉ giữ target khi là xe tải hợp lệ
            local isValidTruck = entity and DoesEntityExist(entity) and EntityIsTruckVehicle(entity)

            if isValidTruck then
                -- nếu đang trỏ sang 1 entity khác hoặc chưa có -> rebind
                if VehicleInteract.Entity ~= entity then
                    -- gỡ cái cũ trước khi gắn cái mới
                    if VehicleInteract.Entity then
                        RemoveVehicleInteract()
                    end

                    VehicleInteract.Entity = entity
                    VehicleInteract.Name   = ("vehicle_%s"):format(GetVehicleNumberPlateText(entity))

                    exports.ox_target:addLocalEntity(entity, {
                        {
                            -- Kiểm tra thùng hàng
                            name     = "vtruck_check_crates",
                            label    = "Kiểm tra thùng hàng",
                            icon     = "fa-solid fa-box",
                            bones    = { 'platelight' }, -- tương tự vị trí cũ gần biển số sau
                            distance = 2.5,              -- khoảng cách chọn option
                            canInteract = function(ent, distance, coords, name)
                                -- chặn khi đang ngồi trong xe
                                if IsPedInAnyVehicle(ped, false) then return false end
                                -- vẫn chắc chắn là xe tải
                                if not EntityIsTruckVehicle(ent) then return false end
                                -- tái hiện phạm vi hiển thị 6.0m của script cũ (chọn ở 2.5m)
                                local d = #(GetEntityCoords(ped) - GetEntityCoords(ent))
                                return d <= 6.0
                            end,
                            onSelect = function(data)
                                local ent = data.entity or entity
                                if not ent or not DoesEntityExist(ent) then return end

                                local VehicleData = GetVehicleData(ent)

                                local Crates = 0
                                if VehicleData and VehicleData.Crates then
                                    Crates = #VehicleData.Crates
                                end

                                local payload = {
                                    model      = GetDisplayNameFromVehicleModel(GetEntityModel(ent)),
                                    plate      = GetVehicleNumberPlateText(ent),
                                    crates     = (VehicleData and VehicleData.Crates) or {},
                                    crateCount = Crates,
                                    place      = IsPlayerPickupCrate(),
                                    canplace   = GetVehicleMaxCrate(Crates, ent),
                                    entity     = ent,
                                }

                                -- kiểm tra carrier ở gần (<=20m)
                                local results = false
                                local nearby  = lib.getNearbyPlayers(GetEntityCoords(ped), 20, true)
                                if VehicleData and VehicleData.Carrier then
                                    for _, v in pairs(nearby) do
                                        local svId = GetPlayerServerId(v.id)
                                        local pname = Player(svId).state.playerName
                                        if pname == VehicleData.Carrier then
                                            results = true
                                            break
                                        end
                                    end
                                end

                                if results then
                                    exports.vTruckCrates:ShowMenu(payload)
                                else
                                    vlib:Notify(GetPlayerServerId(PlayerId()), 6000, 'error',
                                        'Không thể thực hiện thao tác',
                                        'Carrier (người bắt đầu công việc) của phương tiện này không ở gần phương tiện.')
                                end
                            end
                        }
                    })
                end
            else
                -- không còn xe hợp lệ -> gỡ target nếu đang gắn
                if VehicleInteract.Entity then
                    RemoveVehicleInteract()
                end
            end
        else
            -- không phải job Trucker -> gỡ target nếu còn
            if VehicleInteract.Entity then
                RemoveVehicleInteract()
            end
        end

        Citizen.Wait(Sleep)
    end
end)

AddEventHandler('vTruckCrates:client:TakeCrate', function(data)
    local nData = {name = data.name, code = data.code}
    local vehicles = lib.getNearbyVehicles(GetEntityCoords(PlayerPedId()), 8, true)
    for i, v in pairs(vehicles) do
        if GetVehicleNumberPlateText(v.vehicle) == data.plate then
            TakeCrate(v.vehicle, nData)
        end
    end
end)

AddEventHandler('vTruckCrates:client:PlaceCrate', function(data)
    local vehicles = lib.getNearbyVehicles(GetEntityCoords(PlayerPedId()), 8, true)
    for i, v in pairs(vehicles) do
        if GetVehicleNumberPlateText(v.vehicle) == data.plate then
            PlaceCrate(v.vehicle)
        end
    end
end)
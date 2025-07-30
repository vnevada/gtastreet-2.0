local inv = exports.ox_inventory
local playerId = GetPlayerServerId(PlayerId())
local NPC = nil

Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        local distance = #(GetEntityCoords(PlayerPedId()) - vec3(Config.NPC.Coords.x, Config.NPC.Coords.y, Config.NPC.Coords.z))
        if distance < 50 then
            if not NPC then
                NPC = CreateNPC(Config.NPC.Model, Config.NPC.Coords, false, true)
            else
                distance = #(GetEntityCoords(NPC) - vec3(Config.NPC.Coords.x, Config.NPC.Coords.y, Config.NPC.Coords.z))
                if distance > 5 then
                    NPC = CreateNPC(Config.NPC.Model, Config.NPC.Coords, false, true)
                end
                if IsEntityDead(NPC) then
                    RemoveNPC(NPC, true)
                end
            end
        else
            if NPC then
                RemoveNPC(NPC, true)
            end
        end
        Wait(Sleep)
    end
end)

local MainBlip = nil

Citizen.CreateThread(function()
    MainBlip = AddBlipForCoord(Config.Blips.Coords)
    SetBlipSprite(MainBlip, Config.Blips.Icon)
    SetBlipDisplay(MainBlip, 4)
    SetBlipScale(MainBlip, 0.8)
    SetBlipColour(MainBlip, Config.Blips.Color)
    SetBlipAsShortRange(MainBlip, true)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString(Config.Blips.TextColor .. Config.Blips.Text)
    EndTextCommandSetBlipName(MainBlip)
end)

local PlayerData = {
    Starting    = false,
    Plate       = nil,
    PizzaBox    = false,
    Delivering  = false,
}

-- RegisterCommand('start', function(source)
--     StartJob()

--     -- local pCoords = GetEntityCoords(PlayerPedId())
--     -- while true do
--     --     print(#(pCoords - GetEntityCoords(PlayerPedId())))
--     --     Wait(1000)
--     -- end
--     -- TriggerServerEvent('InteractSound:server:PlayWithinDistance', GetEntityCoords(PlayerPedId()), 20, 'pizza-sound-1', 0.4)
-- end)

function RefreshPizzaBox()
    if inv:GetItemCount(Config.PizzaBox.Item) > 0 then
        ResyncObject()
    else
        RemoveObject()
    end
end

function StartJob()
    local Coords = GenerationSpawnCoords(3)
    if not Coords then
        return vlib:Notify(playerId, 'error', 'Không thể thuê xe', 'Hiện tại khu vực đậu xe đã kín xe, hãy di chuyển chúng hoặc thử lại sau...')
    end

    local Results = nil
    ESX.Game.SpawnVehicle("faggio", vec3(Coords.x, Coords.y, Coords.z), Coords.w , function(vehicle)
        local vPlate = "PIZZA" .. playerId
        SetVehicleNumberPlateText(vehicle, vPlate)
        Results = true
    end)

    print(Results)
    while not Results do Wait(100) end

    local vData = {
        Starter  = LocalPlayer.state.playerName,
    }
    local res = lib.callback.await('PizzaDelivery:callback:SetEntityStateBag', source, tostring("PIZZA" .. playerId), 'PizzaDelivery', vData)

    if res then
        PlayerData.Starting = true
        PlayerData.Plate    = "PIZZA" .. playerId
    else return
    end

    TriggerEvent('VehicleControl:client:AddKey', PlayerData.Plate)

    while PlayerData.Starting do
        local Sleep = 1000
        vehicles = lib.getNearbyVehicles(GetEntityCoords(PlayerPedId()), 100)
        for i, v in pairs(vehicles) do
            Sleep = 5
            if string.match(GetVehicleNumberPlateText(v.vehicle), PlayerData.Plate) then
                local LockStatus = GetVehicleDoorLockStatus(v.vehicle)
                local r, g, b = 31, 161, 48
                if LockStatus == 2 then r, g, b = 186, 47, 32 end
                DrawMarker(0, GetEntityCoords(v.vehicle) + vector3(0.0,0.0,2), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 0.6, 0.6, 0.6, r, g, b, 255, true, false, 2, true, false, false, false)
            end
        end
        Citizen.Wait(Sleep)
    end
end

local DeliveryBlip = nil

local NoticeEntering = 0

AddEventHandler('baseevents:client:enteringVehicle', function(vehicle, seat, vehicleName, netId)
    while NoticeEntering > 0 do
        NoticeEntering -= 1
        if NoticeEntering == 0 then
            vlib:Notify(playerId, 6000, 'hint', 'Bạn muốn vứt hết bánh trên người?', 'Hãy sử dụng lệnh /droppizza để vứt toàn bộ chúng.')
        end
        Wait(1000)
    end

    if inv:GetItemCount(Config.PizzaBox.Item) > 0 then
        SetEntityCoords(PlayerPedId(), GetEntityCoords(PlayerPedId())-vec3(0.0,0.0,1.0))

        if NoticeEntering == 0 then
            NoticeEntering = 6
            vlib:Notify(playerId, 6000, 'hint', 'Hãy bỏ bánh lên xe trước', 'Bạn không thể vừa cầm bánh vừa điều khiển phương tiện.')
        end
        return
    end

end)

AddEventHandler('baseevents:client:enteredVehicle', function(vehicle, seat, vehicleName, netId)
    EnteredVehicle(vehicle)
end)

EnteredVehicle = function(vehicle)
    if PlayerData.Starting then
        if PlayerData.Plate and DoesEntityExist(vehicle) then
            if string.match(GetVehicleNumberPlateText(vehicle) or '', PlayerData.Plate or '') then
                
                if not DeliveryBlip then
                    DeliveryBlip = AddBlipForCoord(Config.Coords.Delivery)
                    SetBlipSprite(DeliveryBlip, 289)
                    SetBlipDisplay(DeliveryBlip, 4)
                    SetBlipScale(DeliveryBlip, 0.6)
                    SetBlipColour(DeliveryBlip, 5)
                    SetBlipAsShortRange(DeliveryBlip, true)
                    BeginTextCommandSetBlipName("STRING")
                    AddTextComponentString('Dia diem lay banh Pizza')
                    EndTextCommandSetBlipName(DeliveryBlip)
                else
                    SetBlipCoords(DeliveryBlip, Config.Coords.Delivery)
                end

                local Notice = 0
                while DeliveryBlip do
                    Sleep = 5000
                    local pCoords = GetEntityCoords(PlayerPedId())

                    if #(pCoords - Config.Coords.Delivery) < 30 then
                        DrawMarker(0, Config.Coords.Delivery, 0.0, 0.0, 0.0, 0, 0.0, 0.0, 0.6, 0.6, 0.6, 186, 47, 32, 255, false, false, 2, true, false, false, false)
                        Sleep = 4
                    end

                    if Notice > 0 then
                        Notice -= 1
                    end
                    if not PlayerData.Delivering then
                        local PizzaCount = lib.callback.await('PizzaDelivery:callback:GetPizzaCountFromInventory', source, "PIZZA"..playerId)
                        if PizzaCount > 0 then
                            TriggerEvent('PizzaDelivery:client:FindHouse')
                            Notice = 6000
                        else
                            if Notice > 0 then Notice -= 1
                            else
                                vlib:Notify(playerId, 6000, 'hint', 'Hãy bỏ bánh vào cốp xe', 'Để tiến hành công việc và đánh dấu vị trí khách hàng, bạn hãy bấm F2 hoặc E và bỏ bánh vào cốp của xe để đánh dấu vị trí.')
                                Notice = 6000
                            end
                        end
                    end

                    Citizen.Wait(Sleep)
                end
            end
        end
    end
end

AddEventHandler('baseevents:client:leftVehicle', function(vehicle, seat, vehicleName, netId)
    LeftVehicle(vehicle)
end)

LeftVehicle = function(vehicle)
    while PlayerData.Starting do
        local Sleep = 1000
        if PlayerData.Plate then
            local vehicles = lib.getNearbyVehicles(GetEntityCoords(PlayerPedId()), 100)
            for i, v in pairs(vehicles) do
                if PlayerData.Plate and DoesEntityExist(vehicle) then
                    if string.match(GetVehicleNumberPlateText(vehicle) or '', PlayerData.Plate or '') then
                        if DeliveryBlip then
                            RemoveBlip(DeliveryBlip)
                            DeliveryBlip = nil
                        end

                        local pCoords   = GetEntityCoords(PlayerPedId())
                        local dist      = #(Config.Coords.Delivery - pCoords)

                        if not DeliveryBlip then
                            if dist > 4 and dist < 30 then
                                Sleep = 4
                                DrawMarker(0, Config.Coords.Delivery, 0.0, 0.0, 0.0, 0, 0.0, 0.0, 0.6, 0.6, 0.6, 31, 161, 48, 255, false, false, 2, true, false, false, false)
                            end
                            if dist <= 3 then
                                Sleep = 4
                                Client.Function.Draw3DText('~y~[E]~s~ de lay banh',Config.Coords.Delivery)
                                if IsControlPressed(0, 38) then
                                    TakePizza()
                                end
                            end
                        end
                    end
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end

TakePizza = function()
    local input = lib.inputDialog(('1 Pizza Box / $%s'):format(Config.PizzaBox.Price), {
        {type = 'number', label = 'Số lượng cần lấy', description = 'Hãy nhập số lượng cần lấy bánh', icon = 'pizza-slice'},
    })
    if not input then return end
    if vlib:GetPlayerCash() < Config.PizzaBox.Price then return vlib:Notify(playerId, 6000, 'error', ('Bạn không có đủ $%s để lấy hàng.'):format(Config.PizzaBox.Price*input[1])) end

    local response = lib.callback.await('PizzaDelivery:callback:AddItem', source, input[1])

    if response then
        if response.type == 'success' then 
            vlib:Notify(playerId, 6000, 'hint', 'Gợi ý tiếp theo...', 'Hãy lên xe Pizza Bike và bỏ hết bánh vào cốp xe để tiếp tục.')
        end
        vlib:Notify(playerId, 6000, response.type, response.title, response.content)
    else
        vlib:Notify(playerId, 6000, 'error', 'Đã có lỗi xảy ra, hãy thử lại...')
    end
end


local GuestOrder = {
    Coords = nil,
    Model  = nil,
    Entity = nil,
    Blip   = nil,
    Sound  = false,

    Price  = 0
}

FindHouse = function()
    if PlayerData.Starting then
        if not PlayerData.Delivering then
            
            GuestOrder.Sound  = false
            PlayerData.Delivering = true
            GuestOrder.Coords = Config.Guest.Coords[math.random(#Config.Guest.Coords)]
            GuestOrder.Model = Config.Guest.Model[math.random(#Config.Guest.Model)]


            while #(GetEntityCoords(PlayerPedId()) - vec3(GuestOrder.Coords.x, GuestOrder.Coords.y, GuestOrder.Coords.z)) < 50 do
                GuestOrder.Coords = Config.Guest.Coords[math.random(#Config.Guest.Coords)]
                Wait(100)
            end

            GuestOrder.Price = #(GetEntityCoords(PlayerPedId()) - vec3(GuestOrder.Coords.x, GuestOrder.Coords.y, GuestOrder.Coords.z)) * Config.PizzaBox.RewardsRate + 3

            RemoveBlip(GuestOrder.Blip)
            GuestOrder.Blip = AddBlipForCoord(vec3(GuestOrder.Coords.x, GuestOrder.Coords.y, GuestOrder.Coords.z))
            SetBlipSprite(GuestOrder.Blip, 280)
            SetBlipDisplay(GuestOrder.Blip, 4)
            SetBlipScale(GuestOrder.Blip, 0.7)
            SetBlipColour(GuestOrder.Blip, 5)
            SetBlipAsShortRange(GuestOrder.Blip, true)
            SetBlipRoute(GuestOrder.Blip, true)
            SetBlipRouteColour(GuestOrder.Blip, 3)
            BeginTextCommandSetBlipName("STRING")
            AddTextComponentString('Dia diem giao Pizza')
            EndTextCommandSetBlipName(GuestOrder.Blip)

            while PlayerData.Delivering do
                local Sleep = 1000
                local distance = #(GetEntityCoords(PlayerPedId()) - vec3(GuestOrder.Coords.x, GuestOrder.Coords.y, GuestOrder.Coords.z))
                if distance < 30 then
                    if not GuestOrder.Entity then
                        GuestOrder.Entity = CreateNPC(GuestOrder.Model, GuestOrder.Coords, true)
                    else
                        distance = #(GetEntityCoords(GuestOrder.Entity) - vec3(GuestOrder.Coords.x, GuestOrder.Coords.y, GuestOrder.Coords.z))
                        if distance > 5 then
                            GuestOrder.Entity = CreateNPC(GuestOrder.Model, GuestOrder.Coords, true)
                        end
                        
                        local pCoords = #(GetEntityCoords(GuestOrder.Entity) - GetEntityCoords(PlayerPedId()))
                        if pCoords < 30 then
                            SetEntityCoords(GuestOrder.Entity, GuestOrder.Coords.x, GuestOrder.Coords.y, GuestOrder.Coords.z)
                            SetEntityHeading(GuestOrder.Entity, GuestOrder.Coords.w or 180)
                            if not IsEntityPlayingAnim(GuestOrder.Entity, "friends@frj@ig_1", "wave_a", 49) then
                                lib.requestAnimDict("friends@frj@ig_1")
                                TaskPlayAnim(GuestOrder.Entity, "friends@frj@ig_1", "wave_a", 5.0, 5.0, -1, 49, -1, 0, 0, 0)
                            end
                            TriggerEvent('PizzaDelivery:client:PlayNPCSound')
                        end
                        if pCoords < 3 then
                            Sleep = 5
                            Client.Function.Draw3DText('~y~[E]~s~ de giao banh', vec3(GuestOrder.Coords.x, GuestOrder.Coords.y, GuestOrder.Coords.z+1))
                            if IsControlPressed(0, 38) then
                                if inv:GetItemCount(Config.PizzaBox.Item) > 0 then
                                    if GetVehiclePlateClosetPlayer("PIZZA" .. playerId, 30) then
                                        RemoveBlip(GuestOrder.Blip)
                                        PizzaDelivered()
                                        break
                                    else
                                        vlib:Notify(playerId, 6000, 'error', 'Phương tiện làm việc không ở gần bạn.')
                                    end
                                else
                                    vlib:Notify(playerId, 6000, 'error', 'Bạn cần cầm 1 Pizza Box trên tay.')
                                    Wait(1000)
                                end
                            end
                        end

                        if IsEntityDead(GuestOrder.Entity) then
                            RemoveNPC(GuestOrder.Entity)

                            PlayerData.Delivering = false

                            GuestOrder.Coords = nil
                            GuestOrder.Model  = nil
                            GuestOrder.Entity = nil
                            RemoveBlip(GuestOrder.Blip)
                            GuestOrder.Blip   = nil
                            GuestOrder.Sound  = false
                            FindHouse()
                        end
                    end
                else
                    if GuestOrder.Entity then
                        RemoveNPC(GuestOrder.Entity)
                    end
                end
                Wait(Sleep)
            end
        end
    end
end

RegisterNetEvent('PizzaDelivery:client:PlayNPCSound', function()
    if not GuestOrder.Sound and GuestOrder.Entity then
        local random = math.random(1, 12)
        vlib:Notify(playerId, 10000, 'hint', 'Gợi ý tiếp theo...', 'Hãy lấy bánh và cầm trên tay để tiến hành giao cho khách hàng.')
        TriggerServerEvent('InteractSound:server:PlayWithinDistance', GetEntityCoords(GuestOrder.Entity), 20, 'pizza-sound-'..random, 0.4)
        GuestOrder.Sound = true
    end
end)

RegisterNetEvent('PizzaDelivery:client:FindHouse', function()
    FindHouse()
end)

PizzaDelivered = function()
    local response = lib.callback.await('PizazDelivery:callback:Delivered', source, GuestOrder.Price)

    if response then
        if response.type == 'error' then return vlib:Notify(playerId, 6000, response.title, response.content or '') end

        RemoveObject()
        ExecuteCommand('ame dua Pizza tren tay cho khach hang.')
        Wait(500)

        local PizzaBox = {
            Model = `prop_pizza_box_02`,
            Dict = 'anim@heists@box_carry@',
            Anim = 'idle',
            Entity = nil,
        }
        local x, y, z = table.unpack(GetOffsetFromEntityInWorldCoords(GuestOrder.Entity, 0.0,3.0,0.5))
        lib.requestModel(PizzaBox.Model, 100)
        PizzaBox.Entity = CreateObjectNoOffset(PizzaBox.Model, x, y, z, true, false)
        AttachEntityToEntity(PizzaBox.Entity, GuestOrder.Entity, GetPedBoneIndex(GuestOrder.Entity, 28422), 0.0100,-0.1000, -0.1590, 20.0000007, 0.0, 0.0, true, true, false, true, 0, true)
        lib.requestAnimDict(PizzaBox.Dict)
        TaskPlayAnim(GuestOrder.Entity, PizzaBox.Dict, PizzaBox.Anim, 5.0, 5.0, -1, 51, 0, 0, 0, 0)
        SetModelAsNoLongerNeeded(PizzaBox.Model)

        while not PizzaBox.Entity do
            x, y, z = table.unpack(GetOffsetFromEntityInWorldCoords(GuestOrder.Entity, 0.0,3.0,0.5))
            lib.requestModel(PizzaBox.Model, 100)
            PizzaBox.Entity = CreateObjectNoOffset(PizzaBox.Model, x, y, z, true, false)
            AttachEntityToEntity(PizzaBox.Entity, GuestOrder.Entity, GetPedBoneIndex(GuestOrder.Entity, 28422), 0.0100,-0.1000, -0.1590, 20.0000007, 0.0, 0.0, true, true, false, true, 0, true)
            lib.requestAnimDict(PizzaBox.Dict)
            TaskPlayAnim(GuestOrder.Entity, PizzaBox.Dict, PizzaBox.Anim, 5.0, 5.0, -1, 51, 0, 0, 0, 0)
            SetModelAsNoLongerNeeded(PizzaBox.Model)
            Wait(100)
        end

        Wait(2000)
        RefreshPizzaBox()
        local Entity = GuestOrder.Entity
        PlayerData.Delivering = false
        GuestOrder.Entity = nil
        RemoveBlip(GuestOrder.Blip)


        Wait(10000)
        if DoesEntityExist(PizzaBox.Entity) then
            DeleteObject(PizzaBox.Entity)
        end
        SetModelAsNoLongerNeeded(PizzaBox.Model)
        PizzaBox.Entity = nil
        RemoveNPC(Entity)
    end
end

RegisterCommand('droppizza', function(source)
    if inv:GetItemCount(Config.PizzaBox.Item) < 1 then
        return vlib:Notify(playerId, 'error', 'Không có bánh Pizza trên người', 'Bạn cần có bánh Pizza trên người để thực hiện lệnh này.')
    end

    local res = lib.callback.await('PizzaDelivery:callback:RemovePlayerPizza', source)

    if res then
        vlib:Notify(playerId, 6000, res.type, res.title, res.content)
    else
        vlib:Notify(playerId, 6000, 'error', 'Đã có lỗi xảy ra, hãy thử lại...')
    end
end)
local self = GetSelf()
local NPC = nil

Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        local distance = #(GetEntityCoords(PlayerPedId()) - vec3(Config.NPC.Coords.x, Config.NPC.Coords.y, Config.NPC.Coords.z))
        if distance < 50 then
            if not NPC then
                NPC = CreateNPC(Config.NPC.Model, Config.NPC.Coords, false)
            else
                distance = #(GetEntityCoords(NPC) - vec3(Config.NPC.Coords.x, Config.NPC.Coords.y, Config.NPC.Coords.z))
                if distance > 5 then
                    NPC = CreateNPC(Config.NPC.Model, Config.NPC.Coords, false)
                end
                if IsEntityDead(NPC) then
                    RemoveNPC(NPC)
                end
            end
        else
            if NPC then
                RemoveNPC(NPC)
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

function GetVehicleNameFromParcel(count)
    local Results = {}
    for i, v in pairs(Config.GoPostalVehicle) do
        if v.ParcelCount <= count or 0 then
            Results = { Model = i, MaxParcel = v.MaxParcel }
        end
    end
    return Results
end

local PlayerData = {
    Starting = false,
    Plate    = nil,
}

function IsPlayerStarting()
    return PlayerData.Starting
end

RegisterCommand('parcel', function(source)
    local response = lib.callback.await('GoPostal:callback:GetPlayerLevel', source)
    vlib:SendClientMessage(self.id, 255, 255, 255, '~y~Các phương tiện hợp lệ~w~:')
    vlib:SendClientMessage(self.id, 255, 255, 255, ('Bạn đã giao ~y~%s~w~ bưu kiện.'):format(response))
    vlib:SendClientMessage(self.id, 255, 255, 255, '1. ~y~Boxville~w~: 0 thùng.')
    vlib:SendClientMessage(self.id, 255, 255, 255, '2. ~y~Pony~w~: 100 thùng.')
end)

function StartJob()
    local Coords = GenerationSpawnCoords(3)
    if not Coords then
        return vlib:Notify(self.id, 'error', 'Không thể thuê xe', 'Hiện tại khu vực đậu xe đã kín xe, hãy di chuyển chúng hoặc thử lại sau...')
    end

    local response = lib.callback.await('GoPostal:callback:GetPlayerLevel', source)
    local VehicleData = GetVehicleNameFromParcel(response)

    local Results = nil
    ESX.Game.SpawnVehicle(VehicleData.Model, vec3(Coords.x, Coords.y, Coords.z), Coords.w , function(vehicle)
        local vPlate = "GP" .. self.id

        if VehicleData.Model == `pony` then
            SetVehicleLivery(vehicle, 1)
            SetVehicleCustomPrimaryColour(vehicle, 19, 52, 79)
            SetVehicleCustomSecondaryColour(vehicle, 232, 244, 255)
        else
            SetVehicleCustomPrimaryColour(vehicle, 232, 244, 255)
            SetVehicleCustomSecondaryColour(vehicle, 19, 52, 79)
        end

        SetVehicleNumberPlateText(vehicle, vPlate)
        Results = true
    end)

    while not Results do Wait(100) end

    local vData = {
        Parcel = 0,
        MaxParcel = VehicleData.MaxParcel,
        Starter = LocalPlayer.state.playerName
    }
    local res = lib.callback.await('GoPostal:callback:SetEntityStateBag', source, tostring("GP" .. self.id), 'GoPostal', vData)
    if res then
        PlayerData.Starting = true
        PlayerData.Plate    = tostring("GP" .. self.id)
    else return
    end

    TriggerEvent('VehicleControl:client:AddKey', tostring("GP" .. self.id))
    TriggerEvent('GoPostal:client:StartVehicleInteraction')
    local VehicleBlip = nil
    while IsPlayerStarting() do
        local Sleep = 1000
        local pCoords = GetEntityCoords(PlayerPedId())
        vehicles = lib.getNearbyVehicles(GetEntityCoords(PlayerPedId()), 100)
        for i, v in pairs(vehicles) do
            Sleep = 5
            
            if Trim(GetVehicleNumberPlateText(v.vehicle)) == PlayerData.Plate then
                local vCoords = v.coords
                local Distance = #(vCoords - pCoords)
                if Distance > 10 then
                    if not VehicleBlip then
                        VehicleBlip = CreateBlip(v.coords, 616, 2, '~g~Dia diem xe Go Postal')
                    end
                    if Distance > 3 then
                        DrawMarker(0, GetEntityCoords(v.vehicle) + vector3(0.0,0.0,3), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 1.0, 1.0, 1.0, 31, 161, 48, 255, true, false, 2, true, false, false, false)                
                    end
                else
                    Sleep = 1000
                    if VehicleBlip then
                        RemoveBlip(VehicleBlip)
                        VehicleBlip = nil
                    end
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end

function UnrentVehicle()
    PlayerData.Starting = false
    PlayerData.Plate = nil
    TriggerNetEvent('GoPostal:server:RemoveVehicle', tostring("GP" .. self.id))
end

function VehicleInteraction()
    print('GoPostal:client:StartVehicleInteraction')
    while IsPlayerStarting() do
        Sleep = 1000
        local entity, coords = lib.getClosestVehicle(GetEntityCoords(PlayerPedId()), 15)
        if entity and Entity(entity).state.GoPostal then
            if GetEntityModel(entity) == `boxville2` or GetEntityModel(entity) == `pony` then 
                local vData = Entity(entity).state.GoPostal
                Sleep = 5
                local tCoords = GetWorldPositionOfEntityBone(entity, GetEntityBoneIndexByName(entity, "platelight"))
                local Distance = #(tCoords - GetEntityCoords(PlayerPedId()))
                if Distance < 2.5 then
                    tCoords = tCoords + vec3(0.0, 0.0, 0.7)
                    if IsPlayerHaveParcel() then
                        Draw3DText(tCoords, '~w~Bấm phim ~y~[E]~w~ để chất bưu phẩm')
                        if IsControlJustReleased(0, 38) then
                            PlaceParcelToVehicle(entity)
                            Wait(1000)
                        end
                    else
                        if vData.Parcel > 0 then
                            Draw3DText(tCoords, '~w~Bấm phim ~y~[G]~w~ lấy bưu phẩm')
                            if IsControlJustReleased(0, 47) then
                                TakeParcelFromVehicle(entity)
                                Wait(1000)
                            end
                        end
                    end
                    Draw3DText(tCoords, ('~n~~w~Bưu phẩm: ~y~%s~w~/~g~%s'):format(vData.Parcel, vData.MaxParcel))

                else
                    DrawMarker(0, tCoords + vector3(0.0,0.0,0.5), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 0.8, 0.8, 0.8, 79, 140, 70, 200, false, true, 2, false, false, false, false)
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end

RegisterNetEvent('GoPostal:client:StartVehicleInteraction', VehicleInteraction)

Citizen.CreateThread(function()
    local ParcelStorageBlip = nil
    while true do
        local Sleep = 10000
        if LocalPlayer.state.sideJob == Config.JobName and IsPlayerStarting() then
            Sleep = 5000
            local pCoords = GetEntityCoords(PlayerPedId())
            local mCoords = vec3(Config.ParcelStorage.Coords.x, Config.ParcelStorage.Coords.y, Config.ParcelStorage.Coords.z)
            local Distance = #(pCoords - mCoords)

            if Distance < 150 then
                Sleep = 5
                if Distance < 2 then
                    if IsPlayerHaveParcel() then
                        Draw3DText(mCoords, '~w~Hãy ~y~đưa bưu phẩm~w~ lên phương tiện')
                        Draw3DText(mCoords, '~n~~w~Hoặc bấm phím ~r~[G]~w~ để trả bưu kiện')
                        if IsControlPressed(0, 47) then
                            ReturnParcelToStorage()
                            Wait(1000)
                        end
                    else
                        Draw3DText(mCoords, '~w~Bấm phím ~y~[E]~w~ để lấy bưu kiện')
                        if IsControlPressed(0, 38) then
                            TakeParcelFromStorage()
                            Wait(1000)
                        end
                    end
                else
                    DrawMarker(0, mCoords, 0.0, 0.0, 0.0, 0, 0.0, 0.0, 1.0, 1.0, 1.0, 238, 198, 78, 255, true, false, 2, true, false, false, false)                
                end
            end
            
            if not ParcelStorageBlip then
                ParcelStorageBlip = CreateBlip(mCoords, Config.ParcelStorage.BlipSprite, 5, '~y~Dia diem lay buu kien')
            end
        else
            if ParcelStorageBlip then
                RemoveBlip(ParcelStorageBlip)
                ParcelStorageBlip = nil
            end
        end
        Citizen.Wait(Sleep)
    end
end)

local DeliveryBlip

local count = 0

function SetPlayerDelivery(entity)
    count += 1
    local vData = Entity(entity).state.GoPostal

    if Config.DeliveredToEachHouse then
        while not vData.Delivery do
            if GetVehiclePedIsIn(PlayerPedId(), false) == 0 then return end
            Wait(1000)
        end
        if not DeliveryBlip then
            DeliveryBlip = CreateBlip(vec3(vData.Delivery.x, vData.Delivery.y, vData.Delivery.z), Config.ParcelStorage.BlipSprite, 1, '~r~Dia diem giao buu kien', true)
        else
            SetBlipCoords(DeliveryBlip, vData.Delivery.x, vData.Delivery.y, vData.Delivery.z)
        end

        local streetName = GetStreetNameFromHashKey(GetStreetNameAtCoord(vData.Delivery.x, vData.Delivery.y, vData.Delivery.z))
        vlib:Notify(self.id, 6000, 'hint', 'Tiến hành giao bưu kiện', ('Hãy giao bưu kiện đến %s.'):format(streetName))


        while vData.Delivery and IsPlayerStarting() do
            local Sleep = 10000

            if GetVehiclePedIsIn(PlayerPedId(), false) == entity or GetVehiclePedIsIn(PlayerPedId(), true) == entity then

                local dCoords = vec3(vData.Delivery.x, vData.Delivery.y, vData.Delivery.z)
                local pCoords = GetEntityCoords(PlayerPedId())
                local Distance = #(dCoords - pCoords)
                
                if Distance < 100 then
                    Sleep = 1000

                    if Distance < 20 then
                        Sleep = 5
                        if Distance < 5 then
                            if IsPlayerHaveParcel() then
                                Draw3DText(dCoords, '~w~Bấm phím ~g~[E]~w~ để giao bưu kiện')
                                if IsControlPressed(0, 38) then
                                    ParcelDelivered(entity)
                                    RemoveBlip(DeliveryBlip)
                                    DeliveryBlip = nil
                                    break
                                end
                            else
                                Draw3DText(dCoords, '~w~Hãy ~y~lấy bưu kiện~w~ & cầm trên tay.')
                            end
                        else
                            DrawMarker(1, dCoords-vec3(0.0, 0.0, 1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 1.0, 1.0, 1.0, 224, 50, 50, 255, true, false, 2, true, false, false, false)                
                        end
                    end
                end
            end
            Citizen.Wait(Sleep)
        end
    else
        while not vData.Task do
            if GetVehiclePedIsIn(PlayerPedId(), false) == 0 then return end
            Wait(1000)
        end

        if not DeliveryBlip or json.encode(DeliveryBlip) == '[]' then
            DeliveryBlip = {}
            for i, v in pairs(vData.Task) do
                DeliveryBlip[i] = CreateBlip(vec3(v.x, v.y, v.z), 1, 1, '~r~Dia diem giao buu kien', true)
            end
        else
            for i, v in pairs(vData.Task) do
                SetBlipCoords(DeliveryBlip[i], v.x, v.y, v.z)
            end
        end

        local Selling = false

        while json.encode(vData.Task) ~= '[]' and IsPlayerStarting() and not Selling do
            local Sleep = 10000
            vData = Entity(entity).state.GoPostal
            if GetVehiclePedIsIn(PlayerPedId(), false) == entity or GetVehiclePedIsIn(PlayerPedId(), true) == entity then
                for i, v in pairs(vData.Task) do
                    local dCoords = vec3(v.x, v.y, v.z)
                    local pCoords = GetEntityCoords(PlayerPedId())
                    local Distance = #(dCoords - pCoords)
                    if Distance < 100 then
                        Sleep = 5
                        if Distance < 50 then
                            if Distance < 3 then
                                if IsPlayerHaveParcel() then
                                    Draw3DText(dCoords, '~w~Bấm phím ~g~[E]~w~ để giao bưu kiện')
                                    if IsControlPressed(0, 38) then
                                        for k, id in pairs(DeliveryBlip) do
                                            local Blip = GetBlipCoords(id)
                                            if Blip == dCoords then
                                                RemoveBlip(DeliveryBlip[k])
                                                DeliveryBlip[k] = nil
                                            end
                                        end
                                        ParcelDelivered(entity, dCoords)
                                        break
                                    end
                                else
                                    Draw3DText(dCoords, '~w~Hãy ~y~lấy bưu kiện~w~ & cầm trên tay.')
                                end
                            else
                                DrawMarker(1, dCoords-vec3(0.0, 0.0, 1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 1.0, 1.0, 1.0, 224, 50, 50, 255, false, false, 2, true, false, false, false)              
                            end
                        end
                    end
                end
            end
            print(count)
            if count > 1 then count = 0 SetPlayerDelivery(entity) return end
            Citizen.Wait(Sleep)
        end
    end
end
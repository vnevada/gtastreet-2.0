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
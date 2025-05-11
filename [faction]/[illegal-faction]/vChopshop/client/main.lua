local inv = exports.ox_inventory
local playerId = GetPlayerServerId(PlayerId())
local NPC = nil

AddEventHandler('onClientResourceStart', function (resourceName)
    if(GetCurrentResourceName() ~= resourceName) then
      return
    end
    if LocalPlayer.state.Chopshop then
        LocalPlayer.state:set('Chopshop', nil, true)
        ClearInvite()
        vlib:Notify(playerId, 15000, 'info', 'Nhiệm vụ đã bị hủy bỏ', 'Admin vừa khởi động lại hệ thống Chopshop, nhiệm vụ của bạn đã bị hủy.')
    end
end)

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

ShowMainMenu = function()
    OpenNUI(true)
end


local Variable = {
    Blip = nil
}

AddEventHandler('baseevents:client:enteredVehicle', function(vehicle, seat, vehicleName, netId)
    if LocalPlayer.state.Chopshop then
        local Data = LocalPlayer.state.Chopshop
        for i, v in pairs(Data.Vehicle) do
            if GetEntityModel(vehicle) == v.Hash then
                EnteredVehicle(vehicle)
            end
        end
    end
end)

local Delivery =  nil

function EnteredVehicle(vehicle)
    local Data = LocalPlayer.state.Chopshop

    if Data.Invite then
        return TriggerNetEvent('Chopshop:server:SetTeamInvite', source, false)
    end

    if not Variable.Blip then
        Variable.Blip = AddBlipForCoord(Data.Delivery)
        SetBlipSprite(Variable.Blip, 38)
        SetBlipDisplay(Variable.Blip, 4)
        SetBlipScale(Variable.Blip, 0.6)
        SetBlipColour(Variable.Blip, 1)
        SetBlipAsShortRange(Variable.Blip, true)
        SetBlipRoute(Variable.Blip, true)
        SetBlipRouteColour(Variable.Blip, 1)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString('~r~Dia diem giao xe')
        EndTextCommandSetBlipName(Variable.Blip)
    else
        SetBlipCoords(Variable.Blip, Data.Delivery)
    end

    while Variable.Blip do
        local Sleep = 5000
        local Coords = Data.Delivery
        local distance = #(GetEntityCoords(PlayerPedId()) - vec3(Coords.x, Coords.y, Coords.z))
        if distance < 200 then
            if not Delivery then
                local results = true
                local peds = lib.getNearbyPeds(vec3(Coords.x, Coords.y, Coords.z), 30)
                for i, v in pairs(peds) do
                    if GetEntityModel(v.ped) == `g_m_y_korean_02` then
                        if results then
                            results = false
                            Delivery = v.ped
                        else
                            RemoveNPC(v.ped)
                        end
                    end
                end
                if results then
                    Delivery = CreateNPC(`g_m_y_korean_02`, Coords, true, false)
                end
            else
                local nDistance = #(GetEntityCoords(Delivery) - vec3(Coords.x, Coords.y, Coords.z))
                if nDistance > 5 then
                    local results = true
                    local peds = lib.getNearbyPeds(vec3(Coords.x, Coords.y, Coords.z), 30)
                    for i, v in pairs(peds) do
                        if GetEntityModel(v.ped) == `g_m_y_korean_02` then
                            if results then
                                results = false
                                Delivery = v.ped
                            else
                                RemoveNPC(v.ped)
                            end
                        end
                    end
                    if results then
                        Delivery = CreateNPC(`g_m_y_korean_02`, Coords, true, false)
                    end
                end

                print('Check Vehicle', GetPedInVehicleSeat(vehicle, -1) == PlayerPedId())
                if GetPedInVehicleSeat(vehicle, -1) == PlayerPedId() then
                    print('distance', distance)
                    if distance < 5 then
                        Sleep = 2
                        Draw3DText('Bam phim ~b~[E]~s~ de giao phuong tien.', vec3(Coords.x, Coords.y, Coords.z))

                        if IsControlPressed(0, 38) then
                            local vehicles = lib.getNearbyVehicles(vec3(Coords.x, Coords.y, Coords.z), 10.0, true)
                            if #vehicles == 1 then
                                TriggerNetEvent('Chopshop:server:CompleteMission', source)
                                FreezeEntityPosition(Delivery, false)
                                SetVehicleDoorsLocked(vehicle, 1)
                                SetVehicleDoorsLockedForAllPlayers(vehicle, false)
                                Entity(vehicle).state:set('Locked', false, true)

                                TriggerNetEvent('Chopshop:server:SetVehicleBreak', GetVehicleNumberPlateText(vehicle))

                                for i, v in pairs(lib.getNearbyPlayers(GetEntityCoords(PlayerPedId()), 10, true)) do
                                    -- print(GetPlayerServerId(v.id), Player(GetPlayerServerId(v.id)).state.playerName, GetVehiclePedIsIn(v.ped, false), vehicle, GetVehiclePedIsIn(v.ped, false) == vehicle)
                                    if IsPedAPlayer(v.ped) and GetVehiclePedIsIn(v.ped, false) == vehicle then
                                        TaskLeaveVehicle(v.ped, vehicle, 0)
                                        TriggerNetEvent('Chopshop:server:TaskLeaveVehicle', GetPlayerServerId(v.id), GetVehicleNumberPlateText(vehicle))
                                    end
                                end

                                local count = 0

                                while GetVehiclePedIsIn(PlayerPedId(), false) == vehicle do
                                    for i, v in pairs(lib.getNearbyPlayers(GetEntityCoords(vehicle), 10, true)) do
                                        -- print(GetPlayerServerId(v.id), Player(GetPlayerServerId(v.id)).state.playerName, GetVehiclePedIsIn(v.ped, false), vehicle, GetVehiclePedIsIn(v.ped, false) == vehicle)
                                        if IsPedAPlayer(v.ped) and GetVehiclePedIsIn(v.ped, false) == vehicle then
                                            TaskLeaveVehicle(v.ped, vehicle, 0)
                                            TriggerNetEvent('Chopshop:server:TaskLeaveVehicle', GetPlayerServerId(v.id), GetVehicleNumberPlateText(vehicle))
                                        end
                                    end
                                    count += 1
                                    if count > 15 then
                                        TriggerNetEvent('Chopshop:server:DeleteVehicle', GetVehicleNumberPlateText(vehicle))
                                        if Delivery then
                                            RemoveNPC(Delivery)
                                            return
                                        end
                                    end
                                    Wait(500)
                                end
                                TaskEnterVehicle(Delivery, vehicle, 20000, -1, 2.0, 8, 0)
                                local Locked = false
                                local count = 0
                                while not Locked do
                                    if GetVehiclePedIsIn(Delivery, false) == vehicle then
                                        SetVehicleDoorsLocked(vehicle, 2)
                                        SetVehicleDoorsLockedForAllPlayers(vehicle, true)
                                        Locked = true
                                    else
                                        count += 1
                                        SetVehicleDoorsLocked(vehicle, 1)
                                        SetVehicleDoorsLockedForAllPlayers(vehicle, false)
                                        TaskEnterVehicle(Delivery, vehicle, 20000, -1, 2.0, 8, 0)
                                        if count > 10 then
                                            TaskEnterVehicle(Delivery, vehicle, 20000, -1, 2.0, 16, 0)
                                        end
                                    end
                                    Wait(500)
                                end
                                TaskVehicleDriveToCoordLongrange(Delivery, vehicle, -772.309, 5578.260, 33.485, 25.0, 0, 20.0)
                                return  
                            else
                                vlib:Notify(playerId, 6000, 'error', 'Không thể giao phương tiện', 'Tại địa điểm giao phương tiện không được có hơn 2 phương tiện.')
                                Sleep = 1000

                            end
                        end
                    end
                end

                if IsEntityDead(Delivery) then
                    RemoveNPC(Delivery)
                end
            end
        else
            if Delivery then
                RemoveNPC(Delivery)
            end
        end

        Citizen.Wait(Sleep)
    end
end

AddEventHandler('baseevents:client:leftVehicle', function(vehicle, seat, vehicleName, netId)
    if LocalPlayer.state.Chopshop then
        LeftVehicle()
    end
end)

function LeftVehicle()
    local Data = LocalPlayer.state.Chopshop

    if Variable.Blip then
        RemoveBlip(Variable.Blip)
        Variable.Blip = nil
        -- vlib:Notify(playerId, 6000, 'hint', 'Điểm đánh dấu đã bị xóa', ('Bạn cần phải ở trên phương tiện %s để đánh dấu lại vị trí nơi giao xe.'):format(Data.Vehicle.Model))
    end
end

function ClearData()
    ClearInvite()
    if Variable.Blip then
        RemoveBlip(Variable.Blip)
        Variable.Blip = nil
    end
end
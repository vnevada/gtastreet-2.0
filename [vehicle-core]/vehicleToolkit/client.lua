local v         = exports.core_function
local playerId  = GetPlayerServerId(PlayerId())

local Client    = {}

local maxDistance   = 1.5
local repairTime    = 60 -- 30 giây
local switchCheck   = 30 -- Khi repairTime còn 15 giây, nhân vật sẽ đổi hành động kiểm tra phương tiện.

local RepairData = {
    vehicle = nil,
    plate   = nil,
    time    = 0,
}

function GetVehicleName(entity)
    vehicleName = GetDisplayNameFromVehicleModel(GetEntityModel(entity)):lower()
    return vehicleName:lower():gsub("^%l", string.upper)
end

RegisterNetEvent('VehicleToolkit:server:RepairVehicle', function(plate)
    for i, vehicle in pairs(ESX.Game.GetVehicles()) do
        if GetVehicleNumberPlateText(vehicle) then
            if GetVehicleNumberPlateText(vehicle) ~= nil then
                if string.match(GetVehicleNumberPlateText(vehicle), plate) then
                    SetVehicleUndriveable(vehicle, false)
                    SetVehicleEngineHealth(vehicle, 1000.0)
                    SetVehiclePetrolTankHealth(vehicle, 1000.0)
                    SetVehicleFixed(vehicle)
                    SetVehicleDirtLevel(vehicle, 0)
                end
            end
        end
    end
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 5000
        if RepairData.vehicle ~= nil then
            local playerCoords  = GetEntityCoords(PlayerPedId())
            local engineCoords  = GetWorldPositionOfEntityBone(RepairData.vehicle, GetEntityBoneIndexByName(RepairData.vehicle, "engine"))
            local dist          = #(engineCoords - playerCoords)
            if dist > maxDistance then Client.FailRepair('đã di chuyển quá xa phương tiện') end
            if GetIsVehicleEngineRunning(RepairData.vehicle) then Client.FailRepair('phương tiện đã khởi động trong lúc sửa chữa') end

            if RepairData.time == switchCheck then Client.SwitchCheck() end
            if RepairData.time > 0 then
                RepairData.time -= 1
                if RepairData.time > switchCheck+2 and not IsEntityPlayingAnim(PlayerPedId(), "mini@repair", "fixing_a_ped", 1) then
                    Client.FailRepair('bạn đã ngưng hành động sửa chữa')
                end
                if RepairData.time < switchCheck-2 and not IsEntityPlayingAnim(PlayerPedId(), "amb@world_human_vehicle_mechanic@male@base", "base", 1) then
                    Client.FailRepair('bạn đã ngưng hành động sửa chữa')
                end
            else
                if GetConvar('fiveguard_enable', 'true') == 'true' then
                    exports["fiveguard"]:ExecuteServerEvent('VehicleToolkit:server:RepairVehicle', GetVehicleNumberPlateText(RepairData.vehicle))
                else TriggerServerEvent('VehicleToolkit:server:RepairVehicle', GetVehicleNumberPlateText(RepairData.vehicle))
                end
                Client.SuccessRepair(RepairData.vehicle)
            end

            Sleep = 1000
        end
        Citizen.Wait(Sleep)
    end
end)

function Client.StartRepair(data)
    local playerCoords  = GetEntityCoords(PlayerPedId())
    local vehicle       = lib.getClosestVehicle(playerCoords, 5, false)

    if not IsEntityAVehicle(vehicle) then return v:Notify(playerId, 7000, 'error', 'Không thể xác định đối tượng', 'Đối tượng này không phải là phương tiện, hãy đứng gần phương tiện bạn muốn sửa chữa.') end

    local engineCoords  = GetWorldPositionOfEntityBone(vehicle, GetEntityBoneIndexByName(vehicle, "engine"))
    local dist          = #(engineCoords - playerCoords)

    if dist > maxDistance then return v:Notify(playerId, 7000, 'hint', 'Không đúng vị trí', 'Bạn cần phải đứng gần phần động cơ phương tiện để tiến hành sửa chữa.') end

    if GetIsVehicleEngineRunning(vehicle) then return v:Notify(playerId, 7000, 'error', 'Phương tiện đang khởi động', 'Hãy tắt động cơ phương tiện trước khi sửa chữa đồng cơ để đảm bảo an toàn.') end

    ExecuteCommand(('ame dang tien hanh kiem tra phuong tien %s.'):format(GetVehicleName(vehicle)))
    SetVehicleDoorOpen(vehicle, 4, false, true)
    lib.requestAnimDict('mini@repair', 100)
    ClearPedTasksImmediately(PlayerPedId())
    TaskPlayAnim(PlayerPedId(), "mini@repair", "fixing_a_ped", 1.0, -1.0, -1, 1,0,0, 0,0)

    RepairData.vehicle  = vehicle
    RepairData.plate    = GetVehicleNumberPlateText(vehicle)
    RepairData.time     = repairTime

    if GetConvar('fiveguard_enable', 'true') == 'true' then
        exports["fiveguard"]:ExecuteServerEvent("VehicleToolkit:server:UpdateDurability", data)
    else TriggerServerEvent("VehicleToolkit:server:UpdateDurability", data)
    end
end

function Client.SuccessRepair(vehicle)
    SetVehicleUndriveable(vehicle, false)
    SetVehicleEngineHealth(vehicle, 1000.0)
    SetVehiclePetrolTankHealth(vehicle, 1000.0)
    SetVehicleFixed(vehicle)
	SetVehicleDirtLevel(vehicle, 0)
    v:Notify(playerId, 7000, 'success', 'Sửa chữa thành công', ('Bạn đã hoàn thành việc sữa chữa phương tiện %s.'):format(GetVehicleName(vehicle)))
    local engineCoords  = GetWorldPositionOfEntityBone(vehicle, GetEntityBoneIndexByName(vehicle, "engine"))
    local nPlayerCoords = GetEntityCoords(PlayerPedId())
    local headingX = engineCoords.x - nPlayerCoords.x
    local headingY = engineCoords.y - nPlayerCoords.y
    local heading = GetHeadingFromVector_2d(headingX, headingY)
    SetEntityHeading(PlayerPedId(), heading)
    Client.ClearVariable()
end

function Client.FailRepair(reason)
    v:Notify(playerId, 7000, 'error', 'Sửa chữa thất bại', ('Bạn đã thất bại trong việc sữa chữa phương tiện %s vì %s.'):format(GetVehicleName(RepairData.vehicle), reason))
    Client.ClearVariable()
end

function Client.SwitchCheck()
    local vehicle       = RepairData.vehicle
    local engineCoords  = GetWorldPositionOfEntityBone(vehicle, GetEntityBoneIndexByName(vehicle, "engine"))
    local nPlayerCoords = GetEntityCoords(PlayerPedId())
    local headingX = engineCoords.x - nPlayerCoords.x
    local headingY = engineCoords.y - nPlayerCoords.y
    local heading = GetHeadingFromVector_2d(headingX, headingY)

    SetEntityHeading(PlayerPedId(), heading-180)

    lib.requestAnimDict('amb@world_human_vehicle_mechanic@male@base', 100)
    ClearPedTasksImmediately(PlayerPedId())
    TaskPlayAnim(PlayerPedId(), "amb@world_human_vehicle_mechanic@male@base", "base", 2.0, -1.0, -1, 1,0,0, 0,0)
    ExecuteCommand('me cúi người và chui xuống gầm xe, sau đó tiến hành kiểm tra các bộ phận dưới gầm xe.')
end

function Client.ClearVariable()
    ClearPedTasksImmediately(PlayerPedId())
    RepairData = {
        vehicle = nil,
        plate   = nil,
        time    = 0,
    }
end

exports('toolkit', function(data, slot)
    if slot.metadata.durability < 1 then return v:Notify(playerId, 7000, 'error', 'Không thể sử dụng Toolkit', 'Độ bền Toolkit của bạn đã hư hại quá nặng và không thể sử dụng.') end

    Client.StartRepair(slot)
end)
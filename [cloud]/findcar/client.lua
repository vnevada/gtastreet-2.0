---@diagnostic disable: undefined-global
RegisterNetEvent("findcar:spawnVehicle", function(model)
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    local heading = GetEntityHeading(ped)
    local modelHash = GetHashKey(model)

    if not IsModelInCdimage(modelHash) or not IsModelAVehicle(modelHash) then
        TriggerEvent("chat:addMessage", {
            args = {"^1FindCar", "Model xe không hợp lệ: " .. tostring(model)}
        })
        return
    end

    RequestModel(modelHash)
    while not HasModelLoaded(modelHash) do
        Wait(0)
    end

    if IsPedInAnyVehicle(ped, false) then
        local oldVeh = GetVehiclePedIsIn(ped, false)
        DeleteEntity(oldVeh)
    end

    local vehicle = CreateVehicle(modelHash, coords.x, coords.y, coords.z + 1.0, heading, true, true)
    SetPedIntoVehicle(ped, vehicle, -1)

    SetEntityAsMissionEntity(vehicle, true, true)
    SetVehicleHasBeenOwnedByPlayer(vehicle, true)
    SetVehicleNeedsToBeHotwired(vehicle, false)
    SetVehicleDirtLevel(vehicle, 0.0)
    SetModelAsNoLongerNeeded(modelHash)

    SetVehicleNumberPlateText(vehicle, "ADMIN"..math.random(1000,9999))

    TriggerEvent("chat:addMessage", {
        args = {"^2FindCar", "Đã spawn xe: " .. string.upper(model)}
    })
end)

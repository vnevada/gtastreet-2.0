local model = "banshee"

local function SpawnLockedStaticVehicle(model)
    local modelHash = GetHashKey(model)

    RequestModel(modelHash)
    while not HasModelLoaded(modelHash) do
        Wait(0)
    end

    local vehicle = CreateVehicle(modelHash, -301.935760, -1388.344482, 30.616528, 270.0, false, false)

    SetVehicleColours(vehicle, 27, 27)
    SetVehicleNumberPlateText(vehicle, "BANSHEE")
    SetVehicleNumberPlateTextIndex(vehicle, 3)

    SetVehicleExtra(vehicle, 1, 1)
    SetVehicleExtra(vehicle, 2, 0)
    SetVehicleExtra(vehicle, 3, 1)

    FreezeEntityPosition(vehicle, true)
    SetVehicleDoorsLocked(vehicle, 2)
    SetVehicleDoorsLockedForAllPlayers(vehicle, true)
    SetEntityInvincible(vehicle, true)
    SetVehicleUndriveable(vehicle, true)

    return vehicle
end

Citizen.CreateThread(function()
    Wait(5000)
    SpawnLockedStaticVehicle(model)
end)

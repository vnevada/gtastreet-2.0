---@diagnostic disable: undefined-global
RegisterNetEvent("findcar:spawnVehicle", function (model)
    local ped =PlayerPedId()
    local coords =GetEntityCoords(ped)
    local heading = GetEntityHeading(ped)

    local vehicles =CreateVehicle(model, coords.x, coords.y, coords.z, heading, true, false)
    SetPedIntoVehicle(ped, vehicles, -1)
    SetEntityAsNoLongerNeeded(vehicles)
    SetVehicleNumberPlateText(vehicles, "ADMIN")
end)
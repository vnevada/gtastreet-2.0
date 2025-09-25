RegisterNetEvent("av_dealership:useContract", function(dealer)
    local myCoords = GetEntityCoords(cache.ped)
    local inVehicle = IsPedInAnyVehicle(cache.ped, false)
    if inVehicle then
        dbug("Player is inside a vehicle, cancel process.")
        return
    end
    local closestVehicle = lib.getClosestVehicle(myCoords, 10.0, false)
    dbug('useContract(dealer)', dealer)
    if closestVehicle and DoesEntityExist(closestVehicle) then
        local netId = NetworkGetNetworkIdFromEntity(closestVehicle)
        local plates = GetVehicleNumberPlateText(closestVehicle)
        TaskStartScenarioInPlace(cache.ped, "WORLD_HUMAN_CLIPBOARD", -1, true)
        local input = lib.inputDialog(Lang['contract'], {
            {type = 'number', label = Lang['contract_price'], description = Lang['contract_description'], icon = 'fa-solid fa-hand-holding-dollar', required = true},
        })
        if (input and input[1]) and plates then
            TriggerServerEvent("av_dealership:buyPreowned", input[1], plates, dealer, netId)
        end
        ClearPedTasks(cache.ped)
    else
        TriggerEvent("av_dealership:notification",Lang['title'],Lang['no_vehicles'], "error")
    end
end)

lib.callback.register('av_dealership:acceptOffer', function(price)
    TaskStartScenarioInPlace(cache.ped, "WORLD_HUMAN_CLIPBOARD", -1, true)
    local cb = false
    local message = string.format(Lang['offer_message'], price)
    local res = lib.alertDialog({
        header = "**"..Lang['offer_header'].."**",
        content = message,
        centered = true,
        cancel = true
    })
    if res == "confirm" then
        cb = true
    end
    ClearPedTasks(cache.ped)
    return cb
end)
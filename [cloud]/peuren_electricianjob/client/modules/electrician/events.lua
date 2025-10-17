RegisterNetEvent('peuren_electricianjob:Electrician:NewTask', function(location, isOwner)
    if not location then return end

    if not Jobs.Data.args then
        return
    end

    Electrician.Create(location, isOwner)
end)

RegisterNetEvent('peuren_electricianjob:Electrician:FinishTasks', function(data)
    Electrician.Clear()
end)

RegisterNetEvent('peuren_electricianjob:Electrician:RemoveTask', function(task)
    if not task then return end
    Electrician.RemoveTask(task)
end)

RegisterNetEvent('peuren_electricianjob:Electrician:UpdateTaskState', function(data)
    if not data then return end
    Electrician.UpdateTaskState(data.task, data.state)
end)

RegisterNetEvent('peuren_electricianjob:client:returnVehicle', function(data)
    if not data then return end
    
    local ped = PlayerPedId()
    local vehicle = GetVehiclePedIsIn(ped, false)

    if GetPedInVehicleSeat(vehicle, -1) ~= ped then
        lib.Notify(lib.Locale('not_in_driver_seat'), nil, "error")
        return
    end

    TriggerServerEvent('peuren_electricianjob:returnVehicle', data)
end)
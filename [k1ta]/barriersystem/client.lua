local playerBarrier = nil
local suppressRadius = 100.0
local suppressing = false
local suppressThread = nil

function startSuppression(center)
    suppressing = true
    suppressThread = CreateThread(function()
        while suppressing do
            ClearAreaOfPeds(center.x, center.y, center.z, suppressRadius, 1)
            ClearAreaOfVehicles(center.x, center.y, center.z, suppressRadius, false, false, false, false, false)
            Wait(1000)
        end
    end)
end

function stopSuppression()
    suppressing = false
    if suppressThread then
        Wait(100)
        suppressThread = nil
    end
end

RegisterNetEvent("barrier:place", function()
    if DoesEntityExist(playerBarrier) then
        notify("~r~Bạn đã đặt một barrier rồi. Dùng /clearbarrier để xóa.")
        return
    end

    local ped = PlayerPedId()
    local pos = GetEntityCoords(ped)
    local heading = GetEntityHeading(ped)

    local model = GetHashKey("prop_barrier_work05")
    RequestModel(model)
    while not HasModelLoaded(model) do
        Wait(10)
    end

    local barrier = CreateObject(model, pos.x + 2.0, pos.y, pos.z - 1.0, true, false, false)
    SetEntityHeading(barrier, heading)
    PlaceObjectOnGroundProperly(barrier)
    FreezeEntityPosition(barrier, true)

    playerBarrier = barrier
    startSuppression(GetEntityCoords(barrier))

    notify("~g~Barrier đã được đặt. NPC sẽ không xuất hiện gần đó.")
end)

RegisterNetEvent("barrier:clear", function()
    if DoesEntityExist(playerBarrier) then
        DeleteEntity(playerBarrier)
        playerBarrier = nil
        stopSuppression()
        notify("~g~Đã xóa barrier của bạn.")
    else
        notify("~r~Bạn không có barrier nào để xóa.")
    end
end)

function notify(msg)
    SetNotificationTextEntry("STRING")
    AddTextComponentString(msg)
    DrawNotification(false, true)
end

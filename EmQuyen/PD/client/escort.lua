local isEscorted = false
local escorter = nil
local dict = Config.EscortAnim.Dict
local anim = Config.EscortAnim.Anim

local function notify(message, type)
    TriggerEvent('ox_lib:notify', {
        title = 'PD',
        description = message,
        type = type or 'inform'
    })
end

RegisterNetEvent("pd:client:startEscort", function(serverId)
    if isEscorted then return end

    if not exports["PD"]:IsHandcuffed() then
        notify('Chưa bị còng, không thể bị dắt đi!', 'error')
        return
    end

    local player = GetPlayerFromServerId(serverId)
    if not player then return end

    local copPed = GetPlayerPed(player)
    if not DoesEntityExist(copPed) then return end

    local myPed = PlayerPedId()
    isEscorted = true
    escorter = copPed

    TriggerServerEvent("pd:server:setEscorter", serverId)

    AttachEntityToEntity(myPed, copPed, 11816, 0.38, 0.4, 0.0, 0.0, 0.0, 0.0, false, false, true, true, 2, true)

    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do Wait(10) end
    RequestAnimDict("mp_arresting")
    while not HasAnimDictLoaded("mp_arresting") do Wait(10) end

    TaskPlayAnim(myPed, dict, anim, 8.0, -8.0, -1, 1, 0.0, false, false, false)

    TriggerServerEvent("pd:server:playEscortAnim", serverId)

    CreateThread(function()
        local lastPos = GetEntityCoords(escorter)
        while isEscorted do
            local currentPos = GetEntityCoords(escorter)
            local moved = #(currentPos - lastPos) > 0.02

            if moved then
                if not IsEntityPlayingAnim(myPed, dict, anim, 3) then
                    TaskPlayAnim(myPed, dict, anim, 8.0, -8.0, -1, 1, 0.0, false, false, false)
                end
            else
                if not IsEntityPlayingAnim(myPed, "mp_arresting", "idle", 3) then
                    TaskPlayAnim(myPed, "mp_arresting", "idle", 8.0, -8.0, -1, 1, 0, false, false, false)
                end
            end

            lastPos = currentPos
            Wait(150)
        end
    end)
end)

RegisterNetEvent("pd:client:stopEscort", function()
    if not isEscorted then return end

    local myPed = PlayerPedId()

    DetachEntity(myPed, true, false)
    ClearPedTasksImmediately(myPed)

    if exports["PD"]:IsHandcuffed() then
        RequestAnimDict("mp_arresting")
        while not HasAnimDictLoaded("mp_arresting") do Wait(10) end
        TaskPlayAnim(myPed, "mp_arresting", "idle", 8.0, -8.0, -1, 1, 0, false, false, false)
    end

    isEscorted = false
    escorter = nil
end)

RegisterNetEvent("pd:client:playEscortAnim", function()
    local ped = PlayerPedId()
    local dict = "amb@world_human_drinking@coffee@female@base"
    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do Wait(10) end
    TaskPlayAnim(ped, dict, "base", 8.0, 8.0, -1, 49, 0, false, false, false)
end)

RegisterNetEvent("pd:client:stopEscortAnim", function()
    ClearPedTasks(PlayerPedId())
end)

RegisterNetEvent("pd:client:putInVehicle", function(seatId)
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    local vehicle = nil

    local vehicles = GetGamePool("CVehicle")
    for _, veh in pairs(vehicles) do
        if #(coords - GetEntityCoords(veh)) < 5.0 then
            vehicle = veh
            break
        end
    end

    if not vehicle or not DoesEntityExist(vehicle) then
        notify('Không tìm thấy xe gần!', 'error')
        return
    end

    if not exports["PD"]:IsHandcuffed() then
        notify('Bạn chưa bị còng!', 'error')
        return
    end

    local seat = seatId
    if seat == nil then
        if IsVehicleSeatFree(vehicle, 1) then seat = 1
        elseif IsVehicleSeatFree(vehicle, 2) then seat = 2
        elseif IsVehicleSeatFree(vehicle, 0) then seat = 0
        end
    end

    if seat == nil or not IsVehicleSeatFree(vehicle, seat) then
        notify('Không có ghế trống hoặc ghế không hợp lệ!', 'error')
        return
    end

    ClearPedTasksImmediately(ped)
    DetachEntity(ped, true, false)
    TaskWarpPedIntoVehicle(ped, vehicle, seat)

    CreateThread(function()
        RequestAnimDict("mp_arresting")
        while not HasAnimDictLoaded("mp_arresting") do Wait(10) end

        while exports["PD"]:IsHandcuffed() and IsPedInVehicle(ped, vehicle, false) do
            if not IsEntityPlayingAnim(ped, "mp_arresting", "idle", 3) then
                TaskPlayAnim(ped, "mp_arresting", "idle", 8.0, -8.0, -1, 1, 0, false, false, false)
            end
            Wait(2000)
        end
    end)
end)

RegisterNetEvent("pd:client:pullOutFromVehicle", function(copSource)
    local ped = PlayerPedId()

    if not IsPedInAnyVehicle(ped, false) then
        notify('Bạn không ngồi trong xe!', 'warning')
        return
    end

    if not exports["PD"]:IsHandcuffed() then
        notify('Bạn chưa bị còng!', 'error')
        return
    end

    local veh = GetVehiclePedIsIn(ped, false)
    TaskLeaveVehicle(ped, veh, 0)

    CreateThread(function()
        while IsPedInVehicle(ped, veh, false) do
            Wait(50)
        end

        local offset = GetOffsetFromEntityInWorldCoords(veh, 1.5, 0.0, 0.0)
        SetEntityCoords(ped, offset.x, offset.y, offset.z)

        RequestAnimDict("mp_arresting")
        while not HasAnimDictLoaded("mp_arresting") do Wait(10) end
        TaskPlayAnim(ped, "mp_arresting", "idle", 8.0, -8.0, -1, 1, 0, false, false, false)
    end)

    TriggerServerEvent("pd:server:setEscorter", copSource)
end)

CreateThread(function()
    while true do
        local sleep = 1000

        local ped = PlayerPedId()
        if exports["PD"]:IsHandcuffed() and IsPedInAnyVehicle(ped, false) then
            Wait(1)

            DisableControlAction(0, 75, true)
            DisableControlAction(0, 23, true)
            DisableControlAction(0, 29, true)
            DisableControlAction(0, 60, true)
            DisableControlAction(0, 22, true)
            DisableControlAction(0, 24, true)
            DisableControlAction(0, 25, true)
            DisableControlAction(0, 37, true)
            DisableControlAction(0, 257, true)
            DisableControlAction(0, 289, true)
            DisableControlAction(0, 288, true)
        end
        Wait(sleep)
    end
end)

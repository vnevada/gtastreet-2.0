ESX = nil
local self = nil

CreateThread(function()
    while not ESX do
        ESX = exports['es_extended']:getSharedObject()
        Wait(100)
    end
    while not self do
        self = GetSelf()
        Wait(100)
    end
end)

RegisterCommand(Config.PutInSeatCommand, function(source, args)
    local targetId = tonumber(args[1])
    local specifiedSeat = args[2] and tonumber(args[2])

    if not targetId then
        return lib.notify({ type = 'error', title = 'Lỗi', description = 'Vui lòng nhập ID người chơi.' })
    end

    if targetId == self.id then
        return lib.notify({ type = 'error', title = 'Lỗi', description = 'Bạn không thể tự đưa mình lên xe.' })
    end

    -- Check if self is injured
    local helpupState = LocalPlayer.state.Helpup
    local injuredState = LocalPlayer.state.Injured
    if (helpupState and helpupState.Status) or (injuredState and injuredState.Status) then
        return lib.notify({ type = 'error', title = 'Không thể thực hiện', description = 'Bạn đang bị thương và không thể thực hiện hành động này.' })
    end

    local targetPlayer = GetPlayerFromServerId(targetId)
    if targetPlayer == -1 then
        return lib.notify({ type = 'error', title = 'Lỗi', description = 'Người chơi không tồn tại hoặc ở quá xa.' })
    end

    -- Check target's status
    local targetState = Player(targetId).state
    local targetHelpup = targetState.Helpup
    local targetInjured = targetState.Injured
    local targetDead = targetState.Dead

    if not ((targetHelpup and targetHelpup.Status) or (targetInjured and targetInjured.Status) or (targetDead and targetDead.Dead)) then
        return lib.notify({ type = 'error', title = 'Không thể thực hiện', description = 'Người chơi không bị thương.' })
    end

    local playerPed = PlayerPedId()
    local targetPed = GetPlayerPed(targetPlayer)
    local coords = GetEntityCoords(playerPed)

    if #(coords - GetEntityCoords(targetPed)) > 5.0 then
        return lib.notify({ type = 'error', title = 'Lỗi', description = 'Người chơi ở quá xa.' })
    end

    local vehicle = ESX.Game.GetVehicleInDirection()
    if not vehicle or not DoesEntityExist(vehicle) then
        return lib.notify({ type = 'error', title = 'Lỗi', description = 'Không có xe ở phía trước.' })
    end

    local freeSeat = nil
    if specifiedSeat ~= nil then
        if specifiedSeat == -1 then
             return lib.notify({ type = 'error', title = 'Lỗi', description = 'Không thể đưa người chơi vào ghế lái.' })
        end

        local maxSeats = GetVehicleMaxNumberOfPassengers(vehicle)
        if specifiedSeat >= maxSeats then
            return lib.notify({ type = 'error', title = 'Lỗi', description = ('Ghế số %s không tồn tại trên xe này.'):format(specifiedSeat) })
        end

        if not IsVehicleSeatFree(vehicle, specifiedSeat) then
            return lib.notify({ type = 'error', title = 'Lỗi', description = ('Ghế số %s đã có người ngồi.'):format(specifiedSeat) })
        end
        freeSeat = specifiedSeat
    else
        local maxSeats = GetVehicleMaxNumberOfPassengers(vehicle)
        for i = maxSeats - 1, 0, -1 do
            if IsVehicleSeatFree(vehicle, i) then
                freeSeat = i
                break
            end
        end
    end

    if freeSeat == nil then
        return lib.notify({ type = 'error', title = 'Lỗi', description = 'Không có ghế hành khách nào trống trong xe.' })
    end

    TriggerServerEvent('vPutinseat:server:requestPutInVehicle', targetId, VehToNet(vehicle), freeSeat)
end, false)

RegisterNetEvent('vPutinseat:client:getInVehicle', function(vehicleNetId, seatIndex)
    local vehicle = NetToVeh(vehicleNetId)
    if DoesEntityExist(vehicle) then
        local playerPed = PlayerPedId()
        ClearPedTasksImmediately(playerPed)
        Wait(200) -- Give it a moment
        SetPedIntoVehicle(playerPed, vehicle, seatIndex)
    end
end)

RegisterCommand(Config.TakeOutCommand, function(source, args)
    local targetId = tonumber(args[1])
    if not targetId then
        return lib.notify({ type = 'error', title = 'Lỗi', description = 'Vui lòng nhập ID người chơi.' })
    end

    if targetId == self.id then
        return lib.notify({ type = 'error', title = 'Lỗi', description = 'Bạn không thể tự kéo mình ra khỏi xe.' })
    end

    -- Check if self is injured
    local helpupState = LocalPlayer.state.Helpup
    local injuredState = LocalPlayer.state.Injured
    if (helpupState and helpupState.Status) or (injuredState and injuredState.Status) then
        return lib.notify({ type = 'error', title = 'Không thể thực hiện', description = 'Bạn đang bị thương và không thể thực hiện hành động này.' })
    end

    local targetPlayer = GetPlayerFromServerId(targetId)
    if targetPlayer == -1 then
        return lib.notify({ type = 'error', title = 'Lỗi', description = 'Người chơi không tồn tại hoặc ở quá xa.' })
    end

    -- Check target's status
    local targetState = Player(targetId).state
    local targetHelpup = targetState.Helpup
    local targetInjured = targetState.Injured
    local targetDead = targetState.Dead

    if not ((targetHelpup and targetHelpup.Status) or (targetInjured and targetInjured.Status) or (targetDead and targetDead.Dead)) then
        return lib.notify({ type = 'error', title = 'Không thể thực hiện', description = 'Người chơi không bị thương.' })
    end

    local playerPed = PlayerPedId()
    local targetPed = GetPlayerPed(targetPlayer)
    local coords = GetEntityCoords(playerPed)

    if #(coords - GetEntityCoords(targetPed)) > 5.0 then
        return lib.notify({ type = 'error', title = 'Lỗi', description = 'Người chơi ở quá xa.' })
    end

    local targetVehicle = GetVehiclePedIsIn(targetPed, false)
    if not DoesEntityExist(targetVehicle) then
        return lib.notify({ type = 'error', title = 'Lỗi', description = 'Người chơi không ở trong xe.' })
    end

    TriggerServerEvent('vPutinseat:server:requestTakeOutVehicle', targetId)
end, false)

RegisterNetEvent('vPutinseat:client:takeOutVehicle', function()
    local playerPed = PlayerPedId()
    if IsPedInAnyVehicle(playerPed, false) then
        local vehicle = GetVehiclePedIsIn(playerPed, false)
        ClearPedTasksImmediately(playerPed)
        TaskLeaveVehicle(playerPed, vehicle, 1)
    end
end)

function GetSelf()
    local data = {}
    data.id = GetPlayerServerId(PlayerId())
    data.ped = PlayerPedId()
    return data
end

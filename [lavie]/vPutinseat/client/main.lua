ESX = nil

CreateThread(function()
    while not ESX do
        ESX = exports['es_extended']:getSharedObject()
        Wait(100)
    end
end)

function isPlayerInjured(playerId)
    local targetState = Player(playerId).state
    if not targetState then return false end

    local targetHelpup = targetState.Helpup
    local targetInjured = targetState.Injured
    local targetDead = targetState.Dead

    return (targetHelpup and targetHelpup.Status) or (targetInjured and targetInjured.Status) or (targetDead and targetDead.Dead)
end

-- Target player to put in vehicle
exports.ox_target:addGlobalPlayer({
    {
        name = 'put_in_vehicle',
        icon = 'fas fa-car',
        label = 'Đưa vào xe',
        distance = 2.0,
        canInteract = function(entity, distance, coords, name, bone)
            local targetId = GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))
            if targetId == -1 then return false end
            if isPlayerInjured(targetId) and not IsPedInAnyVehicle(entity, false) then
                return true
            end
            return false
        end,
        onSelect = function(data)
            local targetPed = data.entity
            local targetId = GetPlayerServerId(NetworkGetPlayerIndexFromPed(targetPed))
            local playerPed = PlayerPedId()

            if IsPedInAnyVehicle(playerPed, false) then
                lib.notify({ type = 'error', title = 'Lỗi', description = 'Bạn đang ở trong xe.' })
                return
            end

            local vehicle = ESX.Game.GetVehicleInDirection()
            if not vehicle or not DoesEntityExist(vehicle) then
                lib.notify({ type = 'error', title = 'Lỗi', description = 'Không có xe ở phía trước.' })
                return
            end

            local freeSeat = nil
            local maxSeats = GetVehicleMaxNumberOfPassengers(vehicle)
            for i = maxSeats - 1, 0, -1 do
                if IsVehicleSeatFree(vehicle, i) then
                    freeSeat = i
                    break
                end
            end

            if freeSeat == nil then
                lib.notify({ type = 'error', title = 'Lỗi', description = 'Không có ghế hành khách nào trống trong xe.' })
                return
            end

            TriggerServerEvent('vPutinseat:server:requestPutInVehicle', targetId, VehToNet(vehicle), freeSeat)
        end
    }
})

-- Target vehicle to take out player
exports.ox_target:addGlobalVehicle({
    {
        name = 'take_out_vehicle',
        icon = 'fas fa-car',
        label = 'Lấy ra khỏi xe',
        distance = 2.5,
        canInteract = function(entity, distance, coords, name, bone)
            for i = -1, GetVehicleMaxNumberOfPassengers(entity) - 1 do
                local ped = GetPedInVehicleSeat(entity, i)
                if ped ~= 0 then
                    if IsPedDeadOrDying(ped, 1) then
                        return true
                    end
                    if IsPedAPlayer(ped) then
                        local targetId = GetPlayerServerId(NetworkGetPlayerIndexFromPed(ped))
                        if targetId ~= -1 and isPlayerInjured(targetId) then
                            return true
                        end
                    end
                end
            end
            return false
        end,
        onSelect = function(data)
            local vehicle = data.entity
            local occupants = {}
            local options = {}

            for i = -1, GetVehicleMaxNumberOfPassengers(vehicle) - 1 do
                local ped = GetPedInVehicleSeat(vehicle, i)
                if ped ~= 0 then
                    local isDead = IsPedDeadOrDying(ped, 1)
                    local isInjured = false
                    local targetId = -1

                    if IsPedAPlayer(ped) then
                        targetId = GetPlayerServerId(NetworkGetPlayerIndexFromPed(ped))
                        if targetId ~= -1 then
                            isInjured = isPlayerInjured(targetId)
                        end
                    end

                    if isDead or isInjured then
                        table.insert(occupants, { id = targetId, ped = ped, isDead = isDead, isInjured = isInjured })
                    end
                end
            end

            if #occupants == 0 then
                lib.notify({ type = 'error', title = 'Lỗi', description = 'Không có ai bị thương hoặc đã chết trong xe.' })
                return
            end

            local function removeDeadPed(ped, vehicle)
                NetworkRequestControlOfEntity(ped)
                CreateThread(function()
                    local i = 0
                    while not NetworkHasControlOfEntity(ped) and i < 100 do
                        Wait(10)
                        i = i + 1
                    end
                    if NetworkHasControlOfEntity(ped) then
                        local pos = GetOffsetFromEntityInWorldCoords(vehicle, 1.5, 0.0, 0.5)
                        local foundGround, groundZ = GetGroundZFor_3dCoord(pos.x, pos.y, pos.z, false)
                        if foundGround then
                            pos = vector3(pos.x, pos.y, groundZ)
                        end
                        SetEntityCoords(ped, pos.x, pos.y, pos.z, false, false, false, true)
                        SetEntityAsNoLongerNeeded(ped)
                    end
                end)
            end

            if #occupants == 1 then
                local occupant = occupants[1]
                if occupant.id ~= -1 and occupant.isInjured and not occupant.isDead then
                    TriggerServerEvent('vPutinseat:server:requestTakeOutVehicle', occupant.id)
                else -- Dead non-player ped or dead player
                    removeDeadPed(occupant.ped, vehicle)
                end
            else
                for _, p in ipairs(occupants) do
                    local title
                    if p.id ~= -1 then
                        title = ('Người chơi ID: %s'):format(p.id)
                    else
                        title = 'Người đã chết'
                    end

                    local description
                    if p.isDead then
                        description = 'Kéo người chết này ra khỏi xe'
                    else
                        description = 'Kéo người bị thương này ra khỏi xe'
                    end

                    table.insert(options, {
                        title = title,
                        description = description,
                        onSelect = function()
                            if p.id ~= -1 and p.isInjured and not p.isDead then
                                TriggerServerEvent('vPutinseat:server:requestTakeOutVehicle', p.id)
                            else
                                removeDeadPed(p.ped, vehicle)
                            end
                        end
                    })
                end
                lib.registerContext({
                    id = 'take_out_menu',
                    title = 'Chọn người để kéo ra',
                    options = options
                })
                lib.showContext('take_out_menu')
            end
        end
    }
})

RegisterNetEvent('vPutinseat:client:getInVehicle', function(vehicleNetId, seatIndex)
    local vehicle = NetToVeh(vehicleNetId)
    if DoesEntityExist(vehicle) then
        local playerPed = PlayerPedId()
        ClearPedTasksImmediately(playerPed)
        Wait(200)
        SetPedIntoVehicle(playerPed, vehicle, seatIndex)
    end
end)

RegisterNetEvent('vPutinseat:client:takeOutVehicle', function()
    local playerPed = PlayerPedId()
    if IsPedInAnyVehicle(playerPed, false) then
        local vehicle = GetVehiclePedIsIn(playerPed, false)
        ClearPedTasksImmediately(playerPed)
        TaskLeaveVehicle(playerPed, vehicle, 48)
    end
end)

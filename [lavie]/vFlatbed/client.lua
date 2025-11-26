local Config = Config

local function getAttachOffset(vehicleClass)
    return Config.ClassOffsets[vehicleClass] or Config.ClassOffsets['default']
end

local function getVehicleBehind(truck)
    local searchPos = GetOffsetFromEntityInWorldCoords(truck, Config.Settings.DetectionOffset.x, Config.Settings.DetectionOffset.y, Config.Settings.DetectionOffset.z)
    local nearbyVehicles = lib.getNearbyVehicles(searchPos, Config.SearchDistance, true)
    local closestVeh = nil
    local closestDist = Config.SearchDistance

    for _, result in ipairs(nearbyVehicles) do
        local veh = result.vehicle
        if veh ~= truck then
            local dist = #(GetEntityCoords(veh) - searchPos)
            if dist < closestDist then
                closestVeh = veh
                closestDist = dist
            end
        end
    end
    return closestVeh
end

RegisterNetEvent('flatbed:client:executeAttach', function(truckNet, targetNet, offset)
    local truck = NetworkGetEntityFromNetworkId(truckNet)
    local vehicle = NetworkGetEntityFromNetworkId(targetNet)

    if DoesEntityExist(truck) and DoesEntityExist(vehicle) then
        if NetworkGetEntityOwner(vehicle) ~= PlayerId() then return end

        local timeout = 0
        while not NetworkHasControlOfEntity(vehicle) and timeout < 200 do
            NetworkRequestControlOfEntity(vehicle)
            Wait(10)
            timeout = timeout + 1
        end

        if NetworkHasControlOfEntity(vehicle) then
            SetEntityCollision(vehicle, false, false)
            SetVehicleHandbrake(vehicle, true)
            AttachEntityToEntity(vehicle, truck, 0, offset.x, offset.y, offset.z, 0.0, 0.0, 0.0, false, false, false, false, 0, true)
            lib.notify({ type = 'success', description = Config.Lang.vehicle_attached })
        end
    end
end)

RegisterNetEvent('flatbed:client:executeDetach', function(truckNet, targetNet)
    local truck = NetworkGetEntityFromNetworkId(truckNet)
    local vehicle = nil
    if targetNet then vehicle = NetworkGetEntityFromNetworkId(targetNet) end

    if DoesEntityExist(truck) then
        if vehicle and DoesEntityExist(vehicle) then
            if NetworkGetEntityOwner(vehicle) ~= PlayerId() then return end
            
            local timeout = 0
            while not NetworkHasControlOfEntity(vehicle) and timeout < 200 do
                NetworkRequestControlOfEntity(vehicle)
                Wait(10)
                timeout = timeout + 1
            end
            
            if NetworkHasControlOfEntity(vehicle) then
                DetachEntity(vehicle, true, true)
                SetEntityCollision(vehicle, true, true)
                SetVehicleHandbrake(vehicle, false)
                SetVehicleUndriveable(vehicle, false)
                FreezeEntityPosition(vehicle, false)

                local truckCoords = GetEntityCoords(truck)
                local truckRot = GetEntityRotation(truck, 2)
                local forward = GetEntityForwardVector(truck)
                local dropDist = -8.5
                local dropX = truckCoords.x + (forward.x * dropDist)
                local dropY = truckCoords.y + (forward.y * dropDist)
                local dropZ = truckCoords.z
                
                SetEntityCoords(vehicle, dropX, dropY, dropZ, false, false, false, true)
                SetEntityRotation(vehicle, 0.0, 0.0, truckRot.z, 2, true)
                SetVehicleOnGroundProperly(vehicle)
                
                lib.notify({ type = 'inform', description = Config.Lang.vehicle_detached })
            end
        else
            -- If vehicle doesn't exist (despawned/far), just ensure truck state is clean locally? 
            -- The server state is already cleaned.
            -- lib.notify({ type = 'inform', description = Config.Lang.vehicle_detached })
        end
    end
end)

local function requestAttach(truck)
    local targetVehicle = getVehicleBehind(truck)

    if not targetVehicle then
        lib.notify({ type = 'error', description = Config.Lang.no_vehicle_behind })
        return
    end

    local vehicleClass = GetVehicleClass(targetVehicle)
    if Config.Blacklist[vehicleClass] then
        lib.notify({ type = 'error', description = Config.Lang.cannot_attach })
        return
    end

    if lib.progressBar({
        duration = Config.Progress.Attach,
        label = Config.Lang.attaching,
        useWhileDead = false,
        canCancel = true,
        disable = {
            move = true,
            car = true,
            combat = true
        },
        anim = {
            dict = 'mini@repair',
            clip = 'fixing_a_ped'
        }
    }) then
        local offset = getAttachOffset(vehicleClass)
        local truckNet = NetworkGetNetworkIdFromEntity(truck)
        local targetNet = NetworkGetNetworkIdFromEntity(targetVehicle)

        TriggerServerEvent('flatbed:server:attachRequest', truckNet, targetNet, offset)
    else
        lib.notify({ type = 'error', description = 'Đã hủy thao tác' })
    end
end

local function requestDetach(truck)
    if lib.progressBar({
        duration = Config.Progress.Detach,
        label = Config.Lang.detaching,
        useWhileDead = false,
        canCancel = true,
        disable = {
            move = true,
            car = true,
            combat = true
        },
        anim = {
            dict = 'mini@repair',
            clip = 'fixing_a_ped'
        }
    }) then
        local truckNet = NetworkGetNetworkIdFromEntity(truck)
        TriggerServerEvent('flatbed:server:detachRequest', truckNet)
    else
        lib.notify({ type = 'error', description = 'Đã hủy thao tác' })
    end
end

exports.ox_target:addModel(Config.TruckModel, {
    {
        name = 'flatbed_attach',
        icon = 'fa-solid fa-arrow-up-from-bracket',
        label = Config.Lang.attach_default,
        distance = 2.5,
        canInteract = function(entity)
            if GetVehiclePedIsIn(PlayerPedId(), false) == entity then return false end
            return not Entity(entity).state.hasVehicleAttached
        end,
        onSelect = function(data)
            requestAttach(data.entity)
        end
    },
    {
        name = 'flatbed_detach',
        icon = 'fa-solid fa-arrow-down',
        label = Config.Lang.detach_vehicle,
        distance = 2.5,
        canInteract = function(entity)
            if GetVehiclePedIsIn(PlayerPedId(), false) == entity then return false end
            return Entity(entity).state.hasVehicleAttached
        end,
        onSelect = function(data)
            requestDetach(data.entity)
        end
    }
})

local LIFT_MODEL <const> = CONFIG.lift.model
local INTERACTION_DISTANCE <const> = CONFIG.lift.distance
local LIFT_LOCATIONS <const> = CONFIG.lift.locations
local HELP_MESSAGES <const> = CONFIG.helpMessages

local CLOSEST_CARLIFT = nil
local CURRENT_LIFT = nil
local LIFT_LOOP = nil
local IS_CONTROLLING = false
local ACTIVE_SOUND = nil

local DisplayHelpTextThisFrame = DisplayHelpTextThisFrame
local IsControlPressed = IsControlPressed
local IsControlJustPressed = IsControlJustPressed
local GetEntityCoords = GetEntityCoords
local AddTextEntry = AddTextEntry
local DoesEntityExist = DoesEntityExist
local SetEntityCoords = SetEntityCoords
local NetworkGetEntityFromNetworkId = NetworkGetEntityFromNetworkId
local PlayerPedId = PlayerPedId
local GetVehiclePedIsIn = GetVehiclePedIsIn
local Wait = Wait

---@param message string
local function helpMessage(message)
    AddTextEntry('helpMessage', message)
    DisplayHelpTextThisFrame('helpMessage', false)
end

---@param netId number
---@return number|nil
local function getEntityFromNetId(netId)
    local entity = NetworkGetEntityFromNetworkId(netId)
    return DoesEntityExist(entity) and entity or nil
end

---@param lift table
---@return number|nil
local function getVehicleOnLift(lift)
    local zBase = (lift.lastZ or lift.coords.z) + 0.5
    local vehicle = GetClosestVehicle(lift.coords.x, lift.coords.y, zBase, 3.0, 0, 70)
    return DoesEntityExist(vehicle) and vehicle or nil
end

---@param playerCoords vector3|vector4
---@return number|nil
local function getClosestLift(playerCoords)
    local closestIndex, closestDist = nil, math.huge

    for liftIndex, lift in pairs(LIFT_LOCATIONS) do
        local dist = #(playerCoords.xyz - lift.coords.xyz)
        if dist < closestDist then
            closestDist = dist
            closestIndex = liftIndex
        end
    end

    return (closestIndex and closestDist <= INTERACTION_DISTANCE) and closestIndex or nil
end

---@param model number
---@param coords vector3
---@param radius number
---@param ignoreEntity number?
---@return boolean
local function deleteNearbyObjects(model, coords, radius, ignoreEntity)
    local handle, entity = FindFirstObject()
    local success, deleted = false, false

    repeat
        if DoesEntityExist(entity)
            and GetEntityModel(entity) == model
            and entity ~= ignoreEntity then
            local dist = #(GetEntityCoords(entity) - coords)
            if dist <= radius then
                SetEntityAsMissionEntity(entity, true, true)
                DeleteEntity(entity)
                deleted = true
            end
        end
        success, entity = FindNextObject(handle)
    until not success

    EndFindObject(handle)
    return deleted
end

---@param entity number
---@param ms number
---@return boolean
local function requestControl(entity, ms)
    if not DoesEntityExist(entity) then return false end
    local timeout = GetGameTimer() + (ms or 500)
    NetworkRequestControlOfEntity(entity)
    while not NetworkHasControlOfEntity(entity) and GetGameTimer() < timeout do
        Wait(0)
        NetworkRequestControlOfEntity(entity)
    end
    return NetworkHasControlOfEntity(entity)
end

---@param liftIndex number
local function stopLoop(liftIndex)
    if not LIFT_LOOP then return end

    local lift = LIFT_LOCATIONS[liftIndex]
    if lift then
        local liftEntity = lift.entityId
        if DoesEntityExist(liftEntity) then
            requestControl(liftEntity, 600)
            local liftCoords = GetEntityCoords(liftEntity)
            lift.lastZ = liftCoords.z
            FreezeEntityPosition(liftEntity, true)
        end

        if lift.vehicle and DoesEntityExist(lift.vehicle) then
            local currentZ = lift.lastZ or GetEntityCoords(liftEntity).z
            local baseZ = lift.coords.z

            if currentZ <= (baseZ + 0.05) then
                DetachEntity(lift.vehicle, true, true)
                SetVehicleOnGroundProperly(lift.vehicle)
                FreezeEntityPosition(lift.vehicle, false)
                lift.vehicle = nil
            else
                FreezeEntityPosition(lift.vehicle, true)
            end
        end
    end

    if ACTIVE_SOUND then
        StopSound(ACTIVE_SOUND)
        ReleaseSoundId(ACTIVE_SOUND)
        ACTIVE_SOUND = nil
    end

    if LIFT_LOOP then
        TerminateThread(LIFT_LOOP)
        LIFT_LOOP = nil
    end

    if IS_CONTROLLING then
        IS_CONTROLLING = false
        TriggerServerEvent('carlift:stopControl', liftIndex, lift.lastZ)
    end

    CURRENT_LIFT = nil
end

---@param liftIndex number
local function handleLiftControl(liftIndex)
    while not RequestScriptAudioBank('audiodirectory/helnius_sounds', false) do Wait(0) end
    local lift = LIFT_LOCATIONS[liftIndex]
    if not lift or not lift.entityId then return end

    helpMessage(HELP_MESSAGES.control)

    local liftEntityId = lift.entityId
    local currentCoords = GetEntityCoords(liftEntityId)
    local heightChange = 0.0
    local isMoving = false

    if not lift.vehicle then
        local vehicle = getVehicleOnLift(lift)
        if vehicle then
            if requestControl(vehicle, 800) and requestControl(liftEntityId, 800) then
                DetachEntity(vehicle, true, true)

                local vehicleCoords = GetEntityCoords(vehicle)
                local vehicleHeading = GetEntityHeading(vehicle)
                local zBase = (lift.lastZ or lift.coords.z)

                local liftOffset = vec4(
                    vehicleCoords.x - lift.coords.x,
                    vehicleCoords.y - lift.coords.y,
                    vehicleCoords.z - zBase,
                    vehicleHeading - lift.coords.w
                )

                SetVehicleEngineOn(vehicle, false, true, false)
                AttachEntityToEntity(vehicle, liftEntityId, 0, liftOffset.xyz,
                    0.0, 0.0, liftOffset.w, false, false, true, false, 2, true)
                lift.vehicle = vehicle
            end
        end
    end

    if IsControlPressed(0, 172) then
        if currentCoords.z < (lift.coords.z + 2.0) then
            heightChange = 0.005
            isMoving = true
        end
    elseif IsControlPressed(0, 173) then
        if currentCoords.z > lift.coords.z then
            heightChange = -0.005
            isMoving = true
        end
    elseif IsControlJustPressed(0, 38) then
        stopLoop(liftIndex)
        return
    end

    if isMoving then
        if not ACTIVE_SOUND then
            ACTIVE_SOUND = GetSoundId()
            PlaySoundFromEntity(ACTIVE_SOUND, 'helnius_mechanic_lift', liftEntityId, 'h_mechanic_soundset', false, 0)
        end
    elseif ACTIVE_SOUND then
        StopSound(ACTIVE_SOUND)
        ReleaseSoundId(ACTIVE_SOUND)
        ACTIVE_SOUND = nil
        PlaySoundFromEntity(-1, 'helnius_mechanic_stop', liftEntityId, 'h_mechanic_soundset', false, 0)
    end

    if heightChange ~= 0.0 then
        local newZ = currentCoords.z + heightChange
        SetEntityCoords(liftEntityId, currentCoords.x, currentCoords.y, newZ,
            false, false, false, false)
        lift.lastZ = newZ
    end
end

---@param liftIndex number
local function nearbyLift(liftIndex)
    if LIFT_LOOP then return end

    LIFT_LOOP = CreateThread(function()
        while LIFT_LOOP do
            local lift = LIFT_LOCATIONS[liftIndex]
            if IS_CONTROLLING then
                handleLiftControl(liftIndex)
            elseif not lift.controller then
                helpMessage(HELP_MESSAGES.start_controlling)

                if IsControlJustPressed(0, 38) then
                    IS_CONTROLLING = true
                    CURRENT_LIFT = liftIndex
                    TriggerServerEvent('carlift:startControl', liftIndex)
                end
            end
            Wait(0)
        end
    end)
end

RegisterNetEvent('carlift:sync', function(liftIndex, netId, controller, lastZ)
    local lift = LIFT_LOCATIONS[liftIndex]
    if not lift then return end

    if not netId and not controller then
        lift.controller = nil
        lift.entityId = nil
        lift.netId = nil
        return
    end

    local entityId
    local timeout = GetGameTimer() + 3000
    repeat
        entityId = NetworkGetEntityFromNetworkId(netId)
        Wait(50)
    until DoesEntityExist(entityId) or GetGameTimer() > timeout

    if not DoesEntityExist(entityId) then return end

    deleteNearbyObjects(LIFT_MODEL, lift.coords.xyz, 3.0, entityId)

    lift.netId = netId
    lift.entityId = entityId
    lift.controller = controller
    lift.lastZ = lastZ or lift.lastZ or lift.coords.z

    SetEntityCoords(entityId, lift.coords.x, lift.coords.y, lift.lastZ,
        false, false, false, true)
    NetworkRequestControlOfEntity(entityId)
    FreezeEntityPosition(entityId, true)
end)

CreateThread(function()
    while true do
        local playerPed = PlayerPedId()
        local playerCoords = GetEntityCoords(playerPed)
        local playerVehicle = GetVehiclePedIsIn(playerPed, false)

        if IS_CONTROLLING and CURRENT_LIFT then
            local lift = LIFT_LOCATIONS[CURRENT_LIFT]
            if lift then
                local distance = #(playerCoords - lift.coords.xyz)
                if distance > (INTERACTION_DISTANCE * 3.0) then
                    stopLoop(CURRENT_LIFT)
                end
            end

            Wait(250)
        else
            local closestIndex = getClosestLift(playerCoords)
            if closestIndex and playerVehicle == 0 then
                if not LIFT_LOOP then
                    nearbyLift(closestIndex)
                end
            elseif CLOSEST_CARLIFT then
                stopLoop(CLOSEST_CARLIFT)
            end

            CLOSEST_CARLIFT = closestIndex
            Wait(500)
        end
    end
end)

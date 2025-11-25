local LIFT_MODEL <const> = CONFIG.lift.model
local LIFT_LOCATIONS <const> = CONFIG.lift.locations
local ACTIVE_LIFTS = {}

---@param liftIndex number
---@return number
local function ensureLift(liftIndex)
    local lift = LIFT_LOCATIONS[liftIndex]
    if not lift then return 0 end

    if lift.netId then
        local entityId = NetworkGetEntityFromNetworkId(lift.netId)
        if DoesEntityExist(entityId) then
            return lift.netId
        end
    end

    local object = CreateObjectNoOffset(LIFT_MODEL, lift.coords.xyz, true, true, false)
    SetEntityHeading(object, lift.coords.w or 0.0)
    FreezeEntityPosition(object, true)

    local netId = NetworkGetNetworkIdFromEntity(object)
    lift.netId = netId
    return netId
end

RegisterNetEvent('carlift:startControl', function(liftIndex)
    local _source = source
    local lift = LIFT_LOCATIONS[liftIndex]
    if not lift then return end
    if ACTIVE_LIFTS[liftIndex] then return end

    ACTIVE_LIFTS[liftIndex] = _source
    local netId = ensureLift(liftIndex)
    TriggerClientEvent('carlift:sync', -1, liftIndex, netId, _source, lift.lastZ)
end)

RegisterNetEvent('carlift:stopControl', function(liftIndex, lastZ)
    local _source = source
    if ACTIVE_LIFTS[liftIndex] ~= _source then return end
    ACTIVE_LIFTS[liftIndex] = nil

    local lift = LIFT_LOCATIONS[liftIndex]
    if not lift then return end

    lift.lastZ = lastZ or lift.lastZ or lift.coords.z
    local entityId = lift.netId and NetworkGetEntityFromNetworkId(lift.netId)
    if entityId and DoesEntityExist(entityId) then
        FreezeEntityPosition(entityId, true)
        SetEntityCoords(entityId, lift.coords.x, lift.coords.y, lift.lastZ, false, false, false)
    end

    LIFT_LOCATIONS[liftIndex] = lift
    TriggerClientEvent('carlift:sync', -1, liftIndex, lift.netId, nil, lift.lastZ)
end)

AddEventHandler('playerDropped', function()
    local _source = source
    for liftIndex, controller in pairs(ACTIVE_LIFTS) do
        if controller == _source then
            ACTIVE_LIFTS[liftIndex] = nil
            local lift = LIFT_LOCATIONS[liftIndex]
            if lift then
                local entityId = lift.netId and NetworkGetEntityFromNetworkId(lift.netId)
                if entityId and DoesEntityExist(entityId) then
                    FreezeEntityPosition(entityId, true)
                end

                TriggerClientEvent('carlift:sync', -1, liftIndex, lift.netId, nil, lift.lastZ)
            end
        end
    end
end)

CreateThread(function()
    while true do
        for liftIndex, lift in pairs(LIFT_LOCATIONS) do
            local entityId = lift.netId and NetworkGetEntityFromNetworkId(lift.netId)
            if not entityId or not DoesEntityExist(entityId) then
                local netId = ensureLift(liftIndex)
                TriggerClientEvent('carlift:sync', -1, liftIndex, netId, nil, lift.lastZ)
            end
        end

        Wait(10000)
    end
end)

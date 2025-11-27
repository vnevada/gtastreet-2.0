local vCore
CreateThread(function()
    while GetResourceState('vCore') ~= 'started' do
        Wait(100)
    end

    repeat
        vCore = exports['vCore']:getCore()
        Wait(100)
    until vCore ~= nil

    print('[v] vCore loaded successfully!')
end)




local oxDoor = exports.ox_doorlock


local function tryLockpickVehicle()
    local playerPed = cache.ped or PlayerPedId()
    local coords = GetEntityCoords(playerPed)
    
    local vehicle = lib.getClosestVehicle(coords, 2.0, true)
    
    if not vehicle then return false end

    if GetVehicleDoorLockStatus(vehicle) == 1 then
        lib.notify({type = 'inform', description = 'Vehicle is already unlocked'})
        return false
    end

    if lib.skillCheck({'easy', 'medium'}, {'w', 'a', 's', 'd'}) then
        SetVehicleDoorsLocked(vehicle, 1)
        SetVehicleDoorsLockedForAllPlayers(vehicle, false)
        lib.notify({type = 'success', description = 'Vehicle unlocked!'})
        return true
    else
        lib.notify({type = 'error', description = 'Failed to pick vehicle lock'})
        return true
    end
end

local function tryLockpickDoor()
    local playerPed = cache.ped or PlayerPedId()
    local coords = GetEntityCoords(playerPed)

    local doorId = oxDoor:getClosestDoorId(coords, 3.0)

    if not doorId then
        lib.notify({type = 'error', description = 'No door found nearby'})
        return false
    end

    local doorData = lib.callback.await('item-RegisterForUsed:getDoorData', false, doorId)

    if not doorData then
        lib.notify({type = 'error', description = 'Could not get door data'})
        return false
    end

    if doorData.state == 0 then
        lib.notify({type = 'inform', description = 'Door is already unlocked'})
        return false
    end

    local STAGE_AMOUNT = 5
    local MAX_ERRORS = 3
    local success = exports["2na_lockpick"]:createGame(STAGE_AMOUNT, MAX_ERRORS)

    if success then
        local doorData = lib.callback.await('item-RegisterForUsed:setDoorState', false, doorId, 0)
        
        vCore.Util.dumpTable(doorData)

        lib.notify({type = 'success', description = 'Door unlocked!'})
        return true
    else
        lib.notify({type = 'error', description = 'Failed to pick lock'})
        return true
    end
end

local function tryContainerRobbery()
    if GetResourceState('vContainerRobbery') ~= 'started' then return false end
    return false
end

local function useLockpick(data, slot)
    
    -- if tryLockpickVehicle() then
    --     return true  
    -- end

    if tryLockpickDoor() then
        return true  
    end

    if tryContainerRobbery() then
        return true
    end

    lib.notify({type = 'error', description = 'Nothing to lockpick nearby'})
    return false 
end

exports('useLockpick', useLockpick)
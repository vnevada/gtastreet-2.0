RegisterNetEvent('peuren_gruppe6:removeObject', function(netId)
    if not netId then return end

    local src = source
    if not src then return end

    local object = NetworkGetEntityFromNetworkId(netId)
    while not DoesEntityExist(object) do Wait(100) end

    Citizen.CreateThread(function()
        while NetworkGetEntityOwner(object) == -1 do
            Citizen.Wait(100)
        end

        local owner = NetworkGetEntityOwner(object)
        DeleteEntity(object)
    end)
end)

RegisterNetEvent('peuren_gruppe6:removeVehicle', function(netId)
    if not netId then return end

    local object = NetworkGetEntityFromNetworkId(netId)
    while not DoesEntityExist(object) do Wait(100) end

    Citizen.CreateThread(function()
        while NetworkGetEntityOwner(object) == -1 do
            Citizen.Wait(100)
        end

        local owner = NetworkGetEntityOwner(object)
        DeleteEntity(object)
    end)
end)

RegisterNetEvent('peuren_gruppe6:setBagCarryingState', function(bool)
    Player(source).state.isHoldingBag = bool
end)

RegisterNetEvent('peuren_gruppe6:addBagInVehicle', function(id, veh, data)
    if not id or veh == 0 or not data then return end

    local source = source

    local job = lib.Groups.Get(source, id)
    if not job then return end

    local vehicle, attemps = NetworkGetEntityFromNetworkId(veh), 100
    while not DoesEntityExist(vehicle) and attemps > 0 do
        Wait(100)
        vehicle = NetworkGetEntityFromNetworkId(veh)
        attemps -= 1
    end

    local cargo = Entity(vehicle).state.gruppe6JobTruck or {}
    if not cargo then
        print('ADD: No cargo state found on vehicle:', veh, json.encode(cargo, { indent = true }))
        return
    end

    local offset, newOffsets = Utils.GetCargoTrunkOffset(data, cargo)
    if not offset or not newOffsets then return end

    local model = Config.Contracts[job.args.job].bag.model
    newOffsets[#newOffsets].model = model

    Entity(vehicle).state:set('gruppe6JobTruck', newOffsets, true)
end)

RegisterNetEvent('peuren_gruppe6:removeBagFromVehicle', function(id, veh)
    if not id or veh == 0 then return end

    local source = source

    local job = lib.Groups.Get(source, id)
    if not job then return end

    local vehicle, attemps = NetworkGetEntityFromNetworkId(veh), 100
    while not DoesEntityExist(vehicle) and attemps > 0 do
        Wait(100)
        vehicle = NetworkGetEntityFromNetworkId(veh)
        attemps -= 1
    end

    local cargo = Entity(vehicle).state.gruppe6JobTruck or {}
    if not cargo then
        print('REMOVE: No cargo state found on vehicle:', veh, json.encode(cargo, { indent = true }))
        return
    end

    table.remove(cargo, #cargo)
    Entity(vehicle).state:set('gruppe6JobTruck', cargo, true)
end)

RegisterNetEvent('peuren_gruppe6:updateTrunkState', function(veh, cargo)
    if veh == 0 then return end

    local vehicle, attemps = NetworkGetEntityFromNetworkId(veh), 50
    while not DoesEntityExist(vehicle) and attemps > 0 do
        Wait(100)
        vehicle = NetworkGetEntityFromNetworkId(veh)
        attemps -= 1
    end

    Entity(vehicle).state:set('gruppe6JobTruck', cargo, true)
end)

RegisterNetEvent('peuren_gruppe6:updateContainerState', function(netId, value)
    if netId == 0 then return end

    local container = NetworkGetEntityFromNetworkId(netId)
    if not DoesEntityExist(container) then return end

    Entity(container).state:set('container', value, true)
end)

RegisterNetEvent('peuren_gruppe6:toggleContainerDoors', function(netId, state)
    if netId == 0 then return end

    local container = NetworkGetEntityFromNetworkId(netId)
    if not DoesEntityExist(container) then return end

    Entity(container).state:set('containerDoors', state, true)
end)
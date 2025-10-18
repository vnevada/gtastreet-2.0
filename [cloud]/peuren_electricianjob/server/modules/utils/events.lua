---@param netId number
RegisterNetEvent('peuren_electricianjob:removeVehicle', function(netId)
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

---@param netId number
RegisterNetEvent('peuren_electricianjob:removePed', function(netId)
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

---@param netId number
RegisterNetEvent('peuren_electricianjob:removeObject', function(netId)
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

lib.Framework.RegisterCallback('peuren_electricianjob:getProfile', function(source, cb)
    local name = lib.Framework.GetCharName(source)
    if not name then return end

    cb({ name = name })
end)
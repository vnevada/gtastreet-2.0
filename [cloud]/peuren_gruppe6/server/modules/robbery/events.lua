RegisterNetEvent('peuren_gruppe6:server:robbery:requestConfirm', function(id, netId)
    if not id or not netId then return end

    source = source

    local result = lib.Groups.Get(source, id)
    if not result then return end

    local player = lib.Framework.GetIdentifierID(result.owner)
    if not player then return end

    TriggerClientEvent('peuren_gruppe6:client:robbery:requestConfirm', player, id, source, netId)
end)

RegisterNetEvent('peuren_gruppe6:server:robbery:confirmResult', function(data)
    if not data then return end

    source = source

    local response = data.response and lib.Locale("robbery_confirmed_yes") or lib.Locale("robbery_confirmed_no")
    TriggerClientEvent("peuren_lib:notify", data.target, response, nil, data.response and "success" or "error")
    TriggerClientEvent("peuren_lib:notify", data.target, lib.Locale("robbery_confirm_sent"), nil, "success")

    if data.response then
        local vehicle = NetworkGetEntityFromNetworkId(data.netId)
        local state = Entity(vehicle).state
        if not state then return end

        if math.random(1, 100) >= Config.Robbery.callPoliceChance and Config.Dispatch.enabled then
            Config.Dispatch.pos = GetEntityCoords(vehicle)
            lib.Dispatch(Config.Dispatch)
        end
    
        -- Start robbery
        state:set('isBeingRobbed', true, true)
        state:set('isRobbed', true, false)
        TriggerClientEvent('peuren_gruppe6:client:startRobbery', -1, data.id, data.netId, data.state)
    end
end)

lib.Framework.RegisterCallback('peuren_gruppe6:robbery:TakeMoney', function(source, cb, id, netId, cargo)
    if not source or not id or not netId then return cb(false) end
    
    local vehicle = NetworkGetEntityFromNetworkId(netId)
    local state = Entity(vehicle).state
    if not state then return cb(false) end

    local result = lib.Groups.Get(source, id)
    if not result then return cb(false) end

    if not state.isBeingRobbed and not state.isRobbed then
        return cb(false)
    end

    local rewards = Config.Robbery.rewards
    if not rewards then return cb(false) end
    
    if not cargo then
        TriggerClientEvent("peuren_lib:notify", source, lib.Locale("robbery_vehicle_empty"), nil, "error")
        return cb(false)
    end

    if #cargo <= 0 then
        TriggerClientEvent("peuren_lib:notify", source, lib.Locale("robbery_vehicle_empty"), nil, "error")
        return cb(false)
    end

    math.randomseed(os.time())
    local amount = math.random(rewards.amount.min, rewards.amount.max) * #cargo

    if rewards.type == 'item' then
        local canAdd = lib.Inventory.AddItem(source, rewards.name, amount)
        if not canAdd then return cb(false) end
    else
        lib.Framework.Money.Give(source, amount, rewards.name)
    end

    for _,v in pairs(cargo) do
        local object = NetworkGetEntityFromNetworkId(v.netId)
        while not DoesEntityExist(object) do Wait(100) end
    
        Citizen.CreateThread(function()
            while NetworkGetEntityOwner(object) == -1 do
                Citizen.Wait(100)
            end
    
            local owner = NetworkGetEntityOwner(object)
            TriggerClientEvent('peuren_gruppe6:client:removeObject', owner > 0 and owner or source, v.netId)
        end)
    end

    state:set('cargo', {}, true)
    state:set('isRobbed', true, true)
    Entity(vehicle).state:set('gruppe6JobTruck', {}, true)

    local contract = Contracts.Data[result.owner][result.args.job]
    if not contract then return end

    -- Free up locations when contract is robbed
    Contracts.FreeLocations(result.owner, result.args.job)

    contract.location = {}
    result.args.robbed = true
    lib.Groups.SendEvent(source, id, 'peuren_gruppe6:client:contract:next', contract)
    lib.Groups.Update(source, id, result)

    return cb(true)
end)

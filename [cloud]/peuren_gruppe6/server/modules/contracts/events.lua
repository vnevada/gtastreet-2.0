if Config.TabletItem then
    lib.Inventory.RegisterUsableItem(Config.TabletItem, function(source)
        TriggerClientEvent('peuren_gruppe6:OpenTablet', source)
    end)
end

lib.Framework.RegisterCallback('peuren_gruppe6:getContracts', function(source, cb)
    if not source then return cb(nil) end

    local id = lib.Framework.GetIdentifier(source)
    if not id then return cb(false) end

    local result = Contracts.CheckContracts(id)
    cb(result)
end)

lib.Framework.RegisterCallback('peuren_gruppe6:takeContract', function(source, cb, groupId, data)
    if not groupId or not data then return cb(nil) end

    local id = lib.Framework.GetIdentifier(source)
    if not id then return cb(false) end

    local job = lib.Groups.Get(source, groupId)
    if not job then return cb(false) end
    local contract = Contracts.Get(id, data.type)
    local cfg = Utils.DeepCopy(Config.Contracts[data.type])

    if type(contract.cooldown) == "number" and contract.cooldown < os.time() then
        contract = nil
        Contracts.Create(id, data.type, cfg)
    end

    job.args.token = exports['peuren_lib']:GetResourceSessionToken('peuren_gruppe6')
    job.args.job = data.type
    lib.Groups.Update(source, groupId, job)

    local result = Contracts.GetNextLocation(id, data.type)
    if not result then
        TriggerClientEvent("peuren_lib:notify", source, lib.Locale("contract_failed_no_locations"), nil, "error")
        return cb(nil)
    end
    
    lib.Groups.SendEvent(source, groupId, 'peuren_gruppe6:contract:pickup', result)

    cb(result)
end)

RegisterNetEvent('peuren_gruppe6:server:contract:next', function(data, source)
    if not data then return end

    local job = lib.Groups.Get(source, data.groupId)
    if not job then return end

    local contract = Contracts.Get(job.owner, data.data.type)
    if not contract then return end

    job.args.completed += 1
    job.args.earnings += contract.rewards.Money.amount

    local result = Contracts.GetNextLocation(job.owner, data.data.type)
    if not result then
        Contracts.Remove(job.owner, data.data.type)
        job.args.finished = true
    end

    lib.Groups.Update(source, data.groupId, job)
    lib.Groups.SendEvent(source, data.groupId, 'peuren_gruppe6:client:contract:next', result)
end)
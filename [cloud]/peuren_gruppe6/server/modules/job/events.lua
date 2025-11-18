lib.Framework.RegisterCallback('peuren_gruppe6:job:CreateGroup', function(source, cb, data)
    local inGroup = lib.Groups.IsPlayerInGroup(source)
    if inGroup then return cb(false) end

    local result = lib.Groups.Set(source, {
        started = false,
        robbed = false,
        finished = false,
        earnings = 0,
        completed = 0,
        container = false,
        ped = false,
        veh = false,
        loaded = false,
        vehRetured = false,
        client = {},
    }, Config.GroupMemberLimit)

    cb(result)
end)

lib.Framework.RegisterCallback('peuren_gruppe6:getAvailableGroups', function(source, cb)
    cb(lib.Groups.GetJobGroups())
end)

lib.Framework.RegisterCallback('peuren_gruppe6:job:JoinGroup', function(source, cb, data)
    if not source or not data and not data.password then return cb(false) end
    cb(lib.Groups.AddMember(source, data.id, data.password))
end)

lib.Framework.RegisterCallback('peuren_gruppe6:job:LeaveGroup', function(source, cb, id)
    if not source or not id then return cb(false) end

    local result = lib.Groups.RemoveMember(source, id)
    if not result then return end

    Interface.UpdateGroup(source, id, 'start-job', result)
    cb(result)
end)

lib.Framework.RegisterCallback('peuren_gruppe6:job:KickMember', function(source, cb, data)
    if not source or not data then return cb(false) end

    local result = lib.Groups.RemoveMember(data.player.source, data.id)
    if not result then return cb(result) end

    Interface.UpdateGroup(source, data.id, 'start-job', result)
    cb(result)
end)

lib.Framework.RegisterCallback('peuren_gruppe6:job:AddBag', function(source, cb, id)
    if not source or not id then return cb(nil) end

    local job = lib.Groups.Get(source, id)
    if not job then return cb(false) end

    local bag = Config.Contracts[job.args.job].bag
    if not bag.item then return cb(false) end

    if not job.args.veh or not job.args.loaded then
        return cb(false)
    end

    lib.Inventory.AddItem(source, bag.item, 1)
    cb(true)
end)

lib.Framework.RegisterCallback('peuren_gruppe6:job:RemoveBag', function(source, cb, id)
    if not source or not id then return cb(nil) end

    local job = lib.Groups.Get(source, id)
    if not job then return cb(false) end

    local bag = Config.Contracts[job.args.job].bag
    if not bag.item then return cb(false) end

    if not job.args.veh or not job.args.loaded then
        return cb(false)
    end

    if not lib.Inventory.HasPlayerItem(source, bag.item, 1) then
        return cb(false)
    end

    lib.Inventory.RemoveItem(source, bag.item, 1)
    cb(true)
end)

lib.Framework.RegisterCallback('peuren_gruppe6:job:CheckGroupOwnership', function(source, cb, groupId)
    if not source or not groupId then return cb(nil) end

    local result = lib.Groups.Get(source, groupId)
    if not result then return cb(false) end

    local id = lib.Framework.GetIdentifier(source)
    if not id then return cb(false) end

    cb(result.owner == id)
end)

lib.Framework.RegisterCallback('peuren_gruppe6:job:StartJob', function(source, cb, groupId)
    if not source or not groupId then return cb(nil) end

    local result = lib.Groups.Get(source, groupId)
    if not result then return cb(false) end

    result.args.token = exports['peuren_lib']:GetResourceSessionToken('peuren_gruppe6')
    result.args.started = true

    while not result.args.token do
        Wait(100)
        result.args.token = exports['peuren_lib']:GetResourceSessionToken('peuren_gruppe6')
    end

    lib.Groups.Update(source, groupId, result)
    lib.Groups.SendEvent(source, groupId, 'peuren_gruppe6:client:StartJob', result)
    Wait(100)

    if Config.TabletItem and not lib.Inventory.HasPlayerItem(source, Config.TabletItem, 1) then
        lib.Inventory.AddItem(source, Config.TabletItem, 1)
    end

    Interface.UpdateGroup(source, groupId, 'start-job', result)
    lib.Logs.Send('started_job', 'Job started', 'Gruppe 6 job has been started!', source, nil, true)

    cb(true)
end)

lib.Framework.RegisterCallback('peuren_gruppe6:job:EndJob', function(source, cb, data)
    if not source or not data then return cb(nil) end

    if not data.penalty and Config.JobXPQuitPenalty then
        Ranks.RemoveRankXP(source, Config.JobXPQuitPenalty)
    end

    local result = lib.Groups.Remove(source, data.id)
    Interface.UpdateGroup(source, data.id, 'start-job', result)
    lib.Logs.Send('ended_job', 'Job ended', 'Gruppe 6 job has been ended!', source, nil, true)
    
    cb(result)
end)

local function GiveRewards(source, groupId, contract)
    if not source or not groupId or not contract then return end

    local rewards = contract.rewards
    if not rewards then return end

    local result = lib.Groups.Get(source, groupId)
    if not result then return end
    
    local payout = 0

    if rewards.Money then
        payout = contract.bags * rewards.Money.amount

        if rewards.Money?.groupMultiplier then
            payout *= result.pCount
        end
    end

    local experiance = 0

    if rewards.Rank then
        experiance = contract.bags * rewards.Rank.amount * result.pCount

        if rewards.Rank?.groupMultiplier then
            experiance *= result.pCount
        end
    end

    for _,v in pairs(result.players) do
        local pay = math.ceil(payout / result.pCount)
        local xp = math.ceil(experiance / result.pCount)

        if pay > 0 then
            lib.Framework.Money.Give(v.source, pay, rewards.Money.account)
        end

        if xp > 0 then
            Ranks.AddRankXP(v.source, xp)
        end

        lib.Logs.Send('paid_job', 'Paid', ('Gruppe 6 worker got paid $%s and gained %s XP!'):format(pay, xp), v.source, nil, true)

        Wait(100)
    end

    return true
end

lib.Framework.RegisterCallback('peuren_gruppe6:job:GiveRewards', function(source, cb, groupId)
    if not groupId then return cb(nil) end

    local result = lib.Groups.Get(source, groupId)
    if not result then return cb(false) end

    local contract = Contracts.Get(result.owner, result.args.job)
    if not contract then return cb(nil) end

    if not result.args.robbed then
        local rewarded = GiveRewards(source, groupId, contract)
        if not rewarded then return end
    end

    result.args.job = nil
    result.args.vehRetured = true

    lib.Groups.Update(source, groupId, result)
    Interface.UpdateGroup(source, groupId, 'start-job', nil)
    lib.Groups.Remove(source, groupId)

    cb(result)
end)

RegisterNetEvent('peuren_gruppe6:server:VehicleSpawned', function(groupId, veh)
    if not groupId or not veh then return end

    local job = lib.Groups.Get(source, groupId)
    if not job then return end

    local vehicle, attemps = NetworkGetEntityFromNetworkId(veh), 50
    while not DoesEntityExist(vehicle) and attemps > 0 do
        Wait(100)
        vehicle = NetworkGetEntityFromNetworkId(veh)
        attemps -= 1
    end

    Entity(vehicle).state:set('gruppe6JobTruck', {}, true)

    job.args.loaded = true
    job.args.veh = veh
    lib.Groups.Update(source, groupId, job)
end)
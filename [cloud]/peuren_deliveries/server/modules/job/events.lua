local ending = {}
local busyStates = {}

lib.Framework.RegisterCallback('peuren_deliveries:job:CreateGroup', function(source, cb, data)
    local inGroup = lib.Groups.IsPlayerInGroup(source)
    if inGroup then return cb(false) end

    local result = lib.Groups.Set(source, {
        vehRetured = false,
        finished = false,
        completed = 0,
        earnings = 0,
        started = false,
        type = false,
        job = false,
        veh = false,
        props = {},
        client = {},
    }, Config.GroupMemberLimit)

    if ending[result.groupId] then
        ending[result.groupId] = nil
    end

    busyStates[result.groupId] = {}

    cb(result)
end)

lib.Framework.RegisterCallback('peuren_deliveries:getAvailableGroups', function(source, cb)
    cb(lib.Groups.GetJobGroups())
end)

lib.Framework.RegisterCallback('peuren_deliveries:job:JoinGroup', function(source, cb, data)
    if not source or not data and not data.password then return cb(false) end
    cb(lib.Groups.AddMember(source, data.id, data.password))
end)

lib.Framework.RegisterCallback('peuren_deliveries:job:LeaveGroup', function(source, cb, id)
    if not source or not id then return cb(false) end

    local result = lib.Groups.RemoveMember(source, id)
    if not result then return cb(result) end

    Interface.UpdateGroup(source, id, 'start-job', result)
    cb(result)
end)

lib.Framework.RegisterCallback('peuren_deliveries:job:KickMember', function(source, cb, data)
    if not source or not data then return cb(false) end

    local result = lib.Groups.RemoveMember(data.player.source, data.id)
    if not result then return cb(result) end

    Interface.UpdateGroup(source, data.id, 'start-job', result)
    cb(result)
end)

lib.Framework.RegisterCallback('peuren_deliveries:isGroupOwner', function(source, cb, groupId)
    if not source or not groupId then return cb(nil) end

    local result = lib.Groups.Get(source, groupId)
    if not result then return cb(false) end

    local id = lib.Framework.GetIdentifier(source)
    if not id then return cb(false) end

    cb(result.owner == id)
end)

lib.Framework.RegisterCallback('peuren_deliveries:job:StartJob', function(source, cb, data)
    if not source or not data then return cb(nil) end

    local result = lib.Groups.Get(source, data.id)
    if not result then return cb(false) end

    local jobData = Config.Jobs[data.job]
    if not jobData then return cb(false) end

    local packages = Jobs.GetAvailablePackages(data.job, data.type)
    if type(packages) == 'string' then
        TriggerClientEvent("peuren_lib:notify", source, lib.Locale(packages), nil, "error")
        return cb(false)
    end

    if data.job == 'mailboy' and result.pCount > 1 then
        TriggerClientEvent("peuren_lib:notify", source, lib.Locale('job_type_not_supported'), nil, "error")
        return cb(false)
    end

    if data.type == 'deliver' then 
        Stock.RemoveStock(Config.Jobs[data.job].stock, packages or 0)
    end
    
    result.args.job = data.job
    result.args.type = data.type
    result.args.started = true
    result.args.packages = packages
    result.args.stops = Jobs.GenerateJobStops(data.job, data.type, packages)
    result.args.token = exports['peuren_lib']:GetResourceSessionToken('peuren_deliveries')
    Wait(100)
    
    lib.Groups.Update(source, data.id, result)
    lib.Groups.SendEvent(source, data.id, 'peuren_deliveries:client:StartJob', result)
    Interface.UpdateGroup(source, data.id, 'start-job', result)
    lib.Logs.Send('started_job', 'Job started', ('Delivery job has been started, job type is %s!'):format(data.type), source, nil, true)

    if Queue.Add(data.id) then
        cb(true)
    else
        cb(false)
    end
end)

lib.Framework.RegisterCallback('peuren_deliveries:server:EndJob', function(source, cb, data)
    if not source or not data then return cb(nil) end

    local id = data.id
    Wait(10 * math.random(1, 5))

    if ending[id] then
        return cb(false)
    end

    local job = lib.Groups.Get(source, id)
    if not job then return cb(false) end

    if not job.args.veh or job.args.veh == 0 then
        TriggerClientEvent("peuren_lib:notify", source, lib.Locale('job_loading_wait'), nil, "error")
        return cb(false)
    end

    job.args.vehRetured = true
    ending[id] = true

    CreateThread(function()
        if data.finished and job.args.type == 'pickup' then
            for _,v in pairs(job.args.stops) do
                if v.completed then
                    Stock.AddStock(Config.Jobs[job.args.job].stock, v.amount)
                end
                Wait(100)
            end
        elseif not data.finished and job.args.type == 'deliver' then
            Stock.AddStock(Config.Jobs[job.args.job].stock, job.args.packages)
        end
    end)
    
    if data.finished then
        Jobs.GiveRewards(id, source)
    end
    
    lib.Groups.Remove(source, id)
    Interface.UpdateGroup(source, id, 'start-job', nil)
    lib.Logs.Send('ended_job', 'Job ended', 'Delivery job has been ended!', source, nil, true)

    cb(true)
end)

RegisterNetEvent('peuren_deliveries:server:VehicleLoaded', function(data)
    if not data then return end
    lib.Groups.SendEvent(source, data.data.groupId, 'peuren_deliveries:client:VehicleLoaded', data)
end)

RegisterNetEvent('peuren_deliveries:server:NextStop', function(source, data)
    if not source or not data then return end

    local groupId = data.args.groupId
    local job = lib.Groups.Get(source, groupId)
    if not job then return end

    local rewards = Config.Jobs[job.args.job].rewards
    if not rewards then return end

    job.args.stops[data.location.id].completed = true
    job.args.completed += 1
    job.args.earnings += rewards.perStop
    
    local location = Jobs.NextLocation(job.args.stops, job.args.stops[data.location.id].location.pos)
    if not location then
        job.args.finished = true
        lib.Groups.SendEvent(source, groupId, 'peuren_deliveries:client:FinishedStops', data)
    else
        data.location = location
        lib.Groups.SendEvent(source, groupId, 'peuren_deliveries:client:NextStop', data)
    end

    lib.Groups.Update(source, groupId, job)
end)

RegisterNetEvent('peuren_deliveries:server:VehicleSpawned', function(groupId, veh)
    if not groupId or not veh then return end

    local job = lib.Groups.Get(source, groupId)
    if not job then return end

    local vehicle = NetworkGetEntityFromNetworkId(veh)
    if not DoesEntityExist(vehicle) then return end

    Entity(vehicle).state:set('deliveryJobTruck', true, true)

    job.args.veh = veh
    Queue.SetVehicleSpawned(groupId)
    lib.Groups.Update(source, groupId, job)
end)

RegisterNetEvent('peuren_deliveries:server:EntitiesSpawned', function(groupId, entities)
    if not groupId or not entities then return end

    local job = lib.Groups.Get(source, groupId)
    if not job then return end

    job.args.props = entities
    lib.Groups.Update(source, groupId, job)
end)

RegisterNetEvent('peuren_deliveries:resetBusyState', function(id, task)
    if not busyStates[id] then
        return
    end

    busyStates[id][task] = nil
end)

---@param source number
---@param cb function
---@param data table
lib.Framework.RegisterCallback('peuren_deliveries:getBusyState', function(source, cb, data)
    if not busyStates[data.id] then
        busyStates[data.id] = {}
    end

    if not busyStates[data.id][data.task] then
        cb(false)
        busyStates[data.id][data.task] = source
        return
    end

    cb(true)
end)
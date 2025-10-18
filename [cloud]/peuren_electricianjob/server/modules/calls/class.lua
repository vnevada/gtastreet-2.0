Calls = {
    Data = {},
    Groups = {},
    Blackout = false,

    ---@param zone table
    ---@return table
    GetRandomProblems = function(zone)
        local taskAmount = math.random(1, #zone.tasks)
        local tasks = Utils.DeepCopy(zone.tasks)
        local problems = {}

        for i = 1, taskAmount do
            local problemId = math.random(1, #tasks)
            problems[#problems + 1] = tasks[problemId]
            table.remove(tasks, problemId)
        end

        return problems
    end,

    ---@param source number
    ---@param groupId string
    ---@param callId number
    ---@return table|boolean
    TakeCall = function(source, groupId, callId)
        local call = Calls.Data[callId]
        if not call then return false end

        if call.taken then
            return false
        end

        call.taken = true
        Calls.Data[call.id] = call
        Calls.Groups[groupId] = call

        lib.Groups.SendGlobalJobEvent('peuren_electricianjob:client:updateCalls', Calls.Data)
        lib.Groups.SendEvent(source, groupId, 'peuren_electricianjob:Electrician:NewTask', call)

        return call
    end,

    ---@param source number
    ---@param groupId string
    ---@param completed boolean
    ---@return boolean
    Remove = function(source, groupId, completed)
        if not source or not groupId then return false end

        local data = Calls.Groups[groupId]
        if not data then return false end

        if completed then
            local job = lib.Groups.Get(source, groupId)
            if not job then return false end

            job.args.completed += 1
            job.args.earnings += data.pay
            lib.Groups.Update(source, groupId, job)

            lib.Groups.SendEvent(source, groupId, 'peuren_electricianjob:Electrician:FinishTasks')
            Calls.Groups[groupId] = nil
            Calls.Data[data.id].down = false
            Calls.Data[data.id].taken = false
            
            local cfg = Utils.DeepCopy(Config.Job)
            local outages = Calls.GetCount()
            
            if cfg.blackout.enabled and Calls.Blackout and outages < cfg.blackout.minReportedPowerOutages then
                lib.Weather.Blackout(false)
                Calls.Blackout = false

                if cfg.blackout.sendNotification then
                    TriggerClientEvent("peuren_lib:notify", -1, lib.Locale('reported_big_power_outage_fixed'), nil, "success")
                end
            end

        else
            lib.Groups.SendEvent(source, groupId, 'peuren_electricianjob:Electrician:FinishTasks')
            Calls.Data[data.id].taken = false
            Calls.Groups[groupId] = nil
        end
        
        lib.Groups.SendGlobalJobEvent('peuren_electricianjob:client:updateCalls', Calls.Data)
        return true
    end,

    ---@return number
    GetCount = function()
        local count = 0
        
        for _, v in pairs(Calls.Data) do
            if v.down then
                count += 1
            end
        end

        return count
    end,

    ---@return nil
    Init = function()
        local cfg = Utils.DeepCopy(Config.Job)

        CreateThread(function()
            while true do
                for id, call in pairs(Config.Locations) do
                    math.randomseed(os.time() + id)
                    if (not Calls.Data[id] or not Calls.Data[id].down) and math.random(1, 100) <= call.breakChance then
                        local problems = Calls.GetRandomProblems(call)
                        Calls.Data[id] = {
                            problems = problems,
                            pos = call.pos,
                            taken = false,
                            down = true,
                            pay = math.random(cfg.rewards.amount.min, cfg.rewards.amount.max) * #problems,
                            id = id
                        }
                    end
                end

                local outages = Calls.GetCount()
                if cfg.blackout.enabled and not Calls.Blackout and outages >= cfg.blackout.minReportedPowerOutages then
                    lib.Weather.Blackout(true)
                    Calls.Blackout = true

                    if cfg.blackout.sendNotification then
                        TriggerClientEvent("peuren_lib:notify", -1, lib.Locale('reported_big_power_outage'), nil, "error")
                    end
                elseif cfg.blackout.enabled and Calls.Blackout and outages < cfg.blackout.minReportedPowerOutages then
                    lib.Weather.Blackout(false)
                    Calls.Blackout = false

                    if cfg.blackout.sendNotification then
                        TriggerClientEvent("peuren_lib:notify", -1, lib.Locale('reported_big_power_outage_fixed'), nil, "success")
                    end
                end

                lib.Groups.SendGlobalJobEvent('peuren_electricianjob:client:updateCalls', Calls.Data)
                Wait(cfg.timeBetweenNewCalls.min * 60 * 1000 + cfg.timeBetweenNewCalls.sec * 1000)
            end
        end)
    end
}

local busyStates = {}

RegisterNetEvent('peuren_electricianjob:Electrician:FinishTask', function(groupId, task, skill)
    if not groupId or not task or not skill then return end

    source = source

    if not busyStates[groupId] or not busyStates[groupId][task] then
        PRINT('[ERROR] - Electrician FinishTask called without setting busy state')
        return
    end

    if busyStates[groupId][task] ~= source then
        TriggerClientEvent("peuren_lib:notify", source, lib.Locale('electrical_task_busy'), nil, "error")
        return
    end

    local pData = Players.Get(source)
    if not pData then return end

    local skillData = Config.Skills[pData.skills[skill]?.Level or 1].GainPerAction
    Players.AddSkillXP(source, skill, math.random(skillData.min, skillData.max))

    busyStates[groupId][task] = nil
    lib.Groups.SendEvent(source, groupId, 'peuren_electricianjob:Electrician:RemoveTask', task)
end)

RegisterNetEvent('peuren_electricianjob:Electrician:FinishTasks', function(data)
    if not data then return end

    Electrician.SetTask(source, data.groupId)
    lib.Groups.SendEvent(source, data.groupId, 'peuren_electricianjob:Electrician:FinishTasks')
end)

RegisterNetEvent('peuren_electricianjob:resetBusyState', function(id, task)
    if not busyStates[id] then
        return
    end

    busyStates[id][task] = nil
end)

---@param source number
---@param cb function
---@param data table
lib.Framework.RegisterCallback('peuren_electricianjob:getBusyState', function(source, cb, data)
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
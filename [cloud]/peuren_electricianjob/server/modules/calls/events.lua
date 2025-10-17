local tabletItem = Config.TabletItem

if tabletItem then
    ---@param source number
    lib.Inventory.RegisterUsableItem(tabletItem, function(source)
        TriggerClientEvent('peuren_electricianjob:client:OpenTablet', source)
    end)
end

---@param source number
---@param cb function
---@param id string
---@param callId number
lib.Framework.RegisterCallback('peuren_electricianjob:TakeCall', function(source, cb, id, callId)
    if not source or not id or not callId then return cb(false) end
    cb(Calls.TakeCall(source, id, callId))
end)

---@param source number
---@param cb function
lib.Framework.RegisterCallback('peuren_electricianjob:getOutageCalls', function(source, cb)
    cb(Calls.Data)
end)

---@param source number
---@param cb function
---@param id string
lib.Framework.RegisterCallback('peuren_electricianjob:CancelCall', function(source, cb, id)
    if not source or not id then return cb(false) end
    cb(Calls.Remove(source, id, false))
end)

---@param groupId string
---@param task table
---@param state boolean
RegisterNetEvent('peuren_electricianjob:Electrician:SetTaskBusy', function(groupId, task, state)
    if not groupId or not task or not state then return end

    lib.Groups.SendEvent(source, groupId, 'peuren_electricianjob:Electrician:UpdateTaskState', { task = task, busy = state })
end)

---@param groupId string
---@param task table
---@param type string
RegisterNetEvent('peuren_electricianjob:Electrician:FinishTask', function(groupId, task, type)
    if not groupId or not task or not type then return end

    local source = source

    local pData = Players.Get(source)
    if not pData then return end

    local skillData = Config.Skills[type].GainPerAction
    Players.AddSkillXP(source, type, math.random(skillData.min, skillData.max))
    lib.Groups.SendEvent(source, groupId, 'peuren_electricianjob:Electrician:RemoveTask', task)
end)

---@param data table
RegisterNetEvent('peuren_electricianjob:server:FinishedCall', function(data, source)
    Calls.Remove(source, data.groupId, true)
end)
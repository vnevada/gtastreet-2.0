---Callback that returns task data
---@param source number
---@param cb function
---@param id string
---@param name string
lib.Framework.RegisterCallback('peuren_electricianjob:GetTask', function(source, cb, id, name)
    cb(Tasks.Get(id, name))
end)

---Event that creates a new task
---@param id string
---@param name string
---@param args table
RegisterNetEvent('peuren_electricianjob:server:CreateNewTask', function(id, name, args)
    Tasks.Set(id, name, args)
end)

---Event that adds progress to a task
---@param id string
---@param name string
---@param progress number
RegisterNetEvent('peuren_electricianjob:server:AddProgress', function(id, name, progress, args)
    local source = source
    Tasks.AddProgress(source, id, name, progress, args)
end)

---Event that removes progress from a task
---@param id string
---@param name string
---@param progress number
RegisterNetEvent('peuren_electricianjob:server:RemoveProgress', function(id, name, progress, args)
    local source = source
    Tasks.RemoveProgress(source, id, name, progress, args)
end)

---Event that removes task
---@param id string
---@param name string
RegisterNetEvent('peuren_electricianjob:server:RemoveTask', function(id, name)
    local source = source
    Tasks.Remove(source, id, name)
end)
---@param source number
---@param cb function
lib.Framework.RegisterCallback("peuren_electricianjob:dataCache:getPlayer", function(source, cb)
    cb(Players.Get(source))
end)

---@param source number
---@param cb function
---@param skill string
lib.Framework.RegisterCallback("peuren_electricianjob:players:getSkillLevel", function(source, cb, skill)
    cb(Players.GetSkillLevel(source, skill))
end)

---@param eventData table
AddEventHandler('txAdmin:events:scheduledRestart', function(eventData)
    for id,_ in pairs(Players.Data) do
        Players.Save(id)
    end
end)

---@param source number
---@param args table
RegisterCommand('addskills', function(source, args)
    Players.AddSkillXP(source, args[1], tonumber(args[2]) or 0)
end)
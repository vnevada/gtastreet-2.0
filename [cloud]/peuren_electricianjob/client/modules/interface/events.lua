RegisterNUICallback("close", function(_, cb)
    Interface.Close('center')

    if Calls.LaptopActive then
        Config.LaptopClosed()
        Calls.LaptopActive = false
    end

    cb("ok")
end)

RegisterNUICallback("create-job", function(_, cb)
    local result = lib.Framework.Callbacks.Trigger("peuren_electricianjob:job:CreateGroup")
    Jobs.Data = result
    cb(result)
end)

RegisterNUICallback("start-job", function(data, cb)
    if not data then return end

    local pos, heading = Utils.GetAvailableSpawn(Config.Center.Spawns)
    if not pos or not heading then
        lib.Notify(lib.Locale('cant_start_job_no_space'), nil, "error")
        return cb(false)
    end
    
    local result = lib.Framework.Callbacks.Trigger("peuren_electricianjob:startGroupJob", data)
    cb(result)
end)

RegisterNUICallback("cancel-job", function(data, cb)
    local result = nil

    if data.owner then
        result = lib.Framework.Callbacks.Trigger("peuren_electricianjob:server:EndJob", {
            id = data.id, finished = false
        })
    else
        result = lib.Framework.Callbacks.Trigger("peuren_electricianjob:leaveGroup", data.id)
    end

    SendNUIMessage({ type = 'page', value = 'job' })
    cb(result)
end)

RegisterNUICallback("leave-job", function(data, cb)
    local result = nil

    if data.owner then
        result = lib.Framework.Callbacks.Trigger("peuren_electricianjob:server:EndJob", {
            id = data.id, finished = true
        })
    else
        result = lib.Framework.Callbacks.Trigger("peuren_electricianjob:leaveGroup", data.id)
    end

    SendNUIMessage({ type = 'page', value = 'job' })
    cb(result)
end)

RegisterNUICallback("get-groups", function(_, cb)
    local result = lib.Framework.Callbacks.Trigger("peuren_electricianjob:getAvailableGroups")
    cb(result)
end)

RegisterNUICallback("getJobState", function(_, cb)
    cb(Jobs.Data.groupId)
end)

RegisterNUICallback("enter-group", function(data, cb)
    local result = lib.Framework.Callbacks.Trigger("peuren_electricianjob:joinGroup", data)
    
    if result == 'wrong_pass' then
        lib.Notify(lib.Locale('incorrect_group_pass'), nil, "error")
        return cb(false)
    end

    if result == 'full' then
        lib.Notify(lib.Locale('group_is_full'), nil, "error")
        return cb(false)
    end

    cb(result)
end)

RegisterNUICallback("getIsOwner", function(data, cb)
    local result = lib.Framework.Callbacks.Trigger("peuren_electricianjob:isGroupOwner", Jobs.Data.args.groupId)
    cb(result)
end)

RegisterNUICallback("selectPage", function(data, cb)
    local result = lib.Framework.Callbacks.Trigger("peuren_electricianjob:isGroupOwner", Jobs.Data.args.groupId)
    cb(result)
end)

RegisterNUICallback("kickPlayer", function(data, cb)
    if not data then return end
    
    local result = lib.Framework.Callbacks.Trigger("peuren_electricianjob:kickGroupPlayer", data)
    cb(result)
end)

RegisterNuiCallback("getAlertData", function(data, cb)
    local result = Calls.GetUIData()
    cb(result)
end)

RegisterNuiCallback("getGroupStats", function(data, cb)
    cb(Jobs.Data.args)
end)

RegisterNuiCallback("getCurrentCall", function(data, cb)
    if not Electrician.Data?.pos then return cb(nil) end

    local name, _ = GetStreetNameAtCoord(Electrician.Data.pos.x, Electrician.Data.pos.y, Electrician.Data.pos.z)
    local label = GetStreetNameFromHashKey(name)
    Electrician.Data.street = label:gsub("%-", " ")

    cb(Electrician.Data)
end)

RegisterNuiCallback("getProfile", function(data, cb)
    local level = Cache.Player.rank.Level
    local ranks = Config.Ranks.Levels

    if Cache.Player.ranks then
        if not ranks[level  + 1] then
            Cache.Player.rank.maxXP = ranks[level].minXP
        else
            Cache.Player.rank.maxXP = ranks[level + 1].minXP
        end
    end
    
    cb(Cache.Player)
end)

RegisterNuiCallback("getSkillsData", function(data, cb)
    local skills = Utils.DeepCopy(Config.Skills)

    for k,v in pairs(skills) do
        local skill = Cache.Player.skills[k]
        v.Level = skill and skill.Level or 1
        v.XP = skill and skill.XP or 0
    end

    cb(skills)
end)

RegisterNuiCallback("takeCall", function(callId, cb)
    local result = lib.Framework.Callbacks.Trigger("peuren_electricianjob:TakeCall", Jobs.Data.groupId, callId)
    if not result then return cb(false) end

    local name, _ = GetStreetNameAtCoord(result.pos.x, result.pos.y, result.pos.z)
    local label = GetStreetNameFromHashKey(name)
    result.street = label:gsub("%-", " ")

    cb(result)
end)

RegisterNuiCallback("cancelCall", function(data, cb)
    local result = lib.Framework.Callbacks.Trigger("peuren_electricianjob:CancelCall", Jobs.Data.groupId)
    if not result then return cb(false) end

    cb(result)
end)

RegisterNuiCallback("loadLocale", function(data, cb)
    cb(lib.Locale("ui"))
end)

RegisterNetEvent('peuren_electricianjob:updateGroupInterface', function(data, isOwner)
    if not data then return end
    
    Interface.Update('center', {
        page = data.page,
        current = data.data or nil
    })
end)

RegisterNetEvent('peuren_electricianjob:OpenMainMenu', function()
    Interface.Open('center', {
        page = next(Jobs.Data) and 'start-job' or 'job',
        current = next(Jobs.Data) and Jobs.Data or nil,
        profile = Cache.Player,
        ranks = Config.Ranks,
    })
end)

RegisterNetEvent('peuren_electricianjob:client:UpdateTaskProgress', function(progress, isOwner)
    if not progress then return end
    Interface.UpdateTextUiProgress(progress)
end)

RegisterNetEvent('peuren_electricianjob:client:RemoveTask', function(data, isOwner)
    Interface.HideTextUi()
end)

exports('OpenMainMenu', function()
    Interface.Open('center', {
        page = next(Jobs.Data) and 'start-job' or 'job',
        current = next(Jobs.Data) and Jobs.Data or nil,
        profile = Cache.Player,
        ranks = Config.Ranks,
    })
end)

-- RegisterCommand('elecminigame', function(source, args)
--     local success = Minigames:StartMinigame(args[1])
--     print(json.encode(success))
-- end)
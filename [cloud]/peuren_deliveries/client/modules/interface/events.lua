local waitingForResult = false

RegisterNUICallback("close", function(_, cb)
    Interface.Close('center')
    cb("ok")
end)

RegisterNUICallback("create-job", function(_, cb)
    if waitingForResult then return end

    waitingForResult = true

    local result = lib.Framework.Callbacks.Trigger("peuren_deliveries:job:CreateGroup")
    waitingForResult = false
    Jobs.Data = result
    
    cb(result)
end)

RegisterNUICallback("start-job", function(data, cb)
    local vPos,_ = Utils.GetAvailableSpawn(Config.Center.Spawns.vehicle)
    local pPos,_ = Utils.GetAvailableSpawn(Config.Center.Spawns.vehicle)

    if not vPos or not pPos then
        lib.Notify(lib.Locale('unable_start_job_spawn_point'), nil, "error")
        return cb(false)
    end

    local result = lib.Framework.Callbacks.Trigger("peuren_deliveries:job:StartJob", data)
    cb(result)
end)

RegisterNUICallback("cancel-job", function(data, cb)
    if waitingForResult then return end
    
    waitingForResult = true

    if data.owner then
        local result = lib.Framework.Callbacks.Trigger("peuren_deliveries:server:EndJob", { id = data.id, finished = false })
        waitingForResult = false

        return cb(result)
    else
        local result = lib.Framework.Callbacks.Trigger("peuren_deliveries:job:LeaveGroup", data.id)
        waitingForResult = false

        return cb(result)
    end
end)

RegisterNUICallback("leave-job", function(data, cb)
    if waitingForResult then return end
    
    waitingForResult = true

    if data.owner then
        local result = lib.Framework.Callbacks.Trigger("peuren_deliveries:server:EndJob", { id = data.id, finished = false })
        waitingForResult = false

        return cb(result)
    else
        local result = lib.Framework.Callbacks.Trigger("peuren_deliveries:job:LeaveGroup", data.id)
        waitingForResult = false

        return cb(result)
    end
end)

RegisterNUICallback("get-groups", function(_, cb)
    local result = lib.Framework.Callbacks.Trigger("peuren_deliveries:getAvailableGroups")
    cb(result)
end)

RegisterNUICallback("getJobState", function(_, cb)
    cb(Jobs.Data.groupId)
end)

RegisterNUICallback("enter-group", function(data, cb)
    local result = lib.Framework.Callbacks.Trigger("peuren_deliveries:job:JoinGroup", data)
    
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
    if not data then return end

    local result = lib.Framework.Callbacks.Trigger("peuren_deliveries:isGroupOwner", data.id)
    cb(result)
end)

RegisterNUICallback("selectPage", function(data, cb)
    if not data then return end

    local result = lib.Framework.Callbacks.Trigger("peuren_deliveries:isGroupOwner", data.id)
    cb(result)
end)

RegisterNUICallback("inputCut", function(data, cb)
    if not data then return end

    local result = lib.Framework.Callbacks.Trigger("peuren_deliveries:inputCut", data)
    cb(result)
end)

RegisterNUICallback("kickPlayer", function(data, cb)
    if not data then return end
    
    local result = lib.Framework.Callbacks.Trigger("peuren_deliveries:job:KickMember", data)
    cb(result)
end)

RegisterNUICallback("getProfile", function(_, cb)
    local profile = lib.Framework.Callbacks.Trigger("peuren_deliveries:getProfile")
    if not profile then return end

    cb(profile)
end)

RegisterNUICallback("getStock", function(_, cb)
    local stock = lib.Framework.Callbacks.Trigger("peuren_deliveries:getStock")
    if not stock then return end

    cb(stock)
end)

RegisterNetEvent('peuren_deliveries:client:UpdateTaskProgress', function(progress, isOwner)
    if not progress then return end
    Interface.UpdateTextUiProgress(progress)
end)

RegisterNetEvent('peuren_deliveries:client:RemoveTask', function(data, isOwner)
    Interface.HideTextUi()
end)

RegisterNetEvent('peuren_deliveries:updateGroupInterface', function(data, isOwner)
    if not data then return end
    
    Interface.Update('center', {
        page = data.page,
        current = data.data or nil
    })
end)
local waitingForResult = false

local function OpenTablet()
    if not Jobs.Data.args then
        print('[ERROR - GRUPPE 6] No active client job state', json.encode(Jobs.Data, { indent = true }))
        return
    end

    if next(Jobs.Data) then
        if not Jobs.Data.args.started then
            lib.Notify(lib.Locale('you_do_not_have_job'), nil, "error")
            return
        end
    end

    local isOwner = lib.Framework.Callbacks.Trigger("peuren_gruppe6:job:CheckGroupOwnership", Jobs.Data.groupId)
    if not isOwner then
        lib.Notify(lib.Locale('not_group_owner_tablet'), nil, "error")
        return
    end

    if Jobs.Data.args.job ~= "" and Jobs.Data.args.job ~= nil then
        lib.Notify(lib.Locale('contract_is_active'), nil, "error")
        return
    end

    local contracts = lib.Framework.Callbacks.Trigger("peuren_gruppe6:getContracts")
    if not contracts then
        print('[ERROR - GRUPPE 6] No contracts found', json.encode(contracts, { indent = true }))
        return
    end

    local profile = lib.Framework.Callbacks.Trigger("peuren_gruppe6:getProfile")
    if not profile then
        print('[ERROR - GRUPPE 6] No profile found', json.encode(profile, { indent = true }))
        return
    end

    local configCopy = Utils.DeepCopy(Config.Contracts)
    
    for k,v in pairs(configCopy) do
        configCopy[k].bags = contracts[k].bags
        configCopy[k].rewards = contracts[k].rewards
        configCopy[k].cooldown = contracts[k].cooldown
        configCopy[k].leftTime = contracts[k].leftTime
    end

    Interface.Open('tablet', {
        page = 'contracts',
        contracts = Utils.FormatArray(configCopy),
        current = next(Jobs.Data) and Jobs.Data or nil,
        profile = profile
    })

    Utils.TabletAnimation()
end

RegisterNetEvent('peuren_gruppe6:OpenTablet', OpenTablet)
exports('OpenTablet', OpenTablet)

if Config.TabletCommand then 
    RegisterCommand(Config.TabletCommand, OpenTablet)
end

RegisterNUICallback("close", function(_, cb)
    Interface.Close('center')
    cb("ok")
end)

RegisterNUICallback("create-job", function(_, cb)
    if waitingForResult then return end

    waitingForResult = true

    local result = lib.Framework.Callbacks.Trigger("peuren_gruppe6:job:CreateGroup")
    waitingForResult = false
    Jobs.Data = result

    cb(result)
end)

RegisterNUICallback("start-job", function(data, cb)
    if not data then return end
    local result = lib.Framework.Callbacks.Trigger("peuren_gruppe6:job:StartJob", data.id)
    cb(result)
end)

RegisterNUICallback("cancel-job", function(data, cb)
    if waitingForResult then return end

    waitingForResult = true

    if data.owner then
        local result = lib.Framework.Callbacks.Trigger("peuren_gruppe6:job:EndJob", {
            id = data.id,
            finished = false,
            penalty = Vehicle.Marker == false
        })

        waitingForResult = false
        return cb(result)
    else
        local result = lib.Framework.Callbacks.Trigger("peuren_gruppe6:job:LeaveGroup", data.id)
        waitingForResult = false

        return cb(result)
    end
end)

RegisterNUICallback("leave-job", function(data, cb)
    if waitingForResult then return end

    waitingForResult = true

    if data.owner and not Jobs.Data.args.loaded and Jobs.Data.args.job then
        lib.Notify(lib.Locale('job_vehicle_not_finished_loading'), nil, "error")
        waitingForResult = false
        return cb(false)
    end

    if data.owner then
        local result = lib.Framework.Callbacks.Trigger("peuren_gruppe6:job:EndJob", {
            id = data.id,
            finished = true,
            penalty = Vehicle.Marker == false
        })

        waitingForResult = false
        return cb(result)
    else
        local result = lib.Framework.Callbacks.Trigger("peuren_gruppe6:job:LeaveGroup", data.id)

        waitingForResult = false
        return cb(result)
    end
end)

RegisterNUICallback("get-groups", function(_, cb)
    local result = lib.Framework.Callbacks.Trigger("peuren_gruppe6:getAvailableGroups")
    cb(result)
end)

RegisterNUICallback("getJobState", function(_, cb)
    cb(Jobs.Data.groupId)
end)

RegisterNUICallback("enter-group", function(data, cb)
    local result = lib.Framework.Callbacks.Trigger("peuren_gruppe6:job:JoinGroup", data)
    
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

    local result = lib.Framework.Callbacks.Trigger("peuren_gruppe6:job:CheckGroupOwnership", data.id)
    cb(result)
end)

RegisterNUICallback("selectPage", function(data, cb)
    if not data then return end

    local result = lib.Framework.Callbacks.Trigger("peuren_gruppe6:job:CheckGroupOwnership", data.id)
    cb(result)
end)

RegisterNUICallback("kickPlayer", function(data, cb)
    if not data then return end
    
    local result = lib.Framework.Callbacks.Trigger("peuren_gruppe6:job:KickMember", data)
    cb(result)
end)

RegisterNUICallback("getProfile", function(_, cb)
    local profile = lib.Framework.Callbacks.Trigger("peuren_gruppe6:getProfile")
    if not profile then return end

    cb(profile)
end)

RegisterNUICallback("getGroups", function(_, cb)
    local result = lib.Framework.Callbacks.Trigger("peuren_gruppe6:getAvailableGroups")
    SendNUIMessage({ type = 'groups', value = result })
    cb("ok")
end)

RegisterNUICallback("takeContract", function(data, cb)
    if not data or waitingForResult then return end

    local job = Jobs.Data.args
    if not job then return end

    waitingForResult = true

    if not Center.InZone then
        lib.Notify(lib.Locale('job_menu_header'), lib.Locale('not_in_gruppe_6_territory'), "error")
        waitingForResult = false
        return
    end

    if job.job ~= "" and job.job ~= nil then
        lib.Notify(lib.Locale('contract_is_active'), nil, "error")
        waitingForResult = false
        return
    end

    local result = lib.Framework.Callbacks.Trigger("peuren_gruppe6:takeContract", Jobs.Data.groupId, data)
    waitingForResult = false

    if not result then return end
    Interface.Close('center')

    cb(result)
end)

RegisterNUICallback("getContracts", function(_, cb)
    local result = lib.Framework.Callbacks.Trigger("peuren_gruppe6:getContracts")
    if not result then return end

    cb(result)
end)

RegisterNetEvent('peuren_gruppe6:updateGroupInterface', function(data, isOwner)
    if not data then return end

    Interface.Update('center', {
        page = data.page,
        current = data.data
    })
end)

RegisterNetEvent('peuren_gruppe6:client:UpdateTaskProgress', function(progress, isOwner)
    if not progress then return end
    Interface.UpdateTextUiProgress(progress)
end)

RegisterNetEvent('peuren_gruppe6:client:RemoveTask', function(data, isOwner)
    Interface.HideTextUi()
end)

RegisterNetEvent('peuren_gruppe6:OpenMainMenu', function()
    local profile = lib.Framework.Callbacks.Trigger("peuren_gruppe6:getProfile")
    if not profile then return end

    Interface.Open('center', {
        page = next(Jobs.Data) and 'start-job' or 'job',
        profile = profile,
        current = next(Jobs.Data) and Jobs.Data or nil,
        jobs = Config.Contracts,
    })
end)

exports('OpenMainMenu', function()
    local profile = lib.Framework.Callbacks.Trigger("peuren_gruppe6:getProfile")
    if not profile then return end

    Interface.Open('center', {
        page = next(Jobs.Data) and 'start-job' or 'job',
        profile = profile,
        current = next(Jobs.Data) and Jobs.Data or nil,
        jobs = Config.Contracts,
    })
end)
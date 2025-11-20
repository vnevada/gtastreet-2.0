
local vCore
CreateThread(function()
    while GetResourceState('vCore') ~= 'started' do
        Wait(100)
    end

    repeat
        vCore = exports['vCore']:getCore()
        Wait(100)
    until vCore ~= nil

    print('[v] vCore loaded successfully!')
end)


---@param source number
---@param cb function
---@param data table
lib.Framework.RegisterCallback('peuren_electricianjob:job:CreateGroup', function(source, cb, data)
    local inGroup = lib.Groups.IsPlayerInGroup(source)
    if inGroup then return cb(false) end

    math.randomseed(os.time())

    local result = lib.Groups.Set(source, {
        started = false,
        loaded = false,
        veh = false,
        completed = 0,
        earnings = 0,
        client = {},
    }, Config.GroupMemberLimit)

    cb(result)
end)

---@param source number
---@param cb function
lib.Framework.RegisterCallback('peuren_electricianjob:getAvailableGroups', function(source, cb)
    cb(lib.Groups.GetJobGroups())
end)

---@param source number
---@param cb function
---@param data table
lib.Framework.RegisterCallback('peuren_electricianjob:joinGroup', function(source, cb, data)
    if not source or not data and not data.password then return cb(false) end
    cb(lib.Groups.AddMember(source, data.id, data.password))
end)

---@param source number
---@param cb function
---@param groupId string
lib.Framework.RegisterCallback('peuren_electricianjob:isGroupOwner', function(source, cb, groupId)
    if not source or not groupId then return cb(nil) end

    local result = lib.Groups.Get(source, groupId)
    if not result then return cb(false) end

    local id = lib.Framework.GetIdentifier(source)
    if not id then return cb(false) end

    cb(result.owner == id)
end)

---@param source number
---@param groupId string
---@return boolean
function GiveRewards(source, groupId)
    if not source or not groupId then return false end

    local result = lib.Groups.Get(source, groupId)
    if not result then return false end
    
    local payout = result.args.earnings
    
    if Config.Job.rewards.groupMultiplier then
        local multiplier = 1.0 + (result.pCount - 1) * 0.2
        payout = math.floor(payout * multiplier)
    end

    -- collect player names, each on new line
    local playerNames = {}
    for _, v in pairs(result.players) do
        local name = GetPlayerName(v.source) or ('Player %s'):format(v.source)
        table.insert(playerNames, ('`%s`'):format(name))
    end

    -- join with newline instead of commas
    local nameList = table.concat(playerNames, '\n')

    
    
    

    local groupPayout = math.floor(payout * result.pCount)

    local society = 'society_electricity'
    TriggerEvent('esx_addonaccount:getSharedAccount', society, function(account)
        print('Adding money to society account:', society, groupPayout)
        if account then
            local beforeMoney = account.money
            account.addMoney(groupPayout)
            local afterMoney = account.money

            print('Before adding money, account balance:', beforeMoney)
            print('After adding money, account balance:', afterMoney)

            local content = ("A group of **%s people** has completed the job.\n\n**Players:**\n%s\n\nTotal payout per player: **$%s**\n\nTotal payout to society: **$%s**\n\nBefore society account balance: **$%s**\n\nAfter society account balance: **$%s**")
                :format(result.pCount, nameList, vCore.Util.format_number(payout), vCore.Util.format_number(groupPayout), vCore.Util.format_number(beforeMoney), vCore.Util.format_number(afterMoney))

                -- log on Log Street
            vCore.Discord.Log({
                webhook = 'https://discord.com/api/webhooks/1437034830104625224/TZvK9ThiJ9vnmQ7VUrCTs0pNR1FXoJ1kcFYW3VnI9SS-ba_w62vJUNWwmgRMzKr4KhLF',
                name = "Cloudy",
                color = "yellow",
                title = "Group Electrician Job Payout",
                content = content,
            })

                -- log on private DW
            vCore.Discord.Log({
                webhook = 'https://discord.com/api/webhooks/1441018290875928586/peLztM6g6lpKs_2lMaE39T8VXIEUMVRVgvKHssyf485cQSFQ6J5hqZ3_o5GB8l2Putaa',
                name = "Cloudy",
                color = "yellow",
                title = "Group Electrician Job Payout",
                content = content,
            })
                
            
        end
    end)

    

    

    lib.Print(("GROUP PAYOUT: %s | Players:\n%s"):format(payout, nameList))
    for _, v in pairs(result.players) do
        if payout > 0 then
            -- lib.Framework.Money.Give(v.source, math.floor(payout), Config.Job.rewards.account)
            -- local amount  = math.floor(payout)
            -- TriggerEvent('esx_society:depositMoney', society, amount)

            lib.Logs.Send('paid_job', 'Paid', ('Electrician worker got paid $%s'):format(math.floor(payout)), v.source, nil, true)
        end
        Wait(100)
    end

    return true
end


---@param source number
---@param cb function
---@param data table
lib.Framework.RegisterCallback('peuren_electricianjob:startGroupJob', function(source, cb, data)
    if not source or not data then return cb(nil) end

    source = source

    local result = lib.Groups.Get(source, data.id)
    if not result then return cb(false) end

    result.args.started = true
    result.args.token = exports['peuren_lib']:GetResourceSessionToken('peuren_electricianjob')
    lib.Groups.Update(source, data.id, result)
    lib.Groups.SendEvent(source, data.id, 'peuren_electricianjob:client:StartJob', result)
    Wait(100)

    if not lib.Inventory.HasPlayerItem(source, Config.TabletItem, 1) and Config.LaptopScript == 'default' then
        lib.Inventory.AddItem(source, Config.TabletItem, 1)
    end

    Interface.UpdateGroup(source, data.id, 'start-job', result)
    cb(true)
end)

---@param source number
---@param cb function
---@param data table
lib.Framework.RegisterCallback('peuren_electricianjob:server:EndJob', function(source, cb, data)
    if not data then return cb(false) end

    local id = data.id
    local job = lib.Groups.Get(source, id)
    if not job then return cb(false) end

    GiveRewards(source, id)
    
    Interface.UpdateGroup(source, data.id, 'start-job', nil)
    local result = lib.Groups.Remove(source, id)
    
    cb(result)
end)

---@param source number
---@param cb function
---@param id string
lib.Framework.RegisterCallback('peuren_electricianjob:leaveGroup', function(source, cb, id)
    if not source or not id then return cb(false) end

    local result = lib.Groups.RemoveMember(source, id)
    if not result then return end

    Interface.UpdateGroup(source, id, 'start-job', result)
    cb(result)
end)

---@param source number
---@param cb function
---@param data table
lib.Framework.RegisterCallback('peuren_electricianjob:kickGroupPlayer', function(source, cb, data)
    if not source or not data then return cb(false) end
    cb(lib.Groups.RemoveMember(data.player.source, data.id))
end)

---@param data table
RegisterNetEvent('peuren_electricianjob:returnVehicle', function(data)
    if not data then return end

    local src = source
    data = data.args

    local result = lib.Groups.Get(src, data.groupId)
    if not result then return end
    
    GiveRewards(src, data.groupId)
    Interface.UpdateGroup(source, data.id, 'start-job', nil)
    lib.Groups.Remove(src, data.groupId)
end)

---@param groupId string
---@param veh number
RegisterNetEvent('peuren_electricianjob:server:VehicleSpawned', function(groupId, veh)
    if not groupId or not veh then return end

    local job = lib.Groups.Get(source, groupId)
    if not job then return end

    local vehicle = NetworkGetEntityFromNetworkId(veh)
    if not DoesEntityExist(vehicle) then return end

    job.args.loaded = true
    job.args.veh = veh

    lib.Groups.Update(source, groupId, job)
end)
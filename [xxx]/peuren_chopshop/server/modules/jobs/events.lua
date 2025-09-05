lib.Framework.RegisterCallback('peuren_chopshop:GetNewJob', function(source, cb, dealer)
    if not dealer then return end

    for _, data in pairs(Jobs.Data) do
        for player, _ in pairs(data) do
            if tonumber(player) == tonumber(source) then 
                return cb('you_have_job')
            end
        end 
    end

    local hasItems = Utils.RequiredItems(source, dealer)
    if not hasItems then return cb('no_required_job_items') end
    if Jobs.Get(source, dealer) then return cb('you_have_house') end

    -- server/modules/jobs/events.lua (đoạn check police)

    local function GetFactionCount(faction)
        local count = 0
        for _, src in ipairs(GetPlayers()) do                  -- dùng native server
            src = tonumber(src)
            local ply = Player(src)
            local fc = ply and ply.state and ply.state.factionCategory or nil

            print(("[DBG] src=%s | factionCategory=%s"):format(src, tostring(fc)))

            if fc == faction then
                count = count + 1
                print(("[DBG] +1 %s | Tổng hiện tại: %d"):format(faction, count))
            end
        end
        print(("[DBG] Tổng %s online: %d"):format(faction, count))
        return count
    end

    -- dùng hàm trên để check police
    local policeOn = GetFactionCount('police')
    print(("[DBG] Yêu cầu tối thiểu: %s"):format(tostring(Config.Jobs.policeRequired)))

    if policeOn < Config.Jobs.policeRequired then
        print("[DBG] Không đủ police để bắt đầu job")
        return cb('not_enough_police_to_start')   -- trả về string như cũ
    end

    print("[DBG] Đủ police, cho phép bắt đầu job")
    -- tiếp tục logic của bạn...




    local result = Jobs.Set(source, dealer)
    if not result then return cb('failed_to_find_job') end

    Config.JobMail(source, result.location.model, result.client.vehicle.plate)
    JobLogger(source, result.dealer, result.location.class)

    if Config.Dealers[dealer].PersonalCooldown then 
        Cooldown.Set(source, 'personal', dealer)
    end

    if Config.Dealers[dealer].GlobalCooldown then 
        Cooldown.Set(source, 'global', dealer)
    end

    cb(result)
end)

lib.Framework.RegisterCallback('peuren_chopshop:AddItem', function(source, cb, dealer, class, bone)
    if not Config.Rewards[dealer] then return cb(false) end
    if not Config.Rewards[dealer][class] then return cb(false) end
    local rewards = Config.Rewards[dealer][class]

    for k,data in pairs(rewards) do
        if string.find(bone, k) then
            for _,v in pairs(data) do
                if v.chance then
                    if math.random(1, 100) <= v.chance then
                        local amount = math.random(v.min, v.max)
                        lib.Inventory.AddItem(source, v.item, amount)
                        LootLogger(source, v.item, amount)
                    end
                else
                    local amount = math.random(v.min, v.max)
                    lib.Inventory.AddItem(source, v.item, amount)
                    LootLogger(source, v.item, amount)
                end
            end
        end
    end

    return true
end)

lib.Framework.RegisterCallback('peuren_chopshop:GetActiveJobs', function(source, cb)
    cb(Jobs.Data)
end)

lib.Framework.RegisterCallback('peuren_chopshop:HasPlayerItem', function(source, cb, item)
    cb(lib.Inventory.HasPlayerItem(source, item, 1))
end)

lib.Framework.RegisterCallback('peuren_chopshop:AddTaskProgress', function(source, cb, dealer, task, count)
    Reputation.AddTaskProgress(source, dealer, task, count)
    cb(true)
end)

lib.Framework.RegisterCallback('peuren_chopshop:RemoveJob', function(source, cb, dealer)
    if not dealer then return cb(false) end
    Jobs.Remove(source, dealer)
    cb(true)
end)

RegisterNetEvent('peuren_chopshop:UpdateMisionData', function(data)
    Jobs.Update(data.id, data.dealer, data)
end)

RegisterNetEvent('peuren_chopshop:CreateDropOff', function(data)
    if not data then return end 
    data.locked = false 
    Jobs.Update(data.id, data.dealer, data)
    TriggerClientEvent('peuren_chopshop:client:MissionUpdate', data.id, 'chop-vehicle', data)
    TriggerClientEvent('peuren_chopshop:client:CreateDropOff', -1, data)
end)
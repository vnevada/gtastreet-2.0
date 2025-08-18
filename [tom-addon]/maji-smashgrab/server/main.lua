local function GetFactionCount(factionCategory)
    local count = 0
    for _, id in pairs(GetPlayers()) do
        id = tonumber(id)
        local st = Player(id).state
        if st and st.factionCategory == factionCategory then
            count = count + 1
        end
    end
    return count
end

local function toSafeCoords(c)
    if c == nil then return nil end
    local t = type(c)
    if t == 'vector3' or t == 'userdata' then
        return { x = c.x + 0.0, y = c.y + 0.0, z = (c.z or 0.0) + 0.0 }
    elseif t == 'table' and c.x and c.y and c.z then
        return { x = c.x + 0.0, y = c.y + 0.0, z = (c.z or 0.0) + 0.0 }
    end
    return nil
end

-- Helper: gửi zone blip cho police
-- THAY HÀM CŨ BẰNG HÀM NÀY
function SendTempBlipToPolice(coords, radius, duration, src)
    radius   = radius   or 60.0
    duration = duration or 10000

    print(("[DBG][TempBlip] called @ (%.2f, %.2f, %.2f), r=%.1f, t=%d")
        :format(coords.x or 0.0, coords.y or 0.0, coords.z or 0.0, radius, duration))

    local sent = 0
    for _, playerId in ipairs(GetPlayers()) do
        playerId = tonumber(playerId)
        local Player = Bridge.Server.GetPlayer(playerId)
        if Player then
            local job, onduty = '', true
            if Bridge.Framework == 'qb-core' or Bridge.Framework == 'qbox' then
                job    = Player.PlayerData.job.name
                onduty = (Player.PlayerData.job.onduty == true)
            elseif Bridge.Framework == 'esx' then
                job = Player.job.name
            elseif Bridge.Framework == 'ox' then
                job = Player.job or ''
            end

            local isPolice = false
            for _, pj in ipairs(Config.Police.JobNames or {'police'}) do
                if job == pj then isPolice = true break end
            end

            print(("[DBG][TempBlip] check id=%s job=%s onduty=%s isPolice=%s")
                :format(playerId, job, tostring(onduty), tostring(isPolice)))

            if isPolice and onduty then
                TriggerClientEvent('smashgrab:client:tempZoneBlip', playerId, coords, radius, duration)
                print(("[DBG][TempBlip] -> sent to %s"):format(playerId))
                sent = sent + 1
            end
        end
    end

    -- Fallback: nếu không ai nhận (do chưa on-duty / job name lệch), gửi cho chính src
    if sent == 0 and src and src > 0 then
        TriggerClientEvent('smashgrab:client:tempZoneBlip', src, coords, radius, duration)
        print(("[DBG][TempBlip] -> fallback sent to src=%s"):format(src))
    end

    print(("[DBG][TempBlip] total sent = %d"):format(sent))
end




RegisterNetEvent('smashgrab:server:reward', function(vehicleId, coords, modelType, streetName)
    local src = source
    if not src or src <= 0 then return end

    -- 1) Check police
    local required = tonumber(Config.Police.RequiredCops or 0)
    local policeCount = GetFactionCount('police')
    print(('[Smashgrab][Reward] Police online: %d / required: %d'):format(policeCount, required))
    if policeCount < required then
        TriggerClientEvent("tNotif:show", src, {
            type = "lspd",
            title = "Thông Báo",
            message = "Không đủ police online để thực hiện hành động này.",
            duration = 5
        })
        return
    end

    -- 2) Validate/normalize coords (nhận cả vector3 lẫn table)
    local safe = toSafeCoords(coords)
    if not safe then
        print("[Smashgrab][Reward] invalid coords:", coords)
        return
    end
    coords = safe

            -- 3) Roll alert
    local alertChance = tonumber(Config.Police.AlertChance or 0)
    local roll = math.random(100)
    print(('[Smashgrab][AlertRoll] need <= %d, rolled = %d'):format(alertChance, roll))

    if alertChance > 0 and roll <= alertChance then
        local tmpl = Config.Dispatch.AlertMessage
            or 'Đang có một vụ đột nhập xe cộ đang diễn ra tại %s. Hãy kiểm tra khu vực này.'
        local place = streetName or "khu vực không rõ"
        local ok, msg = pcall(string.format, tmpl, place)
        if not ok then msg = tmpl:gsub("%%s", place) end
        if not msg or msg == "" then msg = tmpl .. " " .. place end

        print("[DBG][Server][Reward] final msg = " .. msg)
        Bridge.Server.PoliceAlert(src, coords, msg)
    end

    -- DEBUG: xác nhận đã nhận streetName từ client
    print(("[DBG][Server][Reward] streetName param = %s"):format(streetName or "nil"))

    -- 4) Trả thưởng (y giữ nguyên phần của bạn)
    local rewards = CalculateRewards and CalculateRewards(modelType) or {}
    if rewards and #rewards > 0 then
        for _, reward in ipairs(rewards) do
            if reward.item == 'money' then
                Bridge.Server.AddMoney(src, tonumber(reward.amount) or 0, 'cash')
            else
                Bridge.Server.AddItem(src, reward.item, tonumber(reward.amount) or 1)
            end
        end
        local rewardText = CreateRewardMessage and CreateRewardMessage(rewards) or ''
        TriggerClientEvent('smashgrab:client:notify', src,
            (Config.Notifications.Success or 'Success')
            .. (rewardText ~= '' and '\n' .. rewardText or ''), 'success')
        if LogReward then LogReward(src, rewards, coords, modelType) end
    else
        TriggerClientEvent('smashgrab:client:notify', src,
            Config.Notifications.Nothing or 'Nothing found', 'error')
    end
end)


function CalculateRewards(modelType)
    local rewards = {}
    
    if not modelType or not Config.ItemModels[modelType] then
        return rewards
    end
    
    local modelData = Config.ItemModels[modelType]
    
    for _, item in pairs(modelData.items) do
        if math.random(100) <= item.chance then
            local amount = math.random(item.min, item.max)
            
            table.insert(rewards, {
                item = item.item,
                amount = amount
            })
        end
    end
    
    return rewards
end

function CreateRewardMessage(rewards)
    local messages = {}
    
    for _, reward in pairs(rewards) do
        if reward.item == 'money' then
            table.insert(messages, '$' .. reward.amount)
        else
            local itemName = GetItemLabel(reward.item)
            if reward.amount > 1 then
                table.insert(messages, reward.amount .. 'x ' .. itemName)
            else
                table.insert(messages, itemName)
            end
        end
    end
    
    return table.concat(messages, ', ')
end

function GetItemLabel(itemName)
    if Bridge.Framework == 'qb-core' then
        local items = Bridge.Shared.Items
        return items[itemName] and items[itemName].label or itemName
    elseif Bridge.Framework == 'qbox' then
        return itemName:gsub('_', ' '):gsub('^%l', string.upper)
    elseif Bridge.Framework == 'esx' then
        return itemName:gsub('_', ' '):gsub('^%l', string.upper)
    else
        return itemName:gsub('_', ' '):gsub('^%l', string.upper)
    end
end

function LogReward(source, rewards, coords, modelType)
    local playerName = GetPlayerName(source)
    local rewardList = {}
    
    for _, reward in pairs(rewards) do
        table.insert(rewardList, reward.amount .. 'x ' .. reward.item)
    end
    
    local logMessage = string.format(
        '[SmashGrab] Player %s (ID: %d) found %s containing: %s at coords: %.2f, %.2f, %.2f',
        playerName,
        source,
        modelType or 'unknown item',
        table.concat(rewardList, ', '),
        coords.x,
        coords.y,
        coords.z
    )
    
    print(logMessage)
end

RegisterNetEvent('smashgrab:client:notify', function(message, type)
end)

AddEventHandler('playerJoining', function()
end)

RegisterNetEvent('smashgrab:client:notify')
AddEventHandler('smashgrab:client:notify', function(message, type)
    Bridge.Client.Notify(message, type)
end)

CreateThread(function()
    local version = GetResourceMetadata(GetCurrentResourceName(), 'version', 0)
    print('^2[SmashGrab]^0 Version ^3' .. (version or '1.0.0') .. '^0 loaded successfully!')
    print('^2[SmashGrab]^0 Framework: ^3' .. Config.Framework .. '^0')
end)

-- /stestdispatch (server)
RegisterCommand('stestdispatch', function(src)
    if src == 0 then print('Run in-game') return end
    local ped = GetPlayerPed(src)
    local c = GetEntityCoords(ped)
    Bridge.Server.PoliceAlert(src, {x=c.x,y=c.y,z=c.z}, 'Manual test dispatch')
end, false)




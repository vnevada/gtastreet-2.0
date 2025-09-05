if not IsDuplicityVersion() then return end

if not Bridge then Bridge = {} end
Bridge.Server = {}

function Bridge.Server.GetPlayer(source)
    if Bridge.Framework == 'qb-core' then
        return Bridge.Functions.GetPlayer(source)
    elseif Bridge.Framework == 'qbox' then
        return Bridge.QBX:GetPlayer(source)
    elseif Bridge.Framework == 'esx' then
        return Bridge.GetPlayerFromId(source)
    elseif Bridge.Framework == 'ox' then
        return exports.ox_core:GetPlayer(source)
    else
        return nil
    end
end

function Bridge.Server.AddItem(source, item, count, metadata)
    count = count or 1
    metadata = metadata or {}
    
    if Bridge.Framework == 'qb-core' then
        local Player = Bridge.Server.GetPlayer(source)
        if Player then
            return Player.Functions.AddItem(item, count, nil, metadata)
        end
    elseif Bridge.Framework == 'qbox' then
        return exports.ox_inventory:AddItem(source, item, count, metadata)
    elseif Bridge.Framework == 'esx' then
        local xPlayer = Bridge.Server.GetPlayer(source)
        if xPlayer then
            if item == 'money' then
                xPlayer.addMoney(count)
                return true
            else
                xPlayer.addInventoryItem(item, count)
                return true
            end
        end
    elseif Bridge.Framework == 'ox' then
        return exports.ox_inventory:AddItem(source, item, count, metadata)
    else
        return false
    end
    return false
end

function Bridge.Server.AddMoney(source, amount, type)
    type = type or 'cash'
    
    if Bridge.Framework == 'qb-core' then
        local Player = Bridge.Server.GetPlayer(source)
        if Player then
            Player.Functions.AddMoney(type, amount)
            return true
        end
    elseif Bridge.Framework == 'qbox' then
        local Player = Bridge.Server.GetPlayer(source)
        if Player then
            Player.Functions.AddMoney(type, amount)
            return true
        end
    elseif Bridge.Framework == 'esx' then
        local xPlayer = Bridge.Server.GetPlayer(source)
        if xPlayer then
            xPlayer.addMoney(amount)
            return true
        end
    elseif Bridge.Framework == 'ox' then
        local Player = Bridge.Server.GetPlayer(source)
        if Player then
            exports.ox_inventory:AddItem(source, 'money', amount)
            return true
        end
    end
    return false
end

local json = json or { encode = function(x) return tostring(x) end } -- phòng khi thiếu

local DISPATCH_ALIASES = {
  'op-dispatch',        -- nhiều repo dùng tên này
  'Opto_dispatch',      -- bản bạn đưa ví dụ event
  'ps-dispatch',
  'cd_dispatch',
  'core_dispatch',
  'linden_outlawalert',
  'rcore_dispatch',
  'qs-dispatch',
}

local function DetectDispatchSystem()
    for _, name in ipairs(DISPATCH_ALIASES) do
        local state = GetResourceState(name)
        print(("[DBG][Detect] %s -> %s"):format(name, state))
        if state == 'started' then
            return name
        end
    end
    return 'none'
end

local function GetStreetLabel(coords)
    if not coords or not coords.x then return "khu vực không rõ" end
    local ok, s1, s2 = pcall(GetStreetNameAtCoord, coords.x + 0.0, coords.y + 0.0, coords.z + 0.0)
    if ok and s1 then
        local main = GetStreetNameFromHashKey(s1)
        local cross = (s2 and s2 ~= 0) and GetStreetNameFromHashKey(s2) or nil
        if cross and cross ~= "" then return (main or "?") .. " & " .. cross end
        return main or "khu vực không rõ"
    end
    return string.format("(%.2f, %.2f, %.2f)", coords.x, coords.y, coords.z)
end

local function safeFormat(fmt, street)
    -- cố gắng format bằng string.format; nếu lỗi (không có %s) thì gsub; nếu vẫn không có, nối thêm
    if not fmt or fmt == "" then fmt = "Đang có một vụ đột nhập xe cộ đang diễn ra tại %s. Hãy kiểm tra khu vực này." end
    local ok, out = pcall(string.format, fmt, street)
    if ok and out and out ~= fmt then return out end
    local replaced = fmt:gsub("%%s", street)
    if replaced ~= fmt then return replaced end
    return (fmt .. " " .. street)
end


function Bridge.Server.PoliceAlert(src, coords, message)
    print(("[DBG][PoliceAlert] src=%s coords=(%.2f,%.2f,%.2f) msg=%s")
        :format(src or "nil", coords.x, coords.y, coords.z, message or "nil"))

    if Config.Dispatch.Enable then
        print("[DBG][PoliceAlert] Dispatch.Enable = true -> SendDispatchAlert")
        SendDispatchAlert(src, coords, message)
        return
    end

    print("[DBG][PoliceAlert] Dispatch.Enable = false -> fallback notify to police players")
    for _, playerId in ipairs(GetPlayers()) do
        playerId = tonumber(playerId)
        local Player = Bridge.Server.GetPlayer(playerId)
        if Player then
            local job = ''
            local onduty = true
            if Bridge.Framework == 'qb-core' or Bridge.Framework == 'qbox' then
                job = Player.PlayerData.job.name
                onduty = (Player.PlayerData.job.onduty == true)
            elseif Bridge.Framework == 'esx' then
                job = Player.job.name
            elseif Bridge.Framework == 'ox' then
                job = Player.job or ''
            end
            print(("[DBG][PoliceAlert] id=%s job=%s onduty=%s"):format(playerId, job, tostring(onduty)))

            for _, policeJob in ipairs(Config.Police.JobNames) do
                if job == policeJob and onduty then
                    TriggerClientEvent('smashgrab:client:policeAlert', playerId, coords, message)
                    break
                end
            end
        end
    end
end

function SendDispatchAlert(src, coords, message)
    local configured = Config.Dispatch.System or 'auto'
    local system = configured
    if configured == 'auto' then
        system = DetectDispatchSystem()
    end
    print(("[DBG][SendDispatch] by src=%s system=%s configured=%s coords=(%.2f,%.2f,%.2f)")
        :format(src or "nil", system, configured, coords.x, coords.y, coords.z))

    -- Gói dữ liệu chung
    local code   = Config.Dispatch.AlertCode or "10-90"
    local title  = "Trộm Xe"
    local text   = Config.Dispatch.AlertMessage or (message or "Vehicle break-in reported")

    if system == 'ps-dispatch' then
        exports['ps-dispatch']:VehicleTheft({
            coords = vector3(coords.x, coords.y, coords.z),
            message = text,
            code = code,
        })
        print("[DBG][SendDispatch] -> ps-dispatch:VehicleTheft sent")

    elseif system == 'op-dispatch' or system == 'Opto_dispatch' then
        local job   = (Config.Police.JobNames and Config.Police.JobNames[1]) or "police"
        local panic = false
        local id    = tonumber(src or 0) or 0

        local title = "Trộm Xe"
        local text  = message or "Đang có một vụ đột nhập xe cộ đang diễn ra."

        TriggerEvent('Opto_dispatch:Server:SendAlert',
            job, title, text,
            vector3(coords.x, coords.y, coords.z),
            panic, id
        )
        SendTempBlipToPolice(coords, 60.0, 10000, src)
        print(("[DBG][SendDispatch] -> Opto_dispatch:Server:SendAlert text=%s"):format(text))


    elseif system == 'cd_dispatch' then
        TriggerEvent('cd_dispatch:AddNotification', {
            job_table = Config.Police.JobNames,
            coords = vector3(coords.x, coords.y, coords.z),
            title = code .. ' - ' .. title,
            message = text,
            flash = 0,
            unique_id = math.random(1000000, 9999999),
            blip = {
                sprite = Config.Dispatch.BlipSettings.sprite,
                scale = Config.Dispatch.BlipSettings.scale,
                colour = Config.Dispatch.BlipSettings.color,
                flashes = false,
                text = title,
                time = (Config.Dispatch.BlipSettings.time or 10000) / 1000,
            }
        })
        print("[DBG][SendDispatch] -> cd_dispatch:AddNotification sent")

    elseif system == 'core_dispatch' then
        exports['core_dispatch']:addCall(code, text, {
            {icon = "fas fa-car", info = title}
        }, {coords.x, coords.y, coords.z}, (Config.Police.JobNames and Config.Police.JobNames[1]) or "police",
        5000, Config.Dispatch.BlipSettings.sprite, Config.Dispatch.BlipSettings.color)
        print("[DBG][SendDispatch] -> core_dispatch:addCall sent")

    elseif system == 'linden_outlawalert' then
        local data = exports['linden_outlawalert']:outlawNotify({
            displayCode = code,
            description = text,
            isImportant = 0,
            recipientList = Config.Police.JobNames,
            length = 10000,
            infoM = 'fa-car',
            info = title
        })
        exports['linden_outlawalert']:outlawBlip({
            callId = data.callId,
            recipientList = Config.Police.JobNames,
            location = vector3(coords.x, coords.y, coords.z),
            blipSettings = {
                sprite = Config.Dispatch.BlipSettings.sprite,
                color  = Config.Dispatch.BlipSettings.color,
                scale  = Config.Dispatch.BlipSettings.scale,
                text   = title
            }
        })
        print("[DBG][SendDispatch] -> linden_outlawalert sent")

    elseif system == 'rcore_dispatch' then
        TriggerEvent('rcore_dispatch:server:sendAlert', {
            code = code,
            default_priority = 'medium',
            coords = vector3(coords.x, coords.y, coords.z),
            job = Config.Police.JobNames,
            text = text,
            type = 'alerts',
            blip_time = Config.Dispatch.BlipSettings.time or 10000,
            blip = {
                sprite = Config.Dispatch.BlipSettings.sprite,
                colour = Config.Dispatch.BlipSettings.color,
                scale = Config.Dispatch.BlipSettings.scale
            }
        })
        print("[DBG][SendDispatch] -> rcore_dispatch:server:sendAlert sent")

    elseif system == 'qs-dispatch' then
        exports['qs-dispatch']:VehicleTheft(vector3(coords.x, coords.y, coords.z), text)
        print("[DBG][SendDispatch] -> qs-dispatch:VehicleTheft sent")

    else
        print('^3[SmashGrab]^0 No dispatch system detected, using fallback alerts')
        for _, playerId in ipairs(GetPlayers()) do
            playerId = tonumber(playerId)
            local Player = Bridge.Server.GetPlayer(playerId)
            if Player then
                local job, onduty = '', true
                if Bridge.Framework == 'qb-core' or Bridge.Framework == 'qbox' then
                    job = Player.PlayerData.job.name
                    onduty = (Player.PlayerData.job.onduty == true)
                elseif Bridge.Framework == 'esx' then
                    job = Player.job.name
                elseif Bridge.Framework == 'ox' then
                    job = Player.job or ''
                end
                for _, pj in ipairs(Config.Police.JobNames) do
                    if job == pj and onduty then
                        TriggerClientEvent('smashgrab:client:policeAlert', playerId, coords, message)
                        break
                    end
                end
            end
        end
    end
end


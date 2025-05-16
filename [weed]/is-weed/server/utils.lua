RegisterNetEvent("Weed:Chat_Message", function(title, text, coords)
    TriggerClientEvent("Weed:Chat_Message", -1, title, text, coords)
end)

function Create_Vehicle(model, coords)
    local veh = CreateVehicle(model, coords.x, coords.y, coords.z, coords.w, true, true)

    while not DoesEntityExist(veh) do
        Wait(5)
    end

    FreezeEntityPosition(veh, true)
    SetVehicleDoorsLocked(veh, 2)

    return {Entity = veh, networkEntity = NetworkGetNetworkIdFromEntity(veh)}
end

function reformatInt(i)
    return tostring(i):reverse():gsub("%d%d%d", "%1,"):reverse():gsub("^,", "")
end

function generateRandomString(length)
    local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    local randomString = ""

    for i = 1, length do
        local randomIndex = math.random(#chars)
        local randomChar = chars:sub(randomIndex, randomIndex)
        randomString = randomString .. randomChar
    end

    return randomString
end

function getDate(time, unit, count)
    local Add_Time = 0
    local Current_Time = nil
    local Current_Date = nil

    if unit == "m" then
        Add_Time = 60 * count
    elseif unit == "h" then
        Add_Time = 3600 * count
    elseif unit == "d" then
        Add_Time = 86400 * count
    end

    if cfg.Time["Zone"] == "plus" then
        Current_Time = ((cfg.Time["Zone_Count"] * 3600) + time) + Add_Time
    elseif cfg.Time["Zone"] == "minus" then
        Current_Time = ((cfg.Time["Zone_Count"] * 3600) - time) + Add_Time
    end

    if cfg.Time["Format"] == 24 then
        Current_Date = os.date("%Y/%m/%d %H:%M", Current_Time)
    elseif cfg.Time["Format"] == 12 then
        Current_Date = os.date("%m/%d/%Y %I:%M %p", Current_Time)
    end

    return {date = Current_Date, time = Current_Time}
end

function isWeedPlanted(name)
    local isPlanted = false

    for k, v in pairs(Lab[name].data.pots) do
        if v.seed then
            isPlanted = true
            break
        end
    end

    return isPlanted
end

function GetPlayersInInterior(name)
    local Players = {}

    for k, v in pairs(onlinePlayers) do
        if v.inInterior == name then
            local id = string.sub(k, 4, #k)

            Players[v.CID] = id
        end
    end

    return Players
end

function GetPlayersWithKeys(name)
    local Players = {}

    for k, value in pairs(onlinePlayers) do
        for _, lab in ipairs(value.keys) do
            if lab == name then
                local id = string.sub(k, 4, #k)

                Players[value.CID] = id
                break
            end
        end
    end

    return Players
end

function DumpTable(table, nb)
    if nb == nil then
        nb = 0
    end

    if type(table) == 'table' then
        local s = ''
        for _ = 1, nb + 1, 1 do
        s = s .. "    "
        end

        s = '{\n'
        for k, v in pairs(table) do
        if type(k) ~= 'number' then k = '"' .. k .. '"' end
        for _ = 1, nb, 1 do
            s = s .. "    "
        end
        s = s .. '[' .. k .. '] = ' .. DumpTable(v, nb + 1) .. ',\n'
        end

        for _ = 1, nb, 1 do
        s = s .. "    "
        end

        return s .. '}'
    else
        return tostring(table)
    end
end

translations = json.decode(LoadResourceFile(GetCurrentResourceName(), 'locales/' .. cfg.Language .. '.json'))
function translate(category, key, ...) -- translate: Replace placeholders (%s) in a translation key with args; remove unused placeholders.
    if translations[category] and translations[category][key] then
        local result = translations[category][key]
        local args = {...}
        for i, arg in ipairs(args) do
            result = string.gsub(result, "%%s", arg, 1)
        end
        result = string.gsub(result, "%%s", "")
        return result
    else
        return 'Translation missing category: '..category..', key: '..key
    end
end

-- Callback

local serverCallbacks = {}

local clientRequests = {}
local RequestId = 0

---@param eventName string
---@param callback function
RegisterServerCallback = function(eventName, callback)
    serverCallbacks[eventName] = callback
end

RegisterNetEvent('inside-weed:triggerServerCallback', function(eventName, requestId, invoker, ...)
    if not serverCallbacks[eventName] then
        return print(('[^1ERROR^7] Server Callback not registered, name: ^5%s^7, invoker resource: ^5%s^7'):format(eventName, invoker))
    end

    local source = source

    serverCallbacks[eventName](source, function(...)
        TriggerClientEvent('inside-weed:serverCallback', source, requestId, invoker, ...)
    end, ...)
end)
-- if not _G.vCore then
--     _G.vCore = {}
--     function vCore.RegisterModule(name, module)
--         vCore[name] = module
--         print(('[vCore] Module registered (delayed init): %s'):format(name))
--     end
-- end


local Util = {}

function Util.format_number(number)
    local formatted = tostring(number)
    local k
    while true do
        formatted, k = formatted:gsub("^(-?%d+)(%d%d%d)", '%1,%2')
        if k == 0 then break end
    end
    return formatted
end

function Util.secondsToHMS(seconds)
    if type(seconds) ~= "number" or seconds < 0 then
        return "Expired"
    end

    local hours = math.floor(seconds / 3600)
    local minutes = math.floor((seconds % 3600) / 60)
    local secs = math.floor(seconds % 60)

    return string.format("%02d:%02d:%02d", hours, minutes, secs)
end


function Util.getRemainingTime(timeString)
    if not timeString or type(timeString) ~= "string" then
        return "Invalid time input"
    end

    -- Parse string: "HH:MM:SS - DD/MM/YYYY"
    local hour, min, sec, day, month, year = timeString:match("^(%d+):(%d+):(%d+)%s*%-%s*(%d+)/(%d+)/(%d+)$")
    if not hour then
        return "Invalid format"
    end

    -- Convert to timestamp
    local targetTime = os.time({
        year = tonumber(year),
        month = tonumber(month),
        day = tonumber(day),
        hour = tonumber(hour),
        min = tonumber(min),
        sec = tonumber(sec)
    })

    local diff = targetTime - os.time()
    if diff <= 0 then return "Expired" end

    local days = math.floor(diff / 86400)
    local hours = math.floor((diff % 86400) / 3600)
    local minutes = math.floor((diff % 3600) / 60)
    local seconds = diff % 60

    local result = {}
    if days > 0 then table.insert(result, days .. "d") end
    if hours > 0 then table.insert(result, hours .. "h") end
    if minutes > 0 then table.insert(result, minutes .. "m") end
    if seconds > 0 then table.insert(result, seconds .. "s") end

    return table.concat(result, " ")
end


function Util.dumpTable(tbl, nb)
    nb = nb or 0

    if type(tbl) ~= 'table' then
        -- print(tostring(tbl))
        return tostring(tbl)
    end

    local s = string.rep("    ", nb) .. "{\n"
    for k, v in pairs(tbl) do
        local key = type(k) == "number" and k or '"' .. k .. '"'
        s = s .. string.rep("    ", nb + 1)
        s = s .. "[" .. key .. "] = " .. Util.dumpTable(v, nb + 1) .. ",\n"
    end
    s = s .. string.rep("    ", nb) .. "}"

    if nb == 0 then
        print(s)
    end

    return s
end

--- . TIME: Measures how long a function takes to execute
-- @param label: A string to identify what you are measuring
-- @param func: The function to execute
-- @return: Returns whatever the 'func' returns
--- . TIME: Measures how long a function takes to execute
function Util.Time(label, func)
    -- FORCE use of GetGameTimer (always available in FiveM)
    local start = GetGameTimer()
    
    -- Run the function safely
    local result = {pcall(func)} 
    
    local finish = GetGameTimer()
    
    -- Calculate difference (result is already in ms)
    local ms = (finish - start) * 1.0

    local status = result[1]
    
    -- Color Logic
    local timeColor = Config.Colors.Green
    if ms > 10.0 then timeColor = Config.Colors.Red      -- Critical > 10ms
    elseif ms > 2.0 then timeColor = Config.Colors.Yellow -- Warning > 2ms
    end

    if status then
        print(string.format("%s[TIME] %s%s: %s%.2f ms%s", 
            Config.Colors.Cyan, 
            Config.Colors.White, 
            label, 
            timeColor, 
            ms, 
            Config.Colors.White
        ))
        return table.unpack(result, 2)
    else
        print(string.format("%s[TIME] %s%s: %sCRASHED - %s", 
            Config.Colors.Cyan, 
            Config.Colors.White, 
            label, 
            Config.Colors.Red, 
            result[2]
        ))
        return nil
    end
end

CreateThread(function()
    while not _G.vCore or not vCore.RegisterModule do
        Wait(100)
    end

    vCore.RegisterModule('Util', Util)
end)
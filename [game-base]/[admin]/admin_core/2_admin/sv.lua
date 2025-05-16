local allEvents = {
    ["AdminCore:server:BannedPlayer"]       = false,
}

local fiveguard_resource = ""
AddEventHandler("fg:ExportsLoaded", function(fiveguard_res, res)
    if res == "*" or res == GetCurrentResourceName() then
        fiveguard_resource = fiveguard_res
        for event,cross_scripts in pairs(allEvents) do
            local retval, errorText = exports[fiveguard_res]:RegisterSafeEvent(event, {
                ban = true,
                log = true
            }, cross_scripts)
            if not retval then
                print("[fiveguard safe-events] "..errorText)
            end
        end
    end
end)

RegisterServerEvent('AdminCore:server:BannedPlayer', function(data)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    local xTarget = ESX.GetPlayerFromId(data[1])
    local response = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xTarget.identifier})

    if response then
        local info = {
            response[1].id,
            os.date("%X - %d/%m/%Y"),
            string.sub(data[3], 0, -4) or 'permanent',
            response[1].firstname .. ' ' .. response[1].lastname,
            Player(source).state.AdminOnDuty or Player(source).state.playerName,
            data[2],
        }
        MySQL.insert.await('INSERT INTO character_banned (charid, date, expire, charname, admin, reason) VALUES (?, ?, ?, ?, ?, ?)', info)

        ---------------------------------- ADD RECORDS TO CHARACTER_RECORDS ----------------------------------
        AddRecords(info[1], 'Banned', response[1].firstname .. ' ' .. response[1].lastname, string.sub(data[3], 0, -4) or 'permanent', Player(source).state.AdminOnDuty or Player(source).state.playerName, data[2])
        ------------------------------------------------------------------------------------------------------
        
        local time = nil
        if data[3] then
            time = os.date('%d:%m:%Y', tonumber(string.sub(data[3], 0, -4)))
        else time = 'vô thời hạn'
        end
        DropPlayer(data[1], ('[BANNED] Nhân vật %s của bạn đã bị cấm tham gia máy chủ đến ngày %s bởi Admin %s [Lý do: %s]'):format(info[2], time, info[5], info[6]))
    end
end)

RegisterServerEvent('AdminCore:server:KickPlayer', function(data, adminName)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    local xTarget = ESX.GetPlayerFromId(data[1])
    if xTarget then
        
        DropPlayer(data[1], ('[KICK] Nhân vật %s của bạn đã bị kick ra khỏi máy chủ bởi Admin %s [Lý do: %s]'):format(xTarget.getName(), adminName, data[2]))
    end
end)

lib.callback.register('AdminCore:client:MapToTime', function(source, timestamp)
    local expire    = string.sub(timestamp, 0, -4)
    return MapToCountDay(os.date("%d", expire), os.date("%m", expire), os.date("%Y", expire))
end)

lib.callback.register('AdminCore:server:GetPlayerOnline', function()
    local player = GetPlayers()
    local PlayerList = {}
    for i = 1, #player do
        table.insert(PlayerList, i, { value = player[i], label = ('[%s] %s'):format(player[i], Player(player[i]).state.playerName),
                                      name = ('%s'):format(Player(player[i]).state.playerName) })
    end
    return PlayerList
end)

RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    local response = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})

    MySQL.Async.fetchAll('SELECT * FROM character_banned WHERE id = ?', {response[1].id}, function(results)
        if json.encode(results) ~= '[]' then
            local dataName = ('%s %s'):format(response[1].firstname, response[1].lastname)
            if results[1].charname == dataName then
                local time = nil
                if results[1].expire ~= 'permanent' then
                    time = os.date('%d:%m:%Y', tonumber(string.sub(results[1].expire, 0, -4)))
                else time = 'vô thời hạn'
                end
                DropPlayer(player, ('[BANNED] Nhân vật %s của bạn đã bị cấm tham gia máy chủ đến ngày %s bởi Admin %s [Lý do: %s]'):format(dataName, time, results[1].admin, results[1].reason))
            end
        end
    end)
end)

function MapToCountDay(day, month, year)
    reference = os.time{day=day, year=year, month=month}
    daysfrom = os.difftime(reference, os.time()) / (24 * 60 * 60) -- seconds in a day
    wholedays = math.floor(daysfrom)
    return wholedays
end

function MapToMinutes(hours)
    return hours * 60
end

function MaptoSeconds(minutes)
    return minutes * 60
end

function AddRecords(SQLID, type, charname, expire, admin, reason)
    local data = {
        SQLID,
        type,
        charname,
        os.date("%X - %d/%m/%Y"),
        expire or '',
        admin,
        reason
    }
    MySQL.insert.await('INSERT INTO character_records (charid, type, charname, date, expire, admin, reason) VALUES (?, ?, ?, ?, ?, ?, ?)', data)
end
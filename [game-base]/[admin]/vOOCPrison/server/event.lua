
local vCore
CreateThread(function()
    while GetResourceState('vCore') ~= 'started' do
        Wait(1000)
    end

    repeat
        vCore = exports['vCore']:getCore()
        Wait(1000)
    until vCore ~= nil

    print('[vOOC Prison] vCore loaded successfully!')
end)

RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    local response = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})

    if json.encode(response[1].ooc_prison) ~= '[]' then
        local prison = json.decode(response[1].ooc_prison)
        if prison.timeleft then
            if prison.timeleft > 0 then
                Player(player).state:set('OOCPrison', true, true)
                Player(player).state:set('JailTime', prison.timeleft, true)
                TriggerClientEvent('vOOCPrison:client:SetPlayerJailed', player, prison)
            end
        end
    end
end)

AddEventHandler('esx:playerDropped', function(playerId, reason)
    if Player(playerId).state.OOCPrison then
        local JailTime = Player(playerId).state.OOCTimeLeft
        local xPlayer = ESX.GetPlayerFromId(playerId)
        local response = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})

        if json.encode(response[1].ooc_prison) ~= '[]' then
            local prison = json.decode(response[1].ooc_prison)
            prison.timeleft = JailTime
            MySQL.query.await('UPDATE users SET ooc_prison = ? WHERE identifier = ?', {json.encode(prison), xPlayer.identifier})
        end
    end
end)

local allEvents = {
    ["vOOCPrison:server:SetPlayerRoutingBucket"]  = false,
    ["vOOCPrison:server:ReleasePlayer"]           = false,
    ["vOOCPrison:server:PrisonPlayer"]            = false,
    ["vOOCPrison:server:PrisonPlayerOffline"]     = false,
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

RegisterNetEvent('vOOCPrison:server:SetPlayerRoutingBucket', function(routingBucket)
    local source = source
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end
    SetPlayerRoutingBucket(source, routingBucket)
end)

RegisterServerEvent('vOOCPrison:server:ReleasePlayer', function()
    local source = source
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    local xPlayer = ESX.GetPlayerFromId(source)
    local ooc_prison = {}
    MySQL.query.await('UPDATE users SET ooc_prison = ? WHERE identifier = ?', {json.encode(ooc_prison), xPlayer.identifier})
end)


lib.callback.register('vOOCPrison:server:PrisonPlayer', function(source, data)
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    local response = MySQL.query.await('SELECT * FROM users WHERE firstname = ? AND lastname = ?', {data[1], data[2]})
    if response[1] then
        local info = {
            response[1].id,
            os.date("%X - %d/%m/%Y"),
            response[1].firstname .. ' ' .. response[1].lastname,
            Player(source).state.AdminOnDuty or Player(source).state.playerName,
            data[3],
        }
        MySQL.insert.await('INSERT INTO character_prison (charid, date, charname, admin, reason) VALUES (?, ?, ?, ?, ?)', info)

        ---------------------------------- ADD RECORDS TO CHARACTER_RECORDS ----------------------------------
        AddRecords(info[1], 'Jail', response[1].firstname .. ' ' .. response[1].lastname, nil, Player(source).state.AdminOnDuty or Player(source).state.playerName, data[3])
        ------------------------------------------------------------------------------------------------------
        local ooc_prison = {
            admin       = Player(source).state.AdminOnDuty or Player(source).state.playerName,
            timeleft    = MaptoSeconds(MapToMinutes(data[4])),
            reason      = data[3]
        }
        MySQL.query.await('UPDATE users SET ooc_prison = ? WHERE id = ?', {json.encode(ooc_prison), response[1].id})

        for i, v in pairs(GetPlayers()) do
            if Player(v).state.playerName == ('%s %s'):format(data[1], data[2]) then
                Player(v).state:set('OOCPrison', true, true)
                Player(v).state:set('JailTime', tonumber(MaptoSeconds(MapToMinutes(data[4]))), true)
                TriggerClientEvent('vOOCPrison:client:SetPlayerJailed', v, ooc_prison)
            end
        end
        return 'done'
    else
        return 'invalid_player'
    end
end)

lib.callback.register('vOOCPrison:server:PrisonPlayerOffline', function(source, data)
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    local response = vCore.SQL.getDataFromName(response[1].firstname, response[1].lastname)
    if response then
        local info = {
            response.id,
            os.date("%X - %d/%m/%Y"),
            response.firstname .. ' ' .. response.lastname,
            Player(source).state.AdminOnDuty or Player(source).state.playerName,
            data[3],
        }
        MySQL.insert.await('INSERT INTO character_prison (charid, date, charname, admin, reason) VALUES (?, ?, ?, ?, ?)', info)

        ---------------------------------- ADD RECORDS TO CHARACTER_RECORDS ----------------------------------
        AddRecords(info[1], 'Jail', response.firstname .. ' ' .. response.lastname, nil, Player(source).state.AdminOnDuty or Player(source).state.playerName, data[3])
        ------------------------------------------------------------------------------------------------------
        local ooc_prison = {
            admin       = Player(source).state.AdminOnDuty or Player(source).state.playerName,
            timeleft    = MaptoSeconds(MapToMinutes(data[4])),
            reason      = data[3]
        }
        MySQL.query.await('UPDATE users SET ooc_prison = ? WHERE id = ?', {json.encode(ooc_prison), response.id})

        for i, v in pairs(GetPlayers()) do
            if Player(v).state.playerName == ('%s %s'):format(data[1], data[2]) then
                Player(v).state:set('OOCPrison', true, true)
                Player(v).state:set('JailTime', tonumber(MaptoSeconds(MapToMinutes(data[4]))), true)
                TriggerClientEvent('vOOCPrison:client:SetPlayerJailed', v, ooc_prison)
            end
        end
        return 'done'
    else
        return 'invalid_player'
    end
end)

lib.callback.register('vOOCPrison:server:CharacterKilled', function(source, data)
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    local response = MySQL.query.await('SELECT * FROM users WHERE firstname = ? AND lastname = ?', {data[1], data[2]})
    if response[1] then
        local info = {
            response[1].id,
            os.date("%X - %d/%m/%Y"),
            response[1].firstname .. ' ' .. response[1].lastname,
            Player(source).state.AdminOnDuty or Player(source).state.playerName,
            ('Character Killed (%s %s)'):format(response[1].firstname, response[1].lastname),
        }
        MySQL.insert.await('INSERT INTO character_prison (charid, date, charname, admin, reason) VALUES (?, ?, ?, ?, ?)', info)

        ---------------------------------- ADD RECORDS TO CHARACTER_RECORDS ----------------------------------
        AddRecords(info[1], 'CK', response[1].firstname .. ' ' .. response[1].lastname, nil, Player(source).state.AdminOnDuty or Player(source).state.playerName, 'Character Killed')
        ------------------------------------------------------------------------------------------------------
        local ooc_prison = {
            admin       = Player(source).state.AdminOnDuty or Player(source).state.playerName,
            timeleft    = 999999*3600,
            reason      = 'Character Killed'
        }
        MySQL.query.await('UPDATE users SET ooc_prison = ?, characterkilled = 1 WHERE id = ?', {json.encode(ooc_prison), response[1].id})

        for i, v in pairs(GetPlayers()) do
            if Player(v).state.playerName == ('%s %s'):format(data[1], data[2]) then
                Player(v).state:set('OOCPrison', true, true)
                Player(v).state:set('JailTime', 999999*3600, true)
                TriggerClientEvent('vOOCPrison:client:SetPlayerJailed', v, ooc_prison)
            end
        end
        return 'done'
    else
        return 'invalid_player'
    end
end)

lib.callback.register('vOOCPrison:server:ReleasePlayer', function(source, data)
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    local response = MySQL.query.await('SELECT * FROM users WHERE firstname = ? AND lastname = ?', {data[1], data[2]})
    if response[1] then
        local ooc_prison = {}
        MySQL.query.await('UPDATE users SET ooc_prison = ? WHERE firstname = ? AND lastname = ?', {json.encode(ooc_prison), data[1], data[2]})
        for i, v in pairs(GetPlayers()) do
            if Player(v).state.playerName == ('%s %s'):format(data[1], data[2]) then
                TriggerClientEvent('vOOCPrison:client:ReleasePlayer', v)
            end
        end
        return 'done'
    else
        return 'invalid_player'
    end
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
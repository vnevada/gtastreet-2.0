
-- Leader Commands: /fset [invite, uninvite, rank, division]
-- Commands: /r, /g

local v = exports.core_function
local playerId = GetPlayerServerId(PlayerId())

local zones = { ['AIRP'] = "Los Santos International Airport", ['ALAMO'] = "Alamo Sea", ['ALTA'] = "Alta", ['ARMYB'] = "Fort Zancudo", ['BANHAMC'] = "Banham Canyon Dr", ['BANNING'] = "Banning", ['BEACH'] = "Vespucci Beach", ['BHAMCA'] = "Banham Canyon", ['BRADP'] = "Braddock Pass", ['BRADT'] = "Braddock Tunnel", ['BURTON'] = "Burton", ['CALAFB'] = "Calafia Bridge", ['CANNY'] = "Raton Canyon", ['CCREAK'] = "Cassidy Creek", ['CHAMH'] = "Chamberlain Hills", ['CHIL'] = "Vinewood Hills", ['CHU'] = "Chumash", ['CMSW'] = "Chiliad Mountain State Wilderness", ['CYPRE'] = "Cypress Flats", ['DAVIS'] = "Davis", ['DELBE'] = "Del Perro Beach", ['DELPE'] = "Del Perro", ['DELSOL'] = "La Puerta", ['DESRT'] = "Grand Senora Desert", ['DOWNT'] = "Downtown", ['DTVINE'] = "Downtown Vinewood", ['EAST_V'] = "East Vinewood", ['EBURO'] = "El Burro Heights", ['ELGORL'] = "El Gordo Lighthouse", ['ELYSIAN'] = "Elysian Island", ['GALFISH'] = "Galilee", ['GOLF'] = "GWC and Golfing Society", ['GRAPES'] = "Grapeseed", ['GREATC'] = "Great Chaparral", ['HARMO'] = "Harmony", ['HAWICK'] = "Hawick", ['HORS'] = "Vinewood Racetrack", ['HUMLAB'] = "Humane Labs and Research", ['JAIL'] = "Bolingbroke Penitentiary", ['KOREAT'] = "Little Seoul", ['LACT'] = "Land Act Reservoir", ['LAGO'] = "Lago Zancudo", ['LDAM'] = "Land Act Dam", ['LEGSQU'] = "Legion Square", ['LMESA'] = "La Mesa", ['LOSPUER'] = "La Puerta", ['MIRR'] = "Mirror Park", ['MORN'] = "Morningwood", ['MOVIE'] = "Richards Majestic", ['MTCHIL'] = "Mount Chiliad", ['MTGORDO'] = "Mount Gordo", ['MTJOSE'] = "Mount Josiah", ['MURRI'] = "Murrieta Heights", ['NCHU'] = "North Chumash", ['NOOSE'] = "N.O.O.S.E", ['OCEANA'] = "Pacific Ocean", ['PALCOV'] = "Paleto Cove", ['PALETO'] = "Paleto Bay", ['PALFOR'] = "Paleto Forest", ['PALHIGH'] = "Palomino Highlands", ['PALMPOW'] = "Palmer-Taylor Power Station", ['PBLUFF'] = "Pacific Bluffs", ['PBOX'] = "Pillbox Hill", ['PROCOB'] = "Procopio Beach", ['RANCHO'] = "Rancho", ['RGLEN'] = "Richman Glen", ['RICHM'] = "Richman", ['ROCKF'] = "Rockford Hills", ['RTRAK'] = "Redwood Lights Track", ['SANAND'] = "San Andreas", ['SANCHIA'] = "San Chianski Mountain Range", ['SANDY'] = "Sandy Shores", ['SKID'] = "Mission Row", ['SLAB'] = "Stab City", ['STAD'] = "Maze Bank Arena", ['STRAW'] = "Strawberry", ['TATAMO'] = "Tataviam Mountains", ['TERMINA'] = "Terminal", ['TEXTI'] = "Textile City", ['TONGVAH'] = "Tongva Hills", ['TONGVAV'] = "Tongva Valley", ['VCANA'] = "Vespucci Canals", ['VESP'] = "Vespucci", ['VINE'] = "Vinewood", ['WINDF'] = "Ron Alternates Wind Farm", ['WVINE'] = "West Vinewood", ['ZANCUDO'] = "Zancudo River", ['ZP_ORT'] = "Port of South Los Santos", ['ZQ_UAR'] = "Davis Quartz" }

local LSPDBlip = nil

Citizen.CreateThread(function()
    LSPDBlip = AddBlipForCoord(vector3(440.986938, -981.133789, 30.689314))
    SetBlipSprite(LSPDBlip, 60)
    SetBlipDisplay(LSPDBlip, 4)
    SetBlipScale(LSPDBlip, 0.8)
    SetBlipColour(LSPDBlip, 0)
    SetBlipAsShortRange(LSPDBlip, true)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString("Police Station")
    EndTextCommandSetBlipName(LSPDBlip)
end)

--------------------------------------------- EVENTS -----------------------------------------------------

function SCM(playerId, rgb, msg)
    local r, g, b = nil, nil, nil
    local count = 1
    for token in string.gmatch(rgb, "[^%s]+") do
        if r == nil and count == 1 then r = token:gsub(',', '') end
        if g == nil and count == 2 then g = token:gsub(',', '') end
        if b == nil and count == 3 then b = token:gsub(',', '') end
        count = count + 1  
    end
    v:SendClientMessage(playerId, r, g, b,  msg)
end

RegisterNetEvent('FactionEvent:client:ProxMessage')
AddEventHandler('FactionEvent:client:ProxMessage', function(playerId, message)
    v:SendClientMessage(playerId, 128, 128, 128, message)
    -- local playerId = GetPlayerServerId(PlayerId())
    -- if playerId ~= senderId then
    --     local playerCoords = GetEntityCoords(GetPlayerPed(playerId))
    --     local senderCoords = GetEntityCoords(PlayerPedId())
        
    --     local dist = #(playerCoords - senderCoords)
    --     if dist < 5 then
    --         v:SendClientMessage(cache.serverId, 128, 128, 128, message2)
    --     end
    -- end
end)

RegisterNetEvent('pd_cmds:client:RadioMessage')
AddEventHandler('pd_cmds:client:RadioMessage', function(senderId, factionName, rgb, message)
    if LocalPlayer.state.factionName == factionName then
        local r, g, b = nil, nil, nil
        local count = 1
        for token in string.gmatch(rgb, "[^%s]+") do
            if r == nil and count == 1 then r = token:gsub(',', '') end
            if g == nil and count == 2 then g = token:gsub(',', '') end
            if b == nil and count == 3 then b = token:gsub(',', '') end
            count = count + 1  
        end
        TriggerEvent('chatMessage', "", {r, g, b}, message)
    end
end)

RegisterNetEvent('FactionEvent:client:RadioMessage_Tactical')
AddEventHandler('FactionEvent:client:RadioMessage_Tactical', function(senderId, tacticalRoom, factionName, colour, message)
    if LocalPlayer.state.factionName == factionName and LocalPlayer.state.TacticalRoom == tacticalRoom then
        local r, g, b = nil, nil, nil
        local count = 1
        for token in string.gmatch(colour, "[^%s]+") do
            if r == nil and count == 1 then r = token:gsub(',', '') end
            if g == nil and count == 2 then g = token:gsub(',', '') end
            if b == nil and count == 3 then b = token:gsub(',', '') end
            count = count + 1  
        end
        TriggerEvent('chatMessage', "", {r, g, b}, message)
    end
end)

RegisterNetEvent('FactionEvent:client:RadioMessage_Division')
AddEventHandler('FactionEvent:client:RadioMessage_Division', function(senderId, division, factionName, colour, message)
    if LocalPlayer.state.factionName == factionName and LocalPlayer.state.factionDiv == division then
        local r, g, b = nil, nil, nil
        local count = 1
        for token in string.gmatch(colour, "[^%s]+") do
            if r == nil and count == 1 then r = token:gsub(',', '') end
            if g == nil and count == 2 then g = token:gsub(',', '') end
            if b == nil and count == 3 then b = token:gsub(',', '') end
            count = count + 1  
        end
        TriggerEvent('chatMessage', "", {r, g, b}, message)
    end
end)

RegisterNetEvent('pd_cmds:client:message')
AddEventHandler('pd_cmds:client:message', function(playerId, factionName, rgb, message)
    if LocalPlayer.state.factionName == factionName then
        local r, g, b = nil, nil, nil
        local count = 1
        print(rgb)
        if not rgb then rgb = '255, 255, 255' end
        for token in string.gmatch(rgb, "[^%s]+") do
            if r == nil and count == 1 then r = token:gsub(',', '') end
            if g == nil and count == 2 then g = token:gsub(',', '') end
            if b == nil and count == 3 then b = token:gsub(',', '') end
            count = count + 1  
        end
        TriggerEvent('chatMessage', "", {r, g, b}, message)
    end
end)

RegisterNetEvent('pd_cmds:client:FactionOOCChat')
AddEventHandler('pd_cmds:client:FactionOOCChat', function(playerId, factionName, rgb, message)
    if LocalPlayer.state.factionName == factionName and LocalPlayer.state.ToggleFOOC == 1 then
        local r, g, b = nil, nil, nil
        local count = 1
        if not rgb then r, g, b = 255, 255, 255 end
        for token in string.gmatch(rgb, "[^%s]+") do
            if r == nil and count == 1 then r = token:gsub(',', '') end
            if g == nil and count == 2 then g = token:gsub(',', '') end
            if b == nil and count == 3 then b = token:gsub(',', '') end
            count = count + 1  
        end
        TriggerEvent('chatMessage', "", {r, g, b}, message)
    end
end)

RegisterNetEvent('pd_cmds:client:department-message')
AddEventHandler('pd_cmds:client:department-message', function(r, g, b, message)
    v:SendClientMessage(GetPlayerServerId(PlayerId()), r, g, b, message)
end)

RegisterNetEvent('playerFaction:client:UpdateStateBag', function(data)
    if data ~= nil then
        LocalPlayer.state:set('playerName',    data.pName,  true)
        LocalPlayer.state:set('factionName',   data.name,   true)
        LocalPlayer.state:set('factionTag',    data.tag,    true)
        LocalPlayer.state:set('factionCategory',    data.category,    true)
        LocalPlayer.state:set('factionType',   data.type,   true)
        LocalPlayer.state:set('factionColour', data.colour, true)
        LocalPlayer.state:set('factionDiv',    data.div,    true)
        LocalPlayer.state:set('factionRank',   data.rank,   true)
        LocalPlayer.state:set('factionBadgeNum',   data.badgeNum,   true)
        LocalPlayer.state:set('RobberyNotice',   true,   true)
    else
        LocalPlayer.state:set('factionName',   nil,   true)
        LocalPlayer.state:set('factionTag',    nil,    true)
        LocalPlayer.state:set('factionCategory',    nil,    true)
        LocalPlayer.state:set('factionType',   nil,   true)
        LocalPlayer.state:set('factionColour', nil, true)
        LocalPlayer.state:set('factionDiv',    nil,    true)
        LocalPlayer.state:set('factionRank',   nil,   true)
        LocalPlayer.state:set('factionBadgeNum',   nil,   true)
    end
end)

RegisterNetEvent('FactionEvent:client:SendPlayerMessage')
AddEventHandler('FactionEvent:client:SendPlayerMessage', function(r, g, b, message)
    TriggerEvent('chatMessage', "", {r, g, b}, message)
end)

RegisterNetEvent('FactionEvent:client:CommandList', function(playerId)
    if LocalPlayer.state.factionType == 'gov' then
        v:SendClientMessage(playerId, 255, 255, 255, '----------------------------------------------------------')
        v:SendClientMessage(playerId, 255, 255, 255, '^4[Government]~w~ /r(adio), /g(roup), /dep(tarment), /fon, /backup, /backups')
        if LocalPlayer.state.factionCategory == 'police' then
            v:SendClientMessage(playerId, 255, 255, 255, '^4[Police]~w~ /r, /r2, /r3, /atc, /radar, /alpr, /tackle')
            v:SendClientMessage(playerId, 255, 255, 255, '^4[Leader Police]~w~ /hq, /fset')
        end
    end
end)

--------------------------------------------- FUNCTIONS -----------------------------------------------------
function GetPlayerPermission(playerName)
    local FactionData = exports.faction_panel.ExportFactionData()
    local perms = {
        leader  = false,
        members = false,
        role    = false,
        radio   = false,
        gun     = false,
    }
    for i, results in pairs(FactionData) do
        if results.tag == LocalPlayer.state.factionTag then
            permission = json.decode(results.permission)
            for i = 1, #permission do
                if permission[i].name == playerName then
                    perms.leader  = permission[i].leader
                    perms.members = permission[i].members
                    perms.role    = permission[i].role
                    perms.radio   = permission[i].radio
                end
            end
        end
    end
    return perms
end

function GetFactionRank(rankId)
    local FactionData = exports.faction_panel.ExportFactionData()
    local rank
    for i, results in pairs(FactionData) do
        if results.tag == LocalPlayer.state.factionTag then
            rank = json.decode(results.rank)
            for i = 1, #rank do
                if rank[i].id == rankId then
                    rank = rank[i].name
                    break
                end
            end
        end
    end
    return rank
end

function GetFactionMaxRank()
    local FactionData = exports.faction_panel.ExportFactionData()
    local rank
    for i, results in pairs(FactionData) do
        if results.tag == LocalPlayer.state.factionTag then
            rank = json.decode(results.rank)
            rank = #rank
        end
    end
    return rank
end

function GetFactionDivision(divisionId)
    local FactionData = exports.faction_panel.ExportFactionData()
    local division
    for i, results in pairs(FactionData) do
        if results.tag == LocalPlayer.state.factionTag then
            division = json.decode(results.division)
            for i = 1, #division do
                if division[i].id == divisionId then
                    division = division[i].name
                    break
                end
            end
        end
    end
    return division
end

function GetFactionMaxDivision()
    local FactionData = exports.faction_panel.ExportFactionData()
    local division
    for i, results in pairs(FactionData) do
        if results.tag == LocalPlayer.state.factionTag then
            division = json.decode(results.division)
            division = #division
        end
    end
    return division
end

function SendFactionNotice(groupName, colour, message)
    TriggerServerEvent('FactionEvent:server:message', cache.serverId, groupName, colour, message)
end

function MapToRGBColour(colour)
    local r, g, b = nil, nil, nil
    local count = 1
    for token in string.gmatch(colour, "[^%s]+") do
        if r == nil and count == 1 then r = token:gsub(',', '') end
        if g == nil and count == 2 then g = token:gsub(',', '') end
        if b == nil and count == 3 then b = token:gsub(',', '') end
        count = count + 1  
    end
    local colour = {r = r, g = g, b = b}
    return colour
end

function SendProxMessage(playerId, message) -- not serverId
    local player = ESX.Game.GetPlayers()
    for i = 1, #player do
        if player[i] ~= playerId then
            local playerCoords = GetEntityCoords(GetPlayerPed(player[i]))
            local senderCoords = GetEntityCoords(GetPlayerPed(playerId))
            local dist = #(playerCoords - senderCoords)
            if dist < 5 then
                TriggerServerEvent('FactionEvent:server:ProxMessage', GetPlayerServerId(player[i]), message)
            end 
        end
    end
end

--------------------------------------------- COMMANDS ------------------------------------------------------

RegisterCommand('togrob', function(source)
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        if LocalPlayer.state.factionType ~= 'gov' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức thuộc ~r~Government~w~.') end

        if LocalPlayer.state.RobberyNotice then
            LocalPlayer.state:set('RobberyNotice',   false,   true)
            v:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255, '[Toggle Robbery] Bạn ~r~đã tắt~w~ thông báo trộm cắp từ Dispatch.')
        else
            LocalPlayer.state:set('RobberyNotice',   true,   true)
            v:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255, '[Toggle Robbery] Bạn ~g~đã bật~w~ thông báo trộm cắp từ Dispatch.')
        end
    end
end)

RegisterCommand('duty', function(source)
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        if LocalPlayer.state.factionType ~= 'gov' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức thuộc ~r~Government~w~.') end

        local playerRank = LocalPlayer.state.factionRank
        local division = LocalPlayer.state.factionDiv
        local colour  = LocalPlayer.state.factionColour
        local factionName = LocalPlayer.state.factionName
        local message     = ('** HQ: %s %s is now on duty!'):format(playerRank, LocalPlayer.state.playerName)

        local color = 7183446
        local title = ('%s %s is now on duty.'):format(playerRank, LocalPlayer.state.playerName)
        if LocalPlayer.state.factionDuty then
            color = 10236197
            title = ('%s %s is went off duty.'):format(playerRank, LocalPlayer.state.playerName)
            message     = ('** HQ: %s %s went off duty!'):format(playerRank, LocalPlayer.state.playerName)
            ExecuteCommand('tac 0')
        else
        end

        local duty = LocalPlayer.state.factionDuty
        LocalPlayer.state:set('factionDuty', not duty, true)
        if LocalPlayer.state.factionCategory == 'police' then
            TriggerServerEvent('LSPD:server:DutyLogs', color, title)
        end
        TriggerServerEvent('FactionEvent:server:message', cache.serverId, factionName, colour, message)
    end
end)

RegisterNetEvent('FactionEvent:client:BackDuty', function()
    local playerRank = LocalPlayer.state.factionRank
    local colour  = LocalPlayer.state.factionColour
    local factionName = LocalPlayer.state.factionName

    if playerRank then
        local message = ('%s %s is now back on duty! (Crash/Reconnect)'):format(playerRank, LocalPlayer.state.playerName)
        LocalPlayer.state:set('factionDuty', true, true)
        TriggerServerEvent('FactionEvent:server:message', GetPlayerServerId(PlayerId()), factionName, colour, message)
    end
end)


RegisterCommand('r', function(source, args)
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        local len = string.len(tostring(table.concat(args, " ")))
        if LocalPlayer.state.factionType ~= 'gov' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức thuộc ~r~Government~w~.') end
        if len == 0 then return v:ArgsNull('/r(adio) [nội dung]', 'Radio IC dành cho các tổ chức Government.') end

        local factionName = LocalPlayer.state.factionName
        local colour      =  '255, 227, 157'
        
        local message     = ('**[CH: BASE, S: 1] %s: %s'):format(LocalPlayer.state.playerName, table.concat(args, " "))
        if LocalPlayer.state.factionCategory == 'medic' then 
            message     = ('**[CH: FIRE CENTRAL, S: 1] %s: %s'):format(LocalPlayer.state.playerName, table.concat(args, " "))
        end
        local message2    = ('(radio) %s: %s'):format(LocalPlayer.state.playerName, table.concat(args, " "))
        TriggerServerEvent('FactionEvent:server:RadioMessage', cache.serverId, factionName, colour, message)
        SendProxMessage(PlayerId(), message2)
    end
end)

RegisterCommand('radio', function(source, args)
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        local len = string.len(tostring(table.concat(args, " ")))
        if LocalPlayer.state.factionType ~= 'gov' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức thuộc ~r~Government~w~.') end
        if len == 0 then return v:ArgsNull('/radio [nội dung]', 'Radio IC dành cho các tổ chức Government.') end

        local factionName = LocalPlayer.state.factionName
        local colour      =  '255, 227, 157'
        local message     = ('**[CH: BASE, S: 1] %s: %s'):format(LocalPlayer.state.playerName, table.concat(args, " "))
        local message2    = ('(radio) %s: %s'):format(LocalPlayer.state.playerName, table.concat(args, " "))
        TriggerServerEvent('FactionEvent:server:RadioMessage', cache.serverId, factionName, colour, message)
        SendProxMessage(PlayerId(), message2)
    end
end)

RegisterCommand('r2', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        local len = string.len(tostring(table.concat(args, " ")))
        if LocalPlayer.state.factionType ~= 'gov' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức thuộc ~r~Government~w~.') end

        if not LocalPlayer.state.TacticalRoom or LocalPlayer.state.TacticalRoom == 10 then return v:SendErrorMessage(playerId, 'Bạn ~r~chưa tham gia~w~ Tactical, ~r~/tac [room]~w~ để tham gia.') end
        if len == 0 then return v:ArgsNull('/r(adio)2 [nội dung]', 'Radio IC dành cho các tổ chức Government.') end

        local tactical_name = {
            { id = 1,  name = 'C-TAC1' }, -- 1
            { id = 2,  name = 'C-TAC2' }, -- 2
            { id = 3,  name = 'C-TAC3' }, -- 3
            { id = 4,  name = 'Training Division' }, -- 4
            { id = 5,  name = 'Academy Training' }, -- 5
            { id = 6,  name = 'Metro Training' }, -- 6
            { id = 7,  name = 'None' },
            { id = 8,  name = 'None' },
            { id = 9,  name = 'None' },
            { id = 10, name = 'Citywide' }, -- 10
            { id = 11, name = 'Mutual Aid Citywide' }, -- 11
            { id = 12, name = 'LSFD Citywide' }, -- 12
            { id = 13, name = 'LSFD Citywide (2)' }, -- 13
            { id = 14, name = 'LSFD Citywide (3)' }, -- 14
        }
        
        local tacName = nil
        local tacticalRoom = LocalPlayer.state.TacticalRoom

        for i, data in pairs(tactical_name) do
            if tonumber(data.id) == tacticalRoom then
                tacName = data.name
            end
        end

        local factionName = LocalPlayer.state.factionName
        local colour      =  '187, 185, 149'
        local message     = ('**[CH: %s, S: 2] %s: %s'):format(tacName, LocalPlayer.state.playerName, table.concat(args, " "))
        local message2    = ('(radio) %s: %s'):format(LocalPlayer.state.playerName, table.concat(args, " "))
        TriggerServerEvent('FactionEvent:server:RadioMessage_Tactical', cache.serverId, tacticalRoom, factionName, colour, message)
        SendProxMessage(PlayerId(), message2)
    end
end)

RegisterCommand('radio2', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        local len = string.len(tostring(table.concat(args, " ")))
        if LocalPlayer.state.factionType ~= 'gov' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức thuộc ~r~Government~w~.') end

        if not LocalPlayer.state.TacticalRoom or LocalPlayer.state.TacticalRoom == 10 then return v:SendErrorMessage(playerId, 'Bạn ~r~chưa tham gia~w~ Tactical, ~r~/tac [room]~w~ để tham gia.') end
        if len == 0 then return v:ArgsNull('/r(adio)2 [nội dung]', 'Radio IC dành cho các tổ chức Government.') end

        local factionName = LocalPlayer.state.factionName
        local tacticalRoom = LocalPlayer.state.TacticalRoom
        local colour      =  '187, 185, 149'
        local message     = ('**[CH: SPLX-%s, S: 2] %s: %s'):format(tacticalRoom, LocalPlayer.state.playerName, table.concat(args, " "))
        local message2    = ('(radio) %s: %s'):format(LocalPlayer.state.playerName, table.concat(args, " "))
        TriggerServerEvent('FactionEvent:server:RadioMessage_Tactical', cache.serverId, tacticalRoom, factionName, colour, message)
        SendProxMessage(PlayerId(), message2)
    end
end)

RegisterCommand('r3', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        local len = string.len(tostring(table.concat(args, " ")))
        if LocalPlayer.state.factionType ~= 'gov' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức thuộc ~r~Government~w~.') end
        if len == 0 then return v:ArgsNull('/radio2 [nội dung]', 'Radio IC dành cho các tổ chức Government.') end

        local factionName = LocalPlayer.state.factionName
        local factionDiv  = LocalPlayer.state.factionDiv
        local colour      =  '186, 136, 74'
        local message     = ('**[CH: %s, S: 3] %s: %s'):format(factionDiv, LocalPlayer.state.playerName, table.concat(args, " "))
        local message2    = ('(radio) %s: %s'):format(LocalPlayer.state.playerName, table.concat(args, " "))
        TriggerServerEvent('FactionEvent:server:RadioMessage_Division', playerId, factionDiv, factionName, colour, message)
        SendProxMessage(PlayerId(), message2)
    end
end)

RegisterCommand('radio3', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        local len = string.len(tostring(table.concat(args, " ")))
        if LocalPlayer.state.factionType ~= 'gov' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức thuộc ~r~Government~w~.') end
        if len == 0 then return v:ArgsNull('/radio2 [nội dung]', 'Radio IC dành cho các tổ chức Government.') end

        local factionName = LocalPlayer.state.factionName
        local factionDiv  = LocalPlayer.state.factionDiv
        local colour      =  '186, 136, 74'
        local message     = ('**[CH: %s, S: 3] %s: %s'):format(division, LocalPlayer.state.playerName, table.concat(args, " "))
        local message2    = ('(radio) %s: %s'):format(LocalPlayer.state.playerName, table.concat(args, " "))
        TriggerServerEvent('FactionEvent:server:RadioMessage_Division', playerId, factionDiv, factionName, colour, message)
        SendProxMessage(PlayerId(), message2)
    end
end)

-- RegisterCommand('g', function(source, args)
--     local IsLoaded = ESX.IsPlayerLoaded()
--     if IsLoaded then
--         if LocalPlayer.state.ToggleOOC == 0 then return exports.core_function:SendErrorMessage(playerId, 'Bạn đang ~r~tắt kênh Faction OOC~w~, hãy ~r~/caidat~w~ để mở lại kênh này.') end
--         local len = string.len(tostring(table.concat(args, " ")))
--         if LocalPlayer.state.factionType ~= 'gov' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức thuộc ~r~Government~w~.') end
--         if len == 0 then return v:ArgsNull('/g(roup) [nội dung]', 'Radio OOC dành cho các tổ chức Government.') end

--         local playerRank = LocalPlayer.state.factionRank
--         local division = LocalPlayer.state.factionDiv
--         local colour  = LocalPlayer.state.factionColour
--         local factionName = LocalPlayer.state.factionName
--         if type(playerRank) == 'number' then
--             playerRank = GetFactionRank(playerRank)
--         end
--         local message     = ('** (( (%s) %s %s: %s ))'):format(cache.serverId, playerRank, LocalPlayer.state.playerName, table.concat(args, " "))
--         if division then
--             if type(division) == 'number' then
--                 division = GetFactionDivision(division)
--             end
--             message     = ('** (( (%s) %s (%s) %s: %s ))'):format(cache.serverId, playerRank, division, LocalPlayer.state.playerName, table.concat(args, " "))
--         end
--         TriggerServerEvent('FactionEvent:server:FactionOOCChat', cache.serverId, factionName, colour, message)
--     end
-- end)

RegisterCommand('atc', function(source, args)
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        local len = string.len(tostring(table.concat(args, " ")))
        if LocalPlayer.state.factionType ~= 'gov' or LocalPlayer.state.factionCategory == 'news' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức thuộc ~r~Government~w~ hoặc ~r~News~w~.') end
        
        if len == 0 then return v:ArgsNull('/atc [nội dung]', 'Radio ATC dành cho tổ chức thuộc Police, Government.') end

        local factionType = LocalPlayer.state.factionType
        local message     = ('**[CH: ATC] %s: %s'):format(LocalPlayer.state.playerName, table.concat(args, " "))
        local message2    = ('(radio) %s: %s'):format(LocalPlayer.state.playerName, table.concat(args, " "))
        TriggerServerEvent('FactionEvent:server:department-message', playerId, factionType, 170, 45, 113, message)
        SendProxMessage(PlayerId(), message2)
    end
end)

RegisterCommand('hq', function(source, args)
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        local len = string.len(tostring(table.concat(args, " ")))
        local perms = GetPlayerPermission(LocalPlayer.state.playerName)
        if LocalPlayer.state.factionType ~= 'gov' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức thuộc ~r~Government~w~.') end

        if not perms.radio then return v:SendErrorMessage(playerId, "Bạn ~r~không có quyền hạn~w~ để thực hiện lệnh này.") end
        if len == 0 then return v:ArgsNull('/hq [nội dung]', 'Radio HQ dành người chỉ định của tổ chức thuộc Government.') end

        local factionName = LocalPlayer.state.factionName
        local colour      =  '57, 177, 225'
        local message     = ('HQ: %s %s: %s'):format(LocalPlayer.state.factionRank, LocalPlayer.state.playerName, table.concat(args, " "))
        local message2    = ('(radio) %s: %s'):format(LocalPlayer.state.playerName, table.concat(args, " "))
        TriggerServerEvent('FactionEvent:server:RadioMessage', playerId, factionName, colour, message)
        SendProxMessage(PlayerId(), message2)
    end
end)

RegisterCommand('fon', function(source, args)
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        local len = string.len(tostring(table.concat(args, " ")))
        if LocalPlayer.state.factionType ~= 'gov' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức thuộc ~r~Government~w~.') end
        
        local colors = MapToRGBColour(LocalPlayer.state.factionColour)

        local factionTag = LocalPlayer.state.factionTag
        v:SendClientMessage(cache.serverId, colors.r, colors.g, colors.b, factionTag..' - Faction Online:')
        TriggerServerEvent('FactionEvent:server:CheckFactionOnline', cache.serverId, factionTag)
    end
end)

RegisterNetEvent('FactionEvent:client:CheckFactionOnline', function(message)
    v:SendClientMessage(cache.serverId, 255, 255, 255, '~s~' .. message)
end)

local factionDept = 'INVALID'

RegisterCommand('setdep', function(source, args)
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        local len = string.len(tostring(table.concat(args, " ")))
        if LocalPlayer.state.factionType ~= 'gov' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức thuộc ~r~Government~w~.') end
        if len == 0 then return v:ArgsNull('/setdep [đến Faction]', 'Lựa chọn: pd, fd, sd, fbi.') end

        if args[1] == 'pd' then factionDept = 'LSPD'
        elseif args[1] == 'fd' then factionDept = 'LSFD'
        elseif args[1] == 'sd' then factionDept = 'SHERIFF'
        elseif args[1] == 'fbi' then factionDept = 'FBI'
        end

        local factionTag = LocalPlayer.state.factionTag
        v:SendClientMessage(playerId, 250, 140, 162, ('[DEP TO] Bạn đã chuyển sang kênh Department giữa %s và %s.'):format(factionTag, factionDept))
    end
end)

RegisterCommand('dep', function(source, args)
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        local len = string.len(tostring(table.concat(args, " ")))
        if LocalPlayer.state.factionType ~= 'gov' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức thuộc ~r~Government~w~.') end
        if len == 0 then return v:ArgsNull('/dep(tartment) [nội dung]', 'Radio Department giữa các tổ chức Government.') end
        if factionDept == 'INVALID' then return v:SendErrorMessage(playerId, 'Bạn chưa ~r~/setdep~w~ đến Faction mà bạn cần thông báo.') end
        local playerRank  = LocalPlayer.state.factionRank
        local factionType = LocalPlayer.state.factionType
        local factionTag = LocalPlayer.state.factionTag
        local message     = ('[%s>%s] %s %s: %s'):format(factionTag, factionDept, playerRank, LocalPlayer.state.playerName, table.concat(args, " "))
        local message2    = ('(radio) %s: %s'):format(LocalPlayer.state.playerName, table.concat(args, " "))
        TriggerServerEvent('FactionEvent:server:department-message', playerId, factionType, 250, 140, 162, message)

        SendProxMessage(PlayerId(), message2)
    end
end)

-- /fset [option] [playerId] [value/results]
RegisterCommand('fset', function(source, args)
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        local option = tostring(args[1]):lower()
        local targetId = tonumber(args[2])
        local value = tonumber(args[3])
        
        local perms = GetPlayerPermission(LocalPlayer.state.playerName)

        if string.len(option) < 4 then
            return v:ArgsNull('/fset [option] [playerId] [value/results]', 'Lựa chọn: invite, uninvite, rank, division, badgenum.')
        end

        if option == 'invite' then
            if not perms.members then return v:SendErrorMessage(playerId, "Bạn ~r~không có quyền hạn~w~ để thực hiện lệnh này.") end
            if targetId == nil then return v:ArgsNull('/fset invite [playerid]', 'Để mời người khác vào tổ chức của bạn.') end
            ESX.TriggerServerCallback('FactionEvent:server:InvitePlayerToFaction', function(cb)
                if cb == 'Không tồn tại' then
                    v:SendClientMessage(cache.serverId, 255, 255, 255,  ('~b~[%s - Invite]~w~ Người chơi này không tồn tại trong máy chủ.'):format(LocalPlayer.state.factionTag))
                elseif cb == 'inFaction' then
                    v:SendClientMessage(cache.serverId, 255, 255, 255,  ('~b~[%s - Invite]~w~ Người này đang trong 1 tổ chức chính phủ khác.'):format(LocalPlayer.state.factionTag))
                elseif cb.name ~= nil then
                    v:SendClientMessage(cache.serverId, 255, 255, 255,  ("~b~[%s - Invite]~w~ Bạn đã gửi lời mời cho ~b~%s~w~ tham gia vào tổ chức."):format(LocalPlayer.state.factionTag, cb.name))
                end
            end, targetId, LocalPlayer.state.factionName)
        elseif option == 'uninvite' then
            if not perms.members then return v:SendErrorMessage(cache.serverId, "Bạn ~r~không có quyền hạn~w~ để thực hiện lệnh này.") end
            if targetId == nil then return v:ArgsNull('/fset uninvite [playerid]', 'Để đuổi người khác ra khỏi tổ chức của bạn.') end
            
            ESX.TriggerServerCallback('FactionEvent:server:SetPlayerStateBag', function(cb)
                if cb == 'Không tồn tại' then
                    v:SendClientMessage(cache.serverId, 255, 255, 255,  ('~b~[%s - Kicked]~w~ Người chơi này không tồn tại trong máy chủ.'):format(LocalPlayer.state.factionTag))
                end
                if cb.name then
                    v:SendClientMessage(cache.serverId, 255, 255, 255,  ("~b~[%s - Kicked]~w~ Bạn đã Kick ~b~%s~w~ ra khỏi tổ chức ~b~%s~w~."):format(LocalPlayer.state.factionTag, cb.name, LocalPlayer.state.factionTag))                    
                    v:SendClientMessage(targetId, 255, 255, 255,  ("~b~[%s - Kicked]~w~ Bạn đã bị Kick ra khỏi tổ chức ~b~%s~w~ bởi ~b~%s~w~."):format(LocalPlayer.state.factionTag, LocalPlayer.state.factionTag, LocalPlayer.state.playerName))                    
                end
            end, targetId, 'uninvite', 0)
        elseif option == 'rank' then
            if not perms.members then return v:SendErrorMessage(cache.serverId, "Bạn ~r~không có quyền hạn~w~ để thực hiện lệnh này.") end
            if targetId == nil then return v:ArgsNull('/fset rank [playerid] [value]', 'Để thiết lập Rank cho người khác.') end
            if type(value) ~= 'number' then return v:SendErrorMessage(cache.serverId, " Vui lòng nhập ~r~giá trị là chữ số~w~.") end
            if value > GetFactionMaxRank() then return SendErrorMessage(cache.serverId, (" Faction bạn chỉ có tối đa ~r~%s Rank~w~."):format(GetFactionMaxRank())) end

            ESX.TriggerServerCallback('FactionEvent:server:SetPlayerStateBag', function(cb)
                if cb == 'Không tồn tại' then
                    v:SendClientMessage(cache.serverId, 255, 255, 255,  ('~b~[%s - Rank]~w~ Người chơi này không tồn tại trong máy chủ.'):format(LocalPlayer.state.factionTag))
                end
                if cb.name then
                    v:SendClientMessage(cache.serverId, 255, 255, 255,  ("~b~[%s - Rank]~w~ Bạn đã thiết lập rank cho ~b~%s~w~ thành ~b~%s~w~."):format(LocalPlayer.state.factionTag, cb.name, GetFactionRank(value)))                    
                    v:SendClientMessage(targetId, 255, 255, 255,  ("~b~[%s - Rank]~w~ Bạn đã được thiết lập Rank thành ~b~%s~w~ bởi ~b~%s~w~."):format(LocalPlayer.state.factionTag, GetFactionRank(value), LocalPlayer.state.playerName))                    
                end
            end, targetId, 'factionRank', value)
        elseif option == 'division' then
            if not perms.members then return v:SendErrorMessage(cache.serverId, "Bạn ~r~không có quyền hạn~w~ để thực hiện lệnh này.") end
            if targetId == nil then return v:ArgsNull('/fset division [playerid] [value]', 'Để thiết lập Division cho người khác.') end
            if type(value) ~= 'number' then return v:SendErrorMessage(cache.serverId, " Vui lòng nhập ~r~giá trị là chữ số~w~.") end
            if value > GetFactionMaxDivision() then return SendErrorMessage(cache.serverId, (" Faction bạn chỉ có tối đa ~r~%s Rank~w~."):format(GetFactionMaxRank())) end

            ESX.TriggerServerCallback('FactionEvent:server:SetPlayerStateBag', function(cb)
                if cb == 'Không tồn tại' then
                    v:SendClientMessage(cache.serverId, 255, 255, 255,  ('~b~[%s - Division]~w~ Người chơi này không tồn tại trong máy chủ.'):format(LocalPlayer.state.factionTag))
                end
                if cb.name then
                    v:SendClientMessage(cache.serverId, 255, 255, 255,  ("~b~[%s - Division]~w~ Bạn đã thiết lập Division cho ~b~%s~w~ thành ~b~%s~w~."):format(LocalPlayer.state.factionTag, cb.name, GetFactionDivision(value)))                    
                    v:SendClientMessage(targetId, 255, 255, 255,  ("~b~[%s - Division]~w~ Bạn đã được thiết lập Division thành ~b~%s~w~ bởi ~b~%s~w~."):format(LocalPlayer.state.factionTag, GetFactionDivision(value), LocalPlayer.state.playerName))                    
                end
            end, targetId, 'factionDiv', value)
        elseif option == 'badgenum' then
            if not perms.members then return v:SendErrorMessage(cache.serverId, "Bạn ~r~không có quyền hạn~w~ để thực hiện lệnh này.") end
            if targetId == nil then return v:ArgsNull('/fset badgenum [playerid] [value]', 'Để thiết lập Division cho người khác.') end
            if type(value) ~= 'number' then return v:SendErrorMessage(cache.serverId, " Vui lòng nhập ~r~giá trị là chữ số~w~.") end

            ESX.TriggerServerCallback('FactionEvent:server:SetPlayerStateBag', function(cb)
                if cb == 'Không tồn tại' then
                    v:SendClientMessage(cache.serverId, 255, 255, 255,  ('~b~[%s - Badge Num]~w~ Người chơi này không tồn tại trong máy chủ.'):format(LocalPlayer.state.factionTag))
                end
                if cb.name then
                    v:SendClientMessage(cache.serverId, 255, 255, 255,  ("~b~[%s - Badge Num]~w~ Bạn đã thiết lập Badge Num cho ~b~%s~w~ thành ~b~%s~w~."):format(LocalPlayer.state.factionTag, cb.name, value))                    
                    v:SendClientMessage(targetId, 255, 255, 255,  ("~b~[%s - Badge Num]~w~ Bạn đã được thiết lập Badge Num thành ~b~%s~w~ bởi ~b~%s~w~."):format(LocalPlayer.state.factionTag, value, LocalPlayer.state.playerName))                    
                end
            end, targetId, 'factionBadgeNum', value)
        end
    end
end)

--------------------- FACTION SET EVENT // COMMANDS ---------------------
local factionInviting = nil
local factionInviteBy = nil

RegisterNetEvent('FactionEvent:client:SendInviteRequest')
AddEventHandler('FactionEvent:client:SendInviteRequest', function(targetId, inviteBy, playerName, factionName)
    factionInviting = factionName
    factionInviteBy = inviteBy
    TriggerEvent('chatMessage', "", {255, 255, 255}, ("Bạn đã nhận được lời đề nghị tham gia ~b~%s~w~ bởi ~b~%s~w~."):format(factionName, playerName))
    TriggerEvent('chatMessage', "", {255, 255, 255}, "~s~Hãy dùng lệnh ~b~/faccept~s~ để đồng ý lời đề nghị.")
end)

RegisterCommand('faccept', function(source)
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        if factionInviting ~= nil then
            TriggerEvent('chatMessage', "", {255, 255, 255}, ("Bây giờ bạn là thành viên của tổ chức ~b~%s~w~."):format(factionInviting))
            TriggerServerEvent('FactionEvent:server:AcceptInviteRequest', cache.serverId, factionInviteBy, factionInviting)
            factionInviteBy = nil
            factionInviting = nil
        end
    end
end)

RegisterNetEvent('FactionEvent:client:AcceptInviteRequest')
AddEventHandler('FactionEvent:client:AcceptInviteRequest', function(playerId, targetName)
    TriggerEvent('chatMessage', "", {255, 255, 255}, ("~b~[%s - Invited]~w~ %s đã đồng ý lời tham gia vào ~b~%s~w~."):format(LocalPlayer.state.factionTag, targetName, LocalPlayer.state.factionTag))
end)

RegisterNetEvent('FactionEvent:client:SetPlayerStateBag')
AddEventHandler('FactionEvent:client:SetPlayerStateBag', function(statebag, value)
    if statebag == 'uninvite' then
        TriggerServerEvent('FactionEvent:server:PlayerKicked', cache.serverId)
        LocalPlayer.state:set('factionName',   'Không có',   true)
        LocalPlayer.state:set('factionTag',    nil,    true)
        LocalPlayer.state:set('factionCategory', nil,    true)
        LocalPlayer.state:set('factionType',   nil,   true)
        LocalPlayer.state:set('factionColour', nil, true)
        LocalPlayer.state:set('factionDiv',    nil,    true)
        LocalPlayer.state:set('factionRank',   nil,   true)
        LocalPlayer.state:set('factionBadgeNum',   nil,   true)
    else
        LocalPlayer.state:set(statebag, value, true)
    end
end)

--------------------- BACKUP EVENT // COMMANDS ---------------------
local Backup = {}

RegisterCommand('backup', function(source, args)
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        if LocalPlayer.state.factionType ~= 'gov' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức thuộc ~r~Government~w~.') end

        local isABackup = false
        for i = 1, #Backup do
            if Backup[i].name == LocalPlayer.state.playerName then
                table.remove(Backup, i)
                isABackup = true
            end
        end

        if isABackup then TriggerServerEvent('FactionEvent:server:SyncBackup', Backup, LocalPlayer.state.factionName) end

        if args[1] == 'shotfire' then
            local factionName = LocalPlayer.state.factionName
            local colour      =  '255, 227, 157'
            local playerCoords = GetEntityCoords(PlayerPedId())
            local zoneName    = zones[GetNameOfZone(playerCoords.x, playerCoords.y, playerCoords.z)]
            local streetName  = GetStreetNameFromHashKey(GetStreetNameAtCoord(playerCoords.x, playerCoords.y, playerCoords.z))
            local content     = ('Shotfire, shotfire! %s, %s.'):format(streetName, zoneName)
            local message     = ('**[CH: BASE, S: 1] %s: %s'):format(LocalPlayer.state.playerName, content)
            local message2    = ('(radio) %s: %s'):format(LocalPlayer.state.playerName, content)
            TriggerServerEvent('FactionEvent:server:RadioMessage', cache.serverId, factionName, colour, message, message2)
            local playerRank = LocalPlayer.state.factionRank
            local colour  = LocalPlayer.state.factionColour
            local factionName = LocalPlayer.state.factionName
            local message = ('** DISPATCH: %s %s đang yêu cầu hỗ trợ ~rl~Code 3 (Bật đèn & còi)'):format(playerRank, LocalPlayer.state.playerName)
            SendFactionNotice(factionName, colour, message)

            data = {playerId = cache.serverId, code = 3}
            TriggerServerEvent('FactionEvent:server:SendBackupToAll', data, factionName)
        elseif args[1] == '1' then
            local playerRank = LocalPlayer.state.factionRank
            local colour  = LocalPlayer.state.factionColour
            local factionName = LocalPlayer.state.factionName
            local message = ('** DISPATCH: %s %s đang yêu cầu hỗ trợ ~gl~Code 1 (Không bật đèn & còi)'):format(playerRank, LocalPlayer.state.playerName)
            SendFactionNotice(factionName, colour, message)

            data = {playerId = cache.serverId, code = 1}
            TriggerServerEvent('FactionEvent:server:SendBackupToAll', data, factionName)
        elseif args[1] == '2' then
            local playerRank = LocalPlayer.state.factionRank
            local colour  = LocalPlayer.state.factionColour
            local factionName = LocalPlayer.state.factionName
            local message = ('** DISPATCH: %s %s đang yêu cầu hỗ trợ ~bl~Code 2 (Chỉ bật đèn)'):format(playerRank, LocalPlayer.state.playerName)
            SendFactionNotice(factionName, colour, message)

            data = {playerId = cache.serverId, code = 2}
            TriggerServerEvent('FactionEvent:server:SendBackupToAll', data, factionName)
        elseif args[1] == '3' then
            local playerRank = LocalPlayer.state.factionRank
            local colour  = LocalPlayer.state.factionColour
            local factionName = LocalPlayer.state.factionName
            local message = ('** DISPATCH: %s %s đang yêu cầu hỗ trợ ~rl~Code 3 (Bật đèn & còi)'):format(playerRank, LocalPlayer.state.playerName)
            SendFactionNotice(factionName, colour, message)

            data = {playerId = cache.serverId, code = 3}
            TriggerServerEvent('FactionEvent:server:SendBackupToAll', data, factionName)
        elseif args[1] == '0' then
            ExecuteCommand('nobackup')
        else
            local playerRank = LocalPlayer.state.factionRank
            local colour  = LocalPlayer.state.factionColour
            local factionName = LocalPlayer.state.factionName
            local message = ('** DISPATCH: %s %s đang yêu cầu hỗ trợ ~gl~Code 1 (Không bật đèn & còi)'):format(playerRank, LocalPlayer.state.playerName)
            SendFactionNotice(factionName, colour, message)

            data = {playerId = cache.serverId, code = 1}
            TriggerServerEvent('FactionEvent:server:SendBackupToAll', data, factionName)
        end
    end
end)


local ShowBackup = false
local BackupCoords = nil
local BackupBlips = nil
local BackupID = nil

RegisterNetEvent('FactionEvent:client:SyncBackup')
AddEventHandler('FactionEvent:client:SyncBackup', function(data)
    Backup = data

    if BackupID then
        local isABackup = false
        for i = 1, #Backup do
            if Backup[i].playerId == BackupID then
                isABackup = true
            end
        end
        if not isABackup then
            RemoveBlip(BackupBlips)
            BackupCoords = nil
            BackupID = nil
            ShowBackup = false
        end
    end
end)

RegisterCommand('nobackup', function()
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        if LocalPlayer.state.factionType ~= 'gov' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức thuộc ~r~Government~w~.') end

        local playerRank = LocalPlayer.state.factionRank
        local colour  = LocalPlayer.state.factionColour
        local factionName = LocalPlayer.state.factionName
        local message = ('** DISPATCH: %s %s đã ngừng yêu cầu hỗ trợ'):format(playerRank, LocalPlayer.state.playerName)
        SendFactionNotice(factionName, colour, message)
        TriggerServerEvent('FactionEvent:server:StopBackup', factionName)
    end 
end)

RegisterCommand('leavebackup', function()
    if BackupID then
        if BackupBlips then
            RemoveBlip(BackupBlips)
        end
        BackupCoords = nil
        BackupID = nil
        ShowBackup = false
    end
end)

RegisterCommand('backups', function(source)
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        if LocalPlayer.state.factionType ~= 'gov' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức thuộc ~r~Government~w~.') end
        
        local elements = {
            head = {'BACKUP'},
            rows = {}
        }
        for i = 1, #Backup do
            if Backup[i].faction == LocalPlayer.state.factionName then
                table.insert(elements.rows, {
                    data = {id = Backup[i].playerId, code = Backup[i].code},
                    cols = {
                        ('{{Backup of [%s] %s|button_select}}'):format(Player(Backup[i].playerId).state.factionTag, Backup[i].name),
                    }
                })
            end
        end
        ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'faction_backupList', elements, function(data, menu)
            if data.value == 'button_select' then
                local player = ESX.Game.GetPlayers()
                for i = 1, #player do
                    if GetPlayerServerId(player[i]) == data.data.id then
                        BackupCoords = GetEntityCoords(GetPlayerPed(player[i]))
                    end
                end
                if BackupBlips then RemoveBlip(BackupBlips) end
                BackupID = data.data.id
                BackupCode = data.data.code
                ShowBackup = true
                menu.close()
            end
        end, function(data, menu)
            menu.close()
        end)
    end
end)

RegisterNetEvent('FactionEvent:client:StopBackup', function(id)
    if BackupID then
        if tonumber(BackupID) == tonumber(id) then
            if BackupBlips then
                RemoveBlip(BackupBlips)
            end
            BackupCoords = nil
            BackupID = nil
            ShowBackup = false
        end
    end
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        local IsLoaded = ESX.IsPlayerLoaded()
        if IsLoaded then
            if LocalPlayer.state.factionType == 'gov' then
                if BackupID then
                    Sleep = 1000
                    BackupCoords = lib.callback.await('FactionCallback:server:GetPlayerFromBackup', source, BackupID)
                    local player = ESX.Game.GetPlayers()
                    for i = 1, #player do
                        if GetPlayerServerId(player[i]) == BackupID then
                            BackupCoords = GetEntityCoords(GetPlayerPed(player[i]))
                        end
                    end

                    if BackupBlips then RemoveBlip(BackupBlips) end
                    if ShowBackup then
                        local Code = 2
                        if BackupCode == 2 then Code = 3
                        elseif BackupCode == 3 then Code = 1
                        end

                        BackupBlips = AddBlipForCoord(BackupCoords)
                        SetBlipSprite(BackupBlips, 1)
                        SetBlipDisplay(BackupBlips, 4)
                        SetBlipScale(BackupBlips, 1.0)
                        SetBlipColour(BackupBlips, Code)
                        SetBlipAsShortRange(BackupBlips, true)
                        SetBlipRoute(supplyPointBlip, true)
                        SetBlipRouteColour(supplyPointBlip, Code)
                        BeginTextCommandSetBlipName("STRING")
                        AddTextComponentString(("Officer Backup Code %s"):format(BackupCode))
                        EndTextCommandSetBlipName(BackupBlips)
                    end
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

-- --------------------- RADAR EVENT // COMMANDS ---------------------
-- local Radar = {}

-- RegisterCommand('radar', function(source, args)
--     local IsLoaded = ESX.IsPlayerLoaded()
--     if IsLoaded then
--         if LocalPlayer.state.factionType ~= 'gov' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức thuộc ~r~Government~w~.') end
--         local playerRank = LocalPlayer.state.factionRank
--         local colour  = LocalPlayer.state.factionColour
--         local factionName = LocalPlayer.state.factionName

--         if args[1] == nil then return v:ArgsNull('/radar [MPH (number)]', 'Thiết lập Radar kiểm tra tốc độ phương tiện chạy qua.') end


--         if args[1] == 'off' then
--             TriggerServerEvent('FactionEvent:server:RemoveRadar', cache.serverId)
--             local message = '[Radar Placed]~w~ Bạn đã thu lại điểm kiểm tra tốc độ.'
--             TriggerServerEvent('FactionEvent:server:SendPlayerMessage', cache.serverId, 255, 99, 71, message)
--         else

--             for i = 1, #Radar do
--                 if Radar[i].playerId == cache.serverId then
--                     local zoneName = zones[GetNameOfZone(Radar[i].coords.x, Radar[i].coords.y, Radar[i].coords.z)]
--                     local streetName = GetStreetNameFromHashKey(GetStreetNameAtCoord(Radar[i].coords.x, Radar[i].coords.y, Radar[i].coords.z))        
--                     local message = ('~r~Warning~w~: Bạn ~r~đã đặt 1 điểm~w~ kiểm tra tốc độ tại ~r~%s~w~,~r~ %s~w~.'):format(streetName, zoneName)
--                     local message2 = '~s~Hãy sử dụng lệnh ~r~/radar off~s~ để thu điểm kiểm tra tốc độ này.'
--                     TriggerServerEvent('FactionEvent:server:SendPlayerMessage', cache.serverId, 255, 99, 71, message)
--                     TriggerServerEvent('FactionEvent:server:SendPlayerMessage', cache.serverId, 255, 99, 71, message2)

--                     return
--                 end
--             end

--             local MPH = tonumber(args[1])
--             if type(MPH) ~= 'number' then return v:SendErrorMessage(playerId, 'Vui lòng nhập giá trị số cho ~r~giới hạn MPH~w~.') end
--             local playerCoords = GetEntityCoords(PlayerPedId())
--             local zoneName = zones[GetNameOfZone(playerCoords.x, playerCoords.y, playerCoords.z)]
--             local streetName = GetStreetNameFromHashKey(GetStreetNameAtCoord(playerCoords.x, playerCoords.y, playerCoords.z))

--             local message = ('[Radar Placed]~w~ Bạn đã đặt điểm kiểm tra tốc độ tại ~s~%s, %s~w~.'):format(streetName, zoneName)
--             TriggerServerEvent('FactionEvent:server:SendPlayerMessage', cache.serverId, 255, 99, 71, message)

--             local data = {playerId = cache.serverId, coords = playerCoords, limit = tonumber(args[1])}
--             TriggerServerEvent('FactionEvent:server:SendRadarToAll', data)
--         end
--     end
-- end)

-- RegisterNetEvent('FactionEvent:client:SyncRadar')
-- AddEventHandler('FactionEvent:client:SyncRadar', function(data)
--     Radar = data
-- end)

-- Citizen.CreateThread(function()
--     while true do
--         local Sleep = 10000
--         local IsLoaded = ESX.IsPlayerLoaded()
--         if IsLoaded then
--             if LocalPlayer.state.factionType == 'gov' then
--                 for i = 1, #Radar do
--                     if Radar[i].playerId == cache.serverId then
--                         DrawMarker(1, Radar[i].coords-vector3(0.0,0.0,1.0), 0, 0, 0, 0.0, 0, 0, 6.0, 6.0, 5.0, 168, 29, 29, 230, false, true, 2, false, nil, nil, false)
--                     end

--                     local vehicleId = GetVehiclePedIsIn(PlayerPedId(), false)
--                     local vehicleCoords = GetEntityCoords(vehicleId)
--                     local vehicleSpeed  = GetEntitySpeed(vehicleId)

--                     local dist = #(vehicleCoords - Radar[i].coords)
--                     if dist <= 6 then
--                         if vehicleSpeed > Radar[i].limit then
--                             local vehicleName = GetDisplayNameFromVehicleModel(GetEntityModel(vehicleId))
--                             local vehiclePlate = GetVehicleNumberPlateText(vehicleId)
--                             local message = ('[Radar Checked] Phương tiện %s (#%s) đang chạy tốc độ %s MPH.'):format(vehicleName, vehiclePlate, string.format("%.0f", vehicleSpeed*2.23694))
--                             TriggerServerEvent('FactionEvent:server:SendPlayerMessage', Radar[i].playerId, 255, 99, 71, message)
--                             Sleep = 1000
--                             break
--                         end 
--                     end
--                 end
--             end
--         end
--         Citizen.Wait(Sleep)
--     end
-- end)


-- function GetPlayerInDirection(playerPed, dist)
--     local playerCoords = GetEntityCoords(playerPed)
--     local inDirection = GetOffsetFromEntityInWorldCoords(playerPed, 0.0, dist, 0.0)
--     local rayHandle = CastRayPointToPoint(playerCoords, inDirection, 10, playerPed, 0)
-- 	local a, b, c, d, results = GetRaycastResult(rayHandle)
--     local player = ESX.Game.GetPlayers()
--     for i = 1, #player do
--         if GetPlayerPed(player[i]) == results then
--             return GetPlayerServerId(player[i])
--         end
--     end
-- end

--------------------- ARREST EVENT // COMMANDS ---------------------

RegisterCommand('arrest', function(source, args)
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        if LocalPlayer.state.factionCategory ~= 'police' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức ~r~Police~w~.') end        

        if not exports.police_arrest:IsPlayerInArrest() then return v:SendErrorMessage(playerId, 'Bạn không ở khu vực ~r~bắt giam~w~.') end
        local targetId = GetPlayerInDirection(PlayerPedId(), 2.5)
        
        if not targetId then return v:SendErrorMessage(playerId, 'Đối tượng ~r~không xác định~w~, hãy ~r~đứng gần~w~ và ~r~nhìn về hướng đối tượng~w~ muốn bắt giam.') end
        
        local input = lib.inputDialog('Arrest Note', {
            {type = 'input', label = 'Reason', placeholder = 'Nội dung bắt giam', required = true},
            {type = 'number', label = 'Tiền phạt', icon = 'dollar', required = true},
            {type = 'number', label = 'Thời gian: Giờ', description = 'Thời gian được tính ở đơn vị Giờ, e.g. 0, 1, 2, 9, 10', icon = 'clock', required = true},
            {type = 'number', label = 'Thời gian: Phút', description = 'Thời gian được tính ở đơn vị Phút, e.g. 0, 1, 2, 9, 59', icon = 'clock', required = true},
          })
        if not input then return end
        TriggerEvent('PoliceArrest:client:SetPlayerToPrison', playerId, targetId, input)
    end
end)

RegisterKeyMapping("megaphone", "Police: Megaphone", "keyboard", '')

RegisterCommand('megaphone', function(source, args)
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        if LocalPlayer.state.factionCategory ~= 'police' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức ~r~Police~w~.') end
        
        TriggerEvent('megaphone:use', GetPlayerServerId(playerId))
    end
end)

function GetVehicleInDirection(dist)
    local coords = GetOffsetFromEntityInWorldCoords(PlayerPedId(), 0.0, dist, 0.0)
    local playerCoords = GetEntityCoords(PlayerPedId())
	local rayHandle = CastRayPointToPoint(playerCoords.x, playerCoords.y, playerCoords.z, coords.x, coords.y, coords.z, 10, PlayerPedId(), 0)
	local a, b, c, d, vehicle = GetRaycastResult(rayHandle)
	return vehicle
end

RegisterCommand('vticket', function()
    local vehicleId = GetVehicleInDirection(6.0)
    local vehiclePlate = GetVehicleNumberPlateText(vehicleId)
end)


local Flashlight = false
local FlashlightTut = true

RegisterCommand('flashlight', function(source)
    FlashlightTut = not FlashlightTut
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 5000
        local value, hash = GetCurrentPedWeapon(PlayerPedId())
        if hash == GetHashKey('WEAPON_FLASHLIGHT') then
            Sleep = 100
            if not Flashlight then
                SetFlashLightKeepOnWhileMoving(false)
                if FlashlightTut then
                    Sleep = 5
                    Draw2DText('~w~Bam phim ~g~E~w~, sau do ~g~chuot phai~w~ de bat den pin', 4, 0.008, 0.75, 1)
                    Draw2DText('~y~/flashlight~w~ de tat huong dan', 4, 0.008, 0.775, 1)
                end

                if IsControlPressed(1, 38) then
                    Flashlight = true
                    SetFlashLightKeepOnWhileMoving(true)
                    Sleep = 1000
                end
            else
                SetFlashLightKeepOnWhileMoving(true)
                
                if FlashlightTut then
                    Sleep = 5
                    Draw2DText('~w~Bam phim ~g~E~w~ de tat den Pin', 4, 0.008, 0.75, 1)
                    Draw2DText('~y~/flashlight~w~ de tat huong dan', 4, 0.008, 0.775, 1)
                end

                if IsControlPressed(1, 38) then
                    SetFlashLightKeepOnWhileMoving(false)
                    Flashlight = false
                    Sleep = 1000
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

function Draw2DText(content, font, x, y, align)
    SetTextJustification(align)
    SetTextFont(font)
    SetTextScale(0.4, 0.4)
    SetTextColour(255, 255, 255, 255)
    SetTextEntry("STRING")
    SetTextDropShadow(0, 0, 0, 0,255)
    SetTextDropShadow()
    SetTextEdge(4, 0, 0, 0, 255)
    SetTextOutline()
    AddTextComponentString(content)
    DrawText(x, y)
end


RegisterCommand('livery', function(source, args)
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then
        if LocalPlayer.state.factionType ~= 'gov' then return v:SendErrorMessage(playerId, 'Bạn không ở trong tổ chức ~r~Government~w~.') end
        
        SetVehicleLivery(GetVehiclePedIsIn(PlayerPedId(), false), tonumber(args[1]))
    end
end)
local GetPlayerPed = GetPlayerPed
local GetEntityCoords = GetEntityCoords
local GetPlayerName = GetPlayerName
local PerformHttpRequest = PerformHttpRequest
local MySQL = MySQL
local Citizen = Citizen
local TriggerClientEvent = TriggerClientEvent
local RegisterServerEvent = RegisterServerEvent
local AddEventHandler = AddEventHandler
local MySQL = MySQL
local RegisterNetEvent = RegisterNetEvent
local TriggerEvent = TriggerEvent

Citizen.CreateThread(function()
    local queries = {
        [[
            CREATE TABLE IF NOT EXISTS `qf_mdt_annoucements` (
                `id` int(11) NOT NULL AUTO_INCREMENT,
                `title` longtext NOT NULL,
                `content` longtext NOT NULL,
                `time` int(11) NOT NULL DEFAULT 0,
                `annid` int(11) DEFAULT NULL,
                PRIMARY KEY (`id`),
                KEY `id` (`id`)
            ) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
        ]],
        [[
            CREATE TABLE IF NOT EXISTS `qf_mdt_citizen_notes` (
                `id` int(11) NOT NULL AUTO_INCREMENT,
                `identifier` varchar(46) DEFAULT NULL,
                `date` int(11) NOT NULL DEFAULT 0,
                `time` int(11) NOT NULL DEFAULT 0,
                `reason` longtext NOT NULL,
                `officer` varchar(100) NOT NULL DEFAULT '',
                PRIMARY KEY (`id`),
                KEY `id` (`id`),
                KEY `identifier` (`identifier`)
            ) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
        ]],
        [[
            CREATE TABLE IF NOT EXISTS `qf_mdt_evidences` (
                `id` int(11) NOT NULL AUTO_INCREMENT,
                `title` longtext NOT NULL,
                `subtitle` longtext NOT NULL,
                `creator` varchar(50) NOT NULL DEFAULT '',
                `officer_involved` longtext DEFAULT NULL,
                `citizen_involved` longtext DEFAULT NULL,
                `images` longtext DEFAULT NULL,
                PRIMARY KEY (`id`)
            ) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
        ]],
        [[
            CREATE TABLE IF NOT EXISTS `qf_mdt_fines` (
                `id` int(11) NOT NULL AUTO_INCREMENT,
                `identifier` varchar(46) DEFAULT NULL,
                `reason` longtext NOT NULL,
                `fine` int(11) NOT NULL DEFAULT 0,
                `date` int(11) NOT NULL DEFAULT 0,
                `officer` varchar(100) NOT NULL DEFAULT '',
                PRIMARY KEY (`id`),
                KEY `id` (`id`),
                KEY `identifier` (`identifier`)
            ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
        ]],
        [[
            CREATE TABLE IF NOT EXISTS `qf_mdt_housenotes` (
                `id` int(11) NOT NULL AUTO_INCREMENT,
                `house_name` varchar(50) DEFAULT NULL,
                `date` int(11) DEFAULT 0,
                `note` longtext DEFAULT NULL,
                `officer` varchar(50) DEFAULT NULL,
                PRIMARY KEY (`id`)
            ) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
        ]],
        [[
            CREATE TABLE IF NOT EXISTS `qf_mdt_jails` (
                `id` int(11) NOT NULL AUTO_INCREMENT,
                `identifier` varchar(46) DEFAULT NULL,
                `reason` longtext NOT NULL,
                `fine` int(11) NOT NULL DEFAULT 0,
                `jail` int(11) NOT NULL DEFAULT 0,
                `date` int(11) NOT NULL DEFAULT 0,
                `officer` varchar(100) NOT NULL DEFAULT '',
                PRIMARY KEY (`id`),
                KEY `id` (`id`),
                KEY `identifier` (`identifier`)
            ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
        ]],
        [[
            CREATE TABLE IF NOT EXISTS `qf_mdt_notes` (
                `id` int(11) NOT NULL AUTO_INCREMENT,
                `identifier` varchar(46) DEFAULT NULL,
                `title` longtext NOT NULL,
                `content` longtext NOT NULL,
                `time` int(11) NOT NULL DEFAULT 0,
                `annid` int(11) DEFAULT NULL,
                PRIMARY KEY (`id`),
                KEY `identifier` (`identifier`)
            ) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
        ]],
        [[
            CREATE TABLE IF NOT EXISTS `qf_mdt_profiles` (
                `id` int(11) NOT NULL AUTO_INCREMENT,
                `identifier` varchar(46) DEFAULT NULL,
                `mdt_color` varchar(50) DEFAULT '#0D141F',
                `main_color` varchar(50) DEFAULT '#111925',
                `second_color` varchar(50) DEFAULT '#0D141F',
                `third_color` varchar(50) DEFAULT '#1E2839',
                `fourth_color` varchar(50) DEFAULT '#316BFF',
                `language` varchar(50) DEFAULT 'en',
                `mdtscale` varchar(50) DEFAULT '1',
                PRIMARY KEY (`id`)
            ) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
        ]],
        [[
            CREATE TABLE IF NOT EXISTS `qf_mdt_vehicle_notes` (
                `id` int(11) NOT NULL AUTO_INCREMENT,
                `plate` varchar(15) NOT NULL DEFAULT '',
                `time` int(11) NOT NULL DEFAULT 0,
                `date` int(11) NOT NULL DEFAULT 0,
                `note` longtext NOT NULL,
                `officer` varchar(60) NOT NULL DEFAULT '',
                PRIMARY KEY (`id`),
                KEY `id` (`id`),
                KEY `plate` (`plate`),
                KEY `note` (`note`(768)),
                KEY `officer` (`officer`)
            ) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
        ]],
        [[
            CREATE TABLE IF NOT EXISTS `qf_mdt_warrants` (
                `id` int(11) NOT NULL AUTO_INCREMENT,
                `title` longtext NOT NULL,
                `subtitle` longtext NOT NULL,
                `creator` varchar(50) NOT NULL DEFAULT '',
                `officer_involved` longtext DEFAULT NULL,
                `citizen_involved` longtext DEFAULT NULL,
                `images` longtext DEFAULT NULL,
                PRIMARY KEY (`id`)
            ) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
        ]],
        [[
            CREATE TABLE IF NOT EXISTS `qf_mdt_time` (
                `identifier` varchar(46) DEFAULT NULL,
                `name` varchar(50) DEFAULT NULL,
                `time` int(11) DEFAULT NULL
            ) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
        ]],
        [[
            CREATE TABLE IF NOT EXISTS `qf_mdt_database` (
                `id` int(11) NOT NULL AUTO_INCREMENT,
                `identifier` varchar(50) DEFAULT NULL,
                `wanted` int(11) DEFAULT 0,
                `dangerous` int(11) DEFAULT 0,
                `picture` varchar(255) DEFAULT 'https://data.qfdevelopers.com/qf/Icon%20White%20Circle.png',
                PRIMARY KEY (`id`)
            ) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
        ]]
    }

    for i = 1, #queries do
        MySQL.execute(queries[i], {}, function()
            print(("[^2INFO] ^0[^5QF_MDT^0] SQL Table %d of %d has been checked/created."):format(i, #queries))
        end)
    end
end)

SERVER = {
    Players = {},
    annoucements = {},
    officers = {},
    statusData = {
        pwc = "",
        pwcIdentifier = "",
        apwc = "",
        apwcIdentifier = "",
        cityStatus = Config.CityStatuses[1],
        allCityStatuses = Config.CityStatuses,
    },
    s4 = {},
    dispatchData = {},
    DispatchAlerts = {},
    lastNotes = {
        vehicles = {},
        citizen = {}
    },
    napadowa1 = {
        statusData = {
            sv = "",
            svIdentifier = "",
            nego = "",
            negoIdentifier = "",
            notatki = "",
            zadania = "",
            miejsce = "",
        },
        unity = {},
    },
    napadowa2 = {
        statusData = {
            sv = "",
            svIdentifier = "",
            nego = "",
            negoIdentifier = "",
            notatki = "",
            zadania = "",
            miejsce = "",
        },
        unity = {},
    },
    napadowa3 = {
        statusData = {
            sv = "",
            svIdentifier = "",
            nego = "",
            negoIdentifier = "",
            notatki = "",
            zadania = "",
            miejsce = "",
        },
        unity = {},
    },

    konwojowa = {
        statusData = {
            sv = "",
            svIdentifier = "",
            trasa = "",
            zatrzymani = 0,
            swat = {},
        },
        unity = {},
    }
}

local function sortPoliceList()
    local function sortByUserNumber(a, b)
        return tonumber(a.user_numer) > tonumber(b.user_numer)
    end
    
    local sortedOfficers = {}

    for k, v in pairs(SERVER.officers) do
        local xPlayer = FRAMEWORK.GetPlayerFromId(v.id)

        if xPlayer then
            if Config.Jobs.OnDuty[xPlayer.job.name] then
                table.insert(sortedOfficers, v)
            else
                SERVER.officers[tostring(v.id)] = nil
            end
        end
    end

    table.sort(sortedOfficers, sortByUserNumber)

    for k, v in pairs(SERVER.officers) do
        if v.id then
            SERVER.officers[tostring(v.id)].user_radio = EDITABLE.GetRadio(v.id)
            TriggerClientEvent('qf_mdt/updatePoliceList', v.id, sortedOfficers)
        end
    end
end

MySQL.ready(function()
    Citizen.Wait(2500)

    SERVER.annoucements = MySQL.query.await('SELECT title, content, annid FROM qf_mdt_annoucements ORDER BY time LIMIT 25')

    Citizen.Wait(2500)

    for _, player in pairs(FRAMEWORK.GetPlayers()) do
        if Config.Frameworks.ESX.enabled then
            local xPlayer = FRAMEWORK.GetPlayerFromId(player.source)
            if xPlayer and Config.Jobs.OnDuty[xPlayer.job.name] then
                SERVER.officers[tostring(xPlayer.source)] = {
                    id = xPlayer.source,
                    status = _L("STATUS_AVAILABLE"),
                    firstname = FRAMEWORK.GetFirstName(xPlayer),
                    lastname = FRAMEWORK.GetLastName(xPlayer),
                    badge = EDITABLE.GetBadge(xPlayer),
                    user_job = xPlayer.job.name,
                    user_job_label = xPlayer.job.label,
                    user_grade = xPlayer.job.grade_label,
                    user_numer = xPlayer.job.grade,
                    user_radio = EDITABLE.GetRadio(xPlayer.source),
                    dutyTime = EDITABLE.GetTime(xPlayer),
                    hours = 0
                }
                TriggerEvent('qf_mdt/getHours', xPlayer.source)
            end
        elseif Config.Frameworks.QBCore.enabled then
            local xPlayer = FRAMEWORK.GetPlayerFromId(player.PlayerData.source)
            if xPlayer and Config.Jobs.OnDuty[xPlayer.job.name] then
                SERVER.officers[tostring(xPlayer.source)] = {
                    id = xPlayer.source,
                    status = _L("STATUS_AVAILABLE"),
                    firstname = FRAMEWORK.GetFirstName(xPlayer),
                    lastname = FRAMEWORK.GetLastName(xPlayer),
                    badge = EDITABLE.GetBadge(player),
                    user_job = xPlayer.job.name,
                    user_job_label = xPlayer.job.label,
                    user_grade = xPlayer.job.grade_label,
                    user_numer = xPlayer.job.grade,
                    user_radio = EDITABLE.GetRadio(xPlayer.source),
                    dutyTime = EDITABLE.GetTime(xPlayer),
                    hours = 0
                }
                TriggerEvent('qf_mdt/getHours', xPlayer.source)
            end
        elseif Config.Frameworks.QBox.enabled then
            local xPlayer = FRAMEWORK.GetPlayerFromId(player.PlayerData.source)
            if xPlayer and Config.Jobs.OnDuty[xPlayer.job.name] then
                SERVER.officers[tostring(xPlayer.source)] = {
                    id = xPlayer.source,
                    status = _L("STATUS_AVAILABLE"),
                    firstname = FRAMEWORK.GetFirstName(xPlayer),
                    lastname = FRAMEWORK.GetLastName(xPlayer),
                    badge = EDITABLE.GetBadge(player),
                    user_job = xPlayer.job.name,
                    user_job_label = xPlayer.job.label,
                    user_grade = xPlayer.job.grade_label,
                    user_numer = xPlayer.job.grade,
                    user_radio = EDITABLE.GetRadio(xPlayer.source),
                    dutyTime = EDITABLE.GetTime(xPlayer),
                    hours = 0
                }
                TriggerEvent('qf_mdt/getHours', xPlayer.source)
            end
        elseif Config.Frameworks.VRP.enabled then
            local xPlayer = FRAMEWORK.GetPlayerFromId(player.source)
            if xPlayer and Config.Jobs.OnDuty[xPlayer.job.name] then
                SERVER.officers[tostring(xPlayer.source)] = {
                    id = xPlayer.source,
                    status = _L("STATUS_AVAILABLE"),
                    firstname = FRAMEWORK.GetFirstName(xPlayer),
                    lastname = FRAMEWORK.GetLastName(xPlayer),
                    badge = EDITABLE.GetBadge(xPlayer),
                    user_job = xPlayer.job.name,
                    user_job_label = xPlayer.job.label,
                    user_grade = xPlayer.job.grade_label,
                    user_numer = xPlayer.job.grade or 0,
                    user_radio = EDITABLE.GetRadio(xPlayer.source),
                    dutyTime = EDITABLE.GetTime(xPlayer),
                    hours = 0
                }
                TriggerEvent('qf_mdt/getHours', xPlayer.source)
            end
        end
    end

    sortPoliceList()
end)

function SERVER.updatePersonalNotes(src)
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end

    local notes = MySQL.query.await('SELECT title, content, annid FROM qf_mdt_notes WHERE identifier = ? ORDER BY time', {xPlayer.identifier})
    TriggerClientEvent('qf_mdt/updatePersonalNotes', src, notes)
end

RegisterNetEvent('qf_mdt/updateMyHours', function()
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end

    local waiting = 0

    if not SERVER.officers[tostring(src)] then
        while not SERVER.officers[tostring(src)] do
            if waiting == 10 then goto skip break end
            waiting += 1
            Citizen.Wait(1000)
        end
    end

    local tohours = Player(src).state.RankTimePolice / 60
    local float = math.floor(tohours * 10) / 10

    SERVER.officers[tostring(src)].hours = float

    sortPoliceList()

    TriggerEvent('qf_mdt/saveHours', xPlayer.identifier, Player(src).state.RankTimePolice)

    ::skip::
end)

if Config.Frameworks.ESX.enabled then
    AddEventHandler('esx:playerLoaded', function(id)
        local xPlayer = FRAMEWORK.GetPlayerFromId(id)
        if xPlayer and Config.Jobs.OnDuty[xPlayer.job.name] then
            SERVER.officers[tostring(xPlayer.source)] = {
                id = xPlayer.source,
                status = _L("STATUS_AVAILABLE"),
                firstname = FRAMEWORK.GetFirstName(xPlayer),
                lastname = FRAMEWORK.GetLastName(xPlayer),
                badge = EDITABLE.GetBadge(xPlayer),
                user_grade = xPlayer.job.grade_label,
                user_numer = xPlayer.job.grade,
                user_job = xPlayer.job.name,
                user_job_label = xPlayer.job.label,
                user_radio = EDITABLE.GetRadio(xPlayer.source),
                dutyTime = EDITABLE.GetTime(xPlayer),
                hours = 0
            }
            TriggerEvent('qf_mdt/getHours', xPlayer.source)
            sortPoliceList()
        end
    end)
elseif Config.Frameworks.QBCore.enabled then
    AddEventHandler('QBCore:Server:PlayerLoaded', function(player)
        local xPlayer = FRAMEWORK.GetPlayerFromId(player.PlayerData.source)
        if xPlayer and Config.Jobs.OnDuty[xPlayer.job.name] then
            SERVER.officers[tostring(xPlayer.source)] = {
                id = xPlayer.source,
                status = _L("STATUS_AVAILABLE"),
                firstname = FRAMEWORK.GetFirstName(xPlayer),
                lastname = FRAMEWORK.GetLastName(xPlayer),
                badge = EDITABLE.GetBadge(xPlayer),
                user_grade = xPlayer.job.grade_label,
                user_numer = xPlayer.job.grade,
                user_job = xPlayer.job.name,
                user_job_label = xPlayer.job.label,
                user_radio = EDITABLE.GetRadio(xPlayer.source),
                dutyTime = EDITABLE.GetTime(xPlayer),
                hours = 0
            }
            TriggerEvent('qf_mdt/getHours', xPlayer.source)
            sortPoliceList()
        end
    end)
elseif Config.Frameworks.QBox.enabled then
    AddEventHandler('QBCore:Server:PlayerLoaded', function(player)
        local xPlayer = FRAMEWORK.GetPlayerFromId(player.PlayerData.source)
        if xPlayer and Config.Jobs.OnDuty[xPlayer.job.name] then
            SERVER.officers[tostring(xPlayer.source)] = {
                id = xPlayer.source,
                status = _L("STATUS_AVAILABLE"),
                firstname = FRAMEWORK.GetFirstName(xPlayer),
                lastname = FRAMEWORK.GetLastName(xPlayer),
                badge = EDITABLE.GetBadge(xPlayer),
                user_grade = xPlayer.job.grade_label,
                user_numer = xPlayer.job.grade,
                user_job = xPlayer.job.name,
                user_job_label = xPlayer.job.label,
                user_radio = EDITABLE.GetRadio(xPlayer.source),
                dutyTime = EDITABLE.GetTime(xPlayer),
                hours = 0
            }
            TriggerEvent('qf_mdt/getHours', xPlayer.source)
            sortPoliceList()
        end
    end)
elseif Config.Frameworks.VRP.enabled then
    AddEventHandler('vRP:playerSpawn', function(user_id, source, first_spawn)
        if first_spawn then
            local xPlayer = FRAMEWORK.GetPlayerFromId(source)
            if xPlayer and Config.Jobs.OnDuty[xPlayer.job.name] then
                SERVER.officers[tostring(xPlayer.source)] = {
                    id = xPlayer.source,
                    status = _L("STATUS_AVAILABLE"),
                    firstname = FRAMEWORK.GetFirstName(xPlayer),
                    lastname = FRAMEWORK.GetLastName(xPlayer),
                    badge = EDITABLE.GetBadge(xPlayer),
                    user_job = xPlayer.job.name,
                    user_job_label = xPlayer.job.label,
                    user_grade = xPlayer.job.grade_label,
                    user_numer = xPlayer.job.grade,
                    user_radio = EDITABLE.GetRadio(xPlayer.source),
                    dutyTime = EDITABLE.GetTime(xPlayer),
                    hours = 0
                }

                TriggerEvent('qf_mdt/getHours', xPlayer.source)
                sortPoliceList()
            end
        end
    end)
end

RegisterNetEvent('qf_mdt/removePatrol', function(unit)
    local newUnit = unit + 1
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    local dispatchJob = 'alljob'

    if not xPlayer then return end
    
    if Config.Jobs.OneJob then dispatchJob = xPlayer.job.name end

    if SERVER.dispatchData[dispatchJob][newUnit] then
        table.remove(SERVER.dispatchData[dispatchJob], newUnit)

        Citizen.Wait(100)

        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt/updateDispatch', v.id, SERVER.dispatchData[dispatchJob], dispatchJob)
            end
        end
    end
end)

AddEventHandler('esx:playerDropped', function(id)
    if SERVER.officers[tostring(id)] then
        local xPlayer = FRAMEWORK.GetPlayerFromId(id)

        if not xPlayer then return end

        local dispatchJob = 'alljob'

        if Config.Jobs.OneJob then dispatchJob = xPlayer.job.name end
        if not SERVER.dispatchData[dispatchJob] then SERVER.dispatchData[dispatchJob] = {} end

        local shouldUpdateDispatch = false
        local shouldUpdateS4 = false

        for i=1, #SERVER.dispatchData[dispatchJob], 1 do
            local dispatchData = SERVER.dispatchData[dispatchJob][i]
            if dispatchData then
                if #dispatchData.officers == 0 then
                    shouldUpdateDispatch = true
                    table.remove(SERVER.dispatchData[dispatchJob], i)
                else
                    for k, v in pairs(dispatchData.officers) do
                        if v.id == id then
                            shouldUpdateDispatch = true
                            table.remove(SERVER.dispatchData[dispatchJob][i].officers, k)
                            break
                        end
                    end
                end
            end
        end

        for i=1, #SERVER.s4, 1 do
            if SERVER.s4[i].id == id then
                table.remove(SERVER.s4, i)
                shouldUpdateS4 = true
                break
            end
        end

        if SERVER.statusData.pwcIdentifier == xPlayer.identifier then
            SERVER.statusData.pwcIdentifier = ""
            SERVER.statusData.pwc = ""
            
            for k, v in pairs(SERVER.officers) do
                if v.id then
                    TriggerClientEvent('qf_mdt/updatePWC', v.id, SERVER.statusData.pwc)
                end
            end
        end

        if SERVER.statusData.apwcIdentifier == xPlayer.identifier then
            SERVER.statusData.apwcIdentifier = ""
            SERVER.statusData.apwc = ""

            for k, v in pairs(SERVER.officers) do
                if v.id then
                    TriggerClientEvent('qf_mdt/updateAPWC', v.id, SERVER.statusData.apwc)
                end
            end
        end

        SERVER.officers[tostring(id)] = nil

        sortPoliceList()

        if shouldUpdateDispatch then
            for k, v in pairs(SERVER.officers) do
                if v.id then
                    TriggerClientEvent('qf_mdt/updateDispatch', v.id, SERVER.dispatchData[dispatchJob], dispatchJob)
                end
            end
        end

        if shouldUpdateS4 then
            for k, v in pairs(SERVER.officers) do
                if v.id then
                    TriggerClientEvent('qf_mdt/updateS4', v.id, SERVER.s4)
                end
            end
        end

        TriggerEvent('qf_mdt/saveHours', xPlayer.identifier, Player(id).state.RankTimePolice)
    end
end)

AddEventHandler('esx:setJob', function(id, newJob, oldJob)
    local xPlayer = FRAMEWORK.GetPlayerFromId(id)
    local shouldUpdateDispatch = false
    local shouldUpdateS4 = false
    local lastDispatchJob, newDispatchJob = 'alljob', 'alljob'

    if not xPlayer then return end
    if Config.Jobs.OneJob then lastDispatchJob = oldJob.name newDispatchJob = newJob.name end
    if not SERVER.dispatchData[lastDispatchJob] then SERVER.dispatchData[lastDispatchJob] = {} end
    if not SERVER.dispatchData[newDispatchJob] then SERVER.dispatchData[newDispatchJob] = {} end

    if SERVER.officers[tostring(id)] then
        for i=1, #SERVER.dispatchData[lastDispatchJob], 1 do
            local a = SERVER.dispatchData[lastDispatchJob][i]
            if a then
                for p=1, #a.officers, 1 do
                    if a.officers[p].id == id then
                        shouldUpdateDispatch = true
                        table.remove(SERVER.dispatchData[lastDispatchJob][i].officers, p)
                        break
                    end
                end
                if #a.officers == 0 then
                    shouldUpdateDispatch = true
                    table.remove(SERVER.dispatchData[lastDispatchJob], i)
                end
            end
        end

        for i=1, #SERVER.s4, 1 do
            if SERVER.s4[i].id == id then
                table.remove(SERVER.s4, i)
                shouldUpdateS4 = true
                break
            end
        end

        if SERVER.statusData.pwcIdentifier == xPlayer.identifier then
            SERVER.statusData.pwcIdentifier = ""
            SERVER.statusData.pwc = ""

            for k, v in pairs(SERVER.officers) do
                if v.id then
                    TriggerClientEvent('qf_mdt/updatePWC', v.id, SERVER.statusData.pwc)
                end
            end
        end

        if SERVER.statusData.apwcIdentifier == xPlayer.identifier then
            SERVER.statusData.apwcIdentifier = ""
            SERVER.statusData.apwc = ""

            for k, v in pairs(SERVER.officers) do
                if v.id then
                    TriggerClientEvent('qf_mdt/updateAPWC', v.id, SERVER.statusData.apwc)
                end
            end
        end

        SERVER.officers[tostring(id)] = nil
        sortPoliceList()
    end

    if shouldUpdateDispatch then
        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt/updateDispatch', v.id, SERVER.dispatchData[lastDispatchJob], lastDispatchJob)
            end
        end
    end
    
    if shouldUpdateS4 then
        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt/updateS4', v.id, SERVER.s4)
            end
        end
    end
    
    SERVER.officers[tostring(xPlayer.source)] = {
        id = xPlayer.source,
        status = _L("STATUS_AVAILABLE"),
        firstname = FRAMEWORK.GetFirstName(xPlayer),
        lastname = FRAMEWORK.GetLastName(xPlayer),
        badge = EDITABLE.GetBadge(xPlayer),
        user_job = xPlayer.job.name,
        user_job_label = xPlayer.job.label,
        user_grade = xPlayer.job.grade_label,
        user_numer = xPlayer.job.grade,
        user_radio = EDITABLE.GetRadio(xPlayer.source),
        hours = 0
    }

    if Config.Jobs.OnDuty[newJob.name] then
        if oldJob.name ~= newJob.name then
            TriggerClientEvent('qf_mdt/updateDispatch', xPlayer.source, SERVER.dispatchData[newDispatchJob], newDispatchJob, newDispatchJob)
        end

        Citizen.Wait(1000)
        TriggerEvent('qf_mdt/getHours', xPlayer.source)
    end

    sortPoliceList()
end)

CALLBACKLSPD.RegisterServerCallback('qf_mdt/getDispatchData', function(source, cb)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    local dispatchJob = 'alljob'

    if not xPlayer then return end
    if Config.Jobs.OneJob then dispatchJob = xPlayer.job.name end
    if not SERVER.dispatchData[dispatchJob] then SERVER.dispatchData[dispatchJob] = {} end

    cb({
        statusData = SERVER.statusData,
        s4 = SERVER.s4,
        dispatchData = SERVER.dispatchData[dispatchJob],
    })
end)

local exportpwc, exportpwcsrc, exportpwcstatus = "-", 0, "-"


RegisterServerEvent('qf_mdt/setPWC', function(pwc)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end

    SERVER.statusData.pwc = pwc

    if (SERVER.statusData.apwcIdentifier == xPlayer.identifier) and pwc ~= "" then
        SERVER.statusData.apwcIdentifier = ""
        SERVER.statusData.apwc = ""

        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt/updateAPWC', v.id, "")
            end
        end
    end

    if pwc:len() > 0 then
        SERVER.statusData.pwcIdentifier = xPlayer.identifier
    else
        SERVER.statusData.pwcIdentifier = ""
    end

    exportpwc, exportpwcsrc = pwc, src

    if SERVER.officers[tostring(src)].status then
        exportpwcstatus = SERVER.officers[tostring(src)].status
    end

    
    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/updatePWC', v.id, pwc)
        end
    end

    if Config.UseWebhooks then 
        SERVER.SendLog("setPWC", (Config.Webhooks["setPWC"].description):format(GetPlayerName(src)))
    end
end)

local function getLSPDDataPWC(data)
    if data == "name" then
        return exportpwc
    elseif data == "source" then
        return exportpwcsrc
    elseif data == "status" then
        return exportpwcstatus
    end
end

exports('getLSPDDataPWC', getLSPDDataPWC)

local exportapwc, exportapwcsrc, exportapwcstatus = "-", 0, "-"

RegisterServerEvent('qf_mdt/setAPWC', function(apwc)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end

    SERVER.statusData.apwc = apwc

    if (SERVER.statusData.pwcIdentifier == xPlayer.identifier) and apwc ~= "" then
        SERVER.statusData.pwc = ""
        SERVER.statusData.pwcIdentifier = ""
        
        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt/updatePWC', v.id, "")
            end
        end
    end
    
    if apwc:len() > 0 then
        SERVER.statusData.apwcIdentifier = xPlayer.identifier
    else
        SERVER.statusData.apwcIdentifier = ""
    end
    
    exportapwc, exportapwcsrc = apwc, src

    if SERVER.officers[tostring(src)].status then
        exportapwcstatus = SERVER.officers[tostring(src)].status
    end

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/updateAPWC', v.id, apwc)
        end
    end

    if Config.UseWebhooks then 
        SERVER.SendLog("setAPWC", (Config.Webhooks["setAPWC"].description):format(GetPlayerName(src)))
    end
end)

local function getLSPDDataAPWC(data)
    if data == "name" then
        return exportapwc
    elseif data == "source" then
        return exportapwcsrc
    elseif data == "status" then
        return exportapwcstatus
    end
end

exports('getLSPDDataAPWC', getLSPDDataAPWC)

local function getLSPDDataStatus(source)
    if SERVER.officers[tostring(source)].status then
        return SERVER.officers[tostring(source)].status
    end

    return "-"
end

exports('getLSPDDataStatus', getLSPDDataStatus)

RegisterServerEvent('qf_mdt/setStatus', function(status)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    
    if SERVER.officers[tostring(src)] then
        if _L("STATUS_" .. status:upper()) ~= SERVER.officers[tostring(src)].status then
            SERVER.officers[tostring(src)].status = _L("STATUS_" .. status:upper())
            sortPoliceList()
        end
    end

    local shouldUpdate = false
    for i=1, #SERVER.s4, 1 do
        if SERVER.s4[i].id == src then
            table.remove(SERVER.s4, i)
            shouldUpdate = true
            break
        end
    end

    if status == 's4' then
        table.insert(SERVER.s4, {
            id = src,
            badge = EDITABLE.GetBadge(xPlayer),
            firstname = FRAMEWORK.GetFirstName(xPlayer),
            lastname = FRAMEWORK.GetLastName(xPlayer),
            user_grade = xPlayer.job.grade_label,
            user_numer = xPlayer.job.grade
        })
        shouldUpdate = true
    end

    if shouldUpdate then
        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt/updateS4', v.id, SERVER.s4)
            end
        end
    end

    if Config.UseWebhooks then 
        SERVER.SendLog("setStatus", (Config.Webhooks["setStatus"].description):format(GetPlayerName(src), status))
    end
end)

RegisterServerEvent('qf_mdt/editPatrol', function(index, unit, vehicle)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    local dispatchJob = 'alljob'

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    if Config.Jobs.OneJob then dispatchJob = xPlayer.job.name end
    if not SERVER.dispatchData[dispatchJob][index] then return end

    SERVER.dispatchData[dispatchJob][index].unit = unit
    SERVER.dispatchData[dispatchJob][index].vehicle = vehicle

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/updateDispatch', v.id, SERVER.dispatchData[dispatchJob], dispatchJob)
        end
    end

    if Config.UseWebhooks then 
        SERVER.SendLog("editPatrol", (Config.Webhooks["editPatrol"].description):format(GetPlayerName(src)))
    end
end)

RegisterServerEvent('qf_mdt/createPatrol', function(unit, vehicle)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    local dispatchJob = 'alljob'

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    if Config.Jobs.OneJob then dispatchJob = xPlayer.job.name end
    if not SERVER.dispatchData[dispatchJob] then SERVER.dispatchData[dispatchJob] = {} end

    local data = {
        status = "-",
        vehicle = vehicle,
        unit = unit,
        officers = {
            {
                id = src,
                firstname = FRAMEWORK.GetFirstName(xPlayer),
                lastname = FRAMEWORK.GetLastName(xPlayer),
                badge = EDITABLE.GetBadge(xPlayer)
            }
        }
    }

    table.insert(SERVER.dispatchData[dispatchJob], data)

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/updateDispatch', v.id, SERVER.dispatchData[dispatchJob], dispatchJob)
        end
    end

    if Config.UseWebhooks then
        SERVER.SendLog("createPatrol", (Config.Webhooks["createPatrol"].description):format(GetPlayerName(src)))
    end
end)

RegisterServerEvent('qf_mdt/joinPatrol', function(index)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    local dispatchJob = 'alljob'
    local alreadyIn = false

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    if Config.Jobs.OneJob then dispatchJob = xPlayer.job.name end
    if not SERVER.dispatchData[dispatchJob][index] then return end

    for i = 1, #SERVER.dispatchData[dispatchJob][index].officers, 1 do
        if SERVER.dispatchData[dispatchJob][index].officers[i].id == src then
            alreadyIn = true
        end
    end

    if not alreadyIn then
        table.insert(SERVER.dispatchData[dispatchJob][index].officers, {
            id = src,
            firstname = FRAMEWORK.GetFirstName(xPlayer),
            lastname = FRAMEWORK.GetLastName(xPlayer),
            badge = EDITABLE.GetBadge(xPlayer)
        })

        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt/updateDispatch', v.id, SERVER.dispatchData[dispatchJob], dispatchJob)
            end
        end

        if Config.UseWebhooks then 
            SERVER.SendLog("joinPatrol", (Config.Webhooks["joinPatrol"].description):format(GetPlayerName(src)))
        end
    end
end)

RegisterServerEvent('qf_mdt/quitPatrol', function(index)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    local dispatchJob = 'alljob'    

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    if Config.Jobs.OneJob then dispatchJob = xPlayer.job.name end
    if not SERVER.dispatchData[dispatchJob][index] then return end

    for i=1, #SERVER.dispatchData[dispatchJob][index].officers, 1 do
        if SERVER.dispatchData[dispatchJob][index].officers[i].id == src then
            table.remove(SERVER.dispatchData[dispatchJob][index].officers, i)
            break
        end
    end

    if #SERVER.dispatchData[dispatchJob][index].officers == 0 then
        table.remove(SERVER.dispatchData[dispatchJob], index)
    end

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/updateDispatch', v.id, SERVER.dispatchData[dispatchJob], dispatchJob)
        end
    end

    if Config.UseWebhooks then
        SERVER.SendLog("quitPatrol", (Config.Webhooks["quitPatrol"].description):format(GetPlayerName(src)))
    end
end)

RegisterServerEvent('qf_mdt/clearDispatch', function()
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    local dispatchJob = 'alljob'

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    if Config.Jobs.OneJob then dispatchJob = xPlayer.job.name end

    SERVER.dispatchData[dispatchJob] = {}

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/updateDispatch', v.id, SERVER.dispatchData[dispatchJob], dispatchJob)
        end
    end

    if Config.UseWebhooks then
        SERVER.SendLog("clearDispatch", (Config.Webhooks["clearDispatch"].description):format(GetPlayerName(src)))
    end
end)

RegisterServerEvent('qf_mdt/changePatrolStatus', function(index, status)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    local dispatchJob = 'alljob'

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    if Config.Jobs.OneJob then dispatchJob = xPlayer.job.name end
    if not SERVER.dispatchData[dispatchJob][index] then return end

    SERVER.dispatchData[dispatchJob][index].status = status

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/updateDispatch', v.id, SERVER.dispatchData[dispatchJob], dispatchJob)
        end
    end

    if Config.UseWebhooks then 
        SERVER.SendLog("changePatrolStatus", (Config.Webhooks["changePatrolStatus"].description):format(GetPlayerName(src), status))
    end
end)

RegisterNetEvent('qf_mdt/removeAnn', function(index)
    local src = source

    if not src then return end

    MySQL.query('DELETE FROM qf_mdt_annoucements WHERE annid = ?', {index})
    
    Citizen.Wait(200)

    local announs = MySQL.query.await('SELECT title, content, annid FROM qf_mdt_annoucements ORDER BY time LIMIT 25')
    SERVER.annoucements = announs

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/updateAnnoucements', v.id, announs)
        end
    end

    if Config.UseWebhooks then 
        SERVER.SendLog("removeAnn", (Config.Webhooks["removeAnn"].description):format(GetPlayerName(src)))
    end
end)

RegisterServerEvent('qf_mdt/setSv', function(zt, sv)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    
    SERVER[zt].statusData.sv = sv
    
    if sv:len() > 0 then
        SERVER[zt].statusData.svIdentifier = xPlayer.identifier
    else
        SERVER[zt].statusData.svIdentifier = ""
        SERVER[zt].statusData.sv = ""
    end
    
    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/updateZakladkaSV', v.id, zt, sv, xPlayer.identifier)
        end
    end
    
    if SERVER.napadowa1.statusData.svIdentifier == xPlayer.identifier and zt ~= 'napadowa1' then
        SERVER.napadowa1.statusData.svIdentifier = ""
        SERVER.napadowa1.statusData.sv = ""
        
        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt/updateZakladkaSV', v.id, 'napadowa1', '')
            end
        end
    elseif SERVER.napadowa2.statusData.svIdentifier == xPlayer.identifier and zt ~= 'napadowa2' then
        SERVER.napadowa2.statusData.svIdentifier = ""
        SERVER.napadowa2.statusData.sv = ""

        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt/updateZakladkaSV', v.id, 'napadowa2', '')
            end
        end
    elseif SERVER.napadowa3.statusData.svIdentifier == xPlayer.identifier and zt ~= 'napadowa3' then
        SERVER.napadowa3.statusData.svIdentifier = ""
        SERVER.napadowa3.statusData.sv = ""

        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt/updateZakladkaSV', v.id, 'napadowa3', '')
            end
        end
    elseif SERVER.konwojowa.statusData.svIdentifier == xPlayer.identifier and zt ~= 'konwojowa' then
        SERVER.konwojowa.statusData.svIdentifier = ""
        SERVER.konwojowa.statusData.sv = ""

        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt/updateZakladkaSV', v.id, 'konwojowa', '')
            end
        end
    end  
end)

RegisterServerEvent('qf_mdt/setNEGO', function(zt, nego)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end

    SERVER[zt].statusData.nego = nego
    
    if nego:len() > 0 then
        SERVER[zt].statusData.negoIdentifier = xPlayer.identifier
    else
        SERVER[zt].statusData.negoIdentifier = ""
        SERVER[zt].statusData.nego = ""
    end

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/updateZakladkaNEGO', v.id, zt, nego, xPlayer.identifier)
        end
    end

    if SERVER.napadowa1.statusData.negoIdentifier == xPlayer.identifier and zt ~= 'napadowa1' then
        SERVER.napadowa1.statusData.negoIdentifier = ""
        SERVER.napadowa1.statusData.nego = ""

        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt/updateZakladkaNEGO', v.id, 'napadowa1', '')
            end
        end
    elseif SERVER.napadowa2.statusData.negoIdentifier == xPlayer.identifier and zt ~= 'napadowa2' then
        SERVER.napadowa2.statusData.negoIdentifier = ""
        SERVER.napadowa2.statusData.nego = ""

        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt/updateZakladkaNEGO', v.id, 'napadowa2', '')
            end
        end
    elseif SERVER.napadowa3.statusData.negoIdentifier == xPlayer.identifier and zt ~= 'napadowa3' then
        SERVER.napadowa3.statusData.negoIdentifier = ""
        SERVER.napadowa3.statusData.nego = ""

                for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt/updateZakladkaNEGO', v.id, 'napadowa3', '')
            end
        end
    end
end)

RegisterServerEvent('qf_mdt/clearNapadowa', function(zt)
    SERVER[zt].unity = {}

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/updateNapadowa', v.id, zt, SERVER[zt].unity)
        end
    end
end)

RegisterServerEvent('qf_mdt/removeUnit', function(zt, index)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    if not SERVER[zt].unity[index] then return end

    for i=1, #SERVER[zt].unity[index].officers, 1 do
        table.remove(SERVER[zt].unity[index].officers, i)
    end

    table.remove(SERVER[zt].unity, index)

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/updateNapadowa', v.id, zt, SERVER[zt].unity)
        end
    end
end)

RegisterServerEvent('qf_mdt/createUnit', function(zt, unit, vehicle, officers, uPatrol, status)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    
    local data = {
        status = status,
        vehicle = vehicle,
        unit = unit,
        patrolUnit = uPatrol,
        officers = {}
    }

    if officers.officer1 then
        table.insert(data.officers, {
            name = officers.officer1,
            id = #data.officers + 1
        })
    end

    if officers.officer2 then
        table.insert(data.officers, {
            name = officers.officer2,
            id = #data.officers + 1
        })
    end

    if officers.officer3 then
        table.insert(data.officers, {
            name = officers.officer3,
            id = #data.officers + 1
        })
    end

    if officers.officer4 then
        table.insert(data.officers, {
            name = officers.officer4,
            id = #data.officers + 1
        })
    end

    if officers.officer5 then
        table.insert(data.officers, {
            name = officers.officer5,
            id = #data.officers + 1
        })
    end

    table.insert(SERVER[zt].unity, data)

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/updateNapadowa', v.id, zt, SERVER[zt].unity)
        end
    end
end)

RegisterServerEvent('qf_mdt/editUnit', function(zt, index, unit, vehicle, officers, uPatrol, status)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    
    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    if not SERVER[zt].unity[index] then return end

    SERVER[zt].unity[index].unit = unit
    SERVER[zt].unity[index].vehicle = vehicle
    SERVER[zt].unity[index].patrolUnit = uPatrol
    SERVER[zt].unity[index].status = status

    SERVER[zt].unity[index].officers = {}

    if officers.officer1 then
        table.insert(SERVER[zt].unity[index].officers, {
            name = officers.officer1,
            id = #SERVER[zt].unity[index].officers + 1
        })
    end

    if officers.officer2 then
        table.insert(SERVER[zt].unity[index].officers, {
            name = officers.officer2,
            id = #SERVER[zt].unity[index].officers + 1
        })
    end

    if officers.officer3 then
        table.insert(SERVER[zt].unity[index].officers, {
            name = officers.officer3,
            id = #SERVER[zt].unity[index].officers + 1
        })
    end

    if officers.officer4 then
        table.insert(SERVER[zt].unity[index].officers, {
            name = officers.officer4,
            id = #SERVER[zt].unity[index].officers + 1
        })
    end
    
    if officers.officer5 then
        table.insert(SERVER[zt].unity[index].officers, {
            name = officers.officer5,
            id = #SERVER[zt].unity[index].officers + 1
        })
    end

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/updateNapadowa', v.id, zt, SERVER[zt].unity)
        end
    end
end)

RegisterServerEvent('qf_mdt/updateZadania', function(zt, text)
    SERVER[zt].statusData.zadania = text
    
    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/updateZadania', v.id, zt, text)
        end
    end
end)

RegisterServerEvent('qf_mdt/updateNotatki', function(zt, text)
    SERVER[zt].statusData.notatki = text
    
    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/updateNotatki', v.id, zt, text)
        end
    end
end)

RegisterServerEvent('qf_mdt/updatePlace', function(zt, text)
    SERVER[zt].statusData.miejsce = text
    
    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/updatePlace', v.id, zt, text)
        end
    end
end)

RegisterServerEvent('qf_mdt/setPrzydzial', function()
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end

    if #SERVER.konwojowa.statusData.swat > 0 then
        for i = 1, #SERVER.konwojowa.statusData.swat, 1 do
            if SERVER.konwojowa.statusData.swat[i].id ~= src then
                table.insert(SERVER.konwojowa.statusData.swat, {
                    id = src,
                    name = EDITABLE.GetBadge(xPlayer).. ' ' .. FRAMEWORK.GetFirstName(xPlayer) .. ' ' .. FRAMEWORK.GetLastName(xPlayer)
                })
                
                for k, v in pairs(SERVER.officers) do
                    if v.id then
                        TriggerClientEvent('qf_mdt/updatePrzydzial', v.id, SERVER.konwojowa.statusData.swat)
                    end
                end
            end
        end
    else
        table.insert(SERVER.konwojowa.statusData.swat, {
            id = src,
            name = EDITABLE.GetBadge(xPlayer).. ' ' .. FRAMEWORK.GetFirstName(xPlayer) .. ' ' .. FRAMEWORK.GetLastName(xPlayer)
        })
    
        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt/updatePrzydzial', v.id, SERVER.konwojowa.statusData.swat)
            end
        end
    end
end)

RegisterServerEvent('qf_mdt/removePrzydzial', function(id)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    
    if #SERVER.konwojowa.statusData.swat > 0 then
        for i = 1, #SERVER.konwojowa.statusData.swat, 1 do
            if SERVER.konwojowa.statusData.swat[i].id ~= id then
                table.remove(SERVER.konwojowa.statusData.swat, i)
                for k, v in pairs(SERVER.officers) do
                    if v.id then
                        TriggerClientEvent('qf_mdt/updatePrzydzial', v.id, SERVER.konwojowa.statusData.swat)
                    end
                end
            end
        end
    end
end)

RegisterServerEvent('qf_mdt/updateZatrzymani', function(text)
    SERVER.konwojowa.statusData.zatrzymani = text

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/updateZatrzymani', v.id, text)
        end
    end
end)

local mmmModel = ''
local gettedModel = false
local inProgress = false

function SERVER.getVehicleModel(pSource, modelID)
    if inProgress then return end
    inProgress = true
    gettedModel = false

    TriggerClientEvent('qf_mdt/getVehicleModel', pSource, modelID)

    while not gettedModel do
        Citizen.Wait(10)
    end

    return mmmModel
end

RegisterServerEvent('qf_mdt/backVehicleModel', function(model)
    mmmModel = model
    gettedModel = true
    inProgress = false
end)

SERVER.updateLastNotes = function (src)
    SERVER.lastNotes = {
        vehicles = {},
        citizen = {}
    }

    Citizen.Wait(100)

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/updateLastNotes', v.id, SERVER.lastNotes)
        end
    end

    Citizen.Wait(100)
    local getLastCitizenNotes = MySQL.query.await('SELECT * FROM qf_mdt_citizen_notes ORDER BY date DESC LIMIT 5')
    Citizen.Wait(100)
    local getLastVehicleNotes = MySQL.query.await('SELECT * FROM qf_mdt_vehicle_notes ORDER BY date DESC LIMIT 5')
    Citizen.Wait(100)

    for k, v in pairs(getLastCitizenNotes) do
        if Config.Frameworks.ESX.enabled then
            local name = MySQL.scalar.await('SELECT CONCAT(firstname, " ", lastname) FROM users WHERE identifier = ?', {v.identifier})

            table.insert(SERVER.lastNotes.citizen, {
                name = name or "",
                date = v.date,
                reason = v.reason,
                officer = v.officer
            })
        elseif Config.Frameworks.QBCore.enabled then
            local player = MySQL.Sync.fetchScalar('SELECT charinfo FROM players WHERE citizenid = ?', {v.identifier})
            local xCH = player
            local playerData = json.decode(xCH)
            table.insert(SERVER.lastNotes.citizen, {
                name = (playerData.firstname .. ' ' .. playerData.lastname) or "",
                date = v.date,
                reason = v.reason,
                officer = v.officer
            })
        elseif Config.Frameworks.QBox.enabled then
            local player = MySQL.Sync.fetchScalar('SELECT charinfo FROM players WHERE citizenid = ?', {v.identifier})
            local xCH = player
            local playerData = json.decode(xCH)
            table.insert(SERVER.lastNotes.citizen, {
                name = (playerData.firstname .. ' ' .. playerData.lastname) or "",
                date = v.date,
                reason = v.reason,
                officer = v.officer
            })
        else
            print('[^2INFO] ^0[^5QF_MDT^0] encountered a problem at [^5updateLastNotes^0], please open a ticket on our discord server and wait for help with configuration!')
        end
    end

    Citizen.Wait(100)

    for k, v in pairs(getLastVehicleNotes) do
        if Config.Frameworks.ESX.enabled then
            local vehicles = MySQL.query.await('SELECT vehicle, owner FROM owned_vehicles WHERE plate = ?', {v.plate})
            
            if next(vehicles) then
                local owner = MySQL.query.await('SELECT firstname, lastname FROM users WHERE identifier = ?', {vehicles[1].owner})
    
                local modelAuta = json.decode(vehicles[1].vehicle).model
                local newModel = SERVER.getVehicleModel(src, modelAuta)
                local vehOwner = owner[1].firstname .. ' ' .. owner[1].lastname
                local stop = false

                for i, j in pairs(SERVER.lastNotes.vehicles) do
                    if v.plate:upper() == j.plate and v.note == j.reason and v.date == j.date and vehOwner == j.owner and v.officer == j.officer and newModel == j.model then
                        stop = true
                        break
                    end
                end

                if not stop then
                    table.insert(SERVER.lastNotes.vehicles, {
                        model = newModel,
                        plate = v.plate:upper(),
                        reason = v.note,
                        date = v.date,
                        owner = vehOwner,
                        officer = v.officer
                    })
                end
            end
        elseif Config.Frameworks.QBCore.enabled then
            local vehicles = MySQL.query.await('SELECT vehicle, hash, citizenid FROM player_vehicles WHERE plate = ?', {v.plate})
            
            if next(vehicles) then
                local xCH = SQL.GetName(vehicles[1].citizenid)
                local modelAuta = json.decode(vehicles[1].hash)
                local newModel = SERVER.getVehicleModel(src, modelAuta)
                local vehOwner = xCH or ""
                local stop = false

                for i, j in pairs(SERVER.lastNotes.vehicles) do
                    if v.plate:upper() == j.plate and v.note == j.reason and v.date == j.date and vehOwner == j.owner and v.officer == j.officer and newModel == j.model then
                        stop = true
                        break
                    end
                end

                if not stop then
                    table.insert(SERVER.lastNotes.vehicles, {
                        model = newModel,
                        plate = v.plate:upper(),
                        reason = v.note,
                        date = v.date,
                        owner = vehOwner,
                        officer = v.officer
                    })
                end
            end
        elseif Config.Frameworks.QBox.enabled then
            local vehicles = MySQL.query.await('SELECT vehicle, hash, citizenid FROM player_vehicles WHERE plate = ?', {v.plate})
            
            if next(vehicles) then
                local xCH = SQL.GetName(vehicles[1].citizenid)
                local modelAuta = json.decode(vehicles[1].hash)
                local newModel = SERVER.getVehicleModel(src, modelAuta)
                local vehOwner = xCH or ""
                local stop = false

                for i, j in pairs(SERVER.lastNotes.vehicles) do
                    if v.plate:upper() == j.plate and v.note == j.reason and v.date == j.date and vehOwner == j.owner and v.officer == j.officer and newModel == j.model then
                        stop = true
                        break
                    end
                end

                if not stop then
                    table.insert(SERVER.lastNotes.vehicles, {
                        model = newModel,
                        plate = v.plate:upper(),
                        reason = v.note,
                        date = v.date,
                        owner = vehOwner,
                        officer = v.officer
                    })
                end
            end
        else
            print('[^2INFO] ^0[^5QF_MDT^0] encountered a problem at [^5updateLastNotes^0], please open a ticket on our discord server and wait for help with configuration!')
        end
    end

    Citizen.Wait(100)

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/updateLastNotes', v.id, SERVER.lastNotes)
        end
    end
end

RegisterServerEvent('qf_mdt/addAnnoucement', function(title, content)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end

    MySQL.query('SELECT annid FROM qf_mdt_annoucements ORDER BY id DESC LIMIT 1', function(lastIndex)
        local lI = 1
        if #lastIndex > 0 then
            lI = lastIndex[1].annid + 1
        end

        MySQL.insert('INSERT INTO qf_mdt_annoucements (title, content, time, annid) VALUES (LEFT(?, 500), LEFT(?, 1000), ?, ?)', {title, content, os.time(), lI})
    end)

    Citizen.Wait(100)
    
    local announs = MySQL.query.await('SELECT title, content, annid FROM qf_mdt_annoucements ORDER BY time LIMIT 25')
    SERVER.annoucements = announs

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/updateAnnoucements', v.id, announs)
        end
    end

    if Config.UseWebhooks then 
        SERVER.SendLog("addAnn", (Config.Webhooks["addAnn"].description):format(GetPlayerName(src)))
    end
end)

RegisterServerEvent('qf_mdt/kickFromDuty', function(player)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    local tPlayer = FRAMEWORK.GetPlayerFromId(player)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    
    if tPlayer then
        if Config.Jobs.KickDuty.data.set_grade then
            tPlayer.setJob(Config.Jobs.KickDuty.name, Config.Jobs.KickDuty.data.grade)
        elseif Config.Jobs.KickDuty.data.same_grade then
            tPlayer.setJob(Config.Jobs.KickDuty.name, tPlayer.job.grade)
        end

        tPlayer.showNotification(_L('KICK_DUTY_PLAYER', FRAMEWORK.GetFirstName(tPlayer), FRAMEWORK.GetLastName(tPlayer)))
        xPlayer.showNotification(_L('KICK_DUTY', FRAMEWORK.GetFirstName(tPlayer), FRAMEWORK.GetLastName(tPlayer)))

        sortPoliceList()

        if Config.UseWebhooks then 
            SERVER.SendLog("kickFromDuty", (Config.Webhooks["kickFromDuty"].description):format(GetPlayerName(src), FRAMEWORK.GetFirstName(tPlayer), FRAMEWORK.GetLastName(tPlayer)))
        end

        TriggerClientEvent('qf_mdt/closeMdt', tPlayer.source)
    else
        xPlayer.showNotification(_L('CANT_FIND_DUTY'))
        SERVER.officers[tostring(player)] = nil
        sortPoliceList()
    end
end)

RegisterServerEvent('qf_mdt/addHouseNote', function(data)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    if not data then return end

    if #data.note >= 250 then xPlayer.showNotification(_L('MAX_MARKS')) return end

    MySQL.query('INSERT INTO qf_mdt_housenotes (house_name, date, note, officer) VALUES (?, ?, ?, ?)', {
        data.identifier,
        os.time(),
        data.note,
        FRAMEWORK.GetFirstName(xPlayer) .. " " .. FRAMEWORK.GetLastName(xPlayer)
    })

    if Config.UseWebhooks then 
        SERVER.SendLog("addHouseNote", (Config.Webhooks["addHouseNote"].description):format(GetPlayerName(src)))
    end
end)

RegisterServerEvent('qf_mdt/removeHouseNote', function(data)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    if not data then return end

    MySQL.update('DELETE FROM qf_mdt_housenotes WHERE id = ? AND house_name = ?', {data.id, data.identifier})

    if Config.UseWebhooks then 
        SERVER.SendLog("removeHouseNote", (Config.Webhooks["removeHouseNote"].description):format(GetPlayerName(src)))
    end
end)

RegisterServerEvent('qf_mdt/warrantSearching', function(value)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    if not value then return end

    local results = MySQL.query.await('SELECT * FROM qf_mdt_warrants WHERE LOWER(title) LIKE "%' .. value:lower() .. '%" LIMIT 30')
    TriggerClientEvent('qf_mdt/updateWarrants', src, results)
end)

RegisterServerEvent('qf_mdt/warrants', function(_source)
    local src = nil

    if _source then
        src = _source
    else
        src = source
    end

    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end

    local results = MySQL.query.await('SELECT * FROM qf_mdt_warrants')
    TriggerClientEvent('qf_mdt/updateWarrants', src, results)
end)

RegisterServerEvent('qf_mdt/saveWarrant', function(data)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    if not data then return end

    local title = data.title
    local subtitle = data.description
    local officers = {}
    local citizens = {}
    local photos = {}
    local owner = FRAMEWORK.GetFirstName(xPlayer) .. " " .. FRAMEWORK.GetLastName(xPlayer)

    if subtitle == nil then return end

    if data.officers then
        for k, v in pairs(data.officers) do
            local off_length = #officers
            officers[off_length + 1] = v
        end
    end

    if data.citizens then
        for k, v in pairs(data.citizens) do
            local cit_length = #citizens
            citizens[cit_length + 1] = v
        end
    end

    if data.images then
        for k, v in pairs(data.images) do
            local pho_length = #photos
            photos[pho_length + 1] = v
        end
    end

    MySQL.insert('INSERT INTO qf_mdt_warrants (title, subtitle, creator, citizen_involved, officer_involved, images) VALUES (?, ?, ?, ?, ?, ?)', {
        title, subtitle, owner, json.encode(citizens), json.encode(officers), json.encode(photos)
    })

    if Config.UseWebhooks then 
        SERVER.SendLog("saveWarrant", (Config.Webhooks["saveWarrant"].description):format(GetPlayerName(src), title))
    end

    TriggerEvent('qf_mdt/warrants', src)
end)

RegisterServerEvent('qf_mdt/searchEvidences', function(value)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    if not value then return end

    local results = MySQL.query.await('SELECT * FROM qf_mdt_evidences WHERE LOWER(title) LIKE ? OR LOWER(creator) LIKE ? LIMIT 30', {'%' .. string.lower(value) .. '%', '%' .. string.lower(value) .. '%'})

    TriggerClientEvent('qf_mdt/searchEvidencesResult', src, results)
end)

RegisterServerEvent('qf_mdt/evidences', function(_source)
    local src = nil

    if _source then
        src = _source
    else
        src = source
    end

    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    
    local results = MySQL.query.await('SELECT * FROM qf_mdt_evidences')
    TriggerClientEvent('qf_mdt/searchEvidencesResult', src, results)
end)

RegisterServerEvent('qf_mdt/saveEvidence', function(data)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    if not data then return end

    local title = data.title
    local subtitle = data.description
    local officers = {}
    local citizens = {}
    local photos = {}
    local owner = FRAMEWORK.GetFirstName(xPlayer) .. " " .. FRAMEWORK.GetLastName(xPlayer)

    if subtitle == nil then return end

    if data.officers then
        for k, v in pairs(data.officers) do
            local off_length = #officers
            officers[off_length + 1] = v
        end
    end

    if data.citizens then
        for k, v in pairs(data.citizens) do
            local cit_length = #citizens
            citizens[cit_length + 1] = v
        end
    end

    if data.images then
        for k, v in pairs(data.images) do
            local pho_length = #photos
            photos[pho_length + 1] = v
        end
    end

    MySQL.insert('INSERT INTO qf_mdt_evidences (title, subtitle, creator, citizen_involved, officer_involved, images) VALUES (?, ?, ?, ?, ?, ?)', {
        title, subtitle, owner, json.encode(citizens), json.encode(officers), json.encode(photos)
    })

    TriggerEvent('qf_mdt/evidences', src)

    if Config.UseWebhooks then 
        SERVER.SendLog("saveEvidence", (Config.Webhooks["saveEvidence"].description):format(GetPlayerName(src), title))
    end
end)

RegisterServerEvent('qf_mdt/saveSettings', function(data)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    
    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    if not data then return end

    local has_profile = MySQL.query.await('SELECT language FROM qf_mdt_profiles WHERE identifier = ?', {xPlayer.identifier})

    if #has_profile > 0 then
        if not data.choosedLanguage then
            data.choosedLanguage = has_profile.language
        end

        if data.type == 'reset' then
            data.choosedLanguage = Config.Locale
        end

        MySQL.update('UPDATE qf_mdt_profiles SET mdt_color = ?, main_color = ?, second_color = ?, third_color = ?, fourth_color = ?, language = ?, mdtscale = ? WHERE identifier = ?', {
            data.mdtColor,
            data.mainColor,
            data.secondColor,
            data.thirdColor,
            data.fourthColor,
            data.choosedLanguage,
            data.MDTScale,
            xPlayer.identifier
        })

        if Config.UseWebhooks then 
            SERVER.SendLog("saveSettings", (Config.Webhooks["saveSettings"].description):format(GetPlayerName(src), data.mdtColor, data.mainColor, data.secondColor, data.thirdColor, data.fourthColor, data.choosedLanguage))
        end
    else
        if not data.choosedLanguage then
            data.choosedLanguage = Config.Locale
        end

        MySQL.insert('INSERT INTO qf_mdt_profiles (identifier, mdt_color, main_color, second_color, third_color, fourth_color, language, mdtscale) VALUES (?, ?, ?, ?, ?, ?, ?, ?)', {
            xPlayer.identifier,
            data.mdtColor,
            data.mainColor,
            data.secondColor,
            data.thirdColor,
            data.fourthColor,
            data.choosedLanguage,
            data.MDTScale,
        })
    end
end)

RegisterServerEvent('qf_mdt/getSettings', function()
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    
    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end

    local results = MySQL.single.await('SELECT * FROM qf_mdt_profiles WHERE identifier = ?', {xPlayer.identifier})

    if not results then return end

    TriggerClientEvent('qf_mdt/updateSettings', src, results)
end)

CALLBACKLSPD.RegisterServerCallback('qf_mdt/currentWarrant', function(source, cb, value)
    if not value then return end
    
    local result = MySQL.single.await('SELECT * FROM qf_mdt_warrants WHERE id = ?', {value})

    if not result then return end

    local x = {
        id = result.id,
        title = result.title,
        subtitle = result.subtitle,
        creator = result.creator,
        officer_involved = json.decode(result.officer_involved),
        citizen_involved = json.decode(result.citizen_involved),
        images = json.decode(result.images),
    }

    cb(x)
end)

CALLBACKLSPD.RegisterServerCallback('qf_mdt/currentEvidence', function(source, cb, value)
    if not value then return end

    local result = MySQL.single.await('SELECT * FROM qf_mdt_evidences WHERE id = ?', {value})

    if not result then return end

    local x = {
        id = result.id,
        title = result.title,
        subtitle = result.subtitle,
        creator = result.creator,
        officer_involved = json.decode(result.officer_involved),
        citizen_involved = json.decode(result.citizen_involved),
        images = json.decode(result.images),
    }

    cb(x)
end)

RegisterServerEvent('qf_mdt/deleteVehicleNote', function(data)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    
    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end

    MySQL.update('DELETE FROM qf_mdt_vehicle_notes WHERE id = ? AND plate = ?', {data.id, data.plate})
    SERVER.updateLastNotes(src)
        
    if Config.UseWebhooks then 
        SERVER.SendLog("deleteVehicleNote", (Config.Webhooks["deleteVehicleNote"].description):format(GetPlayerName(src), data.plate:upper()))
    end
end)

RegisterServerEvent('qf_mdt/deleteCitizenNote', function(data)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    
    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    if not data then return end

    MySQL.update('DELETE FROM qf_mdt_citizen_notes WHERE id = ? AND identifier = ?', {data.id, data.identifier})
    SERVER.updateLastNotes(src)

    if Config.UseWebhooks then 
        SERVER.SendLog("deleteCitizenNote", (Config.Webhooks["deleteCitizenNote"].description):format(GetPlayerName(src)))
    end
end)

RegisterServerEvent('qf_mdt/updateNote', function(data)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    
    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    if not data then return end

    MySQL.update('UPDATE qf_mdt_citizen_notes SET reason = ? WHERE id = ? AND identifier = ?', {data.value, data.id, data.identifier})
    SERVER.updateLastNotes(src)

    if Config.UseWebhooks then
        SERVER.SendLog("editNote", (Config.Webhooks["editNote"].description):format(GetPlayerName(src)))
    end
end)

RegisterServerEvent('qf_mdt/editNotepad', function(data)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    
    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    if not data then return end

    MySQL.update('UPDATE qf_mdt_notes SET title = ?, content = ? WHERE id = ? AND identifier = ?', {data.title, data.content, data.id, data.identifier})
    SERVER.updatePersonalNotes(src)

    if Config.UseWebhooks then
        SERVER.SendLog("editNotepad", (Config.Webhooks["editNotepad"].description):format(GetPlayerName(src)))
    end
end)

RegisterServerEvent('qf_mdt/updateCityStatus', function(stat)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    if not stat then return end

    SERVER.statusData.cityStatus = stat

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/cityStatus', v.id, SERVER.statusData.cityStatus)
        end
    end

    if Config.Jobs.CityStatus.Message.enabled then
        FRAMEWORK.ChatMessage(Config.Jobs.CityStatus.Message.event, Config.Jobs.CityStatus.Message.prefix, SERVER.statusData.cityStatus.color, SERVER.statusData.cityStatus.message, Config.Jobs.CityStatus.Message.icon)
    end

    if Config.UseWebhooks then 
        SERVER.SendLog("codeCommand", (Config.Webhooks["codeCommand"].description):format(GetPlayerName(src), ' | '.. SERVER.statusData.cityStatus.message ..' | '))
    end
end)

RegisterServerEvent('qf_mdt/addNote', function(title, content)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    if not title then return end
    if not content then return end

    MySQL.query('SELECT annid FROM qf_mdt_notes ORDER BY id DESC LIMIT 1', function(lastIndex)
        local lI = 1
        if #lastIndex > 0 then
            lI = lastIndex[1].annid + 1
        end
            
        MySQL.insert('INSERT INTO qf_mdt_notes (identifier, title, content, time, annid) VALUES (LEFT(?, 100), LEFT(?, 500), LEFT(?, 1000), ?, ?)', {xPlayer.identifier, title, content, os.time(), lI})
    end)

    Citizen.Wait(100)

    SERVER.updatePersonalNotes(src)
    
    if Config.UseWebhooks then 
        SERVER.SendLog("addNote", (Config.Webhooks["addNote"].description):format(GetPlayerName(src)))
    end
end)

RegisterServerEvent('qf_mdt/deleteNote', function(data)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end

    MySQL.update('DELETE FROM qf_mdt_notes WHERE annid = ? AND identifier = ?', {data, xPlayer.identifier})

    Citizen.Wait(100)

    SERVER.updatePersonalNotes(src)

    if Config.UseWebhooks then 
        SERVER.SendLog("deleteNote", (Config.Webhooks["deleteNote"].description):format(GetPlayerName(src)))
    end
end)

CALLBACKLSPD.RegisterServerCallback('qf_mdt/getMDTData', function(src, cb)
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    local data = {}

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end

    if Config.Frameworks.ESX.enabled then
        data = {
            id = xPlayer.source,
            firstname = FRAMEWORK.GetFirstName(xPlayer),
            lastname = FRAMEWORK.GetLastName(xPlayer),
            badge = EDITABLE.GetBadge(xPlayer),
            dutyTime = EDITABLE.GetTime(xPlayer),
            job = {
                name = xPlayer.job.name,
                grade = xPlayer.job.grade,
                label = xPlayer.job.label,
                grade_label = xPlayer.job.grade_label,
                grade_name = xPlayer.job.grade_name,
                onDuty = true
            }
        }

        local notes = MySQL.query.await('SELECT title, content, annid FROM qf_mdt_notes WHERE identifier = ? ORDER BY time', {xPlayer.identifier})

        SERVER.updateLastNotes(src)
        cb(data, notes, SERVER.annoucements, SERVER.officers)
    elseif Config.Frameworks.QBCore.enabled then
        data = {
            firstname = FRAMEWORK.GetFirstName(xPlayer),
            lastname = FRAMEWORK.GetLastName(xPlayer),
            badge = EDITABLE.GetBadge(xPlayer),
            dutyTime = EDITABLE.GetTime(xPlayer),
            job = {
                name = xPlayer.job.name,
                grade = xPlayer.job.grade,
                label = xPlayer.job.label,
                grade_label = xPlayer.job.grade_label,
                grade_name = xPlayer.job.grade_name,
                onDuty = true
            }
        }

        local notes = MySQL.query.await('SELECT title, content, annid FROM qf_mdt_notes WHERE identifier = ? ORDER BY time', {xPlayer.identifier})

        SERVER.updateLastNotes(src)
        cb(data, notes, SERVER.annoucements, SERVER.officers)
    elseif Config.Frameworks.QBox.enabled then
        data = {
            firstname = FRAMEWORK.GetFirstName(xPlayer),
            lastname = FRAMEWORK.GetLastName(xPlayer),
            badge = EDITABLE.GetBadge(xPlayer),
            dutyTime = EDITABLE.GetTime(xPlayer),
            job = {
                name = xPlayer.job.name,
                grade = xPlayer.job.grade,
                label = xPlayer.job.label,
                grade_label = xPlayer.job.grade_label,
                grade_name = xPlayer.job.grade_name,
                onDuty = true
            }
        }

        local notes = MySQL.query.await('SELECT title, content, annid FROM qf_mdt_notes WHERE identifier = ? ORDER BY time', {xPlayer.identifier})

        SERVER.updateLastNotes(src)
        cb(data, notes, SERVER.annoucements, SERVER.officers)
    end
end)

CALLBACKLSPD.RegisterServerCallback('qf_mdt/getCitizenIdentifier', function(source, cb, target)
    if not target then return end

    local zPlayer = FRAMEWORK.GetPlayerFromId(target)

    if not zPlayer then return end

    SQL.GetCitizenByIdentifier(zPlayer.identifier, function(results) cb(results) end)
end)

CALLBACKLSPD.RegisterServerCallback('qf_mdt/searchCitizen', function(source, cb, value)
    if not value then return end

    SQL.SearchCitizen(value:lower(), function(results) cb(results) end)
end)

CALLBACKLSPD.RegisterServerCallback('qf_mdt/searchVehicle', function(source, cb, value)
    if not value then return end

    if Config.Frameworks.ESX.enabled then
        MySQL.query('SELECT users.identifier, owned_vehicles.plate, owned_vehicles.vehicle, CONCAT(users.firstname, " ", users.lastname) as owner FROM owned_vehicles INNER JOIN users ON users.identifier = owned_vehicles.owner WHERE owned_vehicles.plate = ?', {value:upper()}, function(results)
            for i=1, #results, 1 do
                local x = json.decode(results[i].vehicle).model
                results[i].model = SERVER.getVehicleModel(source, x)
            end
            cb(results)
        end)
    elseif Config.Frameworks.QBCore.enabled then
        MySQL.query('SELECT players.citizenid, player_vehicles.plate, player_vehicles.vehicle, player_vehicles.hash, CONCAT(JSON_UNQUOTE(JSON_EXTRACT(charinfo, "$.firstname")), " ", JSON_UNQUOTE(JSON_EXTRACT(charinfo, "$.lastname"))) as owner FROM player_vehicles INNER JOIN players ON players.citizenid = player_vehicles.citizenid WHERE player_vehicles.plate = ?', {value:upper()}, function(results)
            for i=1, #results, 1 do
                local x = json.decode(results[i].hash)
                results[i].model = SERVER.getVehicleModel(source, x)
            end
            cb(results)
        end)
    elseif Config.Frameworks.QBox.enabled then
        MySQL.query('SELECT players.citizenid, player_vehicles.plate, player_vehicles.vehicle, player_vehicles.hash, CONCAT(JSON_UNQUOTE(JSON_EXTRACT(charinfo, "$.firstname")), " ", JSON_UNQUOTE(JSON_EXTRACT(charinfo, "$.lastname"))) as owner FROM player_vehicles INNER JOIN players ON players.citizenid = player_vehicles.citizenid WHERE player_vehicles.plate = ?', {value:upper()}, function(results)
            for i=1, #results, 1 do
                local x = json.decode(results[i].hash)
                results[i].model = SERVER.getVehicleModel(source, x)
            end
            cb(results)
        end)
    else
        print('[^2INFO] ^0[^5QF_MDT^0] encountered a problem at [^5searchVehicle^0], please open a ticket on our discord server and wait for help with configuration!')
    end
end)

SERVER.SendLog = function (logname, message)
	local embeds = {
		{
            ["avatar_url"] = "https://data.qfdevelopers.com/qf/Icon%20White%20Circle.png",
            ["username"] = "[QF] MDT",
			["author"] = {
				["name"] = "[QF] MDT",
				["url"] = "https://qfdevelopers.com",
				["icon_url"] = "https://data.qfdevelopers.com/qf/Icon%20White%20Circle.png",
			},
			["color"] = Config.Webhooks[logname].color,
			["title"] = Config.Webhooks[logname].title,
			["description"] = message,
			["type"]="rich",
			['thumbnail'] =  {
				['url'] = 'https://data.qfdevelopers.com/qf/Icon%20White%20Circle.png', 
			},
			["footer"] =  {
				["text"] = "[QF] MDT ["..os.date("%Y/%m/%d %X")..']',
				['url'] = 'https://data.qfdevelopers.com/qf/Icon%20White%20Circle.png'
			},
		}
	}

	if message == nil or message == '' then return false end

	PerformHttpRequest(Config.Webhooks[logname].webhook, function(err, text, headers) end, 'POST', json.encode({ username = '[QF] MDT', avatar_url = 'https://data.qfdevelopers.com/qf/Icon%20White%20Circle.png', embeds = embeds}), { ['Content-Type'] = 'application/json' })
end

RegisterNetEvent('qf_mdt/addDNS', function(data, notif)
    if not data then return end
    if not notif then return end

    SERVER.DispatchAlerts[notif] = {
        data = data,
        alert_number = notif,
        reactions = {}
    }
end)

RegisterNetEvent('qf_mdt/DNaddReaction', function(notif)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    local found = false
    
    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end

    for k, v in pairs(SERVER.DispatchAlerts[notif].reactions) do
        if v.id == src then
            found = true
            break
        end
    end

    if found then return end

    SERVER.DispatchAlerts[notif].reactions[src] = {
        id = src,
        badge = EDITABLE.GetBadge(xPlayer),
    }

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/DNaddreactionC', v.id, EDITABLE.GetBadge(xPlayer), notif, SERVER.DispatchAlerts[notif].data.response)
        end
    end
end)

RegisterNetEvent('qf_mdt/changeWanted', function(value, identifier)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end

    MySQL.query('UPDATE `qf_mdt_database` SET `wanted` = ? WHERE `identifier` = ?', {value, identifier})
end)

RegisterNetEvent('qf_mdt/changeDangerous', function(value, identifier)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end

    MySQL.query('UPDATE `qf_mdt_database` SET `dangerous` = ? WHERE `identifier` = ?', {value, identifier})
end)

RegisterNetEvent('qf_mdt/setAvatar', function(picture, identifier)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return end
    if not Config.Jobs.OnDuty[xPlayer.job.name] then return end
    if not picture then return end

    MySQL.query('UPDATE `qf_mdt_database` SET `picture` = ? WHERE `identifier` = ?', {picture, identifier})
end)

RegisterNetEvent('qf_mdt/removeWarrant', function(warrant)
    if not warrant then return end

    local d = tonumber(warrant)
    MySQL.query('DELETE FROM qf_mdt_warrants WHERE id = ?', {d})
end)

RegisterNetEvent('qf_mdt/removeEvidence', function(evidence)
    if not evidence then return end

    local d = tonumber(evidence)
    MySQL.query('DELETE FROM qf_mdt_evidences WHERE id = ?', {d})
end)

RegisterServerEvent('qf_mdt/addDispatchAlertSV', function(gps, title, subtitle, code, color, response, spriteid, blipcolourJob, blipcolourOther)
    local src = source
    if #(gps - GetEntityCoords(GetPlayerPed(src))) > 5 then return end

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/addDispatchAlert', v.id, gps, title, subtitle, code, color, response, spriteid, blipcolourJob, blipcolourOther)
        end
    end
end)

RegisterServerEvent('rcore_dispatch:server:sendAlert')
AddEventHandler('rcore_dispatch:server:sendAlert', function (data)
    if not Config.Dispatch.rcore_dispatch then return end

    if data then
        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt/addDispatchAlert', v.id, data.callLocation, 'New alert!', data.text, '', 'rgb(33, 113, 252)', '10', data.blip.sprite or 1, data.blip.colour, data.blip.colour)
            end
        end
    end
end)

RegisterServerEvent('core_dispatch:addCall')
AddEventHandler('core_dispatch:addCall', function (code, title, info, location, job, cooldown, sprite, color, priority)
    if not Config.Dispatch.core_dispatch then return end

    if Config.Jobs.OnDuty[job] then
        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt/addDispatchAlert', v.id, location, title, info, code, color, '10', sprite, color, color)
            end
        end
    end
end)

RegisterServerEvent('Opto_dispatch:Server:SendAlert')
AddEventHandler('Opto_dispatch:Server:SendAlert', function (aljob, title, text, coords, panic, id)
    if not Config.Dispatch.opto_dispatch then return end

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/addDispatchAlert', v.id, coords, title, text, '', 'rgb(33, 113, 252)', '10', 1, 1, 2)
        end
    end
end)

RegisterServerEvent('tk-dispatch:sendAlert')
AddEventHandler('tk-dispatch:sendAlert', function (alertData)
    if not Config.Dispatch.tk_dispatch then return end

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt/addDispatchAlert', v.id, alertData.coords, alertData.title, alertData.message, alertData.code, 'rgb(33, 113, 252)', '10', 1, 1, 2)
        end
    end
end)

if Config.Show.Radio then
    Citizen.CreateThread(function()
        while true do
            Citizen.Wait(10000)
            local updated = 0
            for k, v in pairs(SERVER.officers) do
                if v.user_radio ~= EDITABLE.GetRadio(v.id) then
                    updated += 1
                    v['user_radio'] = EDITABLE.GetRadio(v.id)
                end
            end

            if updated > 0 then sortPoliceList() end
        end
    end)
end

CALLBACKLSPD.RegisterServerCallback('qf_mdt/checkDatabase', function(source, cb)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if not xPlayer then return cb(false) end

    local result = MySQL.single.await('SELECT `identifier` FROM `qf_mdt_database` WHERE `identifier` = ?', {xPlayer.identifier})

    Citizen.Wait(100)

    if result then
        cb(true)
    else
        MySQL.query('INSERT INTO `qf_mdt_database` (identifier, wanted, dangerous) VALUES (?, ?, ?)', {xPlayer.identifier, 0, 0})
        Citizen.Wait(100)
        cb(true)
    end
end)

-- CUSTOM CARS
if Config.Navbar.customcars then
    RegisterServerEvent('qf_mdt:getPoliceCars', function(a1, a2)
        local src = source
        local car_data = MySQL.query.await('SELECT * FROM owned_vehicles WHERE police_garage = 1')

        local data = {}
        for k, v in pairs(car_data) do
            if not data[v.owner] then
                local user_data = MySQL.single.await('SELECT * FROM users WHERE identifier = ?', {v.owner})
                if not user_data then goto skip end

                data[v.owner] = {
                    identifier = v.owner,
                    firstname = user_data.firstname,
                    lastname = user_data.lastname,
                    isPolice = false,
                    hours = 0,
                    avatar = user_data.mdt_picture,
                    cars = {},
                    online = false
                }
            end

            table.insert(data[v.owner].cars, {
                id = v.id,
                plate = v.plate,
                model = json.decode(v.vehicle).model
            })

            ::skip::
        end

        for k, v in pairs(Config.Jobs.OnDuty) do
            local officers_data = MySQL.query.await('SELECT * FROM users WHERE job = ? OR job = ?', {k, 'off'..k})

            for _, user in pairs(officers_data) do
                local hours = MySQL.single.await('SELECT time FROM qf_mdt_time WHERE identifier = ?', {user.identifier})
                if not data[user.identifier] then

                    data[user.identifier] = {
                        identifier = user.identifier,
                        firstname = user.firstname,
                        lastname = user.lastname,
                        avatar = user.mdt_picture,
                        isPolice = true,
                        hours = hours and hours.time and hours.time or 0 or 0,
                        online = false,
                        cars = {}
                    }
                else
                    data[user.identifier]['isPolice'] = true
                    data[user.identifier]['hours'] = hours.time
                    data[user.identifier]['online'] = false
                end
            end
        end

        for k, v in pairs(data) do
            local checkPlayer = ESX.GetPlayerFromIdentifier(v.identifier)

            if checkPlayer then
                v['online'] = true
            end
        end

        local fine_data = {}
        for k, v in pairs(data) do
            table.insert(fine_data, v)
        end

        table.sort(fine_data, function(a, b)
            return a.online and not b.online
        end)

        local player_data = a2 and data[a1] or nil
        TriggerClientEvent('qf_mdt/providePoliceCars', src, fine_data, player_data, a2)
    end)

    RegisterServerEvent('qf_mdt/newcars/remove', function(val)
        local src = source
        MySQL.query('DELETE FROM owned_vehicles WHERE id = ?', {val})

        TriggerClientEvent('qf_mdt/newcars/endedaction', src)
    end)

    RegisterServerEvent('qf_mdt/newcars/add', function(user, data)
        local src = source
        MySQL.query('INSERT INTO owned_vehicles (owner, plate, vehicle, type, police_garage) VALUES (?, ?, LEFT(?, 2000), ?, 1)', { user.identifier, data.plate, json.encode(data.vehicle), 'car'})

        TriggerClientEvent('qf_mdt/newcars/endedaction', src)
    end)
end

if Config.Frameworks.VRP.enabled then
    RegisterNetEvent('qf_mdt/requestJobStatus', function()
        local src = source
        local xPlayer = VRP.framework.getUserId(src)

        if xPlayer and Config.Jobs.OnDuty[xPlayer.job.name] then
            TriggerClientEvent('qf_mdt/returnJobStatus', src, true)
        else
            TriggerClientEvent('qf_mdt/returnJobStatus', src, false)
        end
    end)

    RegisterNetEvent('qf_mdt/requestPlayerData', function()
        local src = source
        local xPlayer = VRP.framework.getUserId(src)

        TriggerClientEvent('qf_mdt/returnPlayerData', src, xPlayer)
    end)
end
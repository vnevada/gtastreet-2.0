SERVER = {
    Players = {},
    annoucements = {},
    officers = {},
    statusData = {
        pwc = "",
        pwcIdentifier = "",
        apwc = "",
        apwcIdentifier = "",
        cityStatus = Config.CityStatuses[1]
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

function sortPoliceList()
    local function sortByUserNumber(a, b)
        return tonumber(a.user_numer) > tonumber(b.user_numer)
    end
    
    local sortedOfficers = {}

    for k, v in pairs(SERVER.officers) do
        local xPlayer = FRAMEWORK.GetPlayerFromId(v.id)

        if xPlayer then
            if Player(v.id).state.factionCategory == 'police' then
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
            TriggerClientEvent('qf_mdt:updatePoliceList', v.id, sortedOfficers)
        end
    end
end

MySQL.ready(function()
    SERVER.annoucements = MySQL.query.await('SELECT title, content, annid FROM qf_mdt_annoucements ORDER BY time LIMIT 25')

    Citizen.Wait(5000)

    for _, xPlayer in pairs(FRAMEWORK.GetPlayers()) do
        if Config.Frameworks.ESX.enabled then
            if Player(xPlayer.source).state.factionCategory == 'police' then
                SERVER.officers[tostring(xPlayer.source)] = {
                    id = xPlayer.source,
                    status = _L("STATUS_AVAILABLE"),
                    firstname = FRAMEWORK.GetFirstName(xPlayer),
                    lastname = FRAMEWORK.GetLastName(xPlayer),
                    badge = Player(xPlayer.source).state.factionBadgeNum,
                    user_job = Player(xPlayer.source).state.factionCategory,
                    user_job_label = xPlayer.job.label,
                    user_grade = Player(xPlayer.source).state.factionRank,
                    user_numer = xPlayer.job.grade,
                    user_radio = EDITABLE.GetRadio(xPlayer.source),
                    hours = 0
                }
                TriggerEvent('qf_mdt:getHours', xPlayer.source)
            end
        elseif Config.Frameworks.QB.enabled then
            if Config.Jobs.OnDuty[xPlayer.PlayerData.job.name] then
                local player = FRAMEWORK.GetPlayerFromId(xPlayer.PlayerData.source)
                SERVER.officers[tostring(xPlayer.PlayerData.source)] = {
                    id = xPlayer.PlayerData.source,
                    status = _L("STATUS_AVAILABLE"),
                    firstname = FRAMEWORK.GetFirstName(xPlayer),
                    lastname = FRAMEWORK.GetLastName(xPlayer),
                    badge = EDITABLE.GetBadge(player),
                    user_job = xPlayer.PlayerData.job.name,
                    user_job_label = xPlayer.PlayerData.job.label,
                    user_grade = xPlayer.PlayerData.job.grade.name,
                    user_numer = xPlayer.PlayerData.job.grade.level,
                    user_radio = EDITABLE.GetRadio(xPlayer.source),
                    hours = 0
                }
                TriggerEvent('qf_mdt:getHours', xPlayer.PlayerData.source)
            end
        else
            print('[^2INFO] ^0[^5QF-MDT^0] encountered a problem at [^5GetPlayers^0], if you are using a [^5CUSTOM FRAMEWORK / STANDALONE^0] open a ticket on our discord server and wait for help with configuration!')
        end
    end
    sortPoliceList()
end)

RegisterNetEvent('qf_mdt:updateMyHours', function()
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if not SERVER.officers[tostring(xPlayer.source)] then return end

        local tohours = Player(src).state.RankTimePolice / 60
        local float = math.floor(tohours * 10) / 10

        SERVER.officers[tostring(xPlayer.source)].hours = float
        sortPoliceList()

        TriggerEvent('qf_mdt:saveHours', xPlayer.identifier, Player(src).state.RankTimePolice)
    end
end)

if Config.Frameworks.ESX.enabled then
    AddEventHandler('esx:playerLoaded', function(id, xPlayer)
        if Player(xPlayer.source).state.factionCategory == 'police' then
            SERVER.officers[tostring(xPlayer.source)] = {
                id = xPlayer.source,
                status = _L("STATUS_AVAILABLE"),
                firstname = FRAMEWORK.GetFirstName(xPlayer),
                lastname = FRAMEWORK.GetLastName(xPlayer),
                badge = Player(xPlayer.source).state.factionBadgeNum,
                user_job = Player(xPlayer.source).state.factionName,
                user_job_label = Player(xPlayer.source).state.factionTag,
                user_grade = Player(xPlayer.source).state.factionRank,
                user_numer = xPlayer.job.grade,
                user_radio = EDITABLE.GetRadio(xPlayer.source),
                hours = 0
            }
            TriggerEvent('qf_mdt:getHours', xPlayer.source)
            sortPoliceList()
        end
    end)
elseif Config.Frameworks.QB.enabled then
    AddEventHandler('QBCore:Server:PlayerLoaded', function(xPlayer)
        if Config.Jobs.OnDuty[xPlayer.PlayerData.job.name] then
            local player = FRAMEWORK.GetPlayerFromId(xPlayer.PlayerData.source)
            SERVER.officers[tostring(xPlayer.PlayerData.source)] = {
                id = xPlayer.PlayerData.source,
                status = _L("STATUS_AVAILABLE"),
                firstname = FRAMEWORK.GetFirstName(xPlayer),
                lastname = FRAMEWORK.GetLastName(xPlayer),
                badge = EDITABLE.GetBadge(xPlayer),
                user_job = xPlayer.PlayerData.job.name,
                user_job_label = xPlayer.PlayerData.job.label,
                user_grade = xPlayer.PlayerData.job.grade.name,
                user_numer = xPlayer.PlayerData.job.grade.level,
                user_radio = EDITABLE.GetRadio(xPlayer.source),
                hours = 0
            }
            TriggerEvent('qf_mdt:getHours', xPlayer.PlayerData.source)
            sortPoliceList()
        end
    end)
else
    print('[^2INFO] ^0[^5QF-MDT^0] encountered a problem at [^5Set framework events^0], if you are using a [^5CUSTOM FRAMEWORK / STANDALONE^0] open a ticket on our discord server and wait for help with configuration!')
    -- YOUR OWN FRAMEWORK EVENTS
end

RegisterNetEvent('qf_mdt:removePatrol', function(unit)
    local newUnit = unit + 1
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    local dispatchJob = 'alljob'
    if Config.Jobs.OneJob then
        dispatchJob = xPlayer.job.name
    end

    if SERVER.dispatchData[dispatchJob][newUnit] then
        table.remove(SERVER.dispatchData[dispatchJob], newUnit)

        Wait(100)

        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt:updateDispatch', v.id, SERVER.dispatchData[dispatchJob], dispatchJob)
            end
        end
    end
end)

AddEventHandler('esx:playerDropped', function(id)
    if SERVER.officers[tostring(id)] then
        local xPlayer = FRAMEWORK.GetPlayerFromId(id)

        if xPlayer then
            local dispatchJob = 'alljob'
            if Config.Jobs.OneJob then
                dispatchJob = xPlayer.job.name
            end

            if not SERVER.dispatchData[dispatchJob] then
                SERVER.dispatchData[dispatchJob] = {}
            end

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
            if SERVER.statusData.pwcIdentifier == xPlayer.getIdentifier() then
                SERVER.statusData.pwcIdentifier = ""
                SERVER.statusData.pwc = ""
              
                for k, v in pairs(SERVER.officers) do
                    if v.id then
                        TriggerClientEvent('qf_mdt:updatePWC', v.id, SERVER.statusData.pwc)
                    end
                end
            end
            if SERVER.statusData.apwcIdentifier == xPlayer.getIdentifier() then
                SERVER.statusData.apwcIdentifier = ""
                SERVER.statusData.apwc = ""

                for k, v in pairs(SERVER.officers) do
                    if v.id then
                        TriggerClientEvent('qf_mdt:updateAPWC', v.id, SERVER.statusData.apwc)
                    end
                end
            end
    
            SERVER.officers[tostring(id)] = nil
            sortPoliceList()
    
            if shouldUpdateDispatch then
                for k, v in pairs(SERVER.officers) do
                    if v.id then
                        TriggerClientEvent('qf_mdt:updateDispatch', v.id, SERVER.dispatchData[dispatchJob], dispatchJob)
                    end
                end
            end
    
            if shouldUpdateS4 then
                for k, v in pairs(SERVER.officers) do
                    if v.id then
                        TriggerClientEvent('qf_mdt:updateS4', v.id, SERVER.s4)
                    end
                end
            end
    
            TriggerEvent('qf_mdt:saveHours', xPlayer.getIdentifier(), Player(id).state.RankTimePolice)
        end
    end
end)


AddEventHandler('esx:setJob', function(id, newJob, oldJob)
    local xPlayer = FRAMEWORK.GetPlayerFromId(id)
    local shouldUpdateDispatch = false
    local shouldUpdateS4 = false

    local lastDispatchJob, newDispatchJob = 'alljob', 'alljob'
    if Config.Jobs.OneJob then
        lastDispatchJob = oldJob.name
        newDispatchJob = newJob.name
    end

    if not SERVER.dispatchData[lastDispatchJob] then
        SERVER.dispatchData[lastDispatchJob] = {}
    end

    if not SERVER.dispatchData[newDispatchJob] then
        SERVER.dispatchData[newDispatchJob] = {}
    end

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
        if SERVER.statusData.pwcIdentifier == xPlayer.getIdentifier() then
            SERVER.statusData.pwcIdentifier = ""
            SERVER.statusData.pwc = ""

            for k, v in pairs(SERVER.officers) do
                if v.id then
                    TriggerClientEvent('qf_mdt:updatePWC', v.id, SERVER.statusData.pwc)
                end
            end
        end
        if SERVER.statusData.apwcIdentifier == xPlayer.getIdentifier() then
            SERVER.statusData.apwcIdentifier = ""
            SERVER.statusData.apwc = ""

            for k, v in pairs(SERVER.officers) do
                if v.id then
                    TriggerClientEvent('qf_mdt:updateAPWC', v.id, SERVER.statusData.apwc)
                end
            end
        end
        SERVER.officers[tostring(id)] = nil
        sortPoliceList()
    end
    


    if shouldUpdateDispatch then
        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt:updateDispatch', v.id, SERVER.dispatchData[lastDispatchJob], lastDispatchJob)
            end
        end
    end
    
    if shouldUpdateS4 then
        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt:updateS4', v.id, SERVER.s4)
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

    if(Config.Jobs.OnDuty[newJob.name]) then
        if oldJob.name ~= newJob.name then
            TriggerClientEvent('qf_mdt:updateDispatch', xPlayer.source, SERVER.dispatchData[newDispatchJob], newDispatchJob, newDispatchJob)
        end

        Wait(1000)
        TriggerEvent('qf_mdt:getHours', xPlayer.source)

    end

    sortPoliceList()
end)

CALLBACK.RegisterServerCallback('qf_mdt:getDispatchData', function(source, cb)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    local dispatchJob = 'alljob'
    if Config.Jobs.OneJob then
        dispatchJob = xPlayer.job.name
    end

    if not SERVER.dispatchData[dispatchJob] then
        SERVER.dispatchData[dispatchJob] = {}
    end

    cb({
        statusData = SERVER.statusData,
        s4 = SERVER.s4,
        dispatchData = SERVER.dispatchData[dispatchJob],
    })
end)

local exportpwc, exportpwcsrc, exportpwcstatus = "-", 0, "-"

RegisterServerEvent('qf_mdt:setPWC', function(pwc)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if Player(source).state.factionCategory == 'police' then
            SERVER.statusData.pwc = pwc
    
            if (SERVER.statusData.apwcIdentifier == xPlayer.getIdentifier()) and pwc ~= "" then
                SERVER.statusData.apwcIdentifier = ""
                SERVER.statusData.apwc = ""
           
                for k, v in pairs(SERVER.officers) do
                    if v.id then
                        TriggerClientEvent('qf_mdt:updateAPWC', v.id, "")
                    end
                end
            end
    
            if pwc:len() > 0 then
                SERVER.statusData.pwcIdentifier = xPlayer.getIdentifier()
            else
                SERVER.statusData.pwcIdentifier = ""
            end
    
            exportpwc, exportpwcsrc = pwc, src

            if SERVER.officers[tostring(src)].status then
                exportpwcstatus = SERVER.officers[tostring(src)].status
            end

            
            for k, v in pairs(SERVER.officers) do
                if v.id then
                    TriggerClientEvent('qf_mdt:updatePWC', v.id, pwc)
                end
            end
    
            if Config.UseWebhooks then 
                SERVER.SendLog("setPWC", (Config.Webhooks["setPWC"].description):format(GetPlayerName(src)))
            end
        end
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

RegisterServerEvent('qf_mdt:setAPWC', function(apwc)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if Player(source).state.factionCategory == 'police' then
            SERVER.statusData.apwc = apwc
    
            if (SERVER.statusData.pwcIdentifier == xPlayer.getIdentifier()) and apwc ~= "" then
                SERVER.statusData.pwc = ""
                SERVER.statusData.pwcIdentifier = ""
                
                for k, v in pairs(SERVER.officers) do
                    if v.id then
                        TriggerClientEvent('qf_mdt:updatePWC', v.id, "")
                    end
                end
            end
            
            if apwc:len() > 0 then
                SERVER.statusData.apwcIdentifier = xPlayer.getIdentifier()
            else
                SERVER.statusData.apwcIdentifier = ""
            end
            
            exportapwc, exportapwcsrc = apwc, src

            if SERVER.officers[tostring(src)].status then
                exportapwcstatus = SERVER.officers[tostring(src)].status
            end

            for k, v in pairs(SERVER.officers) do
                if v.id then
                    TriggerClientEvent('qf_mdt:updateAPWC', v.id, apwc)
                end
            end
    
            if Config.UseWebhooks then 
                SERVER.SendLog("setAPWC", (Config.Webhooks["setAPWC"].description):format(GetPlayerName(src)))
            end
        end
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

RegisterServerEvent('qf_mdt:setStatus', function(status)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if Player(source).state.factionCategory == 'police' then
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
                        TriggerClientEvent('qf_mdt:updateS4', v.id, SERVER.s4)
                    end
                end
            end
    
            if Config.UseWebhooks then 
                SERVER.SendLog("setStatus", (Config.Webhooks["setStatus"].description):format(GetPlayerName(src), status))
            end
        end
    end
end)

RegisterServerEvent('qf_mdt:editPatrol', function(index, unit, vehicle)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if not Player(source).state.factionCategory == 'police' then
            return
        end

        local dispatchJob = 'alljob'
        if Config.Jobs.OneJob then
            dispatchJob = xPlayer.job.name
        end
    
        if not SERVER.dispatchData[dispatchJob][index] then
            return
        end
    
        SERVER.dispatchData[dispatchJob][index].unit = unit
        SERVER.dispatchData[dispatchJob][index].vehicle = vehicle

        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt:updateDispatch', v.id, SERVER.dispatchData[dispatchJob], dispatchJob)
            end
        end
    
        if Config.UseWebhooks then 
            SERVER.SendLog("editPatrol", (Config.Webhooks["editPatrol"].description):format(GetPlayerName(src)))
        end
    end
end)

RegisterServerEvent('qf_mdt:createPatrol', function(unit, vehicle)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if not Player(source).state.factionCategory == 'police' then
            return
        end

        local dispatchJob = 'alljob'
        if Config.Jobs.OneJob then
            dispatchJob = xPlayer.job.name
        end
    
        if not SERVER.dispatchData[dispatchJob] then
            SERVER.dispatchData[dispatchJob] = {}
        end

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
                TriggerClientEvent('qf_mdt:updateDispatch', v.id, SERVER.dispatchData[dispatchJob], dispatchJob)
            end
        end
    
        if Config.UseWebhooks then
            SERVER.SendLog("createPatrol", (Config.Webhooks["createPatrol"].description):format(GetPlayerName(src)))
        end
    end
end)

RegisterServerEvent('qf_mdt:joinPatrol', function(index)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if not Player(source).state.factionCategory == 'police' then
            return
        end

        local dispatchJob = 'alljob'
        if Config.Jobs.OneJob then
            dispatchJob = xPlayer.job.name
        end
    
        if not SERVER.dispatchData[dispatchJob][index] then
            return
        end
    
        local alreadyIn = false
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
                    TriggerClientEvent('qf_mdt:updateDispatch', v.id, SERVER.dispatchData[dispatchJob], dispatchJob)
                end
            end
    
            if Config.UseWebhooks then 
                SERVER.SendLog("joinPatrol", (Config.Webhooks["joinPatrol"].description):format(GetPlayerName(src)))
            end
        end
    end
end)

RegisterServerEvent('qf_mdt:quitPatrol', function(index)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if not Player(source).state.factionCategory == 'police' then
            return
        end
    
        local dispatchJob = 'alljob'
        if Config.Jobs.OneJob then
            dispatchJob = xPlayer.job.name
        end

        if not SERVER.dispatchData[dispatchJob][index] then
            return
        end
    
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
                TriggerClientEvent('qf_mdt:updateDispatch', v.id, SERVER.dispatchData[dispatchJob], dispatchJob)
            end
        end
    
        if Config.UseWebhooks then
            SERVER.SendLog("quitPatrol", (Config.Webhooks["quitPatrol"].description):format(GetPlayerName(src)))
        end
    end
end)

RegisterServerEvent('qf_mdt:clearDispatch', function()
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if Player(source).state.factionCategory == 'police' then
            local dispatchJob = 'alljob'
            if Config.Jobs.OneJob then
                dispatchJob = xPlayer.job.name
            end

            SERVER.dispatchData[dispatchJob] = {}

            for k, v in pairs(SERVER.officers) do
                if v.id then
                    TriggerClientEvent('qf_mdt:updateDispatch', v.id, SERVER.dispatchData[dispatchJob], dispatchJob)
                end
            end
    
            if Config.UseWebhooks then
                SERVER.SendLog("clearDispatch", (Config.Webhooks["clearDispatch"].description):format(GetPlayerName(src)))
            end
        end
    end
end)

RegisterServerEvent('qf_mdt:changePatrolStatus', function(index, status)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if not Player(source).state.factionCategory == 'police' then
            return
        end

        local dispatchJob = 'alljob'
        if Config.Jobs.OneJob then
            dispatchJob = xPlayer.job.name
        end

        if not SERVER.dispatchData[dispatchJob][index] then
            return
        end

        SERVER.dispatchData[dispatchJob][index].status = status

        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt:updateDispatch', v.id, SERVER.dispatchData[dispatchJob], dispatchJob)
            end
        end

        if Config.UseWebhooks then 
            SERVER.SendLog("changePatrolStatus", (Config.Webhooks["changePatrolStatus"].description):format(GetPlayerName(src), status))
        end
    end
end)

RegisterNetEvent('qf_mdt:removeAnn', function(index)
    local src = source

    MySQL.query('DELETE FROM qf_mdt_annoucements WHERE annid = ?', {index})
    
    Wait(200)

    local announs = MySQL.query.await('SELECT title, content, annid FROM qf_mdt_annoucements ORDER BY time LIMIT 25')
    SERVER.annoucements = announs

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt:updateAnnoucements', v.id, announs)
        end
    end

    if Config.UseWebhooks then 
        SERVER.SendLog("removeAnn", (Config.Webhooks["removeAnn"].description):format(GetPlayerName(src)))
    end
end)

-- ! ZAKŁADKI
RegisterServerEvent('qf_mdt:setSv', function(zt, sv)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if Player(source).state.factionCategory == 'police' then
            SERVER[zt].statusData.sv = sv

            if sv:len() > 0 then
                SERVER[zt].statusData.svIdentifier = xPlayer.getIdentifier()
            else
                SERVER[zt].statusData.svIdentifier = ""
                SERVER[zt].statusData.sv = ""
            end

            for k, v in pairs(SERVER.officers) do
                if v.id then
                    TriggerClientEvent('qf_mdt:updateZakladkaSV', v.id, zt, sv)
                end
            end

            if SERVER.napadowa1.statusData.svIdentifier == xPlayer.getIdentifier() and zt ~= 'napadowa1' then
                SERVER.napadowa1.statusData.svIdentifier = ""
                SERVER.napadowa1.statusData.sv = ""

                for k, v in pairs(SERVER.officers) do
                    if v.id then
                        TriggerClientEvent('qf_mdt:updateZakladkaSV', v.id, 'napadowa1', '')
                    end
                end
            elseif SERVER.napadowa2.statusData.svIdentifier == xPlayer.getIdentifier() and zt ~= 'napadowa2' then
                SERVER.napadowa2.statusData.svIdentifier = ""
                SERVER.napadowa2.statusData.sv = ""

                for k, v in pairs(SERVER.officers) do
                    if v.id then
                        TriggerClientEvent('qf_mdt:updateZakladkaSV', v.id, 'napadowa2', '')
                    end
                end
            elseif SERVER.napadowa3.statusData.svIdentifier == xPlayer.getIdentifier() and zt ~= 'napadowa3' then
                SERVER.napadowa3.statusData.svIdentifier = ""
                SERVER.napadowa3.statusData.sv = ""

                for k, v in pairs(SERVER.officers) do
                    if v.id then
                        TriggerClientEvent('qf_mdt:updateZakladkaSV', v.id, 'napadowa3', '')
                    end
                end
            elseif SERVER.konwojowa.statusData.svIdentifier == xPlayer.getIdentifier() and zt ~= 'konwojowa' then
                SERVER.konwojowa.statusData.svIdentifier = ""
                SERVER.konwojowa.statusData.sv = ""

                for k, v in pairs(SERVER.officers) do
                    if v.id then
                        TriggerClientEvent('qf_mdt:updateZakladkaSV', v.id, 'konwojowa', '')
                    end
                end
            end  
        end
    end
end)

RegisterServerEvent('qf_mdt:setNEGO', function(zt, nego)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if Player(source).state.factionCategory == 'police' then
            SERVER[zt].statusData.nego = nego
            
            if nego:len() > 0 then
                SERVER[zt].statusData.negoIdentifier = xPlayer.getIdentifier()
            else
                SERVER[zt].statusData.negoIdentifier = ""
                SERVER[zt].statusData.nego = ""
            end
    
            for k, v in pairs(SERVER.officers) do
                if v.id then
                    TriggerClientEvent('qf_mdt:updateZakladkaNEGO', v.id, zt, nego)
                end
            end
    
            if SERVER.napadowa1.statusData.negoIdentifier == xPlayer.getIdentifier() and zt ~= 'napadowa1' then
                SERVER.napadowa1.statusData.negoIdentifier = ""
                SERVER.napadowa1.statusData.nego = ""

                for k, v in pairs(SERVER.officers) do
                    if v.id then
                        TriggerClientEvent('qf_mdt:updateZakladkaNEGO', v.id, 'napadowa1', '')
                    end
                end
            elseif SERVER.napadowa2.statusData.negoIdentifier == xPlayer.getIdentifier() and zt ~= 'napadowa2' then
                SERVER.napadowa2.statusData.negoIdentifier = ""
                SERVER.napadowa2.statusData.nego = ""

                for k, v in pairs(SERVER.officers) do
                    if v.id then
                        TriggerClientEvent('qf_mdt:updateZakladkaNEGO', v.id, 'napadowa2', '')
                    end
                end
            elseif SERVER.napadowa3.statusData.negoIdentifier == xPlayer.getIdentifier() and zt ~= 'napadowa3' then
                SERVER.napadowa3.statusData.negoIdentifier = ""
                SERVER.napadowa3.statusData.nego = ""

                     for k, v in pairs(SERVER.officers) do
                    if v.id then
                        TriggerClientEvent('qf_mdt:updateZakladkaNEGO', v.id, 'napadowa3', '')
                    end
                end
            end
        end
    end
end)

RegisterServerEvent('qf_mdt:clearNapadowa', function(zt)
    SERVER[zt].unity = {}

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt:updateNapadowa', v.id, zt, SERVER[zt].unity)
        end
    end
end)

RegisterServerEvent('qf_mdt:removeUnit', function(zt, index)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if not Player(source).state.factionCategory == 'police' then
            return
        end
    
        if not SERVER[zt].unity[index] then
            return
        end

        for i=1, #SERVER[zt].unity[index].officers, 1 do
            table.remove(SERVER[zt].unity[index].officers, i)
        end

        table.remove(SERVER[zt].unity, index)

        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt:updateNapadowa', v.id, zt, SERVER[zt].unity)
            end
        end
    end
end)

RegisterServerEvent('qf_mdt:createUnit', function(zt, unit, vehicle, officers, uPatrol, status)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if not Player(source).state.factionCategory == 'police' then
            return
        end
    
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
                TriggerClientEvent('qf_mdt:updateNapadowa', v.id, zt, SERVER[zt].unity)
            end
        end
    end
end)

RegisterServerEvent('qf_mdt:editUnit', function(zt, index, unit, vehicle, officers, uPatrol, status)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    
    if xPlayer then
        if not Player(source).state.factionCategory == 'police' then
            return
        end
    
        if not SERVER[zt].unity[index] then
            return
        end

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
                TriggerClientEvent('qf_mdt:updateNapadowa', v.id, zt, SERVER[zt].unity)
            end
        end
    end
end)

RegisterServerEvent('qf_mdt:updateZadania', function(zt, text)
    SERVER[zt].statusData.zadania = text
    
    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt:updateZadania', v.id, zt, text)
        end
    end
end)

RegisterServerEvent('qf_mdt:updateNotatki', function(zt, text)
    SERVER[zt].statusData.notatki = text
    
    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt:updateNotatki', v.id, zt, text)
        end
    end
end)

RegisterServerEvent('qf_mdt:updatePlace', function(zt, text)
    SERVER[zt].statusData.miejsce = text
    
    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt:updatePlace', v.id, zt, text)
        end
    end
end)

RegisterServerEvent('qf_mdt:setPrzydzial', function()
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if Player(source).state.factionCategory == 'police' then
            if #SERVER.konwojowa.statusData.swat > 0 then
                for i = 1, #SERVER.konwojowa.statusData.swat, 1 do
                    if SERVER.konwojowa.statusData.swat[i].id ~= src then
                        table.insert(SERVER.konwojowa.statusData.swat, {
                            id = src,
                            name = EDITABLE.GetBadge(xPlayer).. ' ' .. FRAMEWORK.GetFirstName(xPlayer) .. ' ' .. FRAMEWORK.GetLastName(xPlayer)
                        })
                        
                        for k, v in pairs(SERVER.officers) do
                            if v.id then
                                TriggerClientEvent('qf_mdt:updatePrzydzial', v.id, SERVER.konwojowa.statusData.swat)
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
                        TriggerClientEvent('qf_mdt:updatePrzydzial', v.id, SERVER.konwojowa.statusData.swat)
                    end
                end
            end
        end
    end
end)

RegisterServerEvent('qf_mdt:removePrzydzial', function(id)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if Player(source).state.factionCategory == 'police' then
            if #SERVER.konwojowa.statusData.swat > 0 then
                for i = 1, #SERVER.konwojowa.statusData.swat, 1 do
                    if SERVER.konwojowa.statusData.swat[i].id ~= id then
                        table.remove(SERVER.konwojowa.statusData.swat, i)
                        for k, v in pairs(SERVER.officers) do
                            if v.id then
                                TriggerClientEvent('qf_mdt:updatePrzydzial', v.id, SERVER.konwojowa.statusData.swat)
                            end
                        end
                    end
                end
            end
        end
    end
end)

RegisterServerEvent('qf_mdt:updateZatrzymani', function(text)
    SERVER.konwojowa.statusData.zatrzymani = text

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt:updateZatrzymani', v.id, text)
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

    TriggerClientEvent('qf_mdt:getVehicleModel', pSource, modelID)

    while not gettedModel do
        Wait(0)
    end

    return mmmModel
end

RegisterServerEvent('qf_mdt:backVehicleModel', function(model)
    mmmModel = model
    gettedModel = true
    inProgress = false
end)

SERVER.updateLastNotes = function (src)
    SERVER.lastNotes = {
        vehicles = {},
        citizen = {}
    }

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt:updateLastNotes', v.id, SERVER.lastNotes)
        end
    end

    local getLastCitizenNotes = MySQL.query.await('SELECT * FROM qf_mdt_citizen_notes ORDER BY date DESC LIMIT 5')
    local getLastVehicleNotes = MySQL.query.await('SELECT * FROM qf_mdt_vehicle_notes ORDER BY date DESC LIMIT 5')

    for k, v in pairs(getLastCitizenNotes) do
        if Config.Frameworks.ESX.enabled then
            local name = MySQL.scalar.await('SELECT CONCAT(firstname, " ", lastname) FROM users WHERE identifier = ?', {v.identifier})

            table.insert(SERVER.lastNotes.citizen, {
                name = name or "",
                date = v.date,
                reason = v.reason,
                officer = v.officer
            })
        elseif Config.Frameworks.QB.enabled then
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
            print('[^2INFO] ^0[^5QF-MDT^0] encountered a problem at [^5updateLastNotes^0], if you are using a [^5CUSTOM FRAMEWORK / STANDALONE^0] open a ticket on our discord server and wait for help with configuration!')
            -- SCRIPT BY OWN
        end
    end

    for k, v in pairs(getLastVehicleNotes) do
        if Config.Frameworks.ESX.enabled then
            local vehicles = MySQL.query.await('SELECT * FROM vehicle_core WHERE plate = ?', {v.plate})
            
            if next(vehicles) then
                local owner = MySQL.query.await('SELECT firstname, lastname FROM users WHERE id = ?', {vehicles[1].identifier})
    
                local modelAuta = vehicles[1].name
                local newModel = vehicles[1].name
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
        elseif Config.Frameworks.QB.enabled then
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
            print('[^2INFO] ^0[^5QF-MDT^0] encountered a problem at [^5updateLastNotes^0], if you are using a [^5CUSTOM FRAMEWORK / STANDALONE^0] open a ticket on our discord server and wait for help with configuration!')
        end
    end

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt:updateLastNotes', v.id, SERVER.lastNotes)
        end
    end
end

RegisterServerEvent('qf_mdt:addAnnoucement', function(title, content)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if Player(src).state.factionCategory == 'police' then
            MySQL.query('SELECT annid FROM qf_mdt_annoucements ORDER BY id DESC LIMIT 1', function(lastIndex)
                local lI = 1
                if #lastIndex > 0 then
                    lI = lastIndex[1].annid + 1
                end
        
                MySQL.insert('INSERT INTO qf_mdt_annoucements (title, content, time, annid) VALUES (LEFT(?, 500), LEFT(?, 1000), ?, ?)', {title, content, os.time(), lI})
            end)
        
            Wait(500)
            
            local announs = MySQL.query.await('SELECT title, content, annid FROM qf_mdt_annoucements ORDER BY time LIMIT 25')
            SERVER.annoucements = announs

            for k, v in pairs(SERVER.officers) do
                if v.id then
                    TriggerClientEvent('qf_mdt:updateAnnoucements', v.id, announs)
                end
            end
        
            if Config.UseWebhooks then 
                SERVER.SendLog("addAnn", (Config.Webhooks["addAnn"].description):format(GetPlayerName(src)))
            end
        end
    end
end)

RegisterServerEvent('qf_mdt:kickFromDuty', function(player)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    local tPlayer = FRAMEWORK.GetPlayerFromId(player)

    if xPlayer then 
        if Player(src).state.factionCategory == 'police' then
            if tPlayer then
                if Config.Jobs.KickDuty.Grade.set_grade then
                    tPlayer.setJob(Config.Jobs.KickDuty.name, Config.Jobs.KickDuty.Grade.grade)
                elseif Config.Jobs.KickDuty.Grade.same_grade then
                    tPlayer.setJob(Config.Jobs.KickDuty.name, tPlayer.job.grade)
                end

                tPlayer.showNotification(_L('KICK_DUTY_PLAYER', FRAMEWORK.GetFirstName(tPlayer), FRAMEWORK.GetLastName(tPlayer)))
                xPlayer.showNotification(_L('KICK_DUTY', FRAMEWORK.GetFirstName(tPlayer), FRAMEWORK.GetLastName(tPlayer)))

                sortPoliceList()

                if Config.UseWebhooks then 
                    SERVER.SendLog("kickFromDuty", (Config.Webhooks["kickFromDuty"].description):format(GetPlayerName(src), FRAMEWORK.GetFirstName(tPlayer), FRAMEWORK.GetLastName(tPlayer)))
                end

                TriggerClientEvent('qf_mdt:closeMdt', tPlayer.source)
            else
                xPlayer.showNotification(_L('CANT_FIND_DUTY'))
                SERVER.officers[tostring(player)] = nil
                sortPoliceList()
            end
        end
    end
end)

RegisterServerEvent('qf-mdt:addHouseNote', function(data)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if Player(src).state.factionCategory == 'police' then
            
            if #data.note >= 250 then
                xPlayer.showNotification(_L('MAX_MARKS'))
                return
            end

            if data then
                MySQL.query('INSERT INTO qf_mdt_housenotes (house_name, date, note, officer) VALUES (?, ?, ?, ?)', {
                    data.identifier,
                    os.time(),
                    data.note,
                    FRAMEWORK.GetFirstName(xPlayer) .. " " .. FRAMEWORK.GetLastName(xPlayer)
                })
        
                if Config.UseWebhooks then 
                    SERVER.SendLog("addHouseNote", (Config.Webhooks["addHouseNote"].description):format(GetPlayerName(src)))
                end
            end
        end
    end
end)

RegisterServerEvent('qf-mdt:removeHouseNote', function(data)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if Player(src).state.factionCategory == 'police' then
            if data then
                MySQL.update('DELETE FROM qf_mdt_housenotes WHERE id = ? AND house_name = ?', {data.id, data.identifier})
        
                if Config.UseWebhooks then 
                    SERVER.SendLog("removeHouseNote", (Config.Webhooks["removeHouseNote"].description):format(GetPlayerName(src)))
                end
            end
        end
    end
end)

RegisterServerEvent('qf-mdt:warrantSearching', function(value)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if Player(src).state.factionCategory == 'police' then
            if value then
                local results = MySQL.query.await('SELECT * FROM qf_mdt_warrants WHERE LOWER(title) LIKE "%' .. value:lower() .. '%" LIMIT 30')
                TriggerClientEvent('qf-mdt:updateWarrants', src, results)
            end
        end
    end
end)

RegisterServerEvent('qf-mdt:warrants', function()
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if Player(source).state.factionCategory == 'police' then
            local results = MySQL.query.await('SELECT * FROM qf_mdt_warrants')

            TriggerClientEvent('qf-mdt:updateWarrants', src, results)
        end
    end
end)

RegisterServerEvent('qf-mdt:saveWarrant', function(data)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if Player(source).state.factionCategory == 'police' then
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
        
            TriggerEvent('qf-mdt:warrants')
        end
    end
end)

RegisterServerEvent('qf_mdt:searchEvidences', function(value)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if Player(source).state.factionCategory == 'police' then
            if value then
                TriggerClientEvent('qf_mdt:searchEvidencesResult', src, value)
            end
        end
    end
end)

RegisterServerEvent('qf_mdt:evidences', function(value)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if Player(source).state.factionCategory == 'police' then
            local results = MySQL.query.await('SELECT * FROM qf_mdt_evidences')

            TriggerClientEvent('qf_mdt:searchEvidencesResult', src, results)
        end
    end
end)

RegisterServerEvent('qf-mdt:saveEvidence', function(data)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if Player(source).state.factionCategory == 'police' then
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
        
            TriggerEvent('qf_mdt:evidences')
        
            if Config.UseWebhooks then 
                SERVER.SendLog("saveEvidence", (Config.Webhooks["saveEvidence"].description):format(GetPlayerName(src), title))
            end
        end
    end
end)

RegisterServerEvent('qf-mdt:saveSettings', function(data)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    
    if xPlayer then
        if Player(source).state.factionCategory == 'police' then
            local has_profile = MySQL.query.await('SELECT language FROM qf_mdt_profiles WHERE identifier = ?', {xPlayer.identifier})

            if #has_profile > 0 then
                if not data.choosedLanguage then
                    data.choosedLanguage = has_profile.language
                end

                if data.type == 'reset' then
                    data.choosedLanguage = Config.Language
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
                    data.choosedLanguage = Config.Language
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
        end
    end
end)

RegisterServerEvent('qf_mdt:getSettings', function()
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    
    if xPlayer then
        if Player(source).state.factionCategory == 'police' then
            local results = MySQL.single.await('SELECT * FROM qf_mdt_profiles WHERE identifier = ?', {xPlayer.identifier})

            if results then
                TriggerClientEvent('qf_mdt:updateSettings', src, results)
            end
        end
    end
end)

CALLBACK.RegisterServerCallback('qf_mdt:currentWarrant', function(source, cb, value)
    local result = MySQL.single.await('SELECT * FROM qf_mdt_warrants WHERE id = ?', {value})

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

CALLBACK.RegisterServerCallback('qf_mdt:currentEvidence', function(source, cb, value)
    local result = MySQL.single.await('SELECT * FROM qf_mdt_evidences WHERE id = ?', {value})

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

RegisterServerEvent('qf_mdt:deleteVehicleNote', function(data)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    
    if xPlayer then
        if Player(source).state.factionCategory == 'police' then
            MySQL.update('DELETE FROM qf_mdt_vehicle_notes WHERE id = ? AND plate = ?', {data.id, data.plate})
            SERVER.updateLastNotes(src)
        
            if Config.UseWebhooks then 
                SERVER.SendLog("deleteVehicleNote", (Config.Webhooks["deleteVehicleNote"].description):format(GetPlayerName(src), data.plate:upper()))
            end
        end
    end
end)

RegisterServerEvent('qf_mdt:deleteCitizenNote', function(data)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    
    if xPlayer then
        if Player(source).state.factionCategory == 'police' then
            MySQL.update('DELETE FROM qf_mdt_citizen_notes WHERE id = ? AND identifier = ?', {data.id, data.identifier})
            SERVER.updateLastNotes(src)
        
            if Config.UseWebhooks then 
                SERVER.SendLog("deleteCitizenNote", (Config.Webhooks["deleteCitizenNote"].description):format(GetPlayerName(src)))
            end
        end
    end
end)

AddEventHandler('qf_mdt:updateCityStatus', function(stat)
    SERVER.statusData.cityStatus = stat

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt:cityStatus', v.id, SERVER.statusData.cityStatus)
        end
    end
end)

RegisterServerEvent('qf_mdt:addNote', function(title, content)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if Player(source).state.factionCategory == 'police' then
            MySQL.query('SELECT annid FROM qf_mdt_notes ORDER BY id DESC LIMIT 1', function(lastIndex)
                local lI = 1
                if #lastIndex > 0 then
                    lI = lastIndex[1].annid + 1
                end
                    
                MySQL.insert('INSERT INTO qf_mdt_notes (identifier, title, content, time, annid) VALUES (LEFT(?, 100), LEFT(?, 500), LEFT(?, 1000), ?, ?)', {xPlayer.getIdentifier(), title, content, os.time(), lI})
            end)
        
            Wait(500)
        
            local notes = MySQL.query.await('SELECT title, content, annid FROM qf_mdt_notes WHERE identifier = ? ORDER BY time', {xPlayer.getIdentifier()})
            TriggerClientEvent('qf_mdt:updatePersonalNotes', src, notes)
            
            if Config.UseWebhooks then 
                SERVER.SendLog("addNote", (Config.Webhooks["addNote"].description):format(GetPlayerName(src)))
            end
        end
    end
end)

RegisterServerEvent('qf_mdt:deleteNote', function(data)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if Player(source).state.factionCategory == 'police' then
            MySQL.update('DELETE FROM qf_mdt_notes WHERE annid = ? AND identifier = ?', {data, xPlayer.getIdentifier()})

            Wait(500)
        
            local notes = MySQL.query.await('SELECT title, content, annid FROM qf_mdt_notes WHERE identifier = ? ORDER BY time', {xPlayer.getIdentifier()})
            TriggerClientEvent('qf_mdt:updatePersonalNotes', src, notes)
        
            if Config.UseWebhooks then 
                SERVER.SendLog("deleteNote", (Config.Webhooks["deleteNote"].description):format(GetPlayerName(src)))
            end
        end
    end
end)

CALLBACK.RegisterServerCallback('qf_mdt:getMDTData', function(src, cb)
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    local data = {}

    if xPlayer then
        if Player(src).state.factionCategory == 'police' then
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
    
                local notes = MySQL.query.await('SELECT title, content, annid FROM qf_mdt_notes', {xPlayer.getIdentifier()})
    
                SERVER.updateLastNotes(src)
                cb(data, notes, SERVER.annoucements, SERVER.officers)
            elseif Config.Frameworks.QB.enabled then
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
    
                local notes = MySQL.query.await('SELECT title, content, annid FROM qf_mdt_notes WHERE identifier = ? ORDER BY time', {xPlayer.getIdentifier()})
    
                SERVER.updateLastNotes(src)
                cb(data, notes, SERVER.annoucements, SERVER.officers)
            end
        end
    end
end)

CALLBACK.RegisterServerCallback('qf_mdt:getCitizenIdentifier', function(source, cb, target)
    local zPlayer = FRAMEWORK.GetPlayerFromId(target)

    SQL.GetCitizenByIdentifier(zPlayer.identifier, function(results)
        cb(results)
    end)
end)

CALLBACK.RegisterServerCallback('qf_mdt:searchCitizen', function(source, cb, value)
    SQL.SearchCitizen(value:lower(), function(results)
        cb(results)
    end)
end)

CALLBACK.RegisterServerCallback('qf_mdt:searchVehicle', function(source, cb, value)
    if Config.Frameworks.ESX.enabled then
        MySQL.query('SELECT users.id, vehicle_core.plate, vehicle_core.name, CONCAT(users.firstname, " ", users.lastname) as owner FROM vehicle_core INNER JOIN users ON users.id = vehicle_core.identifier WHERE vehicle_core.plate = ?', {value:upper()}, function(results)
            for i=1, #results, 1 do
                local x = results[i].name
                results[i].model = SERVER.getVehicleModel(source, x)
            end
            cb(results)
        end)
    elseif Config.Frameworks.QB.enabled then
        MySQL.query('SELECT players.citizenid, player_vehicles.plate, player_vehicles.vehicle, player_vehicles.hash, CONCAT(JSON_UNQUOTE(JSON_EXTRACT(charinfo, "$.firstname")), " ", JSON_UNQUOTE(JSON_EXTRACT(charinfo, "$.lastname"))) as owner FROM player_vehicles INNER JOIN players ON players.citizenid = player_vehicles.citizenid WHERE player_vehicles.plate = ?', {value:upper()}, function(results)
            for i=1, #results, 1 do
                local x = json.decode(results[i].hash)
                results[i].model = SERVER.getVehicleModel(source, x)
            end
            cb(results)
        end)
    else
        print('[^2INFO] ^0[^5QF-MDT^0] encountered a problem at [^5searchVehicle^0], if you are using a [^5CUSTOM FRAMEWORK / STANDALONE^0] open a ticket on our discord server and wait for help with configuration!')
    end
end)

SERVER.SendLog = function (logname, message)
	local embeds = {
		{
            ["avatar_url"] = "https://cdn.discordapp.com/attachments/1028038548521230368/1210688138033365092/qf_test.png?ex=65f4b2b1&is=65e23db1&hm=d9d5293ce8d7511d50d9331113f7ff990a53506ed68646a13f0e3105716a6f75&",
            ["username"] = "[QF] MDT",
			["author"] = {
				["name"] = "[QF] MDT",
				["url"] = "https://qfdevelopers.tebex.io",
				["icon_url"] = "https://cdn.discordapp.com/attachments/1028038548521230368/1210688138033365092/qf_test.png?ex=65f4b2b1&is=65e23db1&hm=d9d5293ce8d7511d50d9331113f7ff990a53506ed68646a13f0e3105716a6f75&",
			},
			["color"] = Config.Webhooks[logname].color,
			["title"] = Config.Webhooks[logname].title,
			["description"] = message,
			["type"]="rich",
			['thumbnail'] =  {
				['url'] = 'https://cdn.discordapp.com/attachments/1028038548521230368/1210688138033365092/qf_test.png?ex=65f4b2b1&is=65e23db1&hm=d9d5293ce8d7511d50d9331113f7ff990a53506ed68646a13f0e3105716a6f75&', 
			},
			["footer"] =  {
				["text"] = "[QF] MDT ["..os.date("%Y/%m/%d %X")..']',
				['url'] = 'https://cdn.discordapp.com/attachments/1028038548521230368/1210688138033365092/qf_test.png?ex=65f4b2b1&is=65e23db1&hm=d9d5293ce8d7511d50d9331113f7ff990a53506ed68646a13f0e3105716a6f75&'
			},
		}
	}

	if message == nil or message == '' then return false end

	PerformHttpRequest(Config.Webhooks[logname].webhook, function(err, text, headers) end, 'POST', json.encode({ username = '[QF] MDT', avatar_url = 'https://cdn.discordapp.com/attachments/1028038548521230368/1210688138033365092/qf_test.png?ex=65f4b2b1&is=65e23db1&hm=d9d5293ce8d7511d50d9331113f7ff990a53506ed68646a13f0e3105716a6f75&', embeds = embeds}), { ['Content-Type'] = 'application/json' })
end

RegisterNetEvent('qf_mdt:addDNS', function(data, notif)
    SERVER.DispatchAlerts[notif] = {
        data = data,
        alert_number = notif,
        reactions = {}
    }
end)

RegisterNetEvent('qf_mdt:DNaddReaction', function(notif)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)
    local found = false

    if xPlayer then
        if Player(source).state.factionCategory == 'police' then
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
                    TriggerClientEvent('qf_mdt:DNaddreactionC', v.id, EDITABLE.GetBadge(xPlayer), notif, SERVER.DispatchAlerts[notif].data.response)
                end
            end
        end
    end
end)

RegisterNetEvent('qf_mdt:changeSearchedPlayer', function(searched, identifier)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if Player(source).state.factionCategory == 'police' then
            if Config.Frameworks.ESX.enabled then
                MySQL.query('UPDATE users SET mdt_searched = ? WHERE identifier = ?', {searched, identifier})
            elseif Config.Frameworks.QB.enabled then
                MySQL.query('UPDATE players SET mdt_searched = ? WHERE citizenid = ?', {searched, identifier})
            else
                print('[^2INFO] ^0[^5QF-MDT^0] encountered a problem at [^5changeSearchedPlayer^0], if you are using a [^5CUSTOM FRAMEWORK / STANDALONE^0] open a ticket on our discord server and wait for help with configuration!')
            end
        end
    end
end)

RegisterNetEvent('qf_mdt:setAvatarPicture', function(picture, identifier)
    local src = source
    local xPlayer = FRAMEWORK.GetPlayerFromId(src)

    if xPlayer then
        if Player(source).state.factionCategory == 'police' then
            if Config.Frameworks.ESX.enabled then
                MySQL.query('UPDATE users SET mdt_picture = ? WHERE identifier = ?', {picture, identifier})
            elseif Config.Frameworks.QB.enabled then
                MySQL.query('UPDATE players SET mdt_picture = ? WHERE citizenid = ?', {picture, identifier})
            else
                print('[^2INFO] ^0[^5QF-MDT^0] encountered a problem at [^5setAvatarPicture^0], if you are using a [^5CUSTOM FRAMEWORK / STANDALONE^0] open a ticket on our discord server and wait for help with configuration!')
            end
        end
    end
end)

RegisterNetEvent('qf_mdt:removeWarrant', function(warrant)
    local d = tonumber(warrant)
    MySQL.query('DELETE FROM qf_mdt_warrants WHERE id = ?', {d})
end)

RegisterNetEvent('qf_mdt:removeEvidence', function(evidence)
    local d = tonumber(evidence)
    MySQL.query('DELETE FROM qf_mdt_evidences WHERE id = ?', {d})
end)

RegisterServerEvent('qf_mdt:addDispatchAlertSV', function(gps, title, subtitle, code, color, response, spriteid, blipcolourJob, blipcolourOther)
    if #(gps - GetEntityCoords(GetPlayerPed(source))) > 5 then return end

    for k, v in pairs(SERVER.officers) do
        if v.id then
            TriggerClientEvent('qf_mdt:addDispatchAlert', v.id, gps, title, subtitle, code, color, response, spriteid, blipcolourJob, blipcolourOther)
        end
    end
end)

AddEventHandler('rcore_dispatch:server:sendAlert', function (data)
    if not Config.Dispatch.rcore_dispatch then return end

    if data then
        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt:addDispatchAlert', v.id, data.callLocation, 'New alert!', data.text, data.callCode.code, 'rgb(33, 113, 252)', '10', data.blip.sprite or 1, data.blip.colour, data.blip.colour)
            end
        end
    end
end)

AddEventHandler('ps-dispatch:server:notify', function (dispatchData)
    if not Config.Dispatch.ps_dispatch then return end
    
    if dispatchData then
        for k, v in pairs(SERVER.officers) do
            if v.id then
                TriggerClientEvent('qf_mdt:addDispatchAlert', v.id, dispatchData.coords, 'New alert!', dispatchData.message, dispatchData.code, 'rgb(33, 113, 252)', '10', 1, 1, 1)
            end
        end
    end
end)
wFramework = nil
wRsc = nil
wCui = nil

if Config.Framework.Framework == "esx" then
    if Config.Framework.NewCore then
        wFramework = exports[Config.Framework.ResourceName]:getSharedObject()
    else
        while wFramework == nil do
            TriggerEvent(Config.Framework.SharedEvent, function(obj) wFramework = obj end)
            Wait(10)
        end
    end
    
    wRsc = wFramework.RegisterServerCallback
    wCui = wFramework.RegisterUsableItem
elseif Config.Framework.Framework == "qbcore" then
    wFramework = exports[Config.Framework.ResourceName]:GetCoreObject()
    wRsc = wFramework.Functions.CreateCallback
end

local JobDetails, players = {}, {}
local DroppedBloods, DroppedCases, bloodTypes = {}, {}, {1010,1015,1017,1110}

-----------------------------------------------------------------------------------------
-- EVENT'S --
-----------------------------------------------------------------------------------------

RegisterNetEvent('esx:playerLoaded', function(joiner, data)
    local src = joiner
    sendPlayerName(src)
    TriggerClientEvent('wais:evidence:pLoaded', src)
end)

RegisterNetEvent('QBCore:Server:PlayerLoaded', function(p)
    local src = p.PlayerData.source
    sendPlayerName(src)
    TriggerClientEvent('wais:evidence:pLoaded', src)
end)

RegisterNetEvent('wais:get:name', function()
    local src = source
    sendPlayerName(src)
end)

RegisterNetEvent('wais:check:job:evidence', function()
    local src = source
    local Player = Config.Framework.Framework == "esx" and wFramework.GetPlayerFromId(src) or wFramework.Functions.GetPlayer(src)

    if Player == nil then
        return
    end

    local stillInTheJob = checkNewJob(src, Config.Framework.Framework == "esx" and Player.job or Player.PlayerData.job)

    if not stillInTheJob then
        if players[tostring(src)] ~= nil then
            removePlayers(src)
        end
    end
end)

RegisterNetEvent('wais:playerDamaged', function(randomId, v_name, v_coords, v_bone, adress)
    local src = source
    local randomBloodType = bloodTypes[math.random(1, #bloodTypes)]
    DroppedBloods[randomId] = {
        ["name"] = v_name,
        ["bone"] = v_bone,
        ["coords"] = v_coords,
        ["adress"] = adress,
        ["bloodType"] = randomBloodType,

        ["type"] = "dna",
        ["busy"] = false,
        ["evidence_id"] = randomId,
    }
    TriggerClientEvent('wais:add:blood', -1, randomId, v_coords, randomBloodType)
end)

RegisterNetEvent('wais:collect:blood', function(bloodId, removeEmptyBag, job)
    local src = source
    local jobTable = Config.Jobs[job]

    if Config.Framework.Framework == "qbcore" then
        if DroppedBloods[bloodId] ~= nil then
            if removeEmptyBag then
                if not Config.ItemAction(src, jobTable.items.empty_bag, 1, nil, nil, false) then
                    return TriggerClientEvent('wais:notif', src, "item_none", jobTable.items.empty_bag)
                end
            end
            local info = DroppedBloods[bloodId]
            info.bloodType = nil
            info.busy = nil
            Config.ItemAction(src, jobTable.items.bag, 1, nil, info, true)
            TriggerClientEvent('wais:notif', src, "collect_blood", nil)
            removeBlood(bloodId)
        else
            return TriggerClientEvent('wais:notif', src, "something_wrong", "Collect Blood")
        end
    elseif Config.Framework.Framework == "esx" then
        if removeEmptyBag then
            if not Config.ItemAction(src, jobTable.items.empty_bag, 1, nil, nil, false) then
                return TriggerClientEvent('wais:notif', src, "item_none", jobTable.items.empty_bag)
            end
        end

        local info = DroppedBloods[bloodId]
        info.bloodType = nil
        info.busy = nil

        
        if Config.Qs_inventory or Config.Ox_inventory then
            Config.ItemAction(src, jobTable.items.bag, 1, nil, info, true)
        else
            JobDetails[job].analyses[bloodId] = info
            if addAnalysesItem(job, bloodId) then
                analysesAction(job, bloodId, info, true, false, false, false)
            end
        end
        
        removeBlood(bloodId)
        TriggerClientEvent('wais:notif', src, "collect_blood", nil)
    end
end)

RegisterNetEvent('wais:archive:add:evidence', function(evidenceID, evidenceData, date, job, name)
    local src = source
    evidenceData.slot = nil

    if Config.Framework.Framework == "qbcore" then
        evidenceData.meta.coords = nil
        evidenceData.meta.proccessing = nil
        evidenceData.meta.proccessingValue = nil
        evidenceData.busy = nil

        local Player = wFramework.Functions.GetPlayer(src)
        local itemDeleted = false

        for k, v in pairs(Player.PlayerData.items) do
            local info = (Config.Qs_inventory and true or Config.Qb_inventory) and v.info or v.metadata
            if tonumber(evidenceData.meta.evidence_id) == info.evidence_id then
                local slot = v.slot
                Config.ItemAction(src, v.name, 1, slot, nil, false)
                itemDeleted = true
                break
            end
        end

        if not itemDeleted then
            return TriggerClientEvent('wais:notif', src, "something_wrong", "Add Archive to Evidence")
        end

        evidenceData.meta.creator = name
        evidenceData.meta.date = date
        evidenceData.meta.notes = Config.Language["no_note"]

        MySQL.Async.execute('INSERT INTO wais_evidence (job, evidence_id, details) VALUES (@job, @evidence_id, @details)', {
            ['@job'] = job,
            ['@evidence_id'] = evidenceID,
            ['@details'] = json.encode(evidenceData.meta)
        }, function(rowsChanged)
            if rowsChanged > 0 then
                TriggerClientEvent('wais:remove:analyse', src, evidenceID)
                JobDetails[job].analyzes_archive[evidenceID] = evidenceData.meta
                updateAcrhive(job, evidenceID, evidenceData.meta, true, false, false)
                TriggerClientEvent('wais:notif', src, "archive_added", nil)
            else
                TriggerClientEvent('wais:notif', src, "something_wrong", "Add Archive to Evidence 2")
            end
        end)
    elseif Config.Framework.Framework == "esx" then
        if Config.Qs_inventory or Config.Ox_inventory then
            evidenceData.meta.coords = nil
            evidenceData.meta.proccessing = nil
            evidenceData.meta.proccessingValue = nil

            local xPlayer = wFramework.GetPlayerFromId(src)
            local inventoryItems = Config.Qs_inventory and exports['qs-inventory']:GetInventory(src) or Config.Ox_inventory and exports["ox_inventory"]:GetInventoryItems(src) or xPlayer.getInventory()
            local itemDeleted = false
    
            for k, v in pairs(inventoryItems) do
                local info = (Config.Qs_inventory and true or Config.Qb_inventory) and v.info or v.metadata
                if info.evidence_id == evidenceData.meta.evidence_id then
                    Config.ItemAction(src, v.name, 1, v.slot, nil, false)
                    itemDeleted = true
                    break
                end
            end

            if not itemDeleted then
                return TriggerClientEvent('wais:notif', src, "something_wrong", "Add Archive to Evidence")
            end

            evidenceData.meta.creator = name
            evidenceData.meta.date = date
            evidenceData.meta.notes = Config.Language["no_note"]
        else
            evidenceData.coords = nil
            evidenceData.proccessing = nil
            evidenceData.proccessingValue = nil
            evidenceData.busy = nil

            evidenceData.creator = name
            evidenceData.date = date
            evidenceData.notes = Config.Language["no_note"]
        end


        MySQL.Async.execute('INSERT INTO wais_evidence (job, evidence_id, details) VALUES (@job, @evidence_id, @details)', {
            ['@job'] = job,
            ['@evidence_id'] = evidenceID,
            ['@details'] = json.encode(evidenceData.meta)
        }, function(rowsChanged)
            if rowsChanged > 0 then
                if not Config.Qs_inventory or not Config.Ox_inventory then
                    JobDetails[job].analyses[evidenceID] = nil
                    analysesAction(job, evidenceID, nil, false, true, false, false)
                    deleteAnalysesItem(job, evidenceID)
                else
                    TriggerClientEvent('wais:remove:analyse', src, evidenceID)
                end

                local data = (Config.Qs_inventory or Config.Ox_inventory) and evidenceData.meta or evidenceData
                JobDetails[job].analyzes_archive[evidenceID] = data
                updateAcrhive(job, evidenceID, data, true, false, false)
                TriggerClientEvent('wais:notif', src, "archive_added", nil)
            else
                TriggerClientEvent('wais:notif', src, "something_wrong", "Add Archive to Evidence 2")
            end
        end)
    end
end)

RegisterNetEvent('wais:clear:blood', function(bloodId)
    removeBlood(bloodId)
end)

RegisterNetEvent('wais:change:evidence:id', function(oldid, newid, item, job)
    local src = source
    if JobDetails[job].analyzes_archive[newid] ~= nil then
        return TriggerClientEvent('wais:notif', src, "evidence_id_exist", nil)
    end

    if Config.Framework.Framework == "qbcore" then
        local Player = wFramework.Functions.GetPlayer(src)
        local itemMeta = nil

        for k, v in pairs(Player.PlayerData.items) do
            local info = (Config.Qs_inventory and true or Config.Qb_inventory) and v.info or v.metadata
            if info.evidence_id == oldid then
                itemMeta = info
                Config.ItemAction(src, v.name, 1, v.slot, nil, false)
                break
            end
        end

        if itemMeta == nil then
            return TriggerClientEvent('wais:notif', src, "something_wrong", "Change Evidence ID")
        end

        itemMeta.evidence_id = newid
        Config.ItemAction(src, item, 1, nil, itemMeta, true)
        TriggerClientEvent('wais:change:evidence:id:cl', src, oldid, newid)
    elseif Config.Framework.Framework == "esx" then

        if Config.Qs_inventory or Config.Ox_inventory then
            local xPlayer = wFramework.GetPlayerFromId(src)
            local inventoryItems = Config.Qs_inventory and exports['qs-inventory']:GetInventory(src) or Config.Ox_inventory and exports["ox_inventory"]:GetInventoryItems(src) or xPlayer.getInventory()
            local itemMeta = nil

            for k, v in pairs(inventoryItems) do
                local info = Config.Qs_inventory and v.info or v.metadata
                if info.evidence_id == oldid then
                    itemMeta = info
                    Config.ItemAction(src, v.name, 1, v.slot, nil, false)
                    break
                end
            end

            if itemMeta == nil then
                return TriggerClientEvent('wais:notif', src, "something_wrong", "Change Evidence ID")
            end

            itemMeta.evidence_id = newid
            Config.ItemAction(src, item, 1, nil, itemMeta, true)
            TriggerClientEvent('wais:change:evidence:id:cl', src, oldid, newid)
        else
            JobDetails[job].analyses[newid] = JobDetails[job].analyses[oldid]
            JobDetails[job].analyses[newid].evidence_id = newid
            JobDetails[job].analyses[oldid] = nil
            updateAnalysesItem(job, oldid, newid)
            analysesAction(job, oldid, nil, false, false, false, newid)
            TriggerClientEvent('wais:notif', src, "id_changed", nil)
        end
        
    end
end)

RegisterNetEvent('wais:archive:UpdateItem', function(id, note, job)
    local src = source
    if JobDetails[job].analyzes_archive[id] ~= nil then
        JobDetails[job].analyzes_archive[id].notes = note
        updateAcrhive(job, id, JobDetails[job].analyzes_archive[id], false, false, true)
        updateSqlArchive(job, id)
        TriggerClientEvent('wais:notif', src, "archive_updated", nil)
    else
        return TriggerClientEvent('wais:notif', src, "something_wrong", "Update Archive")
    end
end)

RegisterNetEvent('wais:archive:DeleteItem', function(id, job)
    local src = source
    if JobDetails[job].analyzes_archive[id] ~= nil then
        JobDetails[job].analyzes_archive[id] = nil
        updateAcrhive(job, id, nil, false, true, false)
        deleteSqlArchive(job, id)
        TriggerClientEvent('wais:notif', src, "archive_deleted", nil)
    else
        return TriggerClientEvent('wais:notif', src, "something_wrong", "Delete Archive")
    end
end)

RegisterNetEvent('wais:playerShooting', function(id, name, coords, adress, wLabel, wSerie, model)
    DroppedCases[id] = {
        ["name"] = name,
        ["coords"] = coords,
        ["adress"] = adress,
        ["weapon"] = wLabel,
        ["serie"] = wSerie,

        ["type"] = "bullet",
        ["busy"] = false,
        ["evidence_id"] = id
    }

    TriggerClientEvent('wais:add:case', -1, id, coords, model)
end)

RegisterNetEvent('wais:collect:case', function(id, removeEmptyBag, job)
    local src = source
    local jobTable = Config.Jobs[job]

    if Config.Framework.Framework == "qbcore" then
        if DroppedCases[id] ~= nil then
            if removeEmptyBag then
                if not Config.ItemAction(src, jobTable.items.empty_bag, 1, nil, nil, false) then
                    return TriggerClientEvent('wais:notif', src, "item_none", jobTable.items.empty_bag)
                end
            end
            local info = DroppedCases[id]
            Config.ItemAction(src, jobTable.items.bag, 1, nil, info, true)
            TriggerClientEvent('wais:notif', src, "collect_case", nil)
            removeCase(id)
        else
            return TriggerClientEvent('wais:notif', src, "something_wrong", "Collect Case")
        end
    elseif Config.Framework.Framework == "esx" then
        if removeEmptyBag then
            if not Config.ItemAction(src, 'empty_evidence_bag', 1, nil, nil, false) then
                return TriggerClientEvent('wais:notif', src, "item_none", jobTable.items.empty_bag)
            end
        end

        if DroppedCases[id] ~= nil then
            DroppedCases[id].coords = nil
            
            if Config.Qs_inventory or Config.Ox_inventory then
                Config.ItemAction(src, 'evidence_bag', 1, nil, DroppedCases[id], true)
            else
                JobDetails[job].analyses[id] = DroppedCases[id]
                if addAnalysesItem(job, id) then
                    analysesAction(job, id, JobDetails[job].analyses[id], true, false, false, false)
                end
            end
            
            removeCase(id)
            TriggerClientEvent('wais:notif', src, "collect_case", nil)
        else
            return TriggerClientEvent('wais:notif', src, "something_wrong", "Collect Case")
        end
    end
end)

RegisterNetEvent('wais:clear:case', function(id, giveitem)
    if giveitem ~= nil then
        local src = source
        local info = DroppedCases[id]

        if Config.Framework.Framework == "qbcore" then
            Config.ItemAction(src, Config.CaseItemName, 1, nil, info, true)
        elseif Config.Framework.Framework == "esx" then
            if Config.Qs_inventory or Config.Ox_inventory then
                print(src, Config.CaseItemName, 1, nil, info, true)
                Config.ItemAction(src, Config.CaseItemName, 1, nil, info, true)
            else
                Config.ItemAction(src, Config.CaseItemName, 1, nil, nil, true)
            end
        end
    end

    removeCase(id)
end)

RegisterNetEvent('wais:make:busy', function(id, job)
    JobDetails[job].analyses[id].busy = true
    analysesAction(job, id, nil, false, false, true, false)
end)

AddEventHandler('onResourceStart', function(resourceName)
    if resourceName == GetCurrentResourceName() then
        for k, v in pairs(Config.Jobs) do
            JobDetails[k] = {
                ["sources"] = {},
                ["analyzes_archive"] = getJobArchive(k)
            }

            if Config.Framework.Framework == "esx" then
                JobDetails[k].analyses = getAnalyses(k)
            end
        end
    end
end)

AddEventHandler('playerDropped', function(reason)
    local src = source
    if players[tostring(src)] ~= nil then
        removePlayers(src)
    end
end)

-----------------------------------------------------------------------------------------
-- CALLBACK'S --
-----------------------------------------------------------------------------------------

-----------------------------------------------------------------------------------------
-- FUNCTION'S --
-----------------------------------------------------------------------------------------

function getJobArchive(job)
    local p = promise:new()
    MySQL.Async.fetchAll('SELECT * FROM wais_evidence WHERE job = @job', {
        ['@job'] = job
    }, function(result)
        local data = {}
        for k, v in pairs(result) do
            data[v.evidence_id] = json.decode(v.details)
        end
        p:resolve(data)
    end)
    return Citizen.Await(p)
end

function getAnalyses(k)
    local p = promise:new()
    MySQL.Async.fetchAll('SELECT * FROM wais_analyses WHERE job = @job', {
        ["@job"] = k,
    }, function(res)
        local data = {}
        for k, v in pairs(res) do
            data[tonumber(v.analyses_id)] = json.decode(v.data)
        end
        p:resolve(data)
    end)
    return Citizen.Await(p)
end

function sendPlayerName(src)
    local player = Config.Framework.Framework == "esx" and wFramework.GetPlayerFromId(src) or wFramework.Functions.GetPlayer(src)
    local playerName = Config.Framework.Framework == "esx" and (player.get('firstName') == nil and getCharacterNames(src) or ('%s - %s'):format(player.get('firstName'), player.get('lastName'))) or ('%s - %s'):format(player.PlayerData.charinfo.firstname, player.PlayerData.charinfo.lastname)
    TriggerClientEvent('wais:setName', src, playerName)
end

function checkJob(src, job)
    local state = false
    for k, v in pairs(Config.Jobs) do
        if job.name == k then
            if players[tostring(src)] == nil then
                players[tostring(src)] = k
                JobDetails[k].sources[tostring(src)] = true
                
                TriggerClientEvent('wais:set:archives', src, JobDetails[k].analyzes_archive)
                if Config.Framework.Framework == "esx" and not Config.Qs_inventory and not Config.Ox_inventory then
                    TriggerClientEvent('wais:set:analyses:esx', src, JobDetails[k].analyses)
                end

                TriggerClientEvent('wais:setJob:evidence', src, job.name)
                state = true
                break
            end
        end
    end
    return state
end

function checkNewJob(src, job)
    local p = promise:new()
    if players[tostring(src)] ~= nil then
        if players[tostring(src)] == job.name then
            p:resolve(true)
        else
            if removePlayers(src) then
                p:resolve(checkJob(src, job))
            end
        end
    else
        p:resolve(checkJob(src, job))
    end
    return Citizen.Await(p)
end

function removePlayers(src)
    local playerJob = players[tostring(src)]

    players[tostring(src)] = nil
    JobDetails[playerJob].sources[tostring(src)] = nil
    TriggerClientEvent('wais:setJob:evidence', src, nil)
end

function removeBlood(bloodId)
    if DroppedBloods[bloodId] == nil then
        return
    end
    DroppedBloods[bloodId] = nil
    TriggerClientEvent('wais:remove:blood', -1, bloodId)
end

function removeCase(caseID)
    if DroppedCases[caseID] == nil then
        return
    end
    DroppedCases[caseID] = nil
    TriggerClientEvent('wais:remove:case', -1, caseID)
end

function updateAcrhive(job, evidenceID, evidenceData, add, delete, update)
    if add then
        for k, v in pairs(JobDetails[job].sources) do
            TriggerClientEvent('wais:add:archiveItem', tonumber(k), evidenceID, evidenceData)
        end
    elseif delete then
        for k, v in pairs(JobDetails[job].sources) do
            TriggerClientEvent('wais:delete:archiveItem', tonumber(k), evidenceID)
        end
    elseif update then
        for k, v in pairs(JobDetails[job].sources) do
            TriggerClientEvent('wais:update:archiveItem', tonumber(k), evidenceID, evidenceData)
        end
    end
end

function analysesAction(job, evidenceID, evidenceData, add, remove, makeBusy, update)
    if add then
        for k, v in pairs(JobDetails[job].sources) do
            TriggerClientEvent('wais:add:analyse:esx', tonumber(k), evidenceID, evidenceData)
        end
    elseif remove then
        for k, v in pairs(JobDetails[job].sources) do
            TriggerClientEvent('wais:remove:analyse:esx', tonumber(k), evidenceID)
        end
    elseif makeBusy then
        for k, v in pairs(JobDetails[job].sources) do
            TriggerClientEvent('wais:change:analyse:busy', tonumber(k), evidenceID)
        end
    elseif update then
        for k, v in pairs(JobDetails[job].sources) do
            TriggerClientEvent('wais:change:analyseid:esx', tonumber(k), evidenceID, update)
        end
    end
end

function deleteSqlArchive(job, id)
    local p = promise:new()
    MySQL.Async.execute('DELETE FROM wais_evidence WHERE job = @job AND evidence_id = @evidence_id', {
        ['@job'] = job,
        ['@evidence_id'] = id
    }, function(rowsChanged)
        if rowsChanged > 0 then
            p:resolve(true)
        else
            p:resolve(false)
        end
    end)
    return Citizen.Await(p)
end

function updateSqlArchive(job, id)
    local p = promise:new()
    MySQL.Async.execute('UPDATE wais_evidence SET details = @details WHERE job = @job AND evidence_id = @evidence_id', {
        ['@job'] = job,
        ['@evidence_id'] = id,
        ['@details'] = json.encode(JobDetails[job].analyzes_archive[id])
    }, function(rowsChanged)
        if rowsChanged > 0 then
            p:resolve(true)
        else
            p:resolve(false)
        end
    end)
    return Citizen.Await(p)
end

function addAnalysesItem(job, id)
    local p = promise:new()
    MySQL.Async.execute('INSERT INTO wais_analyses (job, analyses_id, data) VALUES (@job, @analyses_id, @data)', {
        ['@job'] = job,
        ['@analyses_id'] = id,
        ['@data'] = json.encode(JobDetails[job].analyses[id])
    }, function(rowsChanged)
        if rowsChanged > 0 then
            p:resolve(true)
        else
            p:resolve(false)
        end
    end)
    return Citizen.Await(p)
end

function updateAnalysesItem(job, oldid, newid)
    local p = promise:new()
    MySQL.Async.execute('UPDATE wais_analyses SET analyses_id = @newid, data = @newdata WHERE job = @job AND analyses_id = @oldid', {
        ['@job'] = job,
        ['@oldid'] = oldid,
        ['@newid'] = newid,
        ['@newdata'] = json.encode(JobDetails[job].analyses[newid])
    }, function(rowsChanged)
        if rowsChanged > 0 then
            p:resolve(true)
        else
            p:resolve(false)
        end
    end)
    return Citizen.Await(p)
end

function deleteAnalysesItem(job, id)
    local p = promise:new()
    MySQL.Async.execute('DELETE FROM wais_analyses WHERE job = @job AND analyses_id = @analyses_id', {
        ['@job'] = job,
        ['@analyses_id'] = id
    }, function(rowsChanged)
        if rowsChanged > 0 then
            p:resolve(true)
        else
            p:resolve(false)
        end
    end)
    return Citizen.Await(p)
end

function getCharacterNames(src)
    local p = promise:new()
    local identifier = wFramework.GetPlayerFromId(src).identifier
    MySQL.Async.fetchAll('SELECT firstname, lastname FROM users WHERE identifier = @identifier', {
        ['@identifier'] = identifier
    }, function(res)
        p:resolve(res[1] ~= nil and ('%s - %s'):format(res[1].firstname, res[1].lastname) or 'Unknown')
    end)
    return Citizen.Await(p)
end

-----------------------------------------------------------------------------------------
-- COMMAND'S --
-----------------------------------------------------------------------------------------

-----------------------------------------------------------------------------------------
-- THREAD'S --
-----------------------------------------------------------------------------------------

-----------------------------------------------------------------------------------------
-- VERSION CHECK --
-----------------------------------------------------------------------------------------

local resource  = GetInvokingResource() or GetCurrentResourceName()
local script    = GetResourceMetadata(resource, 'scriptname', 0)
local version   = GetResourceMetadata(resource, 'version', 0)

SetTimeout(1000, function()
    checkversion()
end)

function checkversion()
    PerformHttpRequest('https://ayazwai.dev/version', function(errorCode, resultData, resultHeaders)
        if resultData ~= nil then
            local data = json.decode(resultData)
            if errorCode == 202 then
                print(data.message)
                if data.havelog then
                    for k, v in pairs(data.changelogs) do
                        print(v)
                    end
                end
            else
                print(data.message)
            end
        else
            print('Could not check the script version...')
        end
    end, 'GET', '', {
        ["x-script"] = script, 
        ["x-version"] = version
    })
end
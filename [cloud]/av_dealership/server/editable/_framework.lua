-- Get Player Object
function getPlayer(src)
    if Config.Framework == "qb" then
        return Core.Functions.GetPlayer(src)
    elseif Config.Framework == "qbox" then
        return exports.qbx_core:GetPlayer(src)
    elseif Config.Framework == "esx" then
        return Core.GetPlayerFromId(src)
    end
end

-- Get Player Identifier
function getIdentifier(src)
    if Config.Framework == "qb" then
        local Player = getPlayer(src)
        if Player then
            return Player.PlayerData.citizenid
        end
    elseif Config.Framework == "qbox" then
        local Player = getPlayer(src)
        if Player then
            return Player.PlayerData.citizenid
        end
    elseif Config.Framework == "esx" then
        local xPlayer = getPlayer(src)
        if xPlayer then
            return xPlayer.identifier
        end
    end
    return false
end

-- Return player object using identifier
function getPlayerByIdentifier(identifier)
    if Config.Framework == "qb" then
        local Player = Core.Functions.GetPlayerByCitizenId(identifier)
        if Player then
            return Player
        end
    elseif Config.Framework == "qbox" then
        return exports.qbx_core:GetPlayerByCitizenId(identifier)
    elseif Config.Framework == "esx" then
        local xPlayer = Core.GetPlayerFromIdentifier(identifier)
        if xPlayer then
            return xPlayer
        end
    end
    return false
end

-- Get Player ID by identifier
function getSourceByIdentifier(identifier)
    if Config.Framework == "qb" then
        local Player = getPlayerByIdentifier(identifier)
        if Player then
            return Player.PlayerData.source
        end
    elseif Config.Framework == "qbox" then
        local Player = getPlayerByIdentifier(identifier)
        if Player then
            return Player.PlayerData.source
        end
    elseif Config.Framework == "esx" then
        local xPlayer = getPlayerByIdentifier(identifier)
        if xPlayer then
            return xPlayer.source
        end
    end
    return false
end

-- Get Player Job
function getJob(src)
    if not src then return false end
    if Config.Framework == "qb" then
        local Player = Core.Functions.GetPlayer(src)
        return Player.PlayerData.job
    elseif Config.Framework == "qbox" then
        local Player = getPlayer(src)
        return Player.PlayerData.job
    elseif Config.Framework == "esx" then
        local xPlayer = Core.GetPlayerFromId(src)
        return xPlayer.getJob()
    end
end

-- Returns job data as table
function getJobData(job)
    if Config.Framework == "qb" then
        return Core.Shared.Jobs[job]
    elseif Config.Framework == "qbox" then
        return exports.qbx_core:GetJob(job)
    elseif Config.Framework == "esx" then
		if Core.Jobs and not Core.Jobs[job] then
            Core = exports['es_extended']:getSharedObject()
        end
        return Core.Jobs[job]
    end
    return false
end

-- Get all available jobs names and label (return a table with name and label)
function getAllJobs()
    if Config.Framework == "qb" then
        local allJobs = Core.Shared.Jobs
        local result = {}
        for k, v in pairs(allJobs) do
            result[#result+1] = {
                value = k,
                name = k,
                label = v['label']
            }
        end
        return result
    end
    if Config.Framework == "qbox" then
        local allJobs = exports.qbx_core:GetJobs()
        local result = {}
        for k, v in pairs(allJobs) do
            result[#result+1] = {
                value = k,
                name = k,
                label = v['label']
            }
        end
        return result
    end
    if Config.Framework == "esx" then
        local allJobs = MySQL.query.await("SELECT * FROM jobs")
        local result = {}
        for _, v in pairs(allJobs) do
            result[#result+1] = {
                value = v['name'],
                name = v['name'],
                label = v['label']
            }
        end
        return result
    end
    return {}
end

-- Get all available grades from X job
function getJobGrades(job)
    local grades = {}
    if Config.Framework == "qb" then
        local jobData = Core.Shared.Jobs[job]
        if jobData then
            for k, v in pairs(jobData.grades) do
                grades[#grades+1] = {
                    value = tostring(k),
                    label = v.name
                }
            end
        end
        return grades
    elseif Config.Framework == "qbox" then
        local jobData = exports.qbx_core:GetJob(job)
        if jobData then
            for k, v in pairs(jobData.grades) do
                grades[#grades+1] = {
                    value = tostring(k),
                    label = v.name
                }
            end
        end
        return grades
    elseif Config.Framework == "esx" then
        if not Core or not Core.Jobs then
            Core = exports['es_extended']:getSharedObject()
        end
        if not Core.Jobs[job] then
            Core = exports['es_extended']:getSharedObject() -- don't ask me why, this shitty Framework gives a lot of problems -.-
        end
        if Core and Core.Jobs[job] then
            local jobData = Core.Jobs[job].grades
            for k, v in pairs(jobData) do
                grades[#grades+1] = {
                    value = k,
                    label = v.label
                }
            end
        else
            warn("Job ", job, " doesn't exist in Core? couldn't be found in Core.Jobs table")
        end
    end
    return grades
end

-- Is Player boss?
function isBoss(src)
    if Config.Framework == "qb" then
        local Player = getPlayer(src)
        if Player and Player.PlayerData then
            return Player.PlayerData.job.isboss
        end
    elseif Config.Framework == "qbox" then
        local Player = getPlayer(src)
        if Player and Player.PlayerData then
            return Player.PlayerData.job.isboss
        end
    elseif Config.Framework == "esx" then
		local xPlayer = getPlayer(src)
        if xPlayer then
		    return Config.BossGrades[xPlayer.job.grade_name]
        end
    end
    return false
end

-- Add Money
function addMoney(src, account, amount, reason)
    if not src then return false end
    if Config.Framework == "qb" then
        local Player = getPlayer(src)
        local Crypto = Player.PlayerData.metadata and Player.PlayerData.metadata.crypto or false
        if Crypto and Crypto[account] then
            Crypto[account] += tonumber(amount)
            Player.Functions.SetMetaData("crypto", Crypto)
        else
            Player.Functions.AddMoney(account, amount)
        end
    elseif Config.Framework == "qbox" then
        local identifier = getIdentifier(src)
        if identifier then
            exports.qbx_core:AddMoney(identifier, account, amount, reason or '')
        end
    elseif Config.Framework == "esx" then
        local xPlayer = getPlayer(src)
        xPlayer.addAccountMoney(account, amount)
    end
end

-- Remove money from player
function removeMoney(src, account, amount, reason)
    dbug("removeMoney(src, account, amount)", src, account, amount)
    if not src then return false end
    if account == "society" then
        return removeSociety(src, amount, reason)
    end
    if Config.Framework == "qb" then
        local Player = getPlayer(src)
        if Player then
            local Crypto = Player.PlayerData.metadata and Player.PlayerData.metadata.crypto or false
            if Crypto and Crypto[account] then
                Crypto[account] -= amount
                Player.Functions.SetMetaData("crypto", Crypto)
            else
                Player.Functions.RemoveMoney(account, amount)
            end
        end
    elseif Config.Framework == "qbox" then
        local identifier = getIdentifier(src)
        if identifier then
            exports.qbx_core:RemoveMoney(identifier, account, amount, reason or '')
        end
    elseif Config.Framework == "esx" then
        local xPlayer = getPlayer(src)
        xPlayer.removeAccountMoney(account, amount)
    end
end

-- Get Player Name
function getName(src)
    if not src then return false end
    if Config.Framework == "qb" then
        local Player = getPlayer(src)
        if Player then
            return Player.PlayerData.charinfo.firstname .. ' ' .. Player.PlayerData.charinfo.lastname
        end
    elseif Config.Framework == "qbox" then
        local Player = getPlayer(src)
        if Player then
            return Player.PlayerData.charinfo.firstname .. ' ' .. Player.PlayerData.charinfo.lastname
        end
    elseif Config.Framework == "esx" then
        local xPlayer = getPlayer(src)
        if xPlayer then
            return xPlayer.getName()
        end
    end
    return false
end

-- Get Player money
function getMoney(src, account)
    dbug("getMoney(src,account)", src, account)
    if not src then return false end
    if account == "society" then
        return getSociety(src)
    end
    if Config.Framework == "qb" then
        local Player = getPlayer(src)
        if Player then
            if (Player.PlayerData and Player.PlayerData.metadata) and Player.PlayerData.metadata.crypto then
                if Player.PlayerData.metadata.crypto[account] then
                    return Player.PlayerData.metadata.crypto[account] or 0
                end
            end
            if Player.PlayerData.money[account] then
                return Player.PlayerData.money[account] or 0
            end
        end
        return false
    elseif Config.Framework == "qbox" then
        local identifier = getIdentifier(src)
        if identifier then
            return exports.qbx_core:GetMoney(identifier, account) or 0
        end
    elseif Config.Framework == "esx" then
        local xPlayer = getPlayer(src)
        if xPlayer and xPlayer.getAccount(account) then
            return xPlayer.getAccount(account).money
        else
            return false
        end
    end
end

-- Get all players from X job
function getJobPlayers(job)
    if Config.Framework == "qb" then
        local data = {}
        local added = {}
        local Players = Core.Functions.GetQBPlayers()
        for k, v in pairs(Players) do
            if v['PlayerData']['job']['name'] == job then
                data[#data + 1] = {
                    identifier = v['PlayerData']['citizenid'],
                    name = v.PlayerData.charinfo.firstname .. ' ' .. v.PlayerData.charinfo.lastname,
                    grade = v.PlayerData.job.grade,
                }
                added[v['PlayerData']['citizenid']] = true
            end
        end
        local Players2 = MySQL.query.await("SELECT * FROM players WHERE job LIKE '%" .. job .. "%'", {})
        for k, v in pairs(Players2) do
            if not added[v['citizenid']] then
                local Player = getPlayerByIdentifier(v['citizenid'])
                if Player then
                    if Player.PlayerData.job.name == job then
                        data[#data + 1] = {
                            identifier = v['citizenid'],
                            name = Player.PlayerData.charinfo.firstname .. ' ' .. Player.PlayerData.charinfo.lastname,
                            grade = Player.PlayerData.job.grade,
                        }
                    end
                else
                    data[#data + 1] = {
                        identifier = v['citizenid'],
                        name = json.decode(v['charinfo']).firstname .. ' ' .. json.decode(v['charinfo']).lastname,
                        grade = json.decode(v['job']).grade,
                    }
                end
            end
        end
        return data
    elseif Config.Framework == "qbox" then
        local data = {}
        local Players = exports.qbx_core:SearchPlayers({job = job})
        if Players and next(Players) then
            for k, v in pairs(Players) do
                local PlayerData = v['PlayerData']
                data[#data + 1] = {
                    identifier = PlayerData['citizenid'],
                    name = PlayerData.charinfo.firstname .. ' ' .. PlayerData.charinfo.lastname,
                    grade = PlayerData.job.grade,
                }
            end
        end
        return data
    elseif Config.Framework == "esx" then
        local data = {}
        local Players = MySQL.query.await("SELECT * FROM users WHERE job = ?", { job })
        for k, v in pairs(Players) do
            local xPlayer = getPlayerByIdentifier(v['identifier'])
            if xPlayer then
                local job = xPlayer.getJob()
                data[#data + 1] = {
                    identifier = v['identifier'],
                    name = xPlayer.getName(),
                    grade = { name = job.grade_label, level = job.grade },
                }
            else
                if Core.Jobs and not Core.Jobs[v['job']] then
                    Core = exports['es_extended']:getSharedObject()
                end
                local jobs = Core.Jobs[v['job']]
                local myGrade = jobs['grades'][tostring(v['job_grade'])]
                data[#data + 1] = {
                    identifier = v['identifier'],
                    name = v['firstname'] .. ' ' .. v['lastname'],
                    grade = { name = myGrade['label'], level = v['job_grade'] },
                }
            end
        end
        return data
    end
end

-- Set an offline player as unemployed
function setOfflineJob(identifier, jobName, grade)
    dbug("setOfflineJob(identifier, jobName, grade)", identifier, jobName, grade)
    if Config.Framework == "qb" then
        local jobData = Core.Shared.Jobs[jobName] and Core.Shared.Jobs[jobName]['grades']['0'] or false
        if not jobData then
            jobData = Core.Shared.Jobs[jobName] and Core.Shared.Jobs[jobName]['grades'][0] or Core.Shared.Jobs[jobName] and Core.Shared.Jobs[jobName]['grades'][1]
        end
        local newJob = {
            name = jobData['name'] or "unemployed",
            onduty = true,
            isboss = false,
            payment = jobData['payment'] or 10,
            grade = { name = jobData['name'] or "Freelancer", level = 0 }
        }
        MySQL.update.await('UPDATE players SET job = ? WHERE citizenid = ?', { json.encode(newJob), identifier })
    elseif Config.Framework == "qbox" then
        exports.qbx_core:SetJob(identifier, jobName, grade or 0)
    elseif Config.Framework == "esx" then
        MySQL.update.await('UPDATE users SET job = ?, job_grade = ? WHERE identifier = ?',
            { jobName, 0, identifier })
    end
end

-- Set job to an online player
function setJob(target, job, grade)
    dbug('setJob(target, job, grade?)', target, job, grade)
    if not target or not job then return false end
    target = tonumber(target)
    if Config.Framework == "qb" then
        local Player = getPlayer(target)
        if Player then
            if Core.Shared.Jobs[job] then
                Player.Functions.SetJob(job, 0)
                local jobData = Core.Shared.Jobs[job]['grades']['0']
                if not jobData then
                    jobData = Core.Shared.Jobs[job]['grades'][0] or Core.Shared.Jobs[job]['grades'][1]
                end
                if jobData then
                    local info = {
                        name = jobData['name'],
                        onduty = true,
                        isboss = false,
                        payment = jobData['payment'],
                        grade = { name = jobData['name'], level = 0 }
                    }
                    MySQL.update.await('UPDATE players SET job = ? WHERE citizenid = ?',
                        { json.encode(info), Player.PlayerData.citizenid })
                    return true
                else
                    warn("Job "..job.." doesn't have grade 0 or 1")
                end
            end
        end
    elseif Config.Framework == "qbox" then
        local identifier = getIdentifier(target)
        if identifier then
            exports.qbx_core:SetJob(identifier, job, grade or 0)
            exports.qbx_core:Save(target)
            return true
        end
    elseif Config.Framework == "esx" then
        local xPlayer = getPlayer(target)
        if xPlayer then
            xPlayer.setJob(job, 0)
            MySQL.update.await('UPDATE users SET job = ?, job_grade = ? WHERE identifier = ?', { job, 0, xPlayer
                .identifier })
            return true
        end
    end
    return false
end

-- Change a player grade
function setJobGrade(identifier, job, grade)
    dbug('setJobGrade(identifier, job, grade)', identifier, job, grade)
    if not identifier or not job or not grade then return false end
    local grade = grade
    if Config.Framework == "qb" then
        local Player = getPlayerByIdentifier(identifier)
        local jobData = Core.Shared.Jobs[job] and Core.Shared.Jobs[job]['grades'][grade] or false
        if not jobData then
            grade = tonumber(grade)
            jobData = Core.Shared.Jobs[job]['grades'][grade]
        end
        if not jobData then
            warn("7Job grade "..grade.." not found in job "..job)
            return
        end
        if Player then
            Player.Functions.SetJob(job, grade)
        end
        local info = {
            name = job,
            onduty = true,
            isboss = jobData['isboss'],
            payment = jobData['payment'],
            grade = { name = jobData['name'], level = grade }
        }
        MySQL.update.await('UPDATE players SET job = ? WHERE citizenid = ?', { json.encode(info), identifier })
    elseif Config.Framework == "qbox" then
        exports.qbx_core:SetJob(identifier, job, grade or 0)
    elseif Config.Framework == "esx" then
        local xPlayer = getPlayerByIdentifier(identifier)
        if xPlayer then
            xPlayer.setJob(job, grade)
        end
        MySQL.update.await('UPDATE users SET job = ?, job_grade = ? WHERE identifier = ?', { job, grade, identifier })
    end
end

-- get society money
function getSociety(source)
    local job = getJob(source)
    dbug('getSociety(source,job)', source, job and job.name)
    if not job or not job.name then return false end
    if GetResourceState('av_business') == "started" then
        dbug('Using av_business export')
        local money = exports['av_laptop']:getSociety(job.name)
        return money or 0
    end
    if GetResourceState('qb-banking') == "started" then
        dbug('Using qb-banking export')
        return exports['qb-banking']:GetAccountBalance(job.name)
    end
    warn("A customer wanted to pay using Society Funds but you don't have any society script configured, please add it in server/editable/_framework.lua")
end

function removeSociety(src, amount, reason)
    dbug('removeSociety(amount,reason)', amount, reason)
    local job = getJob(src).name
     if not job or not job.name then return false end
    if GetResourceState('av_business') == "started" then
        dbug('Using av_business export')
        return exports['av_laptop']:removeSociety(src, job, amount, nil, reason)
    end
    if GetResourceState('qb-banking') == "started" then
        dbug('Using qb-banking export')
        return exports['qb-banking']:RemoveMoney(job, amount, reason)
    end
    warn("A customer wanted to pay using Society Funds but you don't have any society script configured, please add it in server/editable/_framework.lua")
end

-- Retrieve item metadata and slot
function getMetadata(item, info)
    local metadata = {}
    local slot = 1
    if item and type(item) == "table" and next(item) then
        local itemInfo = item.metadata or item.info or {}
        metadata = itemInfo or {}
        slot = item.slot or 1
    end
    if info and type(info) == "table" and next(info) then
        local itemInfo = info.metadata or info.info or {}
        metadata = itemInfo or {}
        slot = info.slot or 1
    end
    return metadata, slot
end

-- Is player an active employee?
function hasPermission(src, identifier,dealer)
    local permission = false
    local dealership = dealership_data[dealer]
    if dealership then
        local employees = dealership['employees']
        if employees and employees[identifier] then
            if isBoss(src) then return true end
            if employees[identifier]['permissions'] then
                return employees[identifier]['permissions']['buy']
            end
        end
    end
    return permission
end

-- Add Item to player
function addItem(src,item,amount,info)
    if GetResourceState("ox_inventory") == "started" then
        return exports['ox_inventory']:AddItem(src, item, amount, info)
    end
    if GetResourceState("qs-inventory") == "started" then
        return exports['qs-inventory']:AddItem(src, item, amount, nil, info)
    end
    if Config.Framework == "qb" then
        local Player = Core.Functions.GetPlayer(src)
        if Player.Functions.AddItem(item,amount,false,info) then
            return true
        end
    elseif Config.Framework == "esx" then
        local xPlayer = Core.GetPlayerFromId(src)
        if xPlayer.canCarryItem(item,amount) then
            xPlayer.addInventoryItem(item,amount,info)
            return true
        end
    end
    warn("We couldn't give this player the item "..item.." please modify function addItem() in server/editable/_framework.lua")
    return false
end
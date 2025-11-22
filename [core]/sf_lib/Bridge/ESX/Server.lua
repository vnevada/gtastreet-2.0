-- Check Framework
if Config.Framework ~= 'ESX' then return end

-- Calling Object Framework
local ESX = exports[Config.CoreNameFolders.esx]:getSharedObject() 

-- // Functions \\ -- 

---@param src number
---@return table player
function getPlayer(src)
    local player = ESX.GetPlayerFromId(src)
    if not player then return false end

    return player
end

---@param source string
---@return boolean result
function playerSourceIsOnline(source)
    local result = ESX.GetPlayerFromId(source)

    if result then
        return true
    end  

    return false
end

---@param identifier string
---@return boolean result
function playerIdentifierIsOnline(identifier)
    local result = ESX.GetPlayerFromIdentifier(identifier)

    if result then
        return true
    end  

    return false
end

---@param src number
---@return string identifier
function getPlayerIdentifier(src)
    local player = ESX.GetPlayerFromId(src)
    if not player then return false end

    local identifier = player.getIdentifier()
    return identifier
end

---@param identifier string
---@return string source
function getPlayerSourceFromIdentifier(identifier)
    local player = ESX.GetPlayerFromIdentifier(identifier)
    if not player then return false end

    local source = player.source
    return source
end

---@param src number
---@return string job
function getJob(src)
    local player = ESX.GetPlayerFromId(src)
    if not player then return false end

    local job = player.getJob().name
    return job
end

---@param src number
---@return table jobInfo
function getJobInfo(src)
    local player = ESX.GetPlayerFromId(src)
    if not player then return false end

    local pJobData = player.getJob()
    local jobInfo = {
        name = pJobData.name,
        label = pJobData.label,
        gradeName = pJobData.grade_name,
        gradeLevel = pJobData.grade_label
    }

    return jobInfo
end

---@param src number
---@param job string
---@return boolean result
function hasJob(src, job)
    local player = ESX.GetPlayerFromId(src)
    if not player then return false end

    local result = player.getJob().name == job
    return result
end

---@param src number
---@param job string
---@param grade string | number
---@return boolean result
function hasJobWithGrade(src, job, grade)
    local player = ESX.GetPlayerFromId(src)
    if not player then return false end

    local pJobData = player.getJob()
    local result = (pJobData.name == job) and (pJobData.grade >= grade)
    return result
end

---@param src number
---@param job string
---@param grade string | number
---@return boolean
function setJob(src, job, grade)
    local player = ESX.GetPlayerFromId(src)
    if not player then return false end

    if ESX.DoesJobExist(job, grade) then
        player.setJob(job, grade)
        return true
    end

    return false
end

---@param src number
---@return boolean
function removeJob(src)
    local player = ESX.GetPlayerFromId(src)
    if not player then return false end

    if ESX.DoesJobExist('unemployed', 0) then
        player.setJob('unemployed', 0)
        return true
    end

    return false
end

---@param src number
---@return string gang
function getGang(src)
    -- no gang system in ESX
    return false
end

---@param src number
---@return table gangInfo
function getGangInfo(src)
    -- no gang system in ESX
    return false
end

---@param src number
---@param gang string
---@return boolean result
function hasGang(src, gang)
    -- no gang system in ESX
    return false
end

---@param src number
---@param gang string
---@param grade string | number
---@return boolean result
function hasGangWithGrade(src, gang, grade)
    -- no gang system in ESX
    return false
end

---@param src number
---@param amount number
---@param type string
---@return boolean result
function hasMoney(src, amount, type)
    local player = ESX.GetPlayerFromId(src)
    if not player then return false end

    if type == 'cash' then
        type = 'money'
    end

    local result = player.getAccount(type).money >= amount
    return result
end

---@param src number
---@param type string
---@return number result
function getMoney(src, type)
    local player = ESX.GetPlayerFromId(src)
    if not player then return false end

    if type == 'cash' then
        type = 'money'
    end

    local result = player.getAccount(type).money
    return result
end

---@param src number
---@param amount number
---@param type string
---@param reason string?
---@return boolean
function addMoney(src, amount, type, reason)
    local player = ESX.GetPlayerFromId(src)
    if not player then return false end

    if type == 'cash' then
        type = 'money'
    end

    player.addAccountMoney(type, amount, reason or '')
    return true
end

---@param src number
---@param amount number
---@param type string
---@param reason string?
---@return boolean result
function removeMoney(src, amount, type, reason)
    local player = ESX.GetPlayerFromId(src)
    if not player then return false end

    if type == 'cash' then
        type = 'money'
    end

    player.removeAccountMoney(type, amount, reason or '')
    return true
end

---@param src number
---@return string fullName
function getFullName(src)
    local player = ESX.GetPlayerFromId(src)
    if not player then return false end

    local fullName = player.get('firstName')..' '..player.get('lastName')
    return fullName
end

---@param src number
---@return string firstName
function getFirstName(src)
    local player = ESX.GetPlayerFromId(src)
    if not player then return false end

    local firstName = player.get('firstName')
    return firstName
end

---@param src number
---@return string lastName
function getLastName(src)
    local player = ESX.GetPlayerFromId(src)
    if not player then return false end

    local lastName = player.get('lastName')
    return lastName
end

---@param src number
---@return string gender
function getGender(src)
    local player = ESX.GetPlayerFromId(src)
    if not player then return false end

    local gender = 'Woman' 

    if player.get('sex') == 0 then
        gender = 'Man'
    end

    return gender
end 

---@param src number
---@return string nationality
function getNationality(src)
   -- no nationality in ESX
   return false
end

---@param src number
---@return string birthdate
function getBirthdate(src)
    local player = ESX.GetPlayerFromId(src)
    if not player then return false end

    local birthdate = player.get('dateofbirth')
    return nationality
end

---@param src number
---@return number phoneNumber
function getPhoneNumber(src)
    -- no phone number in ESX
    return false
end

---@param src number
---@return boolean playerIsAdmin
function isAdmin(src)
    local playerIsAdmin = IsPlayerAceAllowed(src, 'admin') or IsPlayerAceAllowed(src, 'command')

    return playerIsAdmin
end

---@param src number
---@param bool boolean
function toggleDuty(src, bool)
    local player = ESX.GetPlayerFromId(src)
    if not player then return false end

    --player.setMeta('jobDuty', bool)

    player.metadata.jobDuty = bool
    player.triggerEvent('esx:updatePlayerData', 'metadata', player.metadata)
end

---@return table ESX
function getCoreObject()
    return ESX
end

if Config.EnableRestaurantJobBridge then 
    RegisterNetEvent('esx:playerLoaded', function(playerId, xPlayer, isNew)
        if not xPlayer then return end

        local src = playerId or xPlayer.source
        if not src then return end

        SetTimeout(2000, function()
            local hasJob, jobInfo = getCurrentJob(src)
            local jobData = xPlayer.getJob()

            if not jobData then return end

            if hasJob then
                if jobData.name ~= jobInfo.name or jobData.grade ~= jobInfo.grade.level then
                    xPlayer.setJob(jobInfo.name, jobInfo.grade.level)
                end
            else
                giveRestaurantJob(src, jobData.name, jobData.grade)
            end
        end)
    end)
    
    RegisterNetEvent('esx:setJob', function(src, job, lastJob)
        kickFromAllRestaurantJobs(src, job.name)
        SetTimeout(500, function()
            giveRestaurantJob(src, job.name, job.grade)
        end)
    end)

    function refreshESXJobs()
        ESX.RefreshJobs()
    end
end
-- Check Framework
if Config.Framework ~= 'Qbox' then return end

-- // Functions \\ --

---@param src number
---@return table player
function getPlayer(src)
    local player = exports[Config.CoreNameFolders.qbox]:GetPlayer(src)
    if not player then return false end

    return player
end

---@param source string
---@return boolean result
function playerSourceIsOnline(source)
    local result = exports[Config.CoreNameFolders.qbox]:GetPlayer(source)

    if result then
        return true
    end  

    return false
end

---@param identifier string
---@return boolean result
function playerIdentifierIsOnline(identifier) 
    local result = exports[Config.CoreNameFolders.qbox]:GetPlayerByCitizenId(identifier)

    if result then
        return true
    end  

    return false
end

---@param src number
---@return string identifier
function getPlayerIdentifier(src)
    local player = exports[Config.CoreNameFolders.qbox]:GetPlayer(src)
    if not player then return false end

    local identifier = player.PlayerData.citizenid
    return identifier
end

---@param identifier string
---@return string source
function getPlayerSourceFromIdentifier(identifier)
    local player = exports[Config.CoreNameFolders.qbox]:GetPlayerByCitizenId(identifier)
    if not player then return false end

    local source = player.PlayerData.source
    return source
end

---@param src number
---@return string job
function getJob(src)
    local player = exports[Config.CoreNameFolders.qbox]:GetPlayer(src)
    if not player then return false end

    local job = player.PlayerData.job.name
    return job
end

---@param src number
---@return table jobInfo
function getJobInfo(src)
    local player = exports[Config.CoreNameFolders.qbox]:GetPlayer(src)
    if not player then return false end

    local jobInfo = {
        name = player.PlayerData.job.name,
        label = player.PlayerData.job.label,
        gradeName = player.PlayerData.job.grade.name,
        gradeLevel = player.PlayerData.job.grade.level
    }

    return jobInfo
end

---@param src number
---@param job string
---@return boolean result
function hasJob(src, job)
    local player = exports[Config.CoreNameFolders.qbox]:GetPlayer(src)
    if not player then return false end

    local result = player.PlayerData.job.name == job
    return result
end

---@param src number
---@param job string
---@param grade string | number
---@return boolean result
function hasJobWithGrade(src, job, grade)
    local player = exports[Config.CoreNameFolders.qbox]:GetPlayer(src)
    if not player then return false end

    local result = (player.PlayerData.job.name == job) and (player.PlayerData.job.grade.level >= tonumber(grade))
    return result
end

---@param src number
---@param job string
---@param grade string | number
---@return boolean
function setJob(src, job, grade)
    return exports[Config.CoreNameFolders.qbox]:SetJob(src, job, grade)
end

---@param src number
---@return boolean
function removeJob(src)
    return exports[Config.CoreNameFolders.qbox]:SetJob(src, 'unemployed', 0)
end

---@param src number
---@return string gang
function getGang(src)
    local player = exports[Config.CoreNameFolders.qbox]:GetPlayer(src)
    if not player then return false end

    local gang = player.PlayerData.gang.name
    return gang
end

---@param src number
---@return table gangInfo
function getGangInfo(src)
    local player = exports[Config.CoreNameFolders.qbox]:GetPlayer(src)
    if not player then return false end

    local gangInfo = {
        name = player.PlayerData.gang.name,
        label = player.PlayerData.gang.label,
        gradeName = player.PlayerData.gang.grade.name,
        gradeLevel = player.PlayerData.gang.grade.level
    }

    return gangInfo
end

---@param src number
---@param gang string
---@return boolean result
function hasGang(src, gang)
    local player = exports[Config.CoreNameFolders.qbox]:GetPlayer(src)
    if not player then return false end

    local result = player.PlayerData.gang.name == gang
    return result
end

---@param src number
---@param gang string
---@param grade string | number
---@return boolean result
function hasGangWithGrade(src, gang, grade)
    local player = exports[Config.CoreNameFolders.qbox]:GetPlayer(src)
    if not player then return false end

    local result = (player.PlayerData.gang.name == gang) and (player.PlayerData.gang.grade.level >= tonumber(grade))
    return result
end

---@param src number
---@param amount number
---@param type string
---@return boolean result
function hasMoney(src, amount, type)
    local player = exports[Config.CoreNameFolders.qbox]:GetPlayer(src)
    if not player then return false end

    local result = player.Functions.GetMoney(type) >= amount
    return result
end

---@param src number
---@param type string
---@return number result
function getMoney(src, type)
    local player = exports[Config.CoreNameFolders.qbox]:GetPlayer(src)
    if not player then return false end

    local result = player.Functions.GetMoney(type)
    return result
end

---@param src number
---@param amount number
---@param type string
---@param reason string?
---@return boolean result
function addMoney(src, amount, type, reason)
    local player = exports[Config.CoreNameFolders.qbox]:GetPlayer(src)
    if not player then return false end

    local result = player.Functions.AddMoney(type, amount, reason or '')
    return result
end

---@param src number
---@param amount number
---@param type string
---@param reason string?
---@return boolean result
function removeMoney(src, amount, type, reason)
    local player = exports[Config.CoreNameFolders.qbox]:GetPlayer(src)
    if not player then return false end

    local result = player.Functions.RemoveMoney(type, amount, reason or '')
    return result
end

---@param src number
---@return string fullName
function getFullName(src)
    local player = exports[Config.CoreNameFolders.qbox]:GetPlayer(src)
    if not player then return false end

    local fullName = player.PlayerData.charinfo.firstname..' '..player.PlayerData.charinfo.lastname
    return fullName
end

---@param src number
---@return string firstName
function getFirstName(src)
    local player = exports[Config.CoreNameFolders.qbox]:GetPlayer(src)
    if not player then return false end

    local firstName = player.PlayerData.charinfo.firstname
    return firstName
end

---@param src number
---@return string lastName
function getLastName(src)
    local player = exports[Config.CoreNameFolders.qbox]:GetPlayer(src)
    if not player then return false end

    local lastName = player.PlayerData.charinfo.lastname
    return lastName
end

---@param src number
---@return string gender
function getGender(src)
    local player = exports[Config.CoreNameFolders.qbox]:GetPlayer(src)
    if not player then return false end

    local gender = 'Woman'

    if player.PlayerData.charinfo.gender == 0 then
        gender = 'Man'
    end

    return gender
end

---@param src number
---@return string nationality
function getNationality(src)
    local player = exports[Config.CoreNameFolders.qbox]:GetPlayer(src)
    if not player then return false end

    local nationality = player.PlayerData.charinfo.nationality
    return nationality
end

---@param src number
---@return string birthdate
function getBirthdate(src)
    local player = exports[Config.CoreNameFolders.qbox]:GetPlayer(src)
    if not player then return false end

    local birthdate = player.PlayerData.charinfo.birthdate
    return birthdate
end

---@param src number
---@return number phoneNumber
function getPhoneNumber(src)
    local player = exports[Config.CoreNameFolders.qbox]:GetPlayer(src)
    if not player then return false end

    local phoneNumber = player.PlayerData.charinfo.phone
    return phoneNumber
end

---@param src number
---@return boolean playerIsAdmin
function isAdmin(src)
    local playerIsAdmin = exports[Config.CoreNameFolders.qbox]:HasPermission(src, 'admin') or IsPlayerAceAllowed(src, 'command')

    return playerIsAdmin
end

---@param src number
---@param bool boolean
function toggleDuty(src, bool)
    local player = exports[Config.CoreNameFolders.qbox]:GetPlayer(src)
    if not player then return false end

    player.PlayerData.job.onduty = bool

    player.Functions.SetPlayerData('job', player.PlayerData.job)
end
 
---@return table QBox
function getCoreObject()
    -- no core object for qbox framework
    return false
end

if Config.EnableRestaurantJobBridge then
    RegisterNetEvent('QBCore:Server:OnPlayerLoaded', function(pData)
        local src = source

        SetTimeout(2000, function()
            local player = exports[Config.CoreNameFolders.qbox]:GetPlayer(src)
            if not player then return end
            local hasJob, jobInfo = getCurrentJob(src)

            if hasJob then
                if player.PlayerData.job.name ~= jobInfo.name then
                    player.Functions.SetJob(jobInfo.name, jobInfo.grade.level)
                end
            else
                giveRestaurantJob(src, player.PlayerData.job.name, player.PlayerData.job.grade.level)
            end
        end)
    end)

    RegisterNetEvent('QBCore:Server:OnJobUpdate', function(src, job)
        kickFromAllRestaurantJobs(src, job.name)
        SetTimeout(500, function()
            giveRestaurantJob(src, job.name, job.grade.level)
        end)
    end)
end
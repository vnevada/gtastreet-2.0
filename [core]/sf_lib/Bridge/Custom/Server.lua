-- Check Framework
if Config.Framework ~= 'Custom' then return end

-- Calling Object Framework 
local Custom 

-- // Functions \\ --

---@param src number
---@return table player
function getPlayer(src)
    
end

---@param source string
---@return boolean result
function playerSourceIsOnline(source)
    
end

---@param identifier string
---@return boolean result
function playerIdentifierIsOnline(identifier)
    
end

---@param src number
---@return string identifier
function getPlayerIdentifier(src)
    
end

---@param identifier string
---@return string source
function getPlayerSourceFromIdentifier(identifier)
   
end

---@param src number
---@return string job
function getJob(src)
    
end

---@param src number
---@return table jobInfo
function getJobInfo(src)
    
end

---@param src number
---@param job string
---@return boolean result
function hasJob(src, job)
    
end

---@param src number
---@param job string
---@param grade string | number
---@return boolean result
function hasJobWithGrade(src, job, grade)
    
end

---@param src number
---@param job string
---@param grade string | number
---@return boolean
function setJob(src, job, grade)
    
end

---@param src number
---@return boolean
function removeJob(src)
    
end

---@param src number
---@return string gang
function getGang(src)
   
end

---@param src number
---@return table gangInfo
function getGangInfo(src)
    
end

---@param src number
---@param gang string
---@return boolean result
function hasGang(src, gang)
    
end

---@param src number
---@param gang string
---@param grade string | number
---@return boolean result
function hasGangWithGrade(src, gang, grade)
    
end

---@param src number
---@param amount number
---@param type string
---@return boolean result
function hasMoney(src, amount, type)
    
end

---@param src number
---@param type string
---@return number result
function getMoney(src, type)
    
end

---@param src number
---@param amount number
---@param type string
---@param reason string?
---@return boolean
function addMoney(src, amount, type, reason)
    
end

---@param src number
---@param amount number
---@param type string
---@param reason string?
---@return boolean result
function removeMoney(src, amount, type, reason)
    
end

---@param src number
---@return string fullName
function getFullName(src)
    
end

---@param src number
---@return string firstName
function getFirstName(src)
   
end

---@param src number
---@return string lastName
function getLastName(src)
    
end

---@param src number
---@return string gender
function getGender(src)
    
end

---@param src number
---@return string nationality
function getNationality(src)
   
end

---@param src number
---@return string birthdate
function getBirthdate(src)
    
end

---@param src number
---@return number phoneNumber
function getPhoneNumber(src)
    
end

---@param src number
---@return boolean playerIsAdmin
function isAdmin(src)
    
end

---@param src number
---@param bool boolean
function toggleDuty(src, bool)
    
end

---@return table Custom
function getCoreObject()
    
end
-- Check Framework
if Config.Framework ~= 'ESX' then return end

-- Calling Object Framework
local ESX = exports[Config.CoreNameFolders.esx]:getSharedObject() 

-- // Functions \\ --
---@return table ESX.PlayerData
function getPlayerData()
    return ESX.PlayerData
end

---@return boolean isPlayerLoaded
function isLogin()
    local isPlayerLoaded = ESX.IsPlayerLoaded()
    return isPlayerLoaded
end

---@return table ESX
function getCoreObject()
    return ESX
end

-- // Events \\ --
RegisterNetEvent('esx:playerLoaded', function()
    TriggerEvent('sf_lib:client:onPlayerLoaded')
end)

RegisterNetEvent('esx:playerLogout', function()
    TriggerEvent('sf_lib:client:onPlayerUnload')
end)

-- // Handlers \\ --
AddEventHandler('esx:setPlayerData', function(key, value)
    ESX.PlayerData[key] = value

    if key == 'job' then
        TriggerEvent('sf_lib:client:setJobData', ESX.PlayerData.job.name, ESX.PlayerData.job.grade)
    end    
end)
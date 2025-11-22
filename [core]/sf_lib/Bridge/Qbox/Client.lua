-- Check Framework
if Config.Framework ~= 'Qbox' then return end

local PlayerData = {}

-- // Functions \\ --
---@return table PlayerData
function getPlayerData()
    return PlayerData
end

---@return boolean isPlayerLoaded
function isLogin()
    local isPlayerLoaded = LocalPlayer.state.isLoggedIn
    return isPlayerLoaded
end

---@return table QBox
local qbBridge = exports[Config.CoreNameFolders.qb]:GetCoreObject() 
function getCoreObject()
    -- using qbcore bridge in qbox to avoid problem
    return qbBridge
end 

-- Custom function 
---@return table qbShareds
exports('getQBShared', function()
    local qbShareds = qbBridge.Shared
    return qbShareds
end)

-- // Events \\ --
RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
    TriggerEvent('sf_lib:client:onPlayerLoaded')
    PlayerData = exports[Config.CoreNameFolders.qbox]:GetPlayerData()
end)

RegisterNetEvent('QBCore:Client:OnPlayerUnload', function()
    TriggerEvent('sf_lib:client:onPlayerUnload')
    PlayerData = {}
end)

-- // Handlers \\ --
RegisterNetEvent('QBCore:Player:SetPlayerData', function(data)
    PlayerData = data
    TriggerEvent('sf_lib:client:setJobData', PlayerData.job.name, PlayerData.job.grade.level)
end)

AddEventHandler('onResourceStart', function(resource)
    if GetCurrentResourceName() ~= resource then return end
    
    if LocalPlayer.state.isLoggedIn then
        PlayerData = exports[Config.CoreNameFolders.qbox]:GetPlayerData()
    end
end)
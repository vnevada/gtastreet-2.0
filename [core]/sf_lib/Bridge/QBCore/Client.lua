-- Check Framework
if Config.Framework ~= 'QBCore' then return end

-- Calling Object Framework
local QBCore = exports[Config.CoreNameFolders.qb]:GetCoreObject() 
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

---@return table QBCore
function getCoreObject()
    return QBCore
end

-- Custom function 
---@return table qbShareds
exports('getQBShared', function()
    local qbShareds = QBCore.Shared
    return qbShareds
end)

-- // Events \\ --
RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
    TriggerEvent('sf_lib:client:onPlayerLoaded')
    PlayerData = QBCore.Functions.GetPlayerData()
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
        PlayerData = QBCore.Functions.GetPlayerData()
    end
end)
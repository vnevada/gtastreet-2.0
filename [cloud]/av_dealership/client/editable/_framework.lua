-- Retrieve vehicles from your framework shared/vehicles.lua
function getFrameworkVehicles()
    if Config.Framework == "qb" then
        return Core.Shared.Vehicles or {}
    end
    if Config.Framework == "qbox" then
        return exports['qbx_core']:GetVehiclesByName()
    end
    if Config.Framework == "esx" then
        warn("ESX doesn't have any shared vehicles table like qb/qbx")
        return {}
    end
end

function getVehicleInfo(model)
    if Config.Framework == "qb" then
        return Core.Shared.Vehicles[model] or false
    end
    if Config.Framework == "qbox" then
        return exports['qbx_core']:GetVehiclesByName(model)
    end
    if Config.Framework == "esx" then
        warn("ESX doesn't have any shared vehicles table like qb/qbx")
        return false
    end
end

-- Events needed to run checks when a player login, logout or change job

-- For QBCore:
RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function() -- Triggered when a player spawns
    if Config.Framework == "qb" then
        local player = Core.Functions.GetPlayerData()
        updateJob(player.job)
    else
        updateJob(QBX.PlayerData.job)
    end
    init() -- Retrieves all zones data from server
end)

RegisterNetEvent('QBCore:Client:OnJobUpdate', function(JobInfo) -- Triggered when a player job is updated
    updateJob(JobInfo)
end)

RegisterNetEvent('QBCore:Client:OnPlayerUnload', function() -- Triggered when a player logout
    updateJob({})
end)

-- QBox
RegisterNetEvent('qbx_core:client:playerLoggedOut', function() 
    updateJob({})
end)

-- For ESX:
RegisterNetEvent('esx:playerLoaded', function(xPlayer) -- Triggered when a player spawns
    updateJob(xPlayer.job)
    init() -- Retrieves all zones data from server
end)

RegisterNetEvent('esx:onPlayerLogout', function() -- Triggered when a player logout
    updateJob({})
end)

RegisterNetEvent('esx:setJob', function(job) -- Triggered when a player job is updated
    updateJob(job)
end)
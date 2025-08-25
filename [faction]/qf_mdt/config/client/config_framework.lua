local LocalPlayer, RegisterNetEvent, exports, TriggerServerEvent, GetEntityCoords, GetEntityModel, GetPlayerPed, GetActivePlayers, DoesEntityExist, GetEntityType, GetOffsetFromEntityInWorldCoords, StartExpensiveSynchronousShapeTestLosProbe, GetShapeTestResult, vector3, Citizen, PlayerPedId, PlayerId, SetNotificationTextEntry, AddTextComponentString, DrawNotification = LocalPlayer, RegisterNetEvent, exports, TriggerServerEvent, GetEntityCoords, GetEntityModel, GetPlayerPed, GetActivePlayers, DoesEntityExist, GetEntityType, GetOffsetFromEntityInWorldCoords, StartExpensiveSynchronousShapeTestLosProbe, GetShapeTestResult, vector3, Citizen, PlayerPedId, PlayerId, SetNotificationTextEntry, AddTextComponentString, DrawNotification

FRAMEWORK = {}
ESX = {}
QBCore = {}
QBox = {}
PlayerData = {}
VRP = {}

---@return boolean
FRAMEWORK.IsPlayerLoaded = function()
    if Config.Frameworks.ESX.enabled then
        return ESX.IsPlayerLoaded()
    elseif Config.Frameworks.QBCore.enabled then
        return LocalPlayer.state.isLoggedIn
    elseif Config.Frameworks.QBox.enabled then
        return LocalPlayer.state.isLoggedIn
    else
        return true
    end
end

FRAMEWORK.GetPlayerData = function()
    if Config.Frameworks.ESX.enabled then
        return ESX.GetPlayerData()
    elseif Config.Frameworks.QBCore.enabled then
        return QBCore.Functions.GetPlayerData()
    elseif Config.Frameworks.QBox.enabled then
        return QBox.Functions.GetPlayerData()
    else
        return
    end
end

-- === [ADD at ~line 161] Compat faction -> job (CLIENT) ===
local function SyncJobFromFaction()
    PlayerData       = PlayerData or {}
    PlayerData.job   = PlayerData.job or {}

    local fc   = LocalPlayer.state.factionCategory
    local duty = LocalPlayer.state.factionDuty

    if fc == 'police' then
        if duty == false then
            PlayerData.job.name  = 'unemployed'
        else
            PlayerData.job.name  = 'police'
        end
    else
        PlayerData.job.name = 'unemployed'
    end
end

local function listenFactionState()
    local myBag = ('player:%s'):format(GetPlayerServerId(PlayerId()))

    AddStateBagChangeHandler('factionCategory', myBag, function()
        SyncJobFromFaction()
        CLIENT.SetPlayerData()
    end)

    AddStateBagChangeHandler('factionDuty', myBag, function()
        SyncJobFromFaction()
        CLIENT.SetPlayerData()
    end)
end
-- === [END ADD] ===


FRAMEWORK.ShowNotification = function(msg)
    if Config.Frameworks.ESX.enabled then
        return ESX.ShowNotification(msg)
    elseif Config.Frameworks.QBCore.enabled then
        return QBCore.Functions.Notify(msg)
    elseif Config.Frameworks.QBox.enabled then
        return QBox.Functions.Notify(msg)
    else
        SetNotificationTextEntry('STRING')
        AddTextComponentString(msg)
        DrawNotification(0,1)
    end
end

RegisterNetEvent('qf_mdt/showNotification', FRAMEWORK.ShowNotification)

FRAMEWORK.GetMdtPlayerData = function()
    local p = promise.new()
    
    CALLBACKLSPD.TriggerServerCallback('qf_mdt/getMDTData', function(data, notes, annoucements, officers, lastNotes)
        p:resolve({data, notes, annoucements, officers, lastNotes})
    end)

    return Citizen.Await(p)
end

local function GetPlayers(onlyOtherPlayers, returnKeyValue, returnPeds)
    local players, myPlayer = {}, PlayerId()

    for _, player in ipairs(GetActivePlayers()) do
        local ped = GetPlayerPed(player)

        if DoesEntityExist(ped) and ((onlyOtherPlayers and player ~= myPlayer) or not onlyOtherPlayers) then
            if returnKeyValue then
                players[player] = ped
            else
                players[#players + 1] = returnPeds and ped or player
            end
        end
    end

    return players
end

local function GetClosestEntity(entities, isPlayerEntities, coords, modelFilter)
    local closestEntity, closestEntityDistance, filteredEntities = -1, -1, nil

    if coords then
        coords = vector3(coords.x, coords.y, coords.z)
    else
        local playerPed = PlayerPedId()
        coords = GetEntityCoords(playerPed)
    end

    if modelFilter then
        filteredEntities = {}

        for _, entity in pairs(entities) do
            if modelFilter[GetEntityModel(entity)] then
                filteredEntities[#filteredEntities + 1] = entity
            end
        end
    end

    for k, entity in pairs(filteredEntities or entities) do
        local distance = #(coords - GetEntityCoords(entity))

        if closestEntityDistance == -1 or distance < closestEntityDistance then
            closestEntity, closestEntityDistance = isPlayerEntities and k or entity, distance
        end
    end

    return closestEntity, closestEntityDistance
end

local function GetClosestPlayer(coords)
    return GetClosestEntity(GetPlayers(true, true), true, coords, nil)
end

---@param coords vector3
---@return number | nil, number | nil
FRAMEWORK.GetClosestPlayer = function(coords)
    if Config.Frameworks.ESX.enabled then
        return ESX.Game.GetClosestPlayer(coords)
    elseif Config.Frameworks.QBCore.enabled then
        return QBCore.Functions.GetClosestPlayer(coords)
    elseif Config.Frameworks.QBox.enabled then
        return QBox.Functions.GetClosestPlayer(coords)
    else
        GetClosestPlayer(coords)
    end
end

---@return number | nil
FRAMEWORK.GetVehicleInDirection = function()
    if Config.Frameworks.ESX.enabled then
        return ESX.Game.GetVehicleInDirection()
    elseif Config.Frameworks.QBCore.enabled then
        return QBCore.Functions.GetClosestVehicle()
    elseif Config.Frameworks.QBox.enabled then
        return QBox.Functions.GetClosestVehicle()
    else
        local playerPed = PlayerPedId()
        local playerCoords = GetEntityCoords(playerPed)
        local inDirection = GetOffsetFromEntityInWorldCoords(playerPed, 0.0, 5.0, 0.0)
        local rayHandle = StartExpensiveSynchronousShapeTestLosProbe(playerCoords, inDirection, 10, playerPed, 0)
        local _, hit, _, _, entityHit = GetShapeTestResult(rayHandle)

        if hit == 1 and GetEntityType(entityHit) == 2 then
            local entityCoords = GetEntityCoords(entityHit)
            return entityHit, entityCoords
        end

        return nil
    end
end

if Config.Frameworks.ESX.enabled then
    RegisterNetEvent('esx:playerLoaded', function(xPlayer)
        PlayerData = xPlayer

        if not PlayerData then return end
        TriggerServerEvent('qf_mdt/getHours')
    end)

    RegisterNetEvent('esx:setJob', function(job)
        PlayerData.job = job

        if Config.Jobs.OnDuty[PlayerData.job.name] then  CLIENT.SetPlayerData() end
    end)

    RegisterNetEvent('esx:onPlayerLogout', function()
        PlayerData = {}
    end)
elseif Config.Frameworks.QBCore.enabled then
    RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
        PlayerData = FRAMEWORK.GetPlayerData()

        if not PlayerData then return end
        TriggerServerEvent('qf_mdt/getHours')
    end)

    RegisterNetEvent('QBCore:Client:OnJobUpdate', function(JobInfo)
        PlayerData.job = JobInfo
        SyncJobFromFaction()        -- [ADD]
        CLIENT.SetPlayerData()      -- luôn cập nhật vì ta đã ép job theo state
    end)

    RegisterNetEvent('QBCore:Client:OnPlayerUnload', function()
        PlayerData = {}
    end)
elseif Config.Frameworks.QBox.enabled then
    RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
        PlayerData = FRAMEWORK.GetPlayerData()

        if not PlayerData then return end
        TriggerServerEvent('qf_mdt/getHours')
    end)

    RegisterNetEvent('QBCore:Client:OnJobUpdate', function(JobInfo)
        PlayerData.job = JobInfo
        SyncJobFromFaction()        -- [ADD]
        CLIENT.SetPlayerData()      -- luôn cập nhật vì ta đã ép job theo state
    end)

    RegisterNetEvent('QBCore:Client:OnPlayerUnload', function()
        PlayerData = {}
    end)
elseif Config.Frameworks.VRP.enabled then
    RegisterNetEvent('qf_mdt/returnPlayerData', function(data)
        PlayerData = data

        if PlayerData and PlayerData.job and PlayerData.job.name then
            if Config.Jobs.OnDuty[PlayerData.job.name] then
                CLIENT.SetPlayerData()
                TriggerServerEvent('qf_mdt/getHours')
            end
        end
    end)

    RegisterNetEvent('qf_mdt/returnJobStatus', function(hasJob)
        PlayerData.job = { name = hasJob and Config.Jobs.OnDuty[hasJob] or 'none' }
    end)
end

Citizen.CreateThread(function()
    if Config.Frameworks.ESX.enabled then
        ESX = exports['es_extended']['getSharedObject']()
    elseif Config.Frameworks.QBCore.enabled then
        QBCore = exports['qb-core']['GetCoreObject']()
    elseif Config.Frameworks.QBox.enabled then
        QBox = exports['qb-core']['GetCoreObject']()
    elseif Config.Frameworks.VRP.enabled then
        TriggerServerEvent('qf_mdt/requestJobStatus')
    end

    while not FRAMEWORK.IsPlayerLoaded() do
        Citizen.Wait(150)
    end
    
    PlayerData = FRAMEWORK.GetPlayerData()
    SyncJobFromFaction()

    CLIENT.Load()
    CLIENT.SetPlayerData()
end)

CreateThread(listenFactionState)
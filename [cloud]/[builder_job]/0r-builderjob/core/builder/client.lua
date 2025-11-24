local lib = lib
local Utils = require("modules.utils.client")
local Target = require("modules.target.client")
local config = lib.load("config.builder")

BuilderJobClient = {}

local state = {
    employers = {},
    game = {},
}

local function __init_state_game__()
    state.game = {
        scenarioPoints = {},
        scenarioBlips = {},
        completionTargetEmployer = nil,
        scenarioClearingThread = nil,
        givedVehicleKeys = {},
    }
end

local function deleteEmployers()
    for _, employer in ipairs(state.employers) do
        if employer.ped and DoesEntityExist(employer.ped) then
            Target.removeLocalEntity(employer.ped)
            DeletePed(employer.ped)
        end
        if employer.blip and DoesBlipExist(employer.blip) then
            RemoveBlip(employer.blip)
        end
    end
end

local function setupEmployersTargets()
    for _, employer in ipairs(state.employers) do
        if not employer.ped then goto continue end
        if not DoesEntityExist(employer.ped) then goto continue end

        Target.addLocalEntity(employer.ped, {
            {
                label = locale("employer.open_menu"),
                icon = "fa-solid fa-bars",
                distance = 2.5,
                onSelect = function()
                    client.openMenu(true)
                end,
            },
        })

        ::continue::
    end
end

---@param self CPoint
local function onEnterSpawnTaskVehiclePoint(self)
    local meta = self.meta

    local entityModel = type(meta.model) == "string" and GetHashKey(meta.model) or meta.model
    if not IsModelValid(entityModel) then
        Utils.notify(("Invalid vehicle model: %s"):format(tostring(meta.model)), "error", 5000)
        self:remove()
        return
    end

    local employerIndex = meta.employerIndex
    if not employerIndex or not config.employers[employerIndex] then
        Utils.notify(("Invalid employer index for vehicle spawn point: %s")
            :format(tostring(employerIndex)), "error", 5000)
        self:remove()
        return
    end

    local vehicleSpawnPoints = config.employers[employerIndex].vehicleSpawnPoints
    if not vehicleSpawnPoints or #vehicleSpawnPoints == 0 then
        vehicleSpawnPoints = { self.coords }
    end

    -- Spawn noktalarını kontrol ederek boş bir nokta aranıyor
    local spawnPoint = nil
    for i = 1, #vehicleSpawnPoints do
        local testPoint = vehicleSpawnPoints[i]

        local vehicle, _ = lib.getClosestVehicle(vector3(testPoint), 3.0, false)

        if not vehicle then
            spawnPoint = testPoint
            break
        end
    end

    if not spawnPoint then
        spawnPoint = vehicleSpawnPoints[#vehicleSpawnPoints]
    end

    lib.requestModel(entityModel)
    local vehicleEntity = CreateVehicle(entityModel,
        spawnPoint.x, spawnPoint.y, spawnPoint.z, spawnPoint.w or 0.0,
        true, true)
    while not DoesEntityExist(vehicleEntity) do Wait(100) end

    local vehicleNetId = Utils.waitFor(function()
        if not NetworkGetEntityIsNetworked(vehicleEntity) then
            NetworkRegisterEntityAsNetworked(vehicleEntity)
        else
            local netId = VehToNet(vehicleEntity)
            if NetworkDoesNetworkIdExist(netId) then
                return netId
            end
        end
    end, false)

    SetEntityCoords(vehicleEntity, spawnPoint.x, spawnPoint.y, spawnPoint.z)
    SetEntityRotation(vehicleEntity, 0.0, 0.0, spawnPoint.w or 0.0, 2)
    SetModelAsNoLongerNeeded(entityModel)

    Utils.setFuel(vehicleEntity, 100.0)

    self:remove()

    state.game.scenarioPoints["task_vehicle_spawn_" .. meta.vehicleIndex] = nil

    if state.game.scenarioBlips["task_vehicle_spawn_" .. meta.vehicleIndex] then
        RemoveBlip(state.game.scenarioBlips["task_vehicle_spawn_" .. meta.vehicleIndex])
    end

    lib.callback.await(_e("server:builder:onTaskVehicleSpawned"),
        false,
        client.lobby.id,
        {
            vehicleIndex = meta.vehicleIndex,
            vehicleNetId = vehicleNetId,
            model = meta.model,
            spawned = true,
        }
    )
end

local function clearScenarioObjectsInArea()
    if not client.currentTask then return end

    local activeScenarioConfig = BuilderJobClient.getActiveScenarioConfig()
    if not activeScenarioConfig or not activeScenarioConfig.object_clearing then
        return
    end

    for _, clearingData in pairs(activeScenarioConfig.object_clearing) do
        local object = GetClosestObjectOfType(
            clearingData.coords.x,
            clearingData.coords.y,
            clearingData.coords.z,
            5.0,
            clearingData.model,
            false,
            false,
            false
        )
        if DoesEntityExist(object) then
            SetEntityAsMissionEntity(object, true, true)
            DeleteEntity(object)
        end
    end
end

local function stopScenarioClearingThread()
    if state.game.scenarioClearingThread then
        state.game.scenarioClearingThread = nil
    end
end

local function startScenarioClearingThread()
    if state.game.scenarioClearingThread then return end

    local activeScenarioConfig = BuilderJobClient.getActiveScenarioConfig()
    if not activeScenarioConfig or not activeScenarioConfig.object_clearing then
        return
    end

    state.game.scenarioClearingThread = Citizen.CreateThread(function()
        while state.game.scenarioClearingThread do
            Citizen.Wait(5000)
            clearScenarioObjectsInArea()
        end
    end)
end

local function completeBuilderTask()
    local response = lib.callback.await(_e("server:builder:completeTask"), false, {
        lobbyId = client.lobby.id
    })
    if not response then
        Utils.notify(locale("tasks.completion_failed"), "error")
        return
    end

    if not response.success then
        if response.error then
            Utils.notify(response.error, "error")
        else
            Utils.notify(locale("tasks.completion_failed"), "error")
        end
        return
    end

    Utils.notify(response.message or locale("tasks.task_completed_successfully"), "success")
end

function BuilderJobClient.removeGivedVehicleKeys()
    for _, value in pairs(state.game.givedVehicleKeys) do
        Utils.removeVehicleKey(value.plate, NetToVeh(value.netId))
    end
    state.game.givedVehicleKeys = {}
end

function BuilderJobClient.giveVehicleKey(plate, vehicle)
    if not plate or not vehicle then return end

    local keyData = {
        plate = plate,
        netId = VehToNet(vehicle),
    }

    table.insert(state.game.givedVehicleKeys, keyData)
    Utils.giveVehicleKey(plate, vehicle)
end

function BuilderJobClient.getActiveScenarioConfig()
    if not client.currentTask then return {} end
    return config.scenarios[client.currentTask.scenarioDifficulty][client.currentTask.scenarioIndex] or {}
end

function BuilderJobClient.getActiveStepConfig()
    if not client.currentTask then return {} end
    local steps = BuilderJobClient.getActiveScenarioConfig().steps
    if not steps then return nil end
    return steps[client.currentTask.activeStepIndex] or {}
end

function BuilderJobClient.spawnEmployers()
    deleteEmployers()

    for index, employer in ipairs(config.employers) do
        local ped, blip

        ped = Utils.createPed({
            model = employer.pedModel,
            coords = employer.coords,
            freeze = true,
            invincible = true,
            blockevents = true,
        })
        if ped then
            blip = Utils.addBlip(ped, config.blips.employer, false)
        end

        table.insert(state.employers, { index = index, ped = ped, blip = blip, coords = employer.coords })
    end

    setupEmployersTargets()
end

function BuilderJobClient.clear()
    if state.game.scenarioPoints then
        for _, point in pairs(state.game.scenarioPoints) do
            if point and point.remove then
                point:remove()
            end
        end
        state.game.scenarioPoints = {}
    end

    if state.game.scenarioBlips then
        for _, blip in pairs(state.game.scenarioBlips) do
            if blip then
                RemoveBlip(blip)
            end
        end
        state.game.scenarioBlips = {}
    end

    if state.game.completionTargetEmployer then
        Target.removeLocalEntity(state.game.completionTargetEmployer,
            "complete_builder_task", locale("employer.complete_task"))
        state.game.completionTargetEmployer = nil
    end

    if state.game.givedVehicleKeys then
        BuilderJobClient.removeGivedVehicleKeys()
    end

    ObjectPlacementClient.clear()
    PourConcreteClient.clear()
    RepairHydrantsClient.clear()
    RepairElectricBoxClient.clear()
    BuildingWallClient.clear()
    PipeValveOpeningClient.clear()
    BrokenBridgeRepairClient.clear()
    WeldingClient.clear()

    stopScenarioClearingThread()

    __init_state_game__()
end

function BuilderJobClient.onUnload()
    deleteEmployers()
    BuilderJobClient.clear()
end

function BuilderJobClient.isPlayerNearEmployer()
    if not Config.BuilderMenu.requiredMinDistance or Config.BuilderMenu.requiredMinDistance <= 0.1 then
        return true
    end

    local playerPed = cache.ped
    local playerCoords = GetEntityCoords(playerPed)
    for _, employer in ipairs(state.employers) do
        if employer.ped then
            local employerCoords = GetEntityCoords(employer.ped)
            if #(playerCoords - vector3(employerCoords)) <= Config.BuilderMenu.requiredMinDistance then
                return true
            end
        end
    end
    return false
end

function BuilderJobClient.getNearestEmployer()
    local nearestEmployer = nil
    local nearestDistance = math.huge

    local playerPed = cache.ped
    local playerCoords = GetEntityCoords(playerPed)
    for _, employer in ipairs(state.employers) do
        if employer.ped then
            local employerCoords = employer.coords
            local distance = #(playerCoords - vector3(employerCoords))
            if distance < nearestDistance then
                nearestDistance = distance
                nearestEmployer = employer
            end
        end
    end

    return nearestEmployer, nearestDistance
end

function BuilderJobClient.load()
    BuilderJobClient.spawnEmployers()

    -- Oyuncu yeniden bağlandığında aktif görevi kontrol ediliyor
    lib.callback(_e("server:lobby:getPlayerActiveTask"), false, function(activeTaskData)
        if activeTaskData and activeTaskData.currentTask then
            -- state update
            __init_state_game__()
            client.lobby = activeTaskData.lobby
            client.currentTask = activeTaskData.currentTask

            -- UI güncelle
            client.setInfoBoxDisabledState(false)
            client.sendReactMessage("ui:setCurrentTask", client.currentTask)
            client.sendReactMessage("ui:setLobby", client.lobby)
            client.sendReactMessage("ui:setInfoBox", {
                hidden = true,
                title = client.currentTask.infoBox and client.currentTask.infoBox.title or "",
                texts = client.currentTask.infoBox and client.currentTask.infoBox.texts or {},
            })
            client.sendReactMessage("ui:setScoreBox", true)

            -- Task araçları spawn edilmişse onları restore et
            if client.currentTask.game and client.currentTask.game.taskVehicles then
                for vehicleIndex, vehicleData in pairs(client.currentTask.game.taskVehicles) do
                    if vehicleData.spawned and vehicleData.vehicleNetId then
                        local isNetIdStillValid = lib.callback.await(
                            _e("server:isNetworkIdValid"),
                            false,
                            vehicleData.vehicleNetId
                        )

                        if isNetIdStillValid then
                            Citizen.CreateThread(function()
                                local entity = Utils.waitFor(function()
                                    if NetworkDoesEntityExistWithNetworkId(vehicleData.vehicleNetId) then
                                        local entity = NetToVeh(vehicleData.vehicleNetId)
                                        if DoesEntityExist(entity) then return entity end
                                    end
                                end, false)

                                if entity then
                                    state.game.scenarioBlips["task_vehicle_spawn_" .. vehicleIndex] =
                                        Utils.addBlip(entity, config.blips.vehicle, true)
                                    BuilderJobClient.giveVehicleKey(GetVehicleNumberPlateText(entity), entity)
                                end
                            end)
                        end
                    end
                end
            end

            if client.currentTask.activeStepIndex then
                BuilderJobClient.initActiveStep(client.currentTask.activeStepIndex)
            end

            if client.currentTask.isCompleted then
                local nearestEmployer, nearestDistance = BuilderJobClient.getNearestEmployer()
                if nearestEmployer then
                    SetNewWaypoint(nearestEmployer.coords.x, nearestEmployer.coords.y)
                    if nearestEmployer.ped and DoesEntityExist(nearestEmployer.ped) then
                        state.game.completionTargetEmployer = nearestEmployer.ped
                        Target.addLocalEntity(nearestEmployer.ped, {
                            {
                                name = "complete_builder_task",
                                label = locale("employer.complete_task"),
                                icon = "fa-solid fa-clipboard-check",
                                onSelect = function()
                                    if client.lobby.owner == cache.serverId then
                                        completeBuilderTask()
                                    else
                                        Utils.notify(locale("tasks.only_leader_can_complete"), "error")
                                    end
                                end,
                                canInteract = function(entity, distance)
                                    return distance < 3.0 and client.currentTask and client.currentTask.isCompleted
                                end,
                            },
                        })
                    end
                end
            end

            local activeScenarioConfig = BuilderJobClient.getActiveScenarioConfig()
            if activeScenarioConfig and activeScenarioConfig.object_clearing then
                clearScenarioObjectsInArea()
                startScenarioClearingThread()
            end

            Utils.notify(locale("tasks.task_restored_reconnected"), "success", 4000)
        end
    end)
end

function BuilderJobClient.initActiveStep(activeStepIndex)
    if not activeStepIndex then return end

    local activeStepKey = client.currentTask and client.currentTask.scenario and
        client.currentTask.scenario.steps and
        client.currentTask.scenario.steps[activeStepIndex] and
        client.currentTask.scenario.steps[activeStepIndex].key

    if not activeStepKey then return end

    if activeStepKey == "object_placement" then
        ObjectPlacementClient.init()
    elseif activeStepKey == "pour_concrete" then
        PourConcreteClient.init()
    elseif activeStepKey == "repair_hydrants" then
        RepairHydrantsClient.init()
    elseif activeStepKey == "repair_electric_box" then
        RepairElectricBoxClient.init()
    elseif activeStepKey == "building_wall" then
        BuildingWallClient.init()
    elseif activeStepKey == "pipe_valve_opening" then
        PipeValveOpeningClient.init()
    elseif activeStepKey == "broken_bridge_repair" then
        BrokenBridgeRepairClient.init()
    elseif activeStepKey == "welding" then
        WeldingClient.init()
    end
end

function BuilderJobClient.stopCompletedStep(completedStepIndex)
    local completedStepKey = client.currentTask and client.currentTask.scenario and
        client.currentTask.scenario.steps and
        client.currentTask.scenario.steps[completedStepIndex] and
        client.currentTask.scenario.steps[completedStepIndex].key

    if not completedStepKey then return end

    if completedStepKey == "object_placement" then
        ObjectPlacementClient.clear(true)
    elseif completedStepKey == "pour_concrete" then
        PourConcreteClient.clear(true)
    elseif completedStepKey == "repair_hydrants" then
        RepairHydrantsClient.clear(true)
    elseif completedStepKey == "repair_electric_box" then
        RepairElectricBoxClient.clear(true)
    elseif completedStepKey == "building_wall" then
        BuildingWallClient.clear(true)
    elseif completedStepKey == "pipe_valve_opening" then
        PipeValveOpeningClient.clear(true)
    elseif completedStepKey == "broken_bridge_repair" then
        BrokenBridgeRepairClient.clear(true)
    elseif completedStepKey == "welding" then
        WeldingClient.clear(true)
    end
end

function BuilderJobClient.onTaskStarted()
    local currentTask = client.currentTask
    if not currentTask then return end

    if currentTask.scenario.vehicles then
        for vehicleIndex, vehicleInfo in ipairs(currentTask.scenario.vehicles) do
            if client.lobby.owner == cache.serverId then
                local nearestEmployer = BuilderJobClient.getNearestEmployer()
                if nearestEmployer then
                    local vehicleSpawnPoints = config.employers[nearestEmployer.index].vehicleSpawnPoints
                    local pointCoords = vehicleSpawnPoints[((vehicleIndex - 1) % #vehicleSpawnPoints) + 1]
                    local point = lib.points.new({
                        coords = pointCoords,
                        distance = 50.0,
                        meta = {
                            model = vehicleInfo.model,
                            employerIndex = nearestEmployer.index,
                            vehicleIndex = vehicleIndex,
                        },
                        onEnter = onEnterSpawnTaskVehiclePoint,
                    })
                    state.game.scenarioPoints["task_vehicle_spawn_" .. vehicleIndex] = point
                    state.game.scenarioBlips["task_vehicle_spawn_" .. vehicleIndex] =
                        Utils.addBlip(pointCoords, config.blips.vehicle, true)
                end
            end
        end
    end

    local activeScenarioConfig = BuilderJobClient.getActiveScenarioConfig()
    if activeScenarioConfig and activeScenarioConfig.object_clearing then
        clearScenarioObjectsInArea()
        startScenarioClearingThread()
    end

    Utils.notify(locale("tasks.task_started"), "success")
end

RegisterNUICallback("nui:builder:startTask", function(data, resultCallback)
    if client.currentTask then
        client.sendReactAlert(locale("tasks.party_already_in_task"), "error")
        return resultCallback(false)
    end

    if not BuilderJobClient.getNearestEmployer() then
        client.sendReactAlert(locale("not_near_employer"), "error")
        return resultCallback(false)
    end

    local response = lib.callback.await(_e("server:builder:startTask"), false, {
        difficulty = data.difficulty or "easy",
        lobbyId = client.lobby.id
    })

    if not response then
        client.sendReactAlert(locale("tasks.start_failed"), "error")
        resultCallback(false)
        return
    end

    if not response.success then
        if response.message then
            client.sendReactAlert(response.message, "error")
        end
        resultCallback(false)
        return
    end

    client.hideUI()

    resultCallback(true)
end)

RegisterNUICallback("nui:builder:stopTask", function(_, resultCallback)
    local response = lib.callback.await(_e("server:builder:stopTask"), false, {
        lobbyId = client.lobby.id
    })

    if not response then
        resultCallback(false)
        return
    end

    if not response.success then
        if response.message then
            client.sendReactAlert(response.message, "error")
        end
        resultCallback(false)
        return
    end

    client.hideUI()

    resultCallback(true)
end)

RegisterNetEvent(_e("client:builder:taskStarted"), function(data)
    if not data then return end
    if not data.lobbyId or not data.currentTask then return end

    __init_state_game__()

    client.currentTask = data.currentTask

    BuilderJobClient.onTaskStarted()

    client.setInfoBoxDisabledState(false)
    client.sendReactMessage("ui:setCurrentTask", client.currentTask)
    client.sendReactMessage("ui:setInfoBox", {
        hidden = true,
        title = client.currentTask.infoBox and client.currentTask.infoBox.title or "",
        texts = client.currentTask.infoBox and client.currentTask.infoBox.texts or {},
    })
    client.sendReactMessage("ui:setScoreBox", true)

    if Config.JobClothing and Config.JobClothing.active then
        client.setOutfit(Config.JobClothing.outfit or {})
    end
end)

RegisterNetEvent(_e("client:builder:taskStopped"), function(data)
    if not data then return end
    if not data.lobbyId then return end
    if not client.lobby or client.lobby.id ~= data.lobbyId then
        return
    end

    client.setInfoBoxDisabledState(true)
    client.sendReactMessage("ui:setInfoBox", nil)
    client.sendReactMessage("ui:setCurrentTask", nil)
    client.sendReactMessage("ui:setScoreBox", false)

    client.currentTask = nil

    BuilderJobClient.clear()

    Utils.notify(locale("tasks.stopped"), "inform", 4000)
    if Config.JobClothing and Config.JobClothing.active then
        client.setOutfit(false)
    end
end)

RegisterNetEvent(_e("client:builder:onTaskVehicleSpawned"), function(lobbyId, data, allVehiclesSpawned)
    if not data then return end
    if not data.vehicleIndex then return end

    if not client.lobby or client.lobby.id ~= lobbyId then
        return
    end

    client.currentTask.game.taskVehicles = client.currentTask.game.taskVehicles or {}
    client.currentTask.game.taskVehicles[data.vehicleIndex] = data

    Citizen.CreateThread(function()
        local entity = Utils.waitFor(function()
            if NetworkDoesEntityExistWithNetworkId(data.vehicleNetId) then
                local entity = NetToVeh(data.vehicleNetId)
                if DoesEntityExist(entity) then return entity end
            end
        end, false)

        BuilderJobClient.giveVehicleKey(GetVehicleNumberPlateText(entity), entity)

        state.game.scenarioBlips["task_vehicle_spawn_" .. data.vehicleIndex] =
            Utils.addBlip(entity, config.blips.vehicle)
    end)

    if allVehiclesSpawned then
        BuilderJobClient.initActiveStep(client.currentTask.activeStepIndex)
    end
end)

RegisterNetEvent(_e("client:builder:activeStepCompleted"), function(data)
    if not data then return end
    if not data.lobbyId or not data.newActiveStepIndex then return end
    if not client.lobby or client.lobby.id ~= data.lobbyId then
        return
    end

    BuilderJobClient.stopCompletedStep(data.completedStepIndex)
    client.currentTask = data.currentTask
    BuilderJobClient.initActiveStep(data.newActiveStepIndex)

    client.sendReactMessage("ui:setCurrentTask", client.currentTask)
    client.sendReactMessage("ui:setInfoBox", {
        hidden = true,
        title = client.currentTask.infoBox and client.currentTask.infoBox.title or "",
        texts = client.currentTask.infoBox and client.currentTask.infoBox.texts or {},
    })

    Utils.notify(locale("tasks.step_completed"), "success", 4000)
end)

RegisterNetEvent(_e("client:builder:taskCompleted"), function(data)
    if not data then return end
    if not data.lobbyId then return end
    if not client.lobby or client.lobby.id ~= data.lobbyId then
        return
    end

    if data.completedStepIndex then
        BuilderJobClient.stopCompletedStep(data.completedStepIndex)
    end

    client.currentTask = data.currentTask

    client.sendReactMessage("ui:setCurrentTask", client.currentTask)
    client.sendReactMessage("ui:setInfoBox", {
        hidden = true,
        title = client.currentTask.infoBox and client.currentTask.infoBox.title or "",
        texts = client.currentTask.infoBox and client.currentTask.infoBox.texts or {},
    })

    local nearestEmployer, nearestDistance = BuilderJobClient.getNearestEmployer()
    if nearestEmployer then
        SetNewWaypoint(nearestEmployer.coords.x, nearestEmployer.coords.y)

        if nearestEmployer.ped and DoesEntityExist(nearestEmployer.ped) then
            state.game.completionTargetEmployer = nearestEmployer.ped
            Target.addLocalEntity(nearestEmployer.ped, {
                {
                    name = "complete_builder_task",
                    label = locale("employer.complete_task"),
                    icon = "fa-solid fa-clipboard-check",
                    onSelect = function()
                        if client.lobby.owner == cache.serverId then
                            completeBuilderTask()
                        else
                            Utils.notify(locale("tasks.only_leader_can_complete"), "error")
                        end
                    end,
                    canInteract = function(entity, distance)
                        return distance < 3.0 and client.currentTask and client.currentTask.isCompleted
                    end,
                },
            })
        end
    end

    Utils.notify(locale("tasks.all_steps_completed_notify"), "success", 6000)
end)

RegisterNetEvent(_e("client:builder:rewardReceived"), function(rewards)
    if not rewards then return end

    local rewardText = locale("tasks.reward_received") .. "\n"

    if rewards.money and rewards.money > 0 then
        rewardText = rewardText .. locale("tasks.money_reward", rewards.money) .. "\n"
    end

    if rewards.experience and rewards.experience > 0 then
        rewardText = rewardText .. locale("tasks.experience_reward", rewards.experience) .. "\n"
    end

    if rewards.items and #rewards.items > 0 then
        for _, item in pairs(rewards.items) do
            rewardText = rewardText .. locale("tasks.item_reward", item.count, item.name) .. "\n"
        end
    end

    Utils.notify(rewardText, "success", 8000)
end)

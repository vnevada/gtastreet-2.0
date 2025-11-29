local lib = lib
local config = lib.load("config.builder")
local Inventory = require "modules.inventory.server"
local Utils = require "modules.utils.server"

local ESX = exports['es_extended']:getSharedObject()

local vCore
CreateThread(function()
    while GetResourceState('vCore') ~= 'started' do
        Wait(100)
    end

    repeat
        vCore = exports['vCore']:getCore()
        Wait(100)
    until vCore ~= nil

    print('[v] vCore loaded successfully!')
end)



BuilderJobServer = {}

local cooldownPlayers = {}
local activeScenarios = {}

local function setPlayerCooldownForTask(source, durationInSeconds)
    cooldownPlayers[source] = os.time() + durationInSeconds
end

local function isPlayerInCooldownForTask(source)
    local playerCooldown = cooldownPlayers[source]
    if not playerCooldown then return false end

    if os.time() < playerCooldown then
        return true
    else
        cooldownPlayers[source] = nil
        return false
    end
end

local function getAvailableScenario(difficulty)
    local selectedScenario = nil
    local selectedScenarioIndex = nil

    local availableScenarios = config.scenarios[difficulty]
    if not availableScenarios or #availableScenarios == 0 then
        return nil, nil
    end

    local inactiveScenarios = {}
    for scenarioId, scenario in pairs(availableScenarios) do
        if not scenario.disabled then
            local scenarioKey = difficulty .. "_" .. scenarioId
            if not activeScenarios[scenarioKey] then
                table.insert(inactiveScenarios, {
                    index = scenarioId,
                    scenario = scenario
                })
            end
        end
    end

    if #inactiveScenarios == 0 then
        return nil, nil
    end

    local randomIndex = math.random(1, #inactiveScenarios)
    local selectedData = inactiveScenarios[randomIndex]

    selectedScenario = selectedData.scenario
    selectedScenarioIndex = selectedData.index

    return selectedScenario, selectedScenarioIndex
end

local function releaseScenario(scenarioKey)
    if activeScenarios[scenarioKey] then
        activeScenarios[scenarioKey] = nil
    end
end

function BuilderJobServer.getScenarioConfig(difficulty, scenarioIndex)
    return config.scenarios[difficulty][scenarioIndex] or {}
end

function BuilderJobServer.getStepConfig(difficulty, scenarioIndex, stepIndex)
    local steps = BuilderJobServer.getScenarioConfig(difficulty, scenarioIndex).steps
    if not steps then return nil end
    return steps[stepIndex]
end

function BuilderJobServer.clearLobbyGameState(lobbyId)
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return end
    if not lobby.currentTask then return end

    if lobby.currentTask.game.taskVehicles then
        local taskVehicles = lobby.currentTask.game.taskVehicles
        local netIds = {}
        for _, data in pairs(taskVehicles) do
            table.insert(netIds, data.vehicleNetId)
        end
        Utils.deleteNetworkedObject(netIds)
    end

    ObjectPlacementServer.clear(lobbyId)
    RepairHydrantsServer.clear(lobbyId)
    PourConcreteServer.clear(lobbyId)
    RepairElectricBoxServer.clear(lobbyId)
    BuildingWallServer.clear(lobbyId)
    PipeValveOpeningServer.clear(lobbyId)
    BrokenBridgeRepairServer.clear(lobbyId)
    WeldingServer.clear(lobbyId)

    lobby.currentTask.game = {}
end

function BuilderJobServer.clearAllLobbies()
    local lobbies = Lobby.getAll()
    for _, lobby in pairs(lobbies) do
        if lobby.currentTask then
            local scenarioKey = lobby.currentTask.scenarioKey
            releaseScenario(scenarioKey)
            BuilderJobServer.clearLobbyGameState(lobby.id)
            lobby.currentTask = nil
        end
    end
end

function BuilderJobServer.completeActiveStep(lobbyId)
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return false end
    if not lobby.currentTask then return false end

    local scenario = lobby.currentTask.scenario
    if not scenario then return false end

    local activeStepIndex = lobby.currentTask.activeStepIndex
    local activeStep = scenario.steps[activeStepIndex]

    if not activeStep then return false end
    activeStep.done = true

    local nextStepIndex = nil
    local nextStep = nil
    for stepIndex, stepValue in pairs(scenario.steps) do
        if not stepValue.disabled then
            if not stepValue.done and not nextStep then
                nextStepIndex = stepIndex
                nextStep = stepValue
            end
        end
        if nextStep then break end
    end

    if nextStep then
        lobby.currentTask.activeStepIndex = nextStepIndex
        lobby.currentTask.infoBox = {
            title = nextStep.label,
            texts = nextStep.infoTexts
        }

        for _, member in pairs(lobby.members) do
            TriggerClientEvent(_e("client:builder:activeStepCompleted"), member.source, {
                lobbyId = lobbyId,
                completedStepIndex = activeStepIndex,
                newActiveStepIndex = nextStepIndex,
                currentTask = lobby.currentTask
            })
        end
    else
        lobby.currentTask.activeStepIndex = nil
        lobby.currentTask.isCompleted = true
        lobby.currentTask.infoBox = {
            title = locale("tasks.all_steps_completed"),
            texts = {
                locale("tasks.return_to_employer"),
                locale("tasks.leader_can_end_task")
            }
        }

        for _, member in pairs(lobby.members) do
            TriggerClientEvent(_e("client:builder:taskCompleted"), member.source, {
                lobbyId = lobbyId,
                currentTask = lobby.currentTask,
                completedStepIndex = activeStepIndex
            })
        end
    end

    return true
end

lib.callback.register(_e("server:builder:startTask"), function(source, data)
    local lobbyId = data.lobbyId
    local difficulty = data.difficulty or "easy"

    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then
        lobby = Lobby.create(source)
        lobbyId = lobby.id
        TriggerClientEvent(_e("client:lobby:setPlayerLobby"), source, lobby)
    end

    if lobby.owner ~= source then
        return { success = false, message = locale("lobby.you_are_not_leader") }
    end
    if lobby.currentTask then
        return { success = false, message = locale("tasks.party_already_in_task") }
    end

    local selectedScenario, selectedScenarioIndex = getAvailableScenario(difficulty)
    if not selectedScenario then
        return { success = false, message = locale("tasks.no_scenarios_available") }
    end

    if not Config.debug then
        if selectedScenario.teamSize then
            if selectedScenario.teamSize.min and #lobby.members < selectedScenario.teamSize.min then
                return { success = false, message = locale("tasks.not_enough_players", selectedScenario.teamSize.min) }
            end
            if selectedScenario.teamSize.max and #lobby.members > selectedScenario.teamSize.max then
                return { success = false, message = locale("tasks.too_many_players", selectedScenario.teamSize.max) }
            end
        end
        for _, member in pairs(lobby.members) do
            if isPlayerInCooldownForTask(member.source) then
                return { success = false, message = locale("lobby.member_is_cooldown", member.name) }
            end
        end
    end

    local selectedScenarioClone = lib.table.deepclone(selectedScenario)
    local activeStep = nil
    local activeStepIndex = nil

    for stepIndex, stepValue in pairs(selectedScenarioClone.steps) do
        if not stepValue.disabled then
            if not activeStep then
                activeStepIndex = stepIndex
                activeStep = stepValue
            end
        end
        stepValue.done = false
    end

    local scenarioKey = difficulty .. "_" .. selectedScenarioIndex
    activeScenarios[scenarioKey] = {
        lobbyId = lobbyId,
        startTime = os.time(),
        difficulty = difficulty,
        scenarioIndex = selectedScenarioIndex
    }

    lobby.currentTask = {
        scenarioDifficulty = difficulty,
        scenarioIndex = selectedScenarioIndex,
        scenarioKey = scenarioKey,
        scenario = selectedScenarioClone,
        activeStepIndex = activeStepIndex,
        infoBox = { title = activeStep.label, texts = activeStep.infoTexts },
        game = {}
    }

    for _, member in pairs(lobby.members) do
        TriggerClientEvent(_e("client:builder:taskStarted"), member.source, {
            lobbyId = lobbyId,
            currentTask = lobby.currentTask,
            infoBoxProgress = {
                current = 1,
                total = #lobby.currentTask.scenario.steps
            }
        })
    end

    return { success = true }
end)

lib.callback.register(_e("server:builder:stopTask"), function(source, data)
    local lobbyId = data.lobbyId

    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then
        return { success = false, message = locale("lobby.not_in_lobby") }
    end

    if lobby.owner ~= source then
        return { success = false, message = locale("lobby.you_are_not_leader") }
    end
    if not lobby.currentTask then
        return { success = false, message = locale("tasks.no_active_task") }
    end

    local scenarioKey = lobby.currentTask.scenarioKey
    releaseScenario(scenarioKey)

    local scenarioConfig = lobby.currentTask.scenario

    BuilderJobServer.clearLobbyGameState(lobbyId)

    for _, member in pairs(lobby.members) do
        if scenarioConfig.cooldown and scenarioConfig.cooldown > 0 then
            setPlayerCooldownForTask(member.source, scenarioConfig.cooldown)
        end
        TriggerClientEvent(_e("client:builder:taskStopped"), member.source, {
            lobbyId = lobbyId
        })
        Lobby.resetMemberScore(lobbyId, member.source)
    end

    lobby.currentTask = nil

    return { success = true }
end)

lib.callback.register(_e("server:builder:completeTask"), function(source, data)
    local lobbyId = data.lobbyId

    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then
        return { success = false, message = locale("lobby.not_in_lobby") }
    end

    if lobby.owner ~= source then
        return { success = false, message = locale("lobby.you_are_not_leader") }
    end

    if not lobby.currentTask then
        return { success = false, message = locale("tasks.no_active_task") }
    end

    if not lobby.currentTask.isCompleted then
        return { success = false, message = locale("tasks.task_not_completed") }
    end

    local scenario = lobby.currentTask.scenario
    local rewards = scenario.rewards

    -- Base reward amounts (calculated once)
    local baseMoneyAmount = rewards.money and math.random(rewards.money.min, rewards.money.max) or 0
    local baseExpAmount = rewards.experience and math.random(rewards.experience.min, rewards.experience.max) or 0

    -- Sort members by score for bonus calculation
    local sortedMembers = {}
    for _, member in pairs(lobby.members) do
        table.insert(sortedMembers, member)
    end

    -- Sort by score descending (highest score first)
    table.sort(sortedMembers, function(a, b)
        return (a.score or 0) > (b.score or 0)
    end)

    -- Define bonus percentages based on team size and rank
    local function getBonusPercentage(teamSize, rank)
        if teamSize < 2 then
            return 0                        -- No bonus for solo players
        elseif teamSize == 2 then
            if rank == 1 then return 5 end  -- 1st place gets 5%
        elseif teamSize == 3 then
            if rank == 1 then return 8 end  -- 1st place gets 8%
            if rank == 2 then return 5 end  -- 2nd place gets 5%
        elseif teamSize >= 4 then
            if rank == 1 then return 12 end -- 1st place gets 12%
            if rank == 2 then return 8 end  -- 2nd place gets 8%
            if rank == 3 then return 5 end  -- 3rd place gets 5%
        end
        return 0                            -- No bonus for other ranks
    end

    local teamSize = #sortedMembers
    local memberLogs = {}


    for rank, member in ipairs(sortedMembers) do
        local memberSource = member.source
        local bonusPercentage = getBonusPercentage(teamSize, rank)
        local xPlayer = ESX.GetPlayerFromId(memberSource)
        

        -- Calculate final amounts with bonus
        local finalMoneyAmount = math.floor(baseMoneyAmount * (1 + bonusPercentage / 100))
        local finalExpAmount = math.floor(baseExpAmount * (1 + bonusPercentage / 100))

        -- money_reward
        if rewards.money and finalMoneyAmount > 0 then
            if Config.CleanMoney.isItem then
                Inventory.giveItem(memberSource, Config.CleanMoney.itemName, finalMoneyAmount)
            else
                server.playerAddMoney(memberSource, Config.CleanMoney.accountName, finalMoneyAmount)
            end
        end

        -- experience_reward
        if rewards.experience and finalExpAmount > 0 then
            Profile.giveExp(memberSource, finalExpAmount)
            Profile.update(memberSource)
        end

        -- item_rewards
        if rewards.items and #rewards.items > 0 then
            for _, item in pairs(rewards.items) do
                Inventory.giveItem(memberSource, item.name, item.count)
            end
        end

        if scenario.cooldown and scenario.cooldown > 0 then
            setPlayerCooldownForTask(memberSource, scenario.cooldown)
        end

        TriggerClientEvent(_e("client:builder:rewardReceived"), memberSource, {
            money = finalMoneyAmount,
            experience = finalExpAmount,
            items = rewards.items or {},
            bonusPercentage = bonusPercentage,
            rank = rank
        })

        local entry = ("%d. - %s (%s)\nMoney: $%s, EXP: %s (Bonus: %s%%)\n"):format(rank, xPlayer.getName() or "Unknown", xPlayer.identifier or "Unknown", finalMoneyAmount, finalExpAmount, bonusPercentage)
        table.insert(memberLogs, entry)
    end

    if #memberLogs > 0 then
        vCore.Discord.Log({
            webhook = "https://discord.com/api/webhooks/1444287912366706702/NhcSpCHWZXnIpLj99u3AhU_PBzLYux1ZH4uf3JXLxSczj4sP0vSMGJ6Ddt__An0VPmtg",
            name = "Builder Job Logs",
            color = "green",
            title = ('🏗️ Team Reward: %d Player(s) Completed Task'):format(teamSize),
            content = table.concat(memberLogs, "\n\n"),
            fields = {
                { name = "Session Info", value = ("Lobby ID: `%s`\nScenario: `%s`"):format(lobbyId, lobby.currentTask.scenarioKey or "Unknown"), inline = false }
            }
        })
    end

    local scenarioKey = lobby.currentTask.scenarioKey
    releaseScenario(scenarioKey)

    BuilderJobServer.clearLobbyGameState(lobbyId)

    for _, member in pairs(lobby.members) do
        TriggerClientEvent(_e("client:builder:taskStopped"), member.source, {
            lobbyId = lobbyId,
            completed = true
        })
        Lobby.resetMemberScore(lobbyId, member.source)
    end

    lobby.currentTask = nil

    return { success = true }
end)

lib.callback.register(_e("server:builder:onTaskVehicleSpawned"), function(source, lobbyId, data)
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return false end

    if not lobby.currentTask then
        return false
    end

    if lobby.owner ~= source then
        return false
    end

    lobby.currentTask.game.taskVehicles = lobby.currentTask.game.taskVehicles or {}
    lobby.currentTask.game.taskVehicles[data.vehicleIndex] = data

    local allVehiclesSpawned = false
    local spawnedVehicleCount = 0
    for _, _ in pairs(lobby.currentTask.game.taskVehicles) do
        spawnedVehicleCount = spawnedVehicleCount + 1
    end

    if #lobby.currentTask.scenario.vehicles == spawnedVehicleCount then
        allVehiclesSpawned = true
    end

    for _, member in pairs(lobby.members) do
        TriggerClientEvent(_e("client:builder:onTaskVehicleSpawned"), member.source,
            lobbyId, data, allVehiclesSpawned)
    end

    return true
end)

if Config.debug then
    lib.addCommand("nextstep", {
        help = "next step in the builder task",
        restricted = "group.admin",
    }, function(source)
        local lobbyId = Lobby.isPlayerInAnyLobby(source)
        if not lobbyId then
            TriggerClientEvent("chat:addMessage", source, {
                color = { 255, 0, 0 },
                multiline = true,
                args = { "System", "You are not in any lobby!" }
            })
            return
        end

        local lobby = Lobby.getLobbyById(lobbyId)
        if not lobby or not lobby.currentTask then
            TriggerClientEvent("chat:addMessage", source, {
                color = { 255, 0, 0 },
                multiline = true,
                args = { "System", "No active task found!" }
            })
            return
        end

        local success = BuilderJobServer.completeActiveStep(lobbyId)
        if success then
            TriggerClientEvent("chat:addMessage", source, {
                color = { 0, 255, 0 },
                multiline = true,
                args = { "System", "Successfully moved to next step!" }
            })
        else
            TriggerClientEvent("chat:addMessage", source, {
                color = { 255, 0, 0 },
                multiline = true,
                args = { "System", "Failed to complete current step!" }
            })
        end
    end)
end

Minigames = {}
Minigames.__index = Minigames

local result = nil

function Minigames.new()
    local self = setmetatable({}, Minigames)
    return self
end

function Minigames:StartMinigame(type)
    if not type then return end

    result = nil

    local player = Cache.Player
    if not player then return end

    local playerSkill = player.skills[type]
    if not playerSkill then
        playerSkill = {
            Level = 1,
            XP = 0,
            LastChanged = 0
        }
    end

    if not Interface.States.loaded then 
        SendNUIMessage({ type = "loadLocale", data = lib.Locale("ui") })
        Interface.States.loaded = true
    end

    local optionData = Config.Minigames[type]
    local skillData = Config.Skills[type].Levels[playerSkill.Level]
    if not skillData then return end

    local minigameData = {
        wirepuzzle = function()
            return {
                tools = optionData.tools,
                tasks = optionData.tasks,
c
            }
        end,
        fuzepattern = function()
            return {
                patternLength = skillData.patternLength,
                maxLevel = skillData.maxLevel,
                patternsToComplete = skillData.patternsToComplete
            }
        end,
        distributor = function()
            return {
                generators = optionData.generators,
                consumers = optionData.consumers,
                maxOutageTime = skillData.maxOutageTime,
            }
        end,
        cables = function()
            return {
                cableSpeed = skillData.cableSpeed,
                maxMissedDefects = skillData.maxMissedDefects,
                totalDefectsToSpawn = skillData.totalDefectsToSpawn,
                scannerPosition = skillData.scannerPosition,
            }
        end,
        tools = function()
            return {
                timePerTask = skillData.timePerTask,
                tasksToComplete = skillData.tasksToComplete,
                tools = Config.Minigames[type].tools,
                tasks = Config.Minigames[type].tasks,
            }
        end
    }

    SendNUIMessage({
        type = type.."Data",
        value = minigameData[type]()
    })

    SendNUIMessage({
        type = "showMinigame",
        name = type
    })

    SetNuiFocus(true, true)

    while result == nil do
        Wait(1000)
    end

    return result
end

function Minigames:StopMinigame(success)
    SetNuiFocus(false, false)

    SendNUIMessage({
        type = "showMinigame",
        name = false
    })

    result = success
end

-- Create a global instance
Minigames = Minigames.new()
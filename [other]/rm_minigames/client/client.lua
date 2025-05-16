local success = 'idle'

RegisterNUICallback('getLocales', function(data, cb)
    return cb(Strings)
end)

copyTable = function(obj)
    if type(obj) ~= 'table' then return obj end
    local res = {}
    for k, v in pairs(obj) do res[copyTable(k)] = copyTable(v) end
    return res
end

local function uuid()
    local template = 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'
    return string.gsub(template, '[xy]', function(c)
        local v = (c == 'x') and math.random(0, 0xf) or math.random(8, 0xb)
        return string.format('%x', v)
    end)
end

DrawScreenText = function(text, scale, posX, posY, color)
    SetTextFont(0)
    SetTextScale(scale, scale)
    SetTextDropShadow(0, 0, 0, 0, 0)
    SetTextColour(color[1], color[2], color[3], 255)
    BeginTextCommandDisplayText('STRING')
    AddTextComponentSubstringPlayerName(text)
    EndTextCommandDisplayText(posX, posY)
end

SecondsToClock = function(seconds)
    seconds = tonumber(seconds)
    if seconds <= 0 then
        return '00:00'
    else
        local mins = string.format('%02.f', math.floor(seconds / 60))
        local secs = string.format('%02.f', math.floor(seconds - mins * 60))
        return string.format('%s:%s', mins, secs)
    end
end

getRandomLetter = function(letters)
    for k, v in pairs(letters) do
        local randomIndex = math.random(1, #letters)
        if letters[randomIndex] then
            return randomIndex
        end
    end
end

exports('typingGame', function(difficulty, duration)
    local data = Config.typingGame
    if not data.initialSequences or not next(data.initialSequences) then
        return
    end

    local sequence = {}
    local dummy = copyTable(data.initialSequences)
    local duration = duration or data.duration
    local count = data.difficulty[difficulty] or 6

    repeat
        local index = getRandomLetter(dummy)
        if index then
            sequence[#sequence + 1] = dummy[index]
            table.remove(dummy, index)
        end
        Citizen.Wait(10)
    until #sequence == count

    success = 'idle'

    SetNuiFocus(true, true)
    SendNUIMessage({
        type = 'LoadMinigame',
        minigame = {
            name = 'typinggame',
            props = {
                initialSequence = sequence,
                duration = duration,
            },
        },
    })

    while success == 'idle' do
        Citizen.Wait(100)
    end

    return success
end)

RegisterNUICallback('typingGameStatus', function(data, cb)
    SetNuiFocus(false, false)
    if data.success == nil then
        success = false
        return cb('ok')
    end
    success = data.success
    cb('ok')
end)

-- typing game

exports('timedLockpick', function(speed)
    local speed = speed or Config.timedLockpick.speed

    success = 'idle'

    SetNuiFocus(true, true)
    SendNUIMessage({
        type = 'LoadMinigame',
        minigame = {
            name = 'timedlockpick',
            props = {
                speed = speed,
            },
        },
    })

    while success == 'idle' do
        Citizen.Wait(100)
    end

    return success
end)

RegisterNUICallback('timedLockpickStatus', function(data, cb)
    SetNuiFocus(false, false)
    if data.success == nil then
        success = false
        return cb('ok')
    end
    success = data.success
    cb('ok')
end)

-- timed lockpick

exports('timedAction', function(count)
    local count = count or Config.timedAction.unlockCount

    success = 'idle'

    SetNuiFocus(true, true)
    SendNUIMessage({
        type = 'LoadMinigame',
        minigame = {
            name = 'timedaction',
            props = {
                unlockCount = count,
            },
        },
    })

    while success == 'idle' do
        Citizen.Wait(100)
    end

    return success
end)

RegisterNUICallback('timedActionStatus', function(data, cb)
    SetNuiFocus(false, false)
    if data.success == nil then
        success = false
        return cb('ok')
    end
    success = data.success
    cb('ok')
end)

-- timed action

exports('quickTimeEvent', function(difficulty)
    local data = Config.quickEvent
    if not data.sequences or not next(data.sequences) then
        return
    end

    local sequence = {}
    local dummy = copyTable(data.sequences)
    local count = data.difficulty[difficulty] or 1

    repeat
        local index = getRandomLetter(dummy)
        if index then
            sequence[#sequence + 1] = {
                key = dummy[index],
                time = data.duration * 1000,
                uuid = uuid(),
            }
            table.remove(dummy, index)
        end
        Citizen.Wait(10)
    until #sequence == count

    success = 'idle'

    SetNuiFocus(true, true)
    SendNUIMessage({
        type = 'LoadMinigame',
        minigame = {
            name = 'quicktimeevent',
            props = {
                keySequence = sequence,
            },
        },
    })

    while success == 'idle' do
        Citizen.Wait(100)
    end

    return success
end)

RegisterNUICallback('quickTimeEventStatus', function(data, cb)
    SetNuiFocus(false, false)
    if data.success == nil then
        success = false
        return cb('ok')
    end
    success = data.success
    cb('ok')
end)

-- quick time

exports('combinationLock', function(difficulty)
    local dummy = {}
    local count = Config.combinationLock.difficulty[difficulty] or 1

    for i = 1, count do
        math.randomseed(GetGameTimer())
        dummy[#dummy + 1] = math.random(Config.combinationLock.range[1] or 1, Config.combinationLock.range[2] or 360)
        Citizen.Wait(100)
    end

    success = 'idle'

    SetNuiFocus(true, true)
    SendNUIMessage({
        type = 'LoadMinigame',
        minigame = {
            name = 'combinationlock',
            props = {
                lockAngles = dummy,
            },
        },
    })

    while success == 'idle' do
        Citizen.Wait(100)
    end

    return success
end)

RegisterNUICallback('combinationLockStatus', function(data, cb)
    SetNuiFocus(false, false)
    if data.success == nil then
        success = false
        return cb('ok')
    end
    success = data.success
    cb('ok')
end)

-- combination lock

exports('buttonMashing', function(decayRate, incrementRate)
    local decayRate = decayRate or Config.buttonMashing.decayRate
    local incrementRate = incrementRate or Config.buttonMashing.incrementRate

    success = 'idle'

    SetNuiFocus(true, true)
    SendNUIMessage({
        type = 'LoadMinigame',
        minigame = {
            name = 'buttonmashing',
            props = {
                decayRate = decayRate,
                incrementRate = incrementRate,
            },
        },
    })

    while success == 'idle' do
        Citizen.Wait(100)
    end

    return success
end)

RegisterNUICallback('buttonMashingStatus', function(data, cb)
    SetNuiFocus(false, false)
    if data.success == nil then
        success = false
        return cb('ok')
    end
    success = data.success
    cb('ok')
end)

-- button meshing

exports('angledLockpick', function(difficulty)
    local dummy = {}
    local count = Config.angledLockpick.difficulty[difficulty] or 1

    for i = 1, count do
        math.randomseed(GetGameTimer())
        dummy[#dummy + 1] = math.random(Config.angledLockpick.range[1] or 1, Config.angledLockpick.range[2] or 360)
        Citizen.Wait(100)
    end

    success = 'idle'

    SetNuiFocus(true, true)
    SendNUIMessage({
        type = 'LoadMinigame',
        minigame = {
            name = 'angledlockpick',
            props = {
                angles = dummy,
            },
        },
    })

    while success == 'idle' do
        Citizen.Wait(100)
    end

    return success
end)

RegisterNUICallback('angledLockpickStatus', function(data, cb)
    SetNuiFocus(false, false)
    if data.success == nil then
        success = false
        return cb('ok')
    end
    success = data.success
    cb('ok')
end)

-- angled lockpick

exports('timedButton', function(wCount, diff)
    local wrongCount = wCount or Config.timedButton.wrongCount
    local sequences = Config.timedButton.sequences
    local difficulty = Config.timedButton.difficulty[diff] or Config.timedButton.difficulty["easy"]

    success = 'idle'

    SetNuiFocus(true, true)
    SendNUIMessage({
        type = 'LoadMinigame',
        minigame = {
            name = 'timedButton',
            props = {
                wrongCount = wrongCount,
                sequence = sequences,
                difficulty = difficulty
            },
        },
    })

    while success == 'idle' do
        Citizen.Wait(100)
    end

    return success
end)

RegisterNUICallback('timedButtonStatus', function(data, cb)
    SetNuiFocus(false, false)
    if data.success == nil then
        success = false
        return cb('ok')
    end
    success = data.success
    cb('ok')
end)

-- timed button

exports('timedBar', function(wCount, mCount, diff)
    local wrongCount = mCount or Config.timedBar.wrongCount
    local winCount = wCount or Config.timedBar.winCount
    local difficulty = Config.timedBar.difficulty[diff] or Config.timedBar.difficulty["easy"]

    success = 'idle'

    SetNuiFocus(true, true)
    SendNUIMessage({
        type = 'LoadMinigame',
        minigame = {
            name = 'timedBar',
            props = {
                missCount = wrongCount,
                difficulty = difficulty,
                winCount = winCount
            },
        },
    })

    while success == 'idle' do
        Citizen.Wait(100)
    end

    return success
end)

RegisterNUICallback('timedBarStatus', function(data, cb)
    SetNuiFocus(false, false)
    if data.success == nil then
        success = false
        return cb('ok')
    end
    success = data.success
    cb('ok')
end)

-- timed bar

exports('circleClick', function(wCount, score, diff)
    local wrongCount = wCount or Config.circleClick.wrongCount
    local difficulty = Config.circleClick.difficulty[diff] or Config.circleClick.difficulty["easy"]
    local maxScore = score or Config.circleClick.maxScore

    success = 'idle'

    SetNuiFocus(true, true)
    SendNUIMessage({
        type = 'LoadMinigame',
        minigame = {
            name = 'circleClick',
            props = {
                missCount = wrongCount,
                difficulty = difficulty,
                maxScore = maxScore
            },
        },
    })

    while success == 'idle' do
        Citizen.Wait(100)
    end

    return success
end)

RegisterNUICallback('circleClickStatus', function(data, cb)
    SetNuiFocus(false, false)
    if data.success == nil then
        success = false
        return cb('ok')
    end
    success = data.success
    cb('ok')
end)

-- circle click

exports('multipleLockpick', function(lCount, wCount)
    local wrongCount = wCount or Config.multipleLockpick.wrongCount
    local lockCount = lCount or Config.multipleLockpick.lockCount

    local dummy = {}

    for i = 1, lockCount do
        math.randomseed(GetGameTimer())
        dummy[#dummy + 1] = math.random(20, 100)
        Citizen.Wait(1)
    end

    success = 'idle'

    SetNuiFocus(true, true)
    SendNUIMessage({
        type = 'LoadMinigame',
        minigame = {
            name = 'multipleLockpick',
            props = {
                missCount = wrongCount,
                keyPositions = dummy
            },
        },
    })

    while success == 'idle' do
        Citizen.Wait(100)
    end

    return success
end)

RegisterNUICallback('multipleLockpickStatus', function(data, cb)
    SetNuiFocus(false, false)
    if data.success == nil then
        success = false
        return cb('ok')
    end
    success = data.success
    cb('ok')
end)

-- multiple lockpick

exports('memoryGame', function(diff)
    success = 'idle'

    local difficulty = Config.memoryGame.difficulty[diff] or Config.memoryGame.difficulty["easy"]
    local sequences = createMemoryGameArray(difficulty)

    SetNuiFocus(true, true)
    SendNUIMessage({
        type = 'LoadMinigame',
        minigame = {
            name = 'memoryGame',
            props = {
                sequence = sequences
            },
        },
    })

    while success == 'idle' do
        Citizen.Wait(100)
    end

    return success
end)

RegisterNUICallback('memoryGameStatus', function(data, cb)
    SetNuiFocus(false, false)
    if data.success == nil then
        success = false
        return cb('ok')
    end
    success = data.success
    cb('ok')
end)

-- memory game

RegisterNUICallback('exitGame', function(data, cb)
    SetNuiFocus(false, false)
    success = false
    cb('ok')
end)

createMemoryGameArray = function(difficulty)
    local dummy = {}

    for i = 1, 16 do
        dummy[i] = 0
    end

    
    local placed = 0
    while placed < difficulty do
        math.randomseed(GetGameTimer())
        local position = math.random(1, 16)
        if dummy[position] == 0 then
            dummy[position] = 1
            placed = placed + 1
        end
        Wait(1)
    end

    return dummy
end
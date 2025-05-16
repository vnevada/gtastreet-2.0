local charNums = {}
local alphabet = ''

for i = 1, #Config.hackerMinigame.upperCase do
    charNums[string.sub(Config.hackerMinigame.upperCase, i, i)] = i
end

function sortedKeys(query, sortFunction)
    local keys, len = {}, 0
    for k, _ in pairs(query) do
        len = len + 1
        keys[len] = k
    end
    table.sort(keys, sortFunction)
    return keys
end

for k, v in pairs(sortedKeys(charNums)) do
    alphabet = alphabet .. v .. ' = ' .. k .. ', '
end

function ShowAdvancedNotification(title, subject, msg, textureDict, textureName, icon, type)
    ThefeedForceRenderOff()
    if type == 'ped' then
        ThefeedRemoveItem(pedNotify)
    elseif type == 'vehicle' then
        ThefeedRemoveItem(vehNotify)
    else
        ThefeedRemoveItem(msgId)
    end
    AddTextEntry('notify', msg)
    BeginTextCommandThefeedPost('notify')
    ThefeedSetNextPostBackgroundColor(70)
    msgId = EndTextCommandThefeedPostMessagetext(textureDict, textureName, false, icon, title, subject)
    EndTextCommandThefeedPostTicker(false, false)
    return msgId
end

exports('hackerMinigame', function(length, live)
    local characterSet = Config.hackerMinigame.upperCase .. Config.hackerMinigame.numbers .. Config.hackerMinigame.lowerCase .. Config.hackerMinigame.numbers
    local keyLength = length or Config.hackerMinigame.lenght
    local currentLive = live or Config.hackerMinigame.live
    local output = ''
    local solve = ''
    local minigame = false
    for i = 1, keyLength do
        local rand = math.random(#characterSet)
        output = output .. string.sub(characterSet, rand, rand)
    end

    for i = 1, #output do
        if tonumber(string.sub(output, i, i)) then
            solve = solve .. string.sub(output, i, i)
        else
            solve = solve .. tostring(charNums[string.upper(string.sub(output, i, i))])
        end
    end

    repeat
        ShowAdvancedNotification('Anonymous', '', alphabet, 'CHAR_BUGSTARS', 'CHAR_BUGSTARS', 10)
        local input = OpenInput((Strings["hackerminigame"]):format(output, currentLive), 'FMMC_KEY_TIP10')
        if input == solve then
            minigame = true
            currentLive = 0
        elseif not input then
            minigame = false
            currentLive = 0
        else
            currentLive = currentLive - 1
        end
        Wait(0)
    until currentLive == 0

    return minigame
end)

function OpenInput(label, type)
    AddTextEntry(type, label)

    DisplayOnscreenKeyboard(1, type, '', '', '', '', '', 30)

    while UpdateOnscreenKeyboard() == 0 do
        DisableAllControlActions(0)
        Wait(0)
    end

    if GetOnscreenKeyboardResult() then
        return GetOnscreenKeyboardResult()
    end
end

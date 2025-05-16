local Props = {
    ['hatsAndHelmets'] = 0,
    ['hatsAndHelmetsTexture'] = 0,
    ['glasses'] = 1,
    ['glassesTexture'] = 1,
    ['ear'] = 2,
    ['earTexture'] = 2,
    ['watches'] = 6,
    ['watchesTexture'] = 6,
    ['bracelets'] = 7,
    ['braceletsTexture'] = 7,
}

local Accessories = {
    ['hatsAndHelmets'] = -1,
    ['hatsAndHelmetsTexture'] = -1,
    ['glasses'] = -1,
    ['glassesTexture'] = -1,
    ['ear'] = -1,
    ['earTexture'] = -1,
    ['watches'] = -1,
    ['watchesTexture'] = -1,
    ['bracelets'] = -1,
    ['braceletsTexture'] = -1,
}

function GetAccessoriesData()
    return Accessories
end

RegisterNUICallback('character-creation-changed', function(data, callback)
    local playerPed = PlayerPedId()
    if Props[data.name] then
        Accessories[data.name] = data.value - 1
        if string.find(data.name, 'Texture') then
            SetPedPropIndex(playerPed, Props[data.name], Accessories[string.gsub(data.name, 'Texture', '')], Accessories[data.name], true)
        else
            if Accessories[data.name] < 0 then ClearPedProp(playerPed, Props[data.name])
            else SetPedPropIndex(playerPed, Props[data.name], Accessories[data.name], 0, true)
            end
        end
    else
        return
    end
    callback('')
end)


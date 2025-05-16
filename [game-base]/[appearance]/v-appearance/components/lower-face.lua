local lowerFace = {
    ['lipThickness'] = 0.0,
    ['cheekDepth']   = 0.0,
    ['jawWidth']     = 0.0,
    ['jawShape']     = 0.0,
}

function GetLowerFaceData()
    return lowerFace
end

RegisterNUICallback('character-creation-changed', function(data, callback)
    local playerPed = PlayerPedId()
    if data.name == 'lipThickness' then
        lowerFace[data.name] = data.value/10
        SetPedFaceFeature(playerPed, 12, lowerFace[data.name])
    elseif data.name == 'cheekDepth' then
        lowerFace[data.name] = data.value/10
        SetPedFaceFeature(playerPed, 9, lowerFace[data.name])
    elseif data.name == 'jawWidth' then
        lowerFace[data.name] = data.value/10
        SetPedFaceFeature(playerPed, 13, lowerFace[data.name])
    elseif data.name == 'jawShape' then
        lowerFace[data.name] = data.value/10
        SetPedFaceFeature(playerPed, 14, lowerFace[data.name])
    else
        return
    end
    callback('')
end)

local upperFace = {
    ['browHeight']      = 0.0,
    ['browDepth']       = 0.0,
    ['eyeSize']         = 0.0,
    ['cheekboneHeight'] = 0.0,
    ['cheekboneDepth']  = 0.0,
}

function GetUpperFaceData()
    return upperFace
end

RegisterNUICallback('character-creation-changed', function(data, callback)
    local playerPed = PlayerPedId() 
    if data.name == 'browHeight' then
        upperFace[data.name] = data.value/10
        SetPedFaceFeature(playerPed, 6, upperFace[data.name])
    elseif data.name == 'browDepth' then
        upperFace[data.name] = data.value/10
        SetPedFaceFeature(playerPed, 7, upperFace[data.name])
    elseif data.name == 'eyeSize' then
        upperFace[data.name] = data.value/10
        SetPedFaceFeature(playerPed, 11, upperFace[data.name])
    elseif data.name == 'cheekboneHeight' then
        upperFace[data.name] = data.value/10
        SetPedFaceFeature(playerPed, 8, upperFace[data.name])
    elseif data.name == 'cheekboneDepth' then
        upperFace[data.name] = data.value/10
        SetPedFaceFeature(playerPed, 10, upperFace[data.name])
    else
        return
    end
    callback('')
end)

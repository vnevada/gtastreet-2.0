local nose = {
    ['noseWidth']        = 0.0, 
    ['noseBottomHeight'] = 0.0, 
    ['noseTipLength']    = 0.0, 
    ['noseBridgeLength'] = 0.0, 
    ['noseTipHeight']    = 0.0, 
    ['noseBroken']       = 0.0, 
}

function GetNoseData()
    return nose
end

RegisterNUICallback('character-creation-changed', function(data, callback)
    local playerPed = PlayerPedId()
    if data.name == 'noseWidth' then
        nose[data.name] = data.value/10
        SetPedFaceFeature(playerPed, 0, nose[data.name])
    elseif data.name == 'noseBottomHeight' then
        nose[data.name] = data.value/10
        SetPedFaceFeature(playerPed, 1, nose[data.name])
    elseif data.name == 'noseTipLength' then
        nose[data.name] = data.value/10
        SetPedFaceFeature(playerPed, 2, nose[data.name])
    elseif data.name == 'noseBridgeLength' then
        nose[data.name] = data.value/10
        SetPedFaceFeature(playerPed, 3, nose[data.name])
    elseif data.name == 'noseTipHeight' then
        nose[data.name] = data.value/10
        SetPedFaceFeature(playerPed, 4, nose[data.name])
    elseif data.name == 'noseBroken' then
        nose[data.name] = data.value/10
        SetPedFaceFeature(playerPed, 5, nose[data.name])
    else
        return
    end
    callback('')
end)

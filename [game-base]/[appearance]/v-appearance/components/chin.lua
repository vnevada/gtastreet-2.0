local chin = {
    ['chinHeight'] = 0.0,
    ['chinDepth']  = 0.0,
    ['chinWidth']  = 0.0,
    ['chinIndent'] = 0.0,
    ['neckWidth']  = 0.0,
}

function GetChinData()
    return chin
end

RegisterNUICallback('character-creation-changed', function(data, callback)
    local playerPed = PlayerPedId()
    if data.name == 'chinHeight' then
        chin[data.name] = data.value/10
        SetPedFaceFeature(playerPed, 15, chin[data.name])
    elseif data.name == 'chinDepth' then
        chin[data.name] = data.value/10
        SetPedFaceFeature(playerPed, 16, chin[data.name])
    elseif data.name == 'chinWidth' then
        chin[data.name] = data.value/10
        SetPedFaceFeature(playerPed, 17, chin[data.name])
    elseif data.name == 'chinIndent' then
        chin[data.name] = data.value/10
        SetPedFaceFeature(playerPed, 18, chin[data.name])
    elseif data.name == 'neckWidth' then
        chin[data.name] = data.value/10
        SetPedFaceFeature(playerPed, 19, chin[data.name])
    else
        return
    end
    callback('')
end)

local heritage = {
    father = 0,
    mother = 0,
    shapeMix = 0,
    skinMix = 0,
    eyesColor = 0,
}

function MapToFatherID(index)
    if index >= 0 and index <= 20 then return index
    elseif index == 21 then return 42
    elseif index == 22 then return 43
    elseif index == 23 then return 44
    else return 0 end
end

function MapToMotherID(index)
    local motherIndex = 21 + index
    if      index >= 0 and index <= 20 then return motherIndex
    elseif  index == 21 then                return 45
    else return 21 end
end

RegisterNetEvent('v-appearance:client:UpdateHeritage', function(playerPed)
    heritage.father = 1
    UpdateHeritage(playerPed)
end)

function UpdateHeritage(playerPed)
    SetPedHeadBlendData(playerPed, heritage.father, heritage.mother, 0, heritage.father, heritage.mother, 0, heritage.shapeMix, heritage.skinMix, 0, true)
end

function GetHeritageData()
    return heritage
end

RegisterNUICallback('character-creation-changed', function(data, callback)
    local playerPed = PlayerPedId()
    if data.name == 'father' then
        heritage.father = MapToFatherID(data.value)
        UpdateHeritage(playerPed)
    elseif data.name == 'mother' then
        heritage.mother = MapToMotherID(data.value)
        UpdateHeritage(playerPed)
    elseif data.name == 'shapeMix' then
        heritage.shapeMix = data.value
        UpdateHeritage(playerPed)
    elseif data.name == 'skinMix' then
        heritage.skinMix = data.value
        UpdateHeritage(playerPed)
    elseif data.name == 'eyesColor' then
        heritage.eyesColor = data.value
        SetPedEyeColor(playerPed, heritage.eyesColor)
    else
        return
    end
    callback('')
end)


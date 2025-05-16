local Components = {
    ['mask'] = 1,
    ['maskTexture'] = 1,
    ['hands'] = 3,
    ['pants'] = 4,
    ['pantsTexture'] = 4,
    ['bagsAndParachute'] = 5,
    ['shoes'] = 6,
    ['shoesTexture'] = 6,
    ['scarfAndChains'] = 7,
    ['scarfAndChainsTexture'] = 7,
    ['shirt'] = 8,
    ['shirtTexture'] = 8,
    ['bodyArmor'] = 9,
    ['bodyArmorTexture'] = 9,
    ['decals'] = 10,
    ['decalsTexture'] = 10,
    ['jackets'] = 11,
    ['jacketsTexture'] = 11,
}

local Clothing = {
    ['mask']  = 0,
    ['maskTexture']   = 0,
    ['hands'] = 0,
    ['pants'] = 0,
    ['pantsTexture']  = 0,
    ['bagsAndParachute']  = 0,
    ['shoes'] = 0,
    ['shoesTexture']  = 0,
    ['scarfAndChains']= 0,
    ['scarfAndChainsTexture'] = 0,
    ['shirt'] = 0,
    ['shirtTexture']  = 0,
    ['bodyArmor'] = 0,
    ['bodyArmorTexture']  = 0,
    ['decals']= 0,
    ['decalsTexture'] = 0,
    ['jackets']   = 0,
    ['jacketsTexture']= 0,
}

function GetClothingData()
    return Clothing
end

RegisterNUICallback('character-creation-changed', function(data, callback)
    local playerPed = PlayerPedId()

    if Components[data.name] then
        Clothing[data.name] = data.value
        if string.find(data.name, 'Texture') then
            SetPedComponentVariation(playerPed, Components[data.name], Clothing[string.gsub(data.name, 'Texture', '')], Clothing[data.name], 0)
        else
            SetPedComponentVariation(playerPed, Components[data.name], Clothing[data.name], 0, 0)
        end
    else
        return
    end
    callback('')
end)


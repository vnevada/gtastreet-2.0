local v = exports.core_function

local unShirtMode = false
local shirtData = {
    jacket = nil,
    jacketsTexture = nil,
    shirt  = nil,
    shirtTexture = nil,
    hand   = nil,
}

local unPantsMode = false
local pantsData = {
    pants = nil,
    pantsTexture = nil,
}

local unMaskMode = false
local maskData = {
    mask = nil,
    maskTexutre = nil,
}

local unGlassesMode = false
local glassesData = {
    glasses = nil,
    glassesTexture = nil,
}

local unCapMode = false
local capData = {
    cap = nil,
    capTexture = nil,
}

local unBagMode = false
local bagData = {
    bag = nil,
    bagTexture = nil,
}

local unScarfMode = false
local scarfData = {
    scarf = nil,
    scarfTexture = nil,
}

Citizen.CreateThread(function()
    
    TriggerEvent('chat:addSuggestion', '/clothes', 'Dùng để tháo/mặc đồ của nhân vật.', {
        { name = "lựa chọn", help = "Các lựa chọn: shirt, pants, mask, glasses, cap, scarf, bag, show, hide"}
    })

end)

RegisterCommand('clothes', function(source, args)
    local option = string.lower(tostring(args[1]))
    
    if option == 'shirt' then Shirt()
    elseif option == 'pants' then Pants()
    elseif option == 'mask' then Mask()
    elseif option == 'glasses' then Glasses()
    elseif option == 'cap' then Cap()
    elseif option == 'scarf' then Scarf()
    elseif option == 'bag' then Bag()
    elseif option == 'show' then ShowClothes()
    elseif option == 'hide' then HideClothes()

    else
        v:ArgsNull('/clothes [lựa chọn]', 'Các lựa chọn: shirt, pants, mask, glasses, cap, scarf, bag, show, hide.')
    end

end)

function Shirt()
    local playerPed = PlayerPedId()
    local playerId = GetPlayerServerId(PlayerId())

    if not unShirtMode then
        shirtData.jackets        = GetPedDrawableVariation(PlayerPedId(), 11)
        shirtData.jacketsTexture = GetPedTextureVariation(PlayerPedId(), 11)
        shirtData.shirt          = GetPedDrawableVariation(PlayerPedId(), 8)
        shirtData.shirtTexture   = GetPedTextureVariation(PlayerPedId(), 8)
        shirtData.hand           = GetPedDrawableVariation(PlayerPedId(), 3)

        SetPedComponentVariation(playerPed, 11, 15, 0, 0)
        SetPedComponentVariation(playerPed,  8, 15, 0, 0)
        SetPedComponentVariation(playerPed,  3, 15, 0, 0)
        TriggerEvent('3dme:shareDisplay', ('* %s dang coi ao ra.'):format(LocalPlayer.state.playerName), playerId, 194, 163, 218, 0, 0, 0.05, 5000)
    else
        SetPedComponentVariation(playerPed, 11, shirtData.jackets, shirtData.jacketsTexture, 0)
        SetPedComponentVariation(playerPed,  8, shirtData.shirt, shirtData.shirtTexture, 0)
        SetPedComponentVariation(playerPed,  3, shirtData.hand, 0, 0)

        shirtData.jackets        = nil
        shirtData.jacketsTexture = nil
        shirtData.shirt          = nil
        shirtData.shirtTexture   = nil
        shirtData.hand           = nil
        TriggerEvent('3dme:shareDisplay', ('* %s dang mac ao vao.'):format(LocalPlayer.state.playerName), playerId, 194, 163, 218, 0, 0, 0.05, 5000)
    end
    unShirtMode = not unShirtMode
end

function Pants()
    local playerPed = PlayerPedId()
    local playerId = GetPlayerServerId(PlayerId())

    if not unPantsMode then
        TriggerEvent('3dme:shareDisplay', ('* %s dang coi quan ra.'):format(LocalPlayer.state.playerName), playerId, 194, 163, 218, 0, 0, 0.05, 5000)
        pantsData.pants          = GetPedDrawableVariation(PlayerPedId(), 4)
        pantsData.pantsTexture   = GetPedTextureVariation(PlayerPedId(), 4)

        local hash = GetEntityModel(PlayerPedId())

        if hash == 1885233650 then
            SetPedComponentVariation(playerPed, 4, 61, 0, 0)
        else
            SetPedComponentVariation(playerPed, 4, 19, 0, 0)
        end
    else
        SetPedComponentVariation(playerPed, 4, pantsData.pants, pantsData.pantsTexture, 0)
        pantsData.pants          = nil
        pantsData.pantsTexture   = nil
        TriggerEvent('3dme:shareDisplay', ('* %s dang mac quan vao.'):format(LocalPlayer.state.playerName), playerId, 194, 163, 218, 0, 0, 0.05, 5000)
    end
    unPantsMode = not unPantsMode
end

function Mask()
    local playerPed = PlayerPedId()
    local playerId = GetPlayerServerId(PlayerId())

    if not unMaskMode then
        TriggerEvent('3dme:shareDisplay', ('* %s dang thao mat na.'):format(LocalPlayer.state.playerName), playerId, 194, 163, 218, 0, 0, 0.05, 5000)
        maskData.mask            = GetPedDrawableVariation(PlayerPedId(), 1)
        maskData.maskTexture     = GetPedTextureVariation(PlayerPedId(), 1)
        SetPedComponentVariation(playerPed, 1, 0, 0, 0)
    else
        SetPedComponentVariation(playerPed, 1, maskData.mask, maskData.maskTexture, 0)
        maskData.mask            = nil
        maskData.maskTexture     = nil
        TriggerEvent('3dme:shareDisplay', ('* %s dang deo mat na.'):format(LocalPlayer.state.playerName), playerId, 194, 163, 218, 0, 0, 0.05, 5000)
    end
    unMaskMode = not unMaskMode
end

function Glasses()
    local playerPed = PlayerPedId()
    local playerId = GetPlayerServerId(PlayerId())

    if not unGlassesMode then
        TriggerEvent('3dme:shareDisplay', ('* %s dang thao kinh.'):format(LocalPlayer.state.playerName), playerId, 194, 163, 218, 0, 0, 0.05, 5000)
        glassesData.glasses                 = GetPedPropIndex(playerPed, 1) + 1
        glassesData.glassesTexture          = GetPedPropTextureIndex(playerPed, 1)
        ClearPedProp(playerPed, 1)
    else
        SetPedPropIndex(playerPed, 1, glassesData.glasses, glassesData.glassesTexture, true)
        glassesData.glasses                 = nil
        glassesData.glassesTexture          = nil
        TriggerEvent('3dme:shareDisplay', ('* %s dang deo kinh.'):format(LocalPlayer.state.playerName), playerId, 194, 163, 218, 0, 0, 0.05, 5000)
    end
    unGlassesMode = not unGlassesMode
end

function Cap()
    local playerPed = PlayerPedId()
    local playerId = GetPlayerServerId(PlayerId())

    if not unCapMode then
        TriggerEvent('3dme:shareDisplay', ('* %s dang thao mu.'):format(LocalPlayer.state.playerName), playerId, 194, 163, 218, 0, 0, 0.05, 5000)
        capData.cap                 = GetPedPropIndex(playerPed, 0)
        capData.capTexture          = GetPedPropTextureIndex(playerPed, 0)
        ClearPedProp(playerPed, 0)
    else
        SetPedPropIndex(playerPed, 0, capData.cap, capData.capTexture, true)
        capData.cap                 = nil
        capData.capTexture          = nil
        TriggerEvent('3dme:shareDisplay', ('* %s dang doi mu.'):format(LocalPlayer.state.playerName), playerId, 194, 163, 218, 0, 0, 0.05, 5000)
    end
    unCapMode = not unCapMode
end

function Scarf()
    local playerPed = PlayerPedId()
    local playerId = GetPlayerServerId(PlayerId())

    if not unScarfMode then
        TriggerEvent('3dme:shareDisplay', ('* %s dang thao scarf.'):format(LocalPlayer.state.playerName), playerId, 194, 163, 218, 0, 0, 0.05, 5000)
        scarfData.scarf            = GetPedDrawableVariation(PlayerPedId(), 7)
        scarfData.scarfTexture     = GetPedTextureVariation(PlayerPedId(), 7)
        SetPedComponentVariation(playerPed, 7, 0, 0, 0)
    else
        SetPedComponentVariation(playerPed, 7, scarfData.scarf, scarfData.scarfTexture, 0)
        scarfData.scarf            = nil
        scarfData.scarfTexture     = nil
        TriggerEvent('3dme:shareDisplay', ('* %s dang deo scarf.'):format(LocalPlayer.state.playerName), playerId, 194, 163, 218, 0, 0, 0.05, 5000)
    end
    unScarfMode = not unScarfMode
end

function Bag()
    local playerPed = PlayerPedId()
    local playerId = GetPlayerServerId(PlayerId())

    if not unBagMode then
        TriggerEvent('3dme:shareDisplay', ('* %s dang thao balo.'):format(LocalPlayer.state.playerName), playerId, 194, 163, 218, 0, 0, 0.05, 5000)
        bagData.bag            = GetPedDrawableVariation(PlayerPedId(), 5)
        bagData.bagTexture     = GetPedTextureVariation(PlayerPedId(), 5)
        SetPedComponentVariation(playerPed, 5, 0, 0, 0)
    else
        SetPedComponentVariation(playerPed, 5, bagData.bag, bagData.bagTexture, 0)
        bagData.bag            = nil
        bagData.bagTexture     = nil
        TriggerEvent('3dme:shareDisplay', ('* %s dang deo balo.'):format(LocalPlayer.state.playerName), playerId, 194, 163, 218, 0, 0, 0.05, 5000)
    end
    unBagMode = not unBagMode
end

function ShowClothes()
    local playerPed = PlayerPedId()

    if unShirtMode then
        SetPedComponentVariation(playerPed, 11, shirtData.jackets, shirtData.jacketsTexture, 0)
        SetPedComponentVariation(playerPed,  8, shirtData.shirt, shirtData.shirtTexture, 0)
        SetPedComponentVariation(playerPed,  3, shirtData.hand, 0, 0)

        shirtData.jackets        = nil
        shirtData.jacketsTexture = nil
        shirtData.shirt          = nil
        shirtData.shirtTexture   = nil
        shirtData.hand           = nil
    end

    if unPantsMode then
        SetPedComponentVariation(playerPed, 4, pantsData.pants, pantsData.pantsTexture, 0)
        pantsData.pants          = nil
        pantsData.pantsTexture   = nil
    end

    if unMaskMode then
        SetPedComponentVariation(playerPed, 1, maskData.mask, maskData.maskTexture, 0)
        maskData.mask            = nil
        maskData.maskTexture     = nil
    end
    
    if unGlassesMode then
        SetPedPropIndex(playerPed, 1, glassesData.glasses, glassesData.glassesTexture, true)
        glassesData.glasses                 = nil
        glassesData.glassesTexture          = nil
    end

    if unCapMode then
        SetPedPropIndex(playerPed, 0, capData.cap, capData.capTexture, true)
        capData.cap                 = nil
        capData.capTexture          = nil
    end

    if unScarfMode then
        SetPedComponentVariation(playerPed, 7, scarfData.scarf, scarfData.scarfTexture, 0)
        scarfData.scarf            = nil
        scarfData.scarfTexture     = nil
    end

    if unBagMode then
        SetPedComponentVariation(playerPed, 5, bagData.bag, bagData.bagTexture, 0)
        bagData.bag            = nil
        bagData.bagTexture     = nil
    end
    unShirtMode, unPantsMode, unMaskMode, unGlassesMode, unCapMode, unScarfMode, unBagMode = false, false, false, false, false, false, false
end

function HideClothes()
    local playerPed = PlayerPedId()

    if not unShirtMode then
        shirtData.jackets        = GetPedDrawableVariation(PlayerPedId(), 11)
        shirtData.jacketsTexture = GetPedTextureVariation(PlayerPedId(), 11)
        shirtData.shirt          = GetPedDrawableVariation(PlayerPedId(), 8)
        shirtData.shirtTexture   = GetPedTextureVariation(PlayerPedId(), 8)
        shirtData.hand           = GetPedDrawableVariation(PlayerPedId(), 3)

        SetPedComponentVariation(playerPed, 11, 15, 0, 0)
        SetPedComponentVariation(playerPed,  8, 15, 0, 0)
        SetPedComponentVariation(playerPed,  3, 15, 0, 0)
    end

    if not unPantsMode then
        pantsData.pants          = GetPedDrawableVariation(PlayerPedId(), 4)
        pantsData.pantsTexture   = GetPedTextureVariation(PlayerPedId(), 4)
        local hash = GetEntityModel(PlayerPedId())

        print(hash)
        if hash == 1885233650 then SetPedComponentVariation(playerPed, 4, 61, 0, 0)
        else SetPedComponentVariation(playerPed, 4, 19, 0, 0)
        end
    end

    if not unMaskMode then
        maskData.mask            = GetPedDrawableVariation(PlayerPedId(), 1)
        maskData.maskTexture     = GetPedTextureVariation(PlayerPedId(), 1)
        SetPedComponentVariation(playerPed, 1, 0, 0, 0)
    end

    if not unGlassesMode then
        glassesData.glasses                 = GetPedPropIndex(playerPed, 1) + 1
        glassesData.glassesTexture          = GetPedPropTextureIndex(playerPed, 1)
        ClearPedProp(playerPed, 1)
    end

    if not unCapMode then
        capData.cap                 = GetPedPropIndex(playerPed, 0)
        capData.capTexture          = GetPedPropTextureIndex(playerPed, 0)
        ClearPedProp(playerPed, 0)
    end

    if not unScarfMode then
        scarfData.scarf            = GetPedDrawableVariation(PlayerPedId(), 7)
        scarfData.scarfTexture     = GetPedTextureVariation(PlayerPedId(), 7)
        SetPedComponentVariation(playerPed, 7, 0, 0, 0)
    end

    if not unBagMode then
        bagData.bag            = GetPedDrawableVariation(PlayerPedId(), 5)
        bagData.bagTexture     = GetPedTextureVariation(PlayerPedId(), 5)
        SetPedComponentVariation(playerPed, 5, 0, 0, 0)
    end

    unShirtMode, unPantsMode, unMaskMode, unGlassesMode, unCapMode, unScarfMode, unBagMode = true, true, true, true, true, true, true
end
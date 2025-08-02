local pedHeadmove = false
local x, y, z, heading = 402.834229, -996.939331, -100.000267, 177.48

local v = exports.core_function

local cam
local camCoords = {
    zoom = 0,
    height = 0,
    slide = 0,
    forwardVector = 0,
    rightVector = 0
}

local onAppearance = false

Citizen.CreateThread(function()
    while true do
        local Sleep = 100
        if onAppearance then
            local playerCoords = GetEntityCoords(PlayerPedId())
            if playerCoords.x ~= 402.834229 or playerCoords.y ~= -996.939331 or playerCoords.z ~= -100.000267 then
                SetEntityCoords(PlayerPedId(), 402.834229, -996.939331, -100.000267)
                Sleep = 0
            end
            if not cam then SetCameraInFront() end
            SetEntityHealth(PlayerPedId(), GetEntityMaxHealth(PlayerPedId()))
        end
        Citizen.Wait(Sleep)
    end
end)

function OpenCharacterCreation(playerId)
    ESX.TriggerServerCallback('v-appearance:server:GetPlayerSex', function(cb)
        if cb == 'Nữ' then 
            local model = 'mp_f_freemode_01'
            if IsModelInCdimage(model) and IsModelValid(model) then
                RequestModel(model)
                while not HasModelLoaded(model) do
                    Wait(0)
                end
                SetPlayerModel(PlayerId(), model)
                SetModelAsNoLongerNeeded(model)
            end
        else
            local model = 'mp_m_freemode_01'
            if IsModelInCdimage(model) and IsModelValid(model) then
                RequestModel(model)
                while not HasModelLoaded(model) do
                    Wait(0)
                end
                SetPlayerModel(PlayerId(), model)
                SetModelAsNoLongerNeeded(model)
            end
        end
    end, playerId)
    
    onAppearance = true
    pedHeadmove = true
    SendNUIMessage({
        type = 'MOUNT_CHARACTER_CREATOR'
    })
    SetNuiFocus(true, true)

    LocalPlayer.state:set('onAppearance', 1, true)

    SetEntityCoords(PlayerPedId(), x, y, z)
    SetEntityHeading(PlayerPedId(), heading)
    SetCameraInFront()
    UpdateMaxDrawableId(PlayerPedId())
    Wait(500)
    -- SetPedComponentVariation(PlayerPedId(), 8, 0, 0, 0)
    -- SetPedComponentVariation(PlayerPedId(), 11, 0, 0, 0)
    v:SetPlayerRoutingBucket(playerId, playerId or math.random(0, 10) + 1)
    UpdateHeritage(PlayerPedId())
    camCoords = {
        zoom = 0,
        height = 0,
        slide = 0,
        forwardVector = 0,
        rightVector = 0
    }
end

function ExitCharacterCreation(playerId)
    pedHeadmove = false
    SendNUIMessage({
        type = 'UNMOUNT_CHARACTER_CREATOR'
    })
    SetNuiFocus(false, false)
    onAppearance = false
    LocalPlayer.state:set('onAppearance', 0, true)
	DoScreenFadeOut(1000)
	Wait(1000)

	SetCamActive(cam, false)
	RenderScriptCams(false,  false,  0,  true,  true)
    DestroyCam(cam, true)

    FreezeEntityPosition(PlayerPedId(), false)
    SetEntityCoords(PlayerPedId(), -1035.785, -2732.665, 13.756)
    SetEntityHeading(PlayerPedId(), 330.606)
	DoScreenFadeIn(1000)
    v:SetPlayerRoutingBucket(playerId, 0)
end

-- function SetMaxDrawableID(playerPed)
--     -- SendNUIMessage({type = 'SET_MAX_DRAWABLE_ID', name = 'mask', value = GetNumberOfPedDrawableVariations(playerPed, 1)})
--     -- SendNUIMessage({type = 'SET_MAX_DRAWABLE_ID', name = 'hands', value = GetNumberOfPedDrawableVariations(playerPed, 3)})
--     -- SendNUIMessage({type = 'SET_MAX_DRAWABLE_ID', name = 'pants', value = GetNumberOfPedDrawableVariations(playerPed, 4)})
--     -- SendNUIMessage({type = 'SET_MAX_DRAWABLE_ID', name = 'bagsAndParachute', value = GetNumberOfPedDrawableVariations(playerPed, 5)})
--     -- SendNUIMessage({type = 'SET_MAX_DRAWABLE_ID', name = 'shoes', value = GetNumberOfPedDrawableVariations(playerPed, 6)})
--     -- SendNUIMessage({type = 'SET_MAX_DRAWABLE_ID', name = 'scarfAndChains', value = GetNumberOfPedDrawableVariations(playerPed, 7)})
--     -- SendNUIMessage({type = 'SET_MAX_DRAWABLE_ID', name = 'shirt', value = GetNumberOfPedDrawableVariations(playerPed, 8)})
--     -- SendNUIMessage({type = 'SET_MAX_DRAWABLE_ID', name = 'bodyArmor', value = GetNumberOfPedDrawableVariations(playerPed, 9)})
--     -- SendNUIMessage({type = 'SET_MAX_DRAWABLE_ID', name = 'decals', value = GetNumberOfPedDrawableVariations(playerPed, 10)})
--     -- SendNUIMessage({type = 'SET_MAX_DRAWABLE_ID', name = 'jackets', value = GetNumberOfPedDrawableVariations(playerPed, 11)})

--     -- SendNUIMessage({type = 'SET_MAX_DRAWABLE_ID', name = 'hatsAndHelmets', value = GetNumberOfPedPropDrawableVariations(playerPed, 0)})
--     SendNUIMessage({type = 'SET_MAX_DRAWABLE_ID', name = 'glasses', value = GetNumberOfPedPropDrawableVariations(playerPed, 1)})
--     SendNUIMessage({type = 'SET_MAX_DRAWABLE_ID', name = 'ear', value = GetNumberOfPedPropDrawableVariations(playerPed, 2)})
--     SendNUIMessage({type = 'SET_MAX_DRAWABLE_ID', name = 'watches', value = GetNumberOfPedPropDrawableVariations(playerPed, 6)})
--     SendNUIMessage({type = 'SET_MAX_DRAWABLE_ID', name = 'bracelets', value = GetNumberOfPedPropDrawableVariations(playerPed, 7)})
-- end

function UpdateMaxDrawableId()
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'mask', value = GetNumberOfPedDrawableVariations(PlayerPedId(), 1)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'maskTexture', value = GetNumberOfPedTextureVariations(PlayerPedId(), 1)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'hands', value = GetNumberOfPedDrawableVariations(PlayerPedId(), 3)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'handsTexture', value = GetNumberOfPedTextureVariations(PlayerPedId(), 3)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'pants', value = GetNumberOfPedDrawableVariations(PlayerPedId(), 4)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'pantsTexture', value = GetNumberOfPedTextureVariations(PlayerPedId(), 4)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'bagsAndParachute', value = GetNumberOfPedDrawableVariations(PlayerPedId(), 5)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'bagsAndParachuteTexture', value = GetNumberOfPedTextureVariations(PlayerPedId(), 5)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'shoes', value = GetNumberOfPedDrawableVariations(PlayerPedId(), 6)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'shoesTexture', value = GetNumberOfPedTextureVariations(PlayerPedId(), 6)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'scarfAndChains', value = GetNumberOfPedDrawableVariations(PlayerPedId(), 7)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'scarfAndChainsTexture', value = GetNumberOfPedTextureVariations(PlayerPedId(), 7)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'shirt', value = GetNumberOfPedDrawableVariations(PlayerPedId(), 8)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'shirtTexture', value = GetNumberOfPedTextureVariations(PlayerPedId(), 8)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'bodyArmor', value = GetNumberOfPedDrawableVariations(PlayerPedId(), 9)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'bodyArmorTexture', value = GetNumberOfPedTextureVariations(PlayerPedId(), 9)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'decals', value = GetNumberOfPedDrawableVariations(PlayerPedId(), 10)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'decalsTexture', value = GetNumberOfPedTextureVariations(PlayerPedId(), 10)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'jackets', value = GetNumberOfPedDrawableVariations(PlayerPedId(), 11)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'jacketsTexture', value = GetNumberOfPedTextureVariations(PlayerPedId(), 11)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'hatsAndHelmets', value = GetNumberOfPedPropDrawableVariations(PlayerPedId(), 0)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'glasses', value = GetNumberOfPedPropDrawableVariations(PlayerPedId(), 1)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'ear', value = GetNumberOfPedPropDrawableVariations(PlayerPedId(), 2)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'watches', value = GetNumberOfPedPropDrawableVariations(PlayerPedId(), 6)})
    SendNUIMessage({ type = 'SET_MAX_DRAWABLE_ID', name = 'bracelets', value = GetNumberOfPedPropDrawableVariations(PlayerPedId(), 7)})
end

function SetCameraInFront()
    local playerCoords = GetEntityCoords(PlayerPedId())
    cam = CreateCam('DEFAULT_SCRIPTED_CAMERA',  true)
    PointCamAtCoord(cam, playerCoords.x, playerCoords.y, playerCoords.z+0.6)
    camCoords.forwardVector, camCoords.rightVector, _, _ = GetEntityMatrix(PlayerPedId())
    RenderScriptCams(true, false, 2000, true, true)
    UpdateCamera(PlayerPedId(), cam)
end

function UpdateCamera(playerPed, cam)
    local playerCoords = GetEntityCoords(playerPed)
    local distance = 1-camCoords.zoom + 0.1
    local coords = vector3( playerCoords.x + camCoords.forwardVector.x*distance + camCoords.rightVector.x*camCoords.slide,
                            playerCoords.y + camCoords.forwardVector.y*distance + camCoords.rightVector.y*camCoords.slide,
                            playerCoords.z+0.6+camCoords.height)
    SetCamCoord(cam, coords.x, coords.y, coords.z)
    PointCamAtCoord(cam, playerCoords.x + camCoords.rightVector.x*camCoords.slide, playerCoords.y + camCoords.rightVector.y*camCoords.slide, playerCoords.z+0.6+camCoords.height)
end

RegisterNUICallback('character-creation-changed', function(data, callback)
    local playerPed = PlayerPedId() 
    if data.name == 'rotation' then
        SetEntityHeading(PlayerPedId(), heading + data.value)
    elseif data.name == 'zoom'  then
        camCoords.zoom = data.value/10
        UpdateCamera(playerPed, cam)
    elseif data.name == 'height' then
        camCoords.height = data.value
        UpdateCamera(playerPed, cam)
    elseif data.name == 'slide' then
        camCoords.slide = data.value
        UpdateCamera(playerPed, cam)
    else
        return
    end
    callback('')
end)

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1)
        if pedHeadmove then
            local playerPed = PlayerPedId()
            TaskStandStill(playerPed, 1000)
            ClearPedSecondaryTask(playerPed)
            SetPedCanHeadIk(playerPed, false)
        end
    end
end)
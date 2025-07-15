local playerId = GetPlayerServerId(PlayerId())

RegisterCommand('resetchar', function(source, args)
    local id = tonumber(args[1])
    if exports.core_function:GetPlayerAdmin() < 5 then return exports.core_function:noAccess(5) end

    lib.callback.await('Appearance:callback:RestartCharacter', source, id)
end)

-- RegisterCommand('appoff', function(source)
--     ExitCharacterCreation(playerId)
-- end)

RegisterNetEvent('v-appearance:client:OpenCharacterCreation', function()
    OpenCharacterCreation(GetPlayerServerId(PlayerId()))
end)

local finish = false

RegisterNetEvent('v-appearance:test', function(onSubmit, onCancel)
    repeat Wait(200) until finish
    onSubmit()
end)

RegisterNUICallback('character-creation-finished', function(data, callback)
    finish = true
    local data = {
        heritage = GetHeritageData(),
        upperFace = GetUpperFaceData(),
        nose = GetNoseData(),
        lowerFace = GetLowerFaceData(),
        chin = GetChinData(),
        appearance = GetAppearanceData(),
        clothes = GetClothingData(),
        accessories = GetAccessoriesData(),
    }
    TriggerServerEvent('v-appearance:server:UpdatedPlayerData', GetPlayerServerId(PlayerId()), data)
    ExitCharacterCreation(playerId)
    
    ESX.TriggerServerCallback('v-appearance:server:NewCharacter', function(info)
        exports.core_function:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255, "Welcome ~b~GTA:Street~w~.")
        exports.core_function:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255, ("Bạn đã ~b~khởi tạo thành công~w~ nhân vật ~b~%s~w~."):format(info.pName))
        exports.core_function:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255, "> Bấm phím ~b~T~w~ để mở khung chat và sử dụng ~b~/trogiup~w~ để xem một số lệnh cơ bản.")
        exports.core_function:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255, "> Bấm phím ~b~N~w~ để trò chuyện bằng Voice-chat.")
        exports.core_function:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255, "> Ngoài ra, hãy truy cập ~b~wiki.gtastreet.com~w~ để tìm hiểu kỹ hơn về máy chủ ~b~GTA:Street~w~.")
        
        local playerPed = PlayerPedId()
        SetPedAoBlobRendering(playerPed, true)
        ResetEntityAlpha(playerPed)
        SetEntityCollision(playerPed, true)
        FreezeEntityPosition(playerPed, true)
        SetEntityInvincible(playerPed, false)

        LocalPlayer.state:set('Hunger', 100, true)
        LocalPlayer.state:set('Thirst', 100, true)
        Wait(500)
        FreezeEntityPosition(playerPed, false)
        TriggerEvent('vTutorial:client:StartTutorial')

    end, GetPlayerServerId(PlayerId()))
    callback('')
end)

-- RegisterCommand('vtest', function(src, args)
--     OpenCharacterCreation(GetPlayerServerId(PlayerId()))
-- end)

-- RegisterCommand('vdebug', function(src, args)
--     local playerPed = PlayerPedId()
--     SetPedEyeColor(playerPed, tonumber(args[1]))

--     TriggerEvent('v-appearance:client:LoadPlayerSkin')
-- end)

local faceFeaturesId = {
    ['noseWidth']        = 0,
    ['noseBoneTwist']    = 1,
    ['nosePeakHigh']     = 2,
    ['nosePeakSize']     = 3,
    ['noseBoneHigh']     = 4,
    ['nosePeakLowering'] = 5,
    ['eyeBrownHigh']     = 6,
    ['eyeBrownForward']  = 7,
    ['cheeksBoneHigh']   = 8,
    ['cheeksWidth']      = 9,
    ['cheeksBoneWidth']  = 10,
    ['eyesOpening']      = 11,
    ['lipsThickness']    = 12,
    ['jawBoneWidth']     = 13,
    ['jawBoneBackSize']  = 14,
    ['chinBoneLowering'] = 15,
    ['chinBoneLenght']   = 16,
    ['chinBoneSize']     = 17,
    ['chinHole']         = 18,
    ['neckThickness']    = 19,
}

local headOverlays = {
    ['blemishes']       = 0,
    ['beard']           = 1,
    ['eyebrows']        = 2,
    ['ageing']          = 3,
    ['makeUp']          = 4,
    ['blush']           = 5,
    ['complexion']      = 6,
    ['sunDamage']       = 7,
    ['lipstick']        = 8,
    ['moleAndFreckles'] = 9,
    ['chestHair']       = 10,
    ['bodyBlemishes']   = 11,
}

local colourType = {
    ['beard'] = 1,
    ['eyebrows'] = 1,
    ['makeUp'] = 0,
    ['blush'] = 2,
    ['lipstick'] = 2,
    ['chestHair'] = 1,
}

RegisterNetEvent('v-appearance:client:LoadPlayerSkinFromServerId', function(playerId)
    local playerPed = PlayerPedId()
    SetPedAoBlobRendering(playerPed, true)
    ResetEntityAlpha(playerPed)
    ESX.TriggerServerCallback('v-appearance:server:GetAppearanceData', function(cb)
        if cb then
            local appearance = json.decode(cb.appearance)
            local clothes = json.decode(cb.clothes)

            print(json.encode(appearance))
            -- Set Player - Ped/Model --
            if json.encode(cb.appearance) ~= 'null' then
                local model = json.encode(appearance.model) or 'mp_m_freemode_01'
                if IsModelInCdimage(model) and IsModelValid(model) then
                    RequestModel(model)
                    while not HasModelLoaded(model) do
                        Wait(0)
                    end
                    SetPlayerModel(PlayerId(), model)
                    SetModelAsNoLongerNeeded(model)
                end

                -- Set Ped Head Blend --
                local headBlend = appearance.headBlend
                SetPedHeadBlendData(playerPed, headBlend.shapeFirst, headBlend.shapeSecond, headBlend.shapeThird, headBlend.skinFirst, headBlend.skinSecond, headBlend.skinThird, headBlend.shapeMix, headBlend.skinMix, headBlend.thirdMix, true)

                -- Set Ped Face Feature --
                local faceFeatures = appearance.faceFeatures
                for i, v in pairs(faceFeatures) do
                    SetPedFaceFeature(playerPed, faceFeaturesId[i], v)
                end
                
                -- Set Ped Head Overlay --
                local headOverlay = appearance.headOverlays
                for i, v in pairs(headOverlay) do
                    if v.color == 255 then
                        SetPedHeadOverlay(playerPed, headOverlays[i], v.style, 0.0)
                        SetPedHeadOverlayColor(playerPed, headOverlays[i], colourType[i] or 0, v.color, v.secondColor)
                    else
                        SetPedHeadOverlay(playerPed, headOverlays[i], v.style, v.opacity)
                        SetPedHeadOverlayColor(playerPed, headOverlays[i], colourType[i] or 0, v.color, v.secondColor)
                    end
                end

                -- Set Ped Components / Clothes --
                for i = 1, #clothes.components do
                    data = clothes.components[i]
                    if data.components_id ~= 0 and data.components_id ~= 2 then
                        SetPedComponentVariation(playerPed, data.component_id, data.drawable, data.texture or 0, 0)
                    end
                end

                SetPedComponentVariation(playerPed, 2, appearance.hair.style, appearance.hair.texture, 0)
                SetPedHairColor(playerPed, appearance.hair.color, appearance.hair.highlight)
                SetPedEyeColor(playerPed, appearance.eyeColor)

                -- Set Ped Components / Accessories --
                for i = 1, #clothes.props do
                    data = clothes.props[i]
                    SetPedPropIndex(playerPed, data.prop_id, data.drawable, data.texture, true)
                end
            end
        end
    end, playerId)
    SetEntityCollision(PlayerPedId(), true)
    -- FreezeEntityPosition(PlayerPedId(), false)
    SetEntityInvincible(PlayerPedId(), false)
end)

RegisterNetEvent('v-appearance:client:LoadPlayerSkinFromName', function(firstName, lastName)
    local playerPed = PlayerPedId()
    SetPedAoBlobRendering(playerPed, true)
    ResetEntityAlpha(playerPed)
    ESX.TriggerServerCallback('v-appearance:server:GetAppearanceDataFromName', function(cb)
        if cb then
            local appearance = json.decode(cb.appearance)
            local clothes = json.decode(cb.clothes)

            -- Set Player - Ped/Model --
            if json.encode(cb.appearance) ~= 'null' then
                local model = json.encode(appearance.model)
                if IsModelInCdimage(model) and IsModelValid(model) then
                    RequestModel(model)
                    while not HasModelLoaded(model) do
                        Wait(0)
                    end
                    SetPlayerModel(PlayerId(), model)
                    SetModelAsNoLongerNeeded(model)
                end

                -- Set Ped Head Blend --
                local headBlend = appearance.headBlend
                SetPedHeadBlendData(playerPed, headBlend.shapeFirst, headBlend.shapeSecond, headBlend.shapeThird, headBlend.skinFirst, headBlend.skinSecond, headBlend.skinThird, headBlend.shapeMix, headBlend.skinMix, headBlend.thirdMix, true)

                -- Set Ped Face Feature --
                local faceFeatures = appearance.faceFeatures
                for i, v in pairs(faceFeatures) do
                    SetPedFaceFeature(playerPed, faceFeaturesId[i], v)
                end
                
                -- Set Ped Head Overlay --
                local headOverlay = appearance.headOverlays
                for i, v in pairs(headOverlay) do
                    if v.color == 255 then
                        SetPedHeadOverlay(playerPed, headOverlays[i], v.style, 0.0)
                        SetPedHeadOverlayColor(playerPed, headOverlays[i], colourType[i] or 0, v.color, v.secondColor)
                    else
                        SetPedHeadOverlay(playerPed, headOverlays[i], v.style, v.opacity)
                        SetPedHeadOverlayColor(playerPed, headOverlays[i], colourType[i] or 0, v.color, v.secondColor)
                    end
                end

                -- Set Ped Components / Clothes --
                for i = 1, #clothes.components do
                    data = clothes.components[i]
                    if data.components_id ~= 0 and data.components_id ~= 2 then
                        SetPedComponentVariation(playerPed, data.component_id, data.drawable, data.texture, 0)
                    end
                end

                SetPedComponentVariation(playerPed, 2, appearance.hair.style, appearance.hair.texture, 0)
                SetPedHairColor(playerPed, appearance.hair.color, appearance.hair.highlight)
                SetPedEyeColor(playerPed, appearance.eyeColor)

                -- Set Ped Components / Accessories --
                for i = 1, #clothes.props do
                    data = clothes.props[i]
                    SetPedPropIndex(playerPed, data.prop_id, data.drawable, 0, true)
                end
            end
        end
    end, firstName, lastName)
    SetEntityCollision(PlayerPedId(), true)
    FreezeEntityPosition(PlayerPedId(), false)
    SetEntityInvincible(PlayerPedId(), false)
end)
RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    TriggerClientEvent('v-appearance:client:LoadPlayerSkinFromServerId', player)
end)

ESX.RegisterServerCallback('v-appearance:server:NewCharacter', function(src, info, playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    if exports.ox_inventory:GetItemCount(playerId, 'phone') == 0 then
        exports.ox_inventory:AddItem(playerId, 'phone', 1)
    end

    exports.ox_inventory:AddItem(playerId, 'water', 5)
    exports.ox_inventory:AddItem(playerId, 'burger', 5)


    info({pName = xPlayer.getName()})
end)

ESX.RegisterServerCallback('v-appearance:server:GetPlayerSex', function(src, cb, playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    MySQL.Async.fetchAll('SELECT gender FROM users WHERE identifier = ?', {xPlayer.identifier}, function(results)
        cb(results[1].gender)
    end)
end)

ESX.RegisterServerCallback('v-appearance:server:GetAppearanceData', function(src, cb, playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    if xPlayer then
        MySQL.Async.fetchAll('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier}, function(results)
            cb({appearance = results[1].appearance, clothes = results[1].clothes})
        end)
    end
end)

ESX.RegisterServerCallback('v-appearance:server:GetAppearanceDataFromName', function(src, cb, firstName, lastName)
    MySQL.Async.fetchAll('SELECT * FROM users WHERE firstName = ? AND lastName = ?', {firstName, lastName}, function(results)
        cb({appearance = results[1].appearance, clothes = results[1].clothes})
    end)
end)

RegisterServerEvent('v-appearance:server:UpdatedPlayerData', function(serverId, data)
    local xPlayer = ESX.GetPlayerFromId(serverId)

    local sex 
    MySQL.Async.fetchAll('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier}, function(results)
        sex = results[1].gender
        
        local model = 'mp_m_freemode_01'
        if sex == 'Nữ' then model = "mp_f_freemode_01"
        else model = 'mp_m_freemode_01' end

        local head = data.appearance
        local heritage = data.heritage
        local face = data.nose
        local upperface = data.upperFace
        local lowerface = data.lowerFace
        local lowerface2 = data.chin
        local clothes = data.clothes
        local props = data.accessories

        local appearance = {
            model = model,
            hair = {
                style = head.hair,
                texture = 0,
                color = head.hairColour,
                highlight = head.hairHighlight
            },
            eyeColor = heritage.eyesColor,
            headBlend   = {
                skinFirst   = heritage.father,
                skinSecond  = heritage.mother,
                skinThird   = 0.0,
                skinMix     = heritage.skinMix,
                shapeFirst  = heritage.father,
                shapeSecond = heritage.mother,
                shapeThird  = 0.0,
                shapeMix    = heritage.shapeMix,
                thirdMix    = 0.0,
            },
            faceFeatures =  { 
                noseWidth        = face.noseWidth,           -- 0 (noseWidth)
                noseBoneTwist    = face.noseBottomHeight,    -- 1 (noseBottomHeight)
                nosePeakHigh     = face.noseTipLength,       -- 2 (noseTipLength)
                nosePeakSize     = face.noseBridgeLength,    -- 3 (noseBridgeLength)
                noseBoneHigh     = face.noseTipHeight,       -- 4 (noseTipHeight)
                nosePeakLowering = face.noseBroken,          -- 5 (noseBroken)
                eyeBrownHigh     = upperface.browHeight,     -- 6 (browHeight)
                eyeBrownForward  = upperface.browDepth,      -- 7 (browDepth)
                cheeksBoneHigh   = upperface.cheekboneHeight, -- 8 (cheekboneHeight)
                cheeksWidth      = lowerface.cheekDepth,      -- 9 (cheekDepth)
                cheeksBoneWidth  = upperface.cheekboneDepth, -- 10 (cheekboneDepth)
                eyesOpening      = upperface.eyeSize,        -- 11 (eyeSize)
                lipsThickness    = lowerface.lipThickness,   -- 12 (lipThickness)
                jawBoneWidth     = lowerface.jawWidth,       -- 13 (jawWidth)
                jawBoneBackSize  = lowerface.jawShape,       -- 14 (jawShape)
                chinBoneLowering = lowerface2.chinHeight,    -- 15 (chinHeight)
                chinBoneLenght   = lowerface2.chinDepth,     -- 16 (chinDepth)
                chinBoneSize     = lowerface2.chinWidth,     -- 17 (chinWidth)
                chinHole         = lowerface2.chinIndent,    -- 18 (chinIndent)
                neckThickness    = lowerface2.neckWidth,     -- 19 (neckWidth)
            },
            headOverlays = {
                sunDamage       = {
                    style = head.sunDamage,  opacity = head.sunDamageOpacity,  color = 0, secondColor = 0 },
                blush           = {
                    style = head.blush,      opacity = head.blushOpacity,      color = head.blushColour, secondColor = 0 },
                eyebrows        = {
                    style = head.eyeBrows,   opacity = head.eyeBrowsOpacity,   color = head.eyeBrowsColour, secondColor = 0 },
                moleAndFreckles = {
                    style = head.freckles,   opacity = head.frecklesOpacity,   color = 0, secondColor = 0 },
                beard           = {
                    style = head.facialHair, opacity = head.facialHairOpacity, color = head.facialHairColour, secondColor = 0 },
                ageing          = {
                    style = head.ageing,     opacity = head.ageingOpacity,     color = 0, secondColor = 0 },
                blemishes       = {
                    style = head.blemishes,  opacity = head.blemishesOpacity,  color = 0, secondColor = 0 },
                bodyBlemishes   = {
                    style = head.bodyBlemishes,  opacity = head.bodyBlemishesOpacity,  color = 0, secondColor = 0 },
                complexion      = {
                    style = head.complexion, opacity = head.complexionOpacity, color = 0, secondColor = 0 },
                lipstick        = {
                    style = head.lipstick,   opacity = head.lipstickOpacity,   color = head.lipstickColour, secondColor = 0 },
                makeUp          = { 
                    style = head.makeup,     opacity = head.makeupOpacity,     color = head.makeupColour, secondColor = 0 },
                chestHair       = { 
                    style = head.chestHair,  opacity = head.chestHairOpacity,  color = head.chestHairColour, secondColor = 0 },
            },
        }
        -- print(json.encode(appearance.headOverlays))

        local clothes = {
            components = {
                { component_id = 0,  drawable = 0,  texture = 0 },
                { component_id = 1,  drawable = clothes.mask,  texture = clothes.maskTexture },
                { component_id = 2,  drawable = 0,  texture = 0 },
                { component_id = 3,  drawable = clothes.hands,  texture = 0 },
                { component_id = 4,  drawable = clothes.pants,  texture = clothes.pantsTexture },
                { component_id = 5,  drawable = clothes.bagsAndParachute,  texture = 0 },
                { component_id = 6,  drawable = clothes.shoes,  texture = clothes.shoesTexture },
                { component_id = 7,  drawable = clothes.scarfAndChains,  texture = clothes.scarfAndChainsTexture },
                { component_id = 8,  drawable = clothes.shirt,  texture = clothes.shirtTexture },
                { component_id = 9,  drawable = clothes.bodyArmor,  texture = clothes.bodyArmorTexture },
                { component_id = 10, drawable = clothes.decals,  texture = clothes.decalsTexture },
                { component_id = 11, drawable = clothes.jackets,  texture = clothes.jacketsTexture }
            },
            props = {
                { prop_id = 0, drawable = props.hatsAndHelmets, texture = props.hatsAndHelmetsTexture },
                { prop_id = 1, drawable = props.glasses, texture = props.glassesTexture },
                { prop_id = 2, drawable = props.ear, texture = props.earTexture },
                { prop_id = 6, drawable = props.watches, texture = props.watchesTexture },
                { prop_id = 7, drawable = props.bracelets, texture = props.braceletsTexture }
            },
        }
        MySQL.Async.fetchAll('UPDATE users SET appearance = ?, clothes = ? WHERE identifier = ?', {json.encode(appearance), json.encode(clothes), xPlayer.identifier})
    end)

    
end)


lib.callback.register('Appearance:callback:RestartCharacter', function(source, playerId)
    for i, v in pairs(GetPlayers()) do
        if playerId == tonumber(v) then
            TriggerClientEvent('v-appearance:client:OpenCharacterCreation', playerId or v)
        end
    end
end)

-- RegisterServerEvent('v-appearance:server:UpdatedPlayerData', function(serverId, data)
--     local xPlayer = ESX.GetPlayerFromId(serverId)

--     local sex 
--     MySQL.Async.fetchAll('SELECT sex FROM users WHERE identifier = ?', {xPlayer.identifier}, function(results)
--         sex = results[1].sex
--     end)

--     if sex == 'f' then sex = "mp_f_freemode_01"
--     else sex = 'mp_m_freemode_01' end

--     local head = data.appearance
--     local heritage = data.heritage
--     local face = data.nose
--     local upperface = data.upperFace
--     local lowerface = data.lowerFace
--     local lowerface2 = data.chin
--     local clothes = data.clothes
--     local props = data.accessories

--     for i, v in pairs(head) do
--         print(i, v)
--     end

--     local skin = {
--         model = sex,
--         hair = {
--             style = head.hair,
--             texture = 0,
--             color = head.hairColour,
--             highlight = head.hairHighlight
--         },
--         tattoos = {},
--         eyeColor = heritage.eyesColor,
--         headOverlays = {
--             sunDamage       = {
--                 style = head.sunDamage,  opacity = head.sunDamageOpacity,  color = 0, secondColor = 0 },
--             blush           = {
--                 style = head.blush,      opacity = head.blushOpacity,      color = head.blushColour, secondColor = 0 },
--             eyebrows        = {
--                 style = head.eyeBrows,   opacity = head.eyeBrowsOpacity,   color = head.eyeBrowsColour, secondColor = 0 },
--             moleAndFreckles = {
--                 style = head.freckles,   opacity = head.frecklesOpacity,   color = 0, secondColor = 0 },
--             beard           = {
--                 style = head.facialHair, opacity = head.facialHairOpacity, color = head.facialHairColour, secondColor = 0 },
--             ageing          = {
--                 style = head.ageing,     opacity = head.ageingOpacity,     color = 0, secondColor = 0 },
--             blemishes       = {
--                 style = head.blemishes,  opacity = head.blemishesOpacity,  color = 0, secondColor = 0 },
--             bodyBlemishes   = {
--                 style = head.bodyBlemishes,  opacity = head.bodyBlemishesOpacity,  color = 0, secondColor = 0 },
--             complexion      = {
--                 style = head.complexion, opacity = head.complexionOpacity, color = 0, secondColor = 0 },
--             lipstick        = {
--                 style = head.lipstick,   opacity = head.lipstickOpacity,   color = head.lipstickColour, secondColor = 0 },
--             makeUp          = { 
--                 style = head.makeup,     opacity = head.makeupOpacity,     color = head.makeupColour, secondColor = 0 },
--             chestHair       = { 
--                 style = head.chestHair,  opacity = head.chestHairOpacity,  color = head.chestHairColour, secondColor = 0 },
--         },
--         headBlend   = {
--             skinFirst   = heritage.father,
--             skinSecond  = heritage.mother,
--             skinThird   = 0,
--             skinMix     = heritage.skinMix,
--             shapeFirst  = heritage.father,
--             shapeSecond = heritage.mother,
--             shapeThird  = 0,
--             shapeMix    = heritage.shapeMix,
--             thirdMix    = 0,
--         },
--         faceFeatures =  { 
--             noseWidth        = face.noseWidth,           -- 0 (noseWidth)
--             noseBoneTwist    = face.noseBottomHeight,    -- 1 (noseBottomHeight)
--             nosePeakHigh     = face.noseTipLength,       -- 2 (noseTipLength)
--             nosePeakSize     = face.noseBridgeLength,    -- 3 (noseBridgeLength)
--             noseBoneHigh     = face.noseTipHeight,       -- 4 (noseTipHeight)
--             nosePeakLowering = face.noseBroken,          -- 5 (noseBroken)
--             eyeBrownHigh     = upperface.browHeight,     -- 6 (browHeight)
--             eyeBrownForward  = upperface.browDepth,      -- 7 (browDepth)
--             cheeksBoneHigh   = upperface.cheekboneHeight, -- 8 (cheekboneHeight)
--             cheeksWidth      = lowerface.cheekDepth,      -- 9 (cheekDepth)
--             cheeksBoneWidth  = upperface.cheekboneDepth, -- 10 (cheekboneDepth)
--             eyesOpening      = upperface.eyeSize,        -- 11 (eyeSize)
--             lipsThickness    = lowerface.lipThickness,   -- 12 (lipThickness)
--             jawBoneWidth     = lowerface.jawWidth,       -- 13 (jawWidth)
--             jawBoneBackSize  = lowerface.jawShape,       -- 14 (jawShape)
--             chinBoneLowering = lowerface2.chinHeight,    -- 15 (chinHeight)
--             chinBoneLenght   = lowerface2.chinDepth,     -- 16 (chinDepth)
--             chinBoneSize     = lowerface2.chinWidth,     -- 17 (chinWidth)
--             chinHole         = lowerface2.chinIndent,    -- 18 (chinIndent)
--             neckThickness    = lowerface2.neckWidth,     -- 19 (neckWidth)
--         },
--         components = {
--             { component_id = 0,  drawable = 0,  texture = 0 },
--             { component_id = 1,  drawable = clothes.mask,  texture = clothes.maskTexture },
--             { component_id = 2,  drawable = 0,  texture = 0 },
--             { component_id = 3,  drawable = clothes.hands,  texture = 0 },
--             { component_id = 4,  drawable = clothes.pants,  texture = clothes.pantsTexture },
--             { component_id = 5,  drawable = clothes.bagsAndParachute,  texture = 0 },
--             { component_id = 6,  drawable = clothes.shoes,  texture = clothes.shoesTexture },
--             { component_id = 7,  drawable = clothes.scarfAndChains,  texture = clothes.scarfAndChainsTexture },
--             { component_id = 8,  drawable = clothes.shirt,  texture = clothes.shirtTexture },
--             { component_id = 9,  drawable = clothes.bodyArmor,  texture = clothes.bodyArmorTexture },
--             { component_id = 10, drawable = clothes.decals,  texture = clothes.decalsTexture },
--             { component_id = 11, drawable = clothes.jackets,  texture = clothes.jacketsTexture }
--         },
--         props = {
--             { prop_id = 0, drawable = props.hatsAndHelmets, texture = props.hatsAndHelmetsTexture },
--             { prop_id = 1, drawable = props.glasses, texture = props.glassesTexture },
--             { prop_id = 2, drawable = props.ear, texture = props.earTexture },
--             { prop_id = 6, drawable = props.watches, texture = props.watchesTexture },
--             { prop_id = 7, drawable = props.bracelets, texture = props.braceletsTexture }
--         },
--     }
--     MySQL.Async.fetchAll('UPDATE users SET skin = ? WHERE identifier = ?', {json.encode(skin), xPlayer.identifier})
-- end)
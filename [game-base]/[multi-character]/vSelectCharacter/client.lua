local cam = nil
local currentIndex = 1
local spawnedPeds = {}
local vCore

CreateThread(function()
    while GetResourceState('vCore') ~= 'started' do
        Wait(1000)
    end

    repeat
        vCore = exports['vCore']:getCore()
        Wait(1000)
    until vCore ~= nil

    print('[v] vCore loaded successfully!')
end)


-- local characterSlots = {
--     {
--         name = "Shadow Syed",
--         job = "Auto Exotic - Recruit",
--         dob = "04-09-1991",
--         cid = 999,
--         model = `mp_m_freemode_01`,
--         coords = vector4(-2094.67, -1014.90, 8.98, 270.0),
--         cam = {
--             pos = vec3(-2091.95, -1015.78, 9.49),
--             rot = vec3(-1.46, 0.0, 72.12)
--         }
--     },
--     {
--         name = "Markus Davis",
--         job = "SAST - Officer",
--         dob = "01-05-1990",
--         cid = 1002,
--         model = `mp_m_freemode_01`,
--         coords = vector4(-2086.70, -1012.0, 8.57, 130.0),
--         cam = {
--             pos = vec3(-2088.79, -1013.90, 9.13),
--             rot = vec3(-8.33, -0.00, -45.12)
--         }
--     },
--     {
--         name = "Damien Chou",
--         job = "Founder - Son of Hiển",
--         dob = "01-05-1990",
--         cid = 1002,
--         model = `mp_m_freemode_01`,
--         coords = vector4(-2090.70, -1022.0, 8.57, 345.0),
--         cam = {
--             pos = vec3(-2089.66, -1019.00, 9.12),
--             rot = vec3(-4.64, 0.00, 161.28)
--         }
--     }
-- }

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

local characterSlots = {}
local playerLogin = false


RegisterCommand("charselect", function()
    -- SetNuiFocus(true, true)
        -- SendNUIMessage({ action = "openUI" })
        SetEntityCoords(PlayerPedId(), -2079.78, -1019.68, 8.97)
    local res = lib.callback.await('vSelectCharacter:callback:GetDataCharacters', source)
    characterSlots = res
    print(characterSlots[1])
    SelectCharacter()
end)


Citizen.CreateThread(function()
    while not playerLogin do
        local IsLoaded = ESX.IsPlayerLoaded()
        if IsLoaded then
            TriggerServerEvent('esx_multicharacter:relog')
            exports.spawnmanager:setAutoSpawn(false)
            SelectCharacter()
        else
            exports.spawnmanager:setAutoSpawn(false)
            SelectCharacter()
        end
    end
end)

function SelectCharacter()
    Citizen.Wait(5000)
    playerLogin = true

    local model = 'mp_m_freemode_01'
    exports.spawnmanager:forceRespawn()
    exports.spawnmanager:spawnPlayer({
        x = -2079.78,
        y = -1019.68,
        z = 8.95,
        heading = 177.48,
        model = model,
        skipFade = true
    }, function()
    end)

    local res = lib.callback.await('vSelectCharacter:callback:GetDataCharacters', source)
    characterSlots = res
    local char = characterSlots[1]
    if not char then return end


    if not cam then
        cam = CreateCam("DEFAULT_SCRIPTED_CAMERA", true)
        SetCamCoord(cam, char.cam.pos.x, char.cam.pos.y, char.cam.pos.z)
        SetCamRot(cam, char.cam.rot.x, char.cam.rot.y, char.cam.rot.z)
        SetCamActive(cam, true)
        RenderScriptCams(true, true, 500, true, true)
    else
        local currentPos = GetCamCoord(cam)
        local currentRot = GetCamRot(cam, 2)
        smoothCameraMove(currentPos, char.cam.pos, currentRot, char.cam.rot, 750) -- 750ms
    end
        local results = spawnCharacters()


    if results then
        SetNuiFocus(true, true)
        SendNUIMessage({ action = "openUI" })
        SendNUIMessage({
        action = "updateInfo",
        name = char.name,
        job = char.job,
        gender = char.gender,
        dob = char.dob,
        currentIndex = currentIndex,
        total = #characterSlots
    })
    end
end

function ReloadSkin(playerPed, id)
    local data = lib.callback.await('vSelectCharacter:callback:GetDataCharacter', source, id)

    if data then
        SetPedAoBlobRendering(playerPed, true)
        ResetEntityAlpha(playerPed)
        local appearance = json.decode(data[1].appearance)
        local clothes = json.decode(data[1].clothes)

        -- Set Player - Ped/Model --
        print(data[1].appearance)
        if json.encode(data[1].appearance) ~= 'null' then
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
            if clothes.components and type(clothes.components) == "table" then
                for i = 1, #clothes.components do
                    local cData = clothes.components[i]
                    if cData and cData.component_id and cData.drawable and cData.texture then
                        if cData.component_id ~= 0 and cData.component_id ~= 2 then
                            SetPedComponentVariation(playerPed, cData.component_id, cData.drawable, cData.texture, 0)
                        end
                    end
                end
            else
                print("[WARNING] clothes.components is missing or invalid")
            end

            -- Set Hair Style/Color --
            if appearance and appearance.hair then
                SetPedComponentVariation(playerPed, 2, appearance.hair.style or 0, appearance.hair.texture or 0, 0)
                SetPedHairColor(playerPed, appearance.hair.color or 0, appearance.hair.highlight or 0)
            else
                print("[WARNING] appearance.hair is missing or invalid")
            end

            if appearance and appearance.eyeColor then
                SetPedEyeColor(playerPed, appearance.eyeColor or 0)
            end
            
            -- Set Ped Components / Accessories --
            if clothes.props and type(clothes.props) == "table" then
                for i = 1, #clothes.props do
                    local pData = clothes.props[i]
                    if pData and pData.prop_id and pData.drawable then
                        SetPedPropIndex(playerPed, pData.prop_id, pData.drawable, 0, true)
                    end
                end
            else
                print("[WARNING] clothes.props is missing or invalid")
            end
        end
        SetEntityCollision(playerPed, true)
        FreezeEntityPosition(playerPed, false)
        SetEntityInvincible(playerPed, false)
        return true
    else
        return false
    end
end

function spawnCharacters()
    for i, char in ipairs(characterSlots) do
        RequestModel(char.model)
        while not HasModelLoaded(char.model) do Wait(0) end

        local entity = lib.getClosestPed(vec3(char.coords.x, char.coords.y, char.coords.z), 3)
        
        if entity then DeletePed(entity) end


        local ped = CreatePed(4, char.model, char.coords.x, char.coords.y, char.coords.z - 1.0, char.coords.w, false, true)
        FreezeEntityPosition(ped, true)
        SetEntityInvincible(ped, true)
        SetBlockingOfNonTemporaryEvents(ped, true)
        local results = ReloadSkin(ped, characterSlots[i].cid)

        if not results then
            DeletePed(ped)
            ped = CreatePed(4, char.model, char.coords.x, char.coords.y, char.coords.z - 1.0, char.coords.w, false, true)
            FreezeEntityPosition(ped, true)
            SetEntityInvincible(ped, true)
            SetBlockingOfNonTemporaryEvents(ped, true)
        end
        Wait(1500)
        SetEntityCoords(ped, char.coords.x, char.coords.y, char.coords.z - 1.0)
        SetEntityHeading(ped, char.coords.w)

        -- Chọn animation theo nhân vật
        if i == 3 then
            TaskStartScenarioInPlace(ped, "PROP_HUMAN_SEAT_CHAIR", 0, true)
        elseif i == 2 then
            TaskStartScenarioInPlace(ped, "PROP_HUMAN_SEAT_CHAIR", 0, true)
        else
            TaskStartScenarioInPlace(ped, "WORLD_HUMAN_STAND_IMPATIENT", 0, true)
        end

        spawnedPeds[i] = ped
    end
    return true
end

function smoothCameraMove(fromPos, toPos, fromRot, toRot, duration)
    local startTime = GetGameTimer()

    CreateThread(function()
        while true do
            local now = GetGameTimer()
            local progress = (now - startTime) / duration

            if progress >= 1.0 then
                SetCamCoord(cam, toPos.x, toPos.y, toPos.z)
                SetCamRot(cam, toRot.x, toRot.y, toRot.z)
                break
            end
            local x = fromPos.x + (toPos.x - fromPos.x) * progress
            local y = fromPos.y + (toPos.y - fromPos.y) * progress
            local z = fromPos.z + (toPos.z - fromPos.z) * progress

            local rx = fromRot.x + (toRot.x - fromRot.x) * progress
            local ry = fromRot.y + (toRot.y - fromRot.y) * progress
            local rz = fromRot.z + (toRot.z - fromRot.z) * progress
            SetCamCoord(cam, x, y, z)
            SetCamRot(cam, rx, ry, rz)
            Wait(0)
        end
    end)
end

function focusOnCharacter(index)
    local char = characterSlots[index]
    if not char then return end

    if not cam then
        cam = CreateCam("DEFAULT_SCRIPTED_CAMERA", true)
        SetCamCoord(cam, char.cam.pos.x, char.cam.pos.y, char.cam.pos.z)
        SetCamRot(cam, char.cam.rot.x, char.cam.rot.y, char.cam.rot.z)
        SetCamActive(cam, true)
        RenderScriptCams(true, true, 500, true, true)
    else
        local currentPos = GetCamCoord(cam)
        local currentRot = GetCamRot(cam, 2)
        smoothCameraMove(currentPos, char.cam.pos, currentRot, char.cam.rot, 750) -- 750ms
    end

    SendNUIMessage({
        action = "updateInfo",
        name = char.name,
        job = char.job,
        cid = char.cid,
        gender = char.gender,
        dob = char.dob,
        currentIndex = currentIndex,
        total = #characterSlots
    })
end

RegisterNUICallback("nextCharacter", function(_, cb)
    currentIndex = currentIndex + 1
    if currentIndex > #characterSlots then
        currentIndex = 1 -- quay về nhân vật đầu
    end
    focusOnCharacter(currentIndex)
    cb({})
end)


RegisterNUICallback("prevCharacter", function(_, cb)
    currentIndex = currentIndex - 1
    if currentIndex < 1 then
        currentIndex = #characterSlots -- quay về nhân vật cuối
    end
    focusOnCharacter(currentIndex)
    cb({})
end)


RegisterNUICallback("selectCharacter", function(_, cb)
    local allChars = characterSlots
    local char = characterSlots[currentIndex]
    local name
    local jailtime = char.jailtime

    local hasActiveJail = false
    local activeJailCharId = nil

    -- print(vCore.Util.dumpTable(char))

    for i, v in pairs(allChars) do
        if v.jailtime and v.jailtime ~= "Expired" then
            hasActiveJail = true
            activeJailCharId = v.cid
            name = v.name
            break
        end
    end

    if hasActiveJail then
        if char.cid ~= activeJailCharId then
            lib.notify({
                title = 'Thông báo',
                description = ('Bạn không thể chọn nhân vật khác trong khi nhân vật %s đang trong OOC Prison.'):format(name),
                type = 'error',
                duration = 5000
            })
            cb({})
            return
        end
    end

    -- if jailtime and jailtime ~= "Expired" then
    --     lib.notify({
    --         title = 'Thông báo',
    --         description = ('Nhân vật của bạn đang trong thời gian OOC Prison còn lại: %s.'):format(jailtime),
    --         type = 'error',
    --         duration = 5000
    --     })
    --     cb({})
    --     return
    -- end

    print("Selected: ", char.name, char.identifier)
    SetNuiFocus(false, false)
    SendNUIMessage({ action = "closeUI" })
    RenderScriptCams(false, true, 500, true, true)
    DestroyCam(cam, true)
    for _, ped in ipairs(spawnedPeds) do
        DeleteEntity(ped)
    end
    -- Hiện lại HUD
    TriggerEvent("esx_hud:HudToggle", true)
    DisplayRadar(true)
    TriggerEvent('chat:toggleChat', true)
    DestroyCam(cam)
    cam = nil


    local model = 'mp_m_freemode_01'
    if char.gender == 'Nữ' then
        model = 'mp_f_freemode_01'
    end
    exports.spawnmanager:forceRespawn()
    exports.spawnmanager:spawnPlayer({
        x = -2079.78,
        y = -1019.68,
        z = 8.95,
        heading = 177.48,
        model = model,
        skipFade = true
    }, function()
        local lastSplit = string.find(char.identifier, ':')
        local charId = string.sub(char.identifier, 0, lastSplit-1)
        -- local charId = string.gsub(charId, 'char', '')
        TriggerServerEvent('esx:server:loadPlayer', char.identifier, GetPlayerServerId(PlayerId()))

        local data = lib.callback.await('vSelectCharacter:callback:GetPlayerData', source, char.identifier)
        if data.appearance then
            Wait(2000)
            TriggerEvent('v-appearance:client:OpenCharacterCreation', GetPlayerServerId(PlayerId()))
        else
            TriggerEvent('v-appearance:client:LoadPlayerSkinFromServerId', GetPlayerServerId(PlayerId()))
        end
        FreezeEntityPosition(PlayerPedId(), true)
        SetEntityInvincible(PlayerPedId(), true)
        local alert = lib.alertDialog({
            header = 'Xác nhận tham gia',
            content = 'Để tránh trường hợp Bug Map khi đăng nhập, bạn hãy bấm Spawn khi xung quanh bạn đã tải xong Map.',
            centered = true,
            cancel = false,
            labels = {
                confirm = 'Spawn'
            }
        })

        if alert then
            FreezeEntityPosition(PlayerPedId(), false)
            SetEntityInvincible(PlayerPedId(), false)
        end

        ExecuteCommand('reloadtattoo')
    end)

    cb({})
end)

RegisterCommand("savecam", function()
    local camCoords = GetFinalRenderedCamCoord()
    local camRot = GetFinalRenderedCamRot(2)

    print(string.format("📍 Camera pos: vec3(%.2f, %.2f, %.2f)", camCoords.x, camCoords.y, camCoords.z))
    print(string.format("🎯 Camera rot: vec3(%.2f, %.2f, %.2f)", camRot.x, camRot.y, camRot.z))
end)

RegisterCommand("getcoords", function()
    local playerPed = PlayerPedId()
    local coords = GetEntityCoords(playerPed)
    print(("[TOẠ ĐỘ] Vị trí hiện tại: x = %.2f, y = %.2f, z = %.2f"):format(coords.x, coords.y, coords.z))
end, false)


RegisterCommand('reloadskin', function()
    local playerId = GetPlayerServerId(PlayerId())
    TriggerEvent('v-appearance:client:LoadPlayerSkinFromServerId', playerId)
    for _, v in pairs(GetGamePool("CObject")) do
        if IsEntityAttachedToEntity(PlayerPedId(), v) then
            SetEntityAsMissionEntity(v, true, true)
            DeleteObject(v)
            DeleteEntity(v)
        end
    end
    Wait(2000)
    if LocalPlayer.state.InPrison then
        TriggerEvent('vPrison:client:ReupdateClothing')
    end
end)

RegisterCommand('fixprop', function()
    for _, v in pairs(GetGamePool("CObject")) do
        if IsEntityAttachedToEntity(PlayerPedId(), v) then
            SetEntityAsMissionEntity(v, true, true)
            DeleteObject(v)
            DeleteEntity(v)
        end
    end
end)

RegisterCommand('fixprops', function()
    for _, v in pairs(GetGamePool("CObject")) do
        if IsEntityAttachedToEntity(PlayerPedId(), v) then
            SetEntityAsMissionEntity(v, true, true)
            DeleteObject(v)
            DeleteEntity(v)
        end
    end
end)

RegisterNetEvent('vSelectCharacter:client:debug', function(content)
    print(content)
    return
end)
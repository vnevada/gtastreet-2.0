local v = exports.core_function

local vCore

CreateThread(function()
    while GetResourceState('vCore') ~= 'started' do
        Wait(100)
    end

    repeat
        vCore = exports['vCore']:getCore()
        Wait(100)
    until vCore ~= nil

    print('[v] vCore loaded successfully!')
end)

Config.Whitelist = Config.Whitelist or {}

local DEBUG_CLOTHES = true

local function dbgComp(ped, comp, drawable, texture)
    if not DEBUG_CLOTHES then return end
    drawable = tonumber(drawable) or 0
    texture  = tonumber(texture) or 0
    local maxDraw = GetNumberOfPedDrawableVariations(ped, comp)
    local okDraw  = drawable >= 0 and drawable < maxDraw
    local maxTex  = okDraw and GetNumberOfPedTextureVariations(ped, comp, drawable) or 0
    local okTex   = okDraw and (texture >= 0 and (maxTex == 0 or texture < maxTex)) or false
    print(("[CLOTHES][COMP %d] req draw=%d tex=%d | maxDraw=%d maxTex=%d | okDraw=%s okTex=%s")
      :format(comp, drawable, texture, maxDraw, maxTex, tostring(okDraw), tostring(okTex)))
end

local function dbgProp(ped, slot, drawable, texture)
    if not DEBUG_CLOTHES then return end
    drawable = tonumber(drawable) or -1
    texture  = tonumber(texture) or 0
    if drawable == -1 then
        print(("[CLOTHES][PROP %d] CLEAR (drawable=-1)"):format(slot))
        return
    end
    local maxDraw = GetNumberOfPedPropDrawableVariations(ped, slot)
    local okDraw  = drawable >= 0 and drawable < maxDraw
    local maxTex  = okDraw and GetNumberOfPedPropTextureVariations(ped, slot, drawable) or 0
    local okTex   = okDraw and (texture >= 0 and (maxTex == 0 or texture < maxTex)) or false
    print(("[CLOTHES][PROP %d] req draw=%d tex=%d | maxDraw=%d maxTex=%d | okDraw=%s okTex=%s")
      :format(slot, drawable, texture, maxDraw, maxTex, tostring(okDraw), tostring(okTex)))
end

local function setDrawableSafe(ped, comp, drawable, texture)
    drawable = tonumber(drawable) or 0
    texture  = tonumber(texture) or 0

    local maxDraw = GetNumberOfPedDrawableVariations(ped, comp)
    if maxDraw <= 0 then
        print(('[CLOTHES] comp %d has no drawables'):format(comp))
        return false
    end

    if drawable < 0 then drawable = 0 end
    if drawable >= maxDraw then
        print(('[CLOTHES] comp %d drawable %d >= max %d -> clamp to %d')
            :format(comp, drawable, maxDraw, maxDraw-1))
        drawable = maxDraw - 1
    end

    local maxTex = GetNumberOfPedTextureVariations(ped, comp, drawable)
    if maxTex <= 0 then maxTex = 1 end
    if texture < 0 then texture = 0 end
    if texture >= maxTex then
        print(('[CLOTHES] comp %d texture %d >= maxTex %d -> clamp to %d')
            :format(comp, texture, maxTex, maxTex-1))
        texture = maxTex - 1
    end

    SetPedComponentVariation(ped, comp, drawable, texture, 0)
    return true
end
--END DEBUG_CLOTHES


local cam
local camCoords = {
    zoom = 0,
    height = 0,
    slide = 0,
    forwardVector = 0,
    rightVector = 0
}

local heading

local onClothingStore = false

local ClothesData = {
    Buy = 200
}

function GetPedSex()
    local sex = 'm'
    if GetEntityModel(PlayerPedId()) == `mp_f_freemode_01` then sex = 'f' end
    return sex
end


local DefaultClothing = {
    mask                    = GetPedDrawableVariation(PlayerPedId(), 1),
    maskTexture             = GetPedTextureVariation(PlayerPedId(), 1),
    scarfAndChains          = GetPedDrawableVariation(PlayerPedId(), 7),
    scarfAndChainsTexture   = GetPedTextureVariation(PlayerPedId(), 7),
    jackets                 = GetPedDrawableVariation(PlayerPedId(), 11),
    jacketsTexture          = GetPedTextureVariation(PlayerPedId(), 11),
    shirt                   = GetPedDrawableVariation(PlayerPedId(), 8),
    shirtTexture            = GetPedTextureVariation(PlayerPedId(), 8),
    bodyArmor               = GetPedDrawableVariation(PlayerPedId(), 9),
    bodyArmorTexture        = GetPedTextureVariation(PlayerPedId(), 9),
    bagsAndParachute        = GetPedDrawableVariation(PlayerPedId(), 5),
    bagsAndParachuteTexture = GetPedTextureVariation(PlayerPedId(), 5),
    hands                   = GetPedDrawableVariation(PlayerPedId(), 3),
    handsTexture            = GetPedTextureVariation(PlayerPedId(), 3),
    pants                   = GetPedDrawableVariation(PlayerPedId(), 4),
    pantsTexture            = GetPedTextureVariation(PlayerPedId(), 4),
    shoes                   = GetPedDrawableVariation(PlayerPedId(), 6),
    shoesTexture            = GetPedTextureVariation(PlayerPedId(), 6),
    decals                  = GetPedDrawableVariation(PlayerPedId(), 10),
    decalsTexture           = GetPedTextureVariation(PlayerPedId(), 10),

    hatsAndHelmets          = GetPedPropIndex(PlayerPedId(), 0),
    hatsAndHelmetsTexture   = GetPedPropTextureIndex(PlayerPedId(), 0),
    glasses                 = GetPedPropIndex(PlayerPedId(), 1),
    glassesTexture          = GetPedPropTextureIndex(PlayerPedId(), 1),
    ear                     = GetPedPropIndex(PlayerPedId(), 2),
    earTexture              = GetPedPropTextureIndex(PlayerPedId(), 2),
    watches                 = GetPedPropIndex(PlayerPedId(), 6),
    watchesTexture          = GetPedPropTextureIndex(PlayerPedId(), 6),
    bracelets               = GetPedPropIndex(PlayerPedId(), 7),
    braceletsTexture        = GetPedPropTextureIndex(PlayerPedId(), 7),
}

Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        if onClothingStore then
            local playerPed = PlayerPedId()
            TaskStandStill(playerPed, 1000)
            SetPedCanHeadIk(playerPed, false)
            if not cam then SetCameraInFront() end
            Sleep = 0
        end
        Citizen.Wait(Sleep)
    end
end)

RegisterCommand('clothing', function(source)
    if v:GetPlayerAdmin() < 5 then return v:noAccess(5) end

    OpenClothingStore()
end)

RegisterNetEvent('Business:client:OpenClothingStore', OpenClothingStore)

function OpenClothingStore()
    onClothingStore = true
    SendNUIMessage({
        type = 'MOUNT_CLOTHING_STORE'
    })
    UpdateClothesData()
    UpdateAccessoriesData()
    UpdateMaxDrawableId()
    SetNuiFocus(true, true)
    LocalPlayer.state:set('onClothingStore', 1, true)
    SetCameraInFront()

    local AnimDict = 'missfam5_yoga'
    RequestAnimDict(AnimDict)
    while not HasAnimDictLoaded(AnimDict) do Citizen.Wait(0) end
    TaskPlayAnim(PlayerPedId(), AnimDict, "a2_pose", 8.0, 8.0, -1, 50, 0, false, false, false)


    DefaultClothing = {
        mask                    = GetPedDrawableVariation(PlayerPedId(), 1),
        maskTexture             = GetPedTextureVariation(PlayerPedId(), 1),
        scarfAndChains          = GetPedDrawableVariation(PlayerPedId(), 7),
        scarfAndChainsTexture   = GetPedTextureVariation(PlayerPedId(), 7),
        jackets                 = GetPedDrawableVariation(PlayerPedId(), 11),
        jacketsTexture          = GetPedTextureVariation(PlayerPedId(), 11),
        shirt                   = GetPedDrawableVariation(PlayerPedId(), 8),
        shirtTexture            = GetPedTextureVariation(PlayerPedId(), 8),
        bodyArmor               = GetPedDrawableVariation(PlayerPedId(), 9),
        bodyArmorTexture        = GetPedTextureVariation(PlayerPedId(), 9),
        bagsAndParachute        = GetPedDrawableVariation(PlayerPedId(), 5),
        bagsAndParachuteTexture = GetPedTextureVariation(PlayerPedId(), 5),
        hands                   = GetPedDrawableVariation(PlayerPedId(), 3),
        handsTexture            = GetPedTextureVariation(PlayerPedId(), 3),
        pants                   = GetPedDrawableVariation(PlayerPedId(), 4),
        pantsTexture            = GetPedTextureVariation(PlayerPedId(), 4),
        shoes                   = GetPedDrawableVariation(PlayerPedId(), 6),
        shoesTexture            = GetPedTextureVariation(PlayerPedId(), 6),
        decals                  = GetPedDrawableVariation(PlayerPedId(), 10),
        decalsTexture           = GetPedTextureVariation(PlayerPedId(), 10),

        hatsAndHelmets          = GetPedPropIndex(PlayerPedId(), 0),
        hatsAndHelmetsTexture   = GetPedPropTextureIndex(PlayerPedId(), 0),
        glasses                 = GetPedPropIndex(PlayerPedId(), 1),
        glassesTexture          = GetPedPropTextureIndex(PlayerPedId(), 1),
        ear                     = GetPedPropIndex(PlayerPedId(), 2),
        earTexture              = GetPedPropTextureIndex(PlayerPedId(), 2),
        watches                 = GetPedPropIndex(PlayerPedId(), 6),
        watchesTexture          = GetPedPropTextureIndex(PlayerPedId(), 6),
        bracelets               = GetPedPropIndex(PlayerPedId(), 7),
        braceletsTexture        = GetPedPropTextureIndex(PlayerPedId(), 7),
    }

end

function ExitClothingStore()
    SendNUIMessage({
        type = 'UNMOUNT_CLOTHING_STORE'
    })
    SetNuiFocus(false, false)
    onClothingStore = false
    LocalPlayer.state:set('onClothingStore', 0, true)
	SetCamActive(cam, false)
	RenderScriptCams(false,  false,  0,  true,  true)
    DestroyCam(cam, true)

    FreezeEntityPosition(PlayerPedId(), false)
    ClearPedTasksImmediately(PlayerPedId())

    camCoords = {
        zoom = 0,
        height = 0,
        slide = 0,
        forwardVector = 0,
        rightVector = 0
    }    
end

function UpdateClothesData()
    SendNUIMessage({
        type = "CLOTHING_STORE_SET_DATA",
        name = "clothes",
        value = {
            mask                    = GetPedDrawableVariation(PlayerPedId(), 1),
            maskTexture             = GetPedTextureVariation(PlayerPedId(), 1),
            scarfAndChains          = GetPedDrawableVariation(PlayerPedId(), 7),
            scarfAndChainsTexture   = GetPedTextureVariation(PlayerPedId(), 7),
            jackets                 = GetPedDrawableVariation(PlayerPedId(), 11),
            jacketsTexture          = GetPedTextureVariation(PlayerPedId(), 11),
            shirt                   = GetPedDrawableVariation(PlayerPedId(), 8),
            shirtTexture            = GetPedTextureVariation(PlayerPedId(), 8),
            bodyArmor               = GetPedDrawableVariation(PlayerPedId(), 9),
            bodyArmorTexture        = GetPedTextureVariation(PlayerPedId(), 9),
            bagsAndParachute        = GetPedDrawableVariation(PlayerPedId(), 5),
            hands                   = GetPedDrawableVariation(PlayerPedId(), 3),
            pants                   = GetPedDrawableVariation(PlayerPedId(), 4),
            pantsTexture            = GetPedTextureVariation(PlayerPedId(), 4),
            shoes                   = GetPedDrawableVariation(PlayerPedId(), 6),
            shoesTexture            = GetPedTextureVariation(PlayerPedId(), 6),
            decals                  = GetPedDrawableVariation(PlayerPedId(), 10),
            decalsTexture           = GetPedTextureVariation(PlayerPedId(), 10),
        }
    })
end

function UpdateAccessoriesData()
    SendNUIMessage({
        type = "CLOTHING_STORE_SET_DATA",
        name = "accessories",
        value = {
            hatsAndHelmets          = GetPedPropIndex(PlayerPedId(), 0) + 1,
            hatsAndHelmetsTexture   = GetPedPropTextureIndex(PlayerPedId(), 0),
            glasses                 = GetPedPropIndex(PlayerPedId(), 1)  + 1,
            glassesTexture          = GetPedPropTextureIndex(PlayerPedId(), 1),
            ear                     = GetPedPropIndex(PlayerPedId(), 2)  + 1,
            earTexture              = GetPedPropTextureIndex(PlayerPedId(), 2),
            watches                 = GetPedPropIndex(PlayerPedId(), 6)  + 1,
            watchesTexture          = GetPedPropTextureIndex(PlayerPedId(), 6),
            bracelets               = GetPedPropIndex(PlayerPedId(), 7)  + 1,
            braceletsTexture        = GetPedPropTextureIndex(PlayerPedId(), 7),
        }
    })
end


function UpdateMaxDrawableId()
    SendNUIMessage({
        type = "CLOTHING_STORE_SET_DATA",
        name = "maxDrawableId",
        value = {
            mask = GetNumberOfPedDrawableVariations(PlayerPedId(), 1),
            maskTexture = GetNumberOfPedTextureVariations(PlayerPedId(), 1, GetPedDrawableVariation(PlayerPedId(), 1)),
            hands = GetNumberOfPedDrawableVariations(PlayerPedId(), 3),
            handsTexture = GetNumberOfPedTextureVariations(PlayerPedId(), 3, GetPedDrawableVariation(PlayerPedId(), 3)),
            pants = GetNumberOfPedDrawableVariations(PlayerPedId(), 4),
            pantsTexture = GetNumberOfPedTextureVariations(PlayerPedId(), 4, GetPedDrawableVariation(PlayerPedId(), 4)),
            bagsAndParachute = GetNumberOfPedDrawableVariations(PlayerPedId(), 5),
            bagsAndParachuteTexture = GetNumberOfPedTextureVariations(PlayerPedId(), 5, GetPedDrawableVariation(PlayerPedId(), 5)),
            shoes = GetNumberOfPedDrawableVariations(PlayerPedId(), 6),
            shoesTexture = GetNumberOfPedTextureVariations(PlayerPedId(), 6, GetPedDrawableVariation(PlayerPedId(), 6)),
            scarfAndChains = GetNumberOfPedDrawableVariations(PlayerPedId(), 7),
            scarfAndChainsTexture = GetNumberOfPedTextureVariations(PlayerPedId(), 7, GetPedDrawableVariation(PlayerPedId(), 7)),
            shirt = GetNumberOfPedDrawableVariations(PlayerPedId(), 8),
            shirtTexture = GetNumberOfPedTextureVariations(PlayerPedId(), 8, GetPedDrawableVariation(PlayerPedId(), 8)),
            bodyArmor = GetNumberOfPedDrawableVariations(PlayerPedId(), 9),
            bodyArmorTexture = GetNumberOfPedTextureVariations(PlayerPedId(), 9, GetPedDrawableVariation(PlayerPedId(), 9)),
            decals = GetNumberOfPedDrawableVariations(PlayerPedId(), 10),
            decalsTexture = GetNumberOfPedTextureVariations(PlayerPedId(), 10, GetPedDrawableVariation(PlayerPedId(), 10)),
            jackets = GetNumberOfPedDrawableVariations(PlayerPedId(), 11),
            jacketsTexture = GetNumberOfPedTextureVariations(PlayerPedId(), 11, GetPedDrawableVariation(PlayerPedId(), 11)),
            hatsAndHelmets = GetNumberOfPedPropDrawableVariations(PlayerPedId(), 0),
            glasses = GetNumberOfPedPropDrawableVariations(PlayerPedId(), 1),
            ear = GetNumberOfPedPropDrawableVariations(PlayerPedId(), 2),
            watches = GetNumberOfPedPropDrawableVariations(PlayerPedId(), 6),
            bracelets = GetNumberOfPedPropDrawableVariations(PlayerPedId(), 7),
        }
    })
end

function SetCameraInFront()
    local playerCoords = GetEntityCoords(PlayerPedId())
    heading = GetEntityHeading(PlayerPedId())+180
    cam = CreateCam('DEFAULT_SCRIPTED_CAMERA',  true)
    PointCamAtCoord(cam, playerCoords.x, playerCoords.y, playerCoords.z+0.6)
    camCoords.forwardVector, camCoords.rightVector, _, _ = GetEntityMatrix(PlayerPedId())
    UpdateCamera(PlayerPedId(), cam)
    RenderScriptCams(true, false, 2000, true, true)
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

-- RegisterNUICallback('clothing-store-changed', function(data, callback)
--     local playerPed = PlayerPedId() 
--     if data.name == 'rotation' then
--         SetEntityHeading(PlayerPedId(), heading + data.value)
--     elseif data.name == 'zoom'  then
--         camCoords.zoom = data.value/10
--         UpdateCamera(playerPed, cam)
--     elseif data.name == 'height' then
--         camCoords.height = data.value
--         UpdateCamera(playerPed, cam)
--     elseif data.name == 'slide' then
--         camCoords.slide = data.value
--         UpdateCamera(playerPed, cam)
--     else
--         return
--     end
--     callback('')
-- end)

local Clothes = {
    ['mask'] = 1,
    ['maskTexture'] = 1,
    ['hands'] = 3,
    ['pants'] = 4,
    ['pantsTexture'] = 4,
    ['bagsAndParachute'] = 5,
    ['bagsAndParachuteTexture'] = 5,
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

local Accessories = {
    ['hatsAndHelmets'] = 0,
    ['hatsAndHelmetsTexture'] = 0,
    ['glasses'] = 1,
    ['glassesTexture'] = 1,
    ['ear'] = 2,
    ['earTexture'] = 2,
    ['watches'] = 6,
    ['watchesTexture'] = 6,
    ['bracelets'] = 7,
    ['braceletsTexture'] = 7,
}

-- RegisterNUICallback('clothing-store-changed', function(data, callback)
--     local playerPed = PlayerPedId()
--     local playerId = GetPlayerServerId(PlayerId())

--     -- DEBUG áo khoác
--     if data.name == 'jackets' then
--         local reqDraw = tonumber(data.value) or 0
--         dbgComp(playerPed, 11, reqDraw, 0)
--     elseif data.name == 'jacketsTexture' then
--         local curDraw = GetPedDrawableVariation(playerPed, 11)
--         local reqTex  = tonumber(data.value) or 0
--         dbgComp(playerPed, 11, curDraw, reqTex)
--     end
--     -- END DEBUG 

--     local sex = GetPedSex()
--     for component, drawable in pairs(Config.Whitelist) do
--         if component == data.name then
--             if json.encode(drawable[sex]) ~= '[]' then
--                 for id, required in pairs(drawable[sex]) do
--                     if tonumber(id) == tonumber(data.value) then
--                         if required.Premium then

--                             Notify(12000, 'yellow', ('%s - #%s'):format(Config.Translation[component], data.value), 'Đây là trang phục thuộc quyền sử dụng của Premium Account.')

--                         end

--                     end
--                 end
--             end
--         end
--     end

--     if Clothes[data.name] then
--         if string.find(data.name, 'Texture') then
--             SetPedComponentVariation(playerPed, Clothes[data.name], GetPedDrawableVariation(playerPed, Clothes[data.name]), data.value, 0)
--         else
--             SetPedComponentVariation(playerPed, Clothes[data.name], data.value, 0, 0)
--             UpdateMaxDrawableId()
--         end
--     else
--         UpdateMaxDrawableId()
--         if Accessories[data.name] then
--             data.value = data.value - 1
--             if string.find(data.name, 'Texture') then
--                 name = string.sub(data.name, 1, string.find(data.name, 'Texture')-1)
--                 SetPedPropIndex(playerPed, Accessories[data.name], GetPedPropIndex(PlayerPedId(), Accessories[name]), data.value, true)
--             else
--                 print(data.value)
--                 if data.value < 0 then ClearPedProp(playerPed, Accessories[data.name])
--                 else SetPedPropIndex(playerPed, Accessories[data.name], data.value, 0, true)
--                 end
--             end
--         else
--             return
--         end
--         return
--     end
--     callback('')
-- end)

RegisterNUICallback('clothing-store-changed', function(data, callback)
    local ped = PlayerPedId()

    -- 1) Camera controls
    if data.name == 'rotation' then
        SetEntityHeading(ped, heading + data.value)
        callback(''); return
    elseif data.name == 'zoom' then
        camCoords.zoom = data.value/10
        UpdateCamera(ped, cam)
        callback(''); return
    elseif data.name == 'height' then
        camCoords.height = data.value
        UpdateCamera(ped, cam)
        callback(''); return
    elseif data.name == 'slide' then
        camCoords.slide = data.value
        UpdateCamera(ped, cam)
        callback(''); return
    end

    local Results = true
    local req = nil
    local sex = GetPedSex()

    for component, drawable in pairs(Config.Whitelist) do
        if component == data.name then
            local sub = drawable[sex]
            if sub and type(sub) == 'table' then
                for id, required in pairs(sub) do
                    if tonumber(id) == tonumber(data.value) then
                        Results = ComponentValid(required, component, id)
                    end
                end
            end
        end
    end

    -- if not Results then return end

    -- 2) Debug áo khoác
    if data.name == 'jackets' then
        local reqDraw = tonumber(data.value) or 0
        dbgComp(ped, 11, reqDraw, 0)
    elseif data.name == 'jacketsTexture' then
        local curDraw = GetPedDrawableVariation(ped, 11)
        local reqTex  = tonumber(data.value) or 0
        dbgComp(ped, 11, curDraw, reqTex)
    end

    -- 3) Clothes / Props
    if Clothes[data.name] then
        local comp = Clothes[data.name]
        if string.find(data.name, 'Texture') then
            local curDraw = GetPedDrawableVariation(ped, comp)
            setDrawableSafe(ped, comp, curDraw, tonumber(data.value) or 0)
        else
            setDrawableSafe(ped, comp, tonumber(data.value) or 0, 0)
            UpdateMaxDrawableId()
        end
        callback(''); return
    end

    if Accessories[data.name] then
        -- UI của bạn đang offset +1 khi gửi => trừ lại
        local slot = Accessories[data.name]
        local val  = (tonumber(data.value) or 0) - 1
        if string.find(data.name, 'Texture') then
            local base = string.sub(data.name, 1, string.find(data.name, 'Texture')-1)
            local cur  = GetPedPropIndex(ped, Accessories[base])
            SetPedPropIndex(ped, slot, cur, math.max(0, val), true)
        else
            dbgProp(ped, slot, val, 0)
            if val < 0 then ClearPedProp(ped, slot)
            else SetPedPropIndex(ped, slot, val, 0, true) end
        end
        UpdateMaxDrawableId()
        callback(''); return
    end

    callback('')
end)

function ComponentIsProp(component)
    local results = false
    if Config.Props[component] == 0
    or Config.Props[component] == 1
    or Config.Props[component] == 2
    or Config.Props[component] == 6
    or Config.Props[component] == 7 then
        results = true
    end
    return results
end

function ComponentValid(required, component, id)
    if required.Users then
        vCore.Util.dumpTable(required.Users)
    end

    local playerId = GetPlayerServerId(PlayerId())
    local result = false
    local name = LocalPlayer.state.playerName
    local group = LocalPlayer.state.factionTag
    local premium = LocalPlayer.state.Premium

    if required.Users and type(required.Users) == 'table' then
        local charName = false
        for _, v in pairs(required.Users) do
            if v == name then charName = true break end
        end
        if not charName then
            Notify(5000, 'yellow', ('Không thể thay %s'):format(Config.Translation[component]), ('Bộ phận %s (#%s) không khả dụng với bạn.'):format(Config.Translation[component], id))
            return false
        else
            if Config.Debug then  print('user not in whitelist') end

            return true
        end
    end

    if required.Group then
        if group == required.Group then
            if Config.Debug then  print('Group OK') end
            
            result = true
        else
            Notify(5000, 'yellow', ('Không thể thay %s'):format(Config.Translation[component]), ('Bộ phận %s (#%s) chỉ dành cho Faction %s sử dụng.'):format(Config.Translation[component], id, required.Group))
            return false
        end
    end

    if required.Premium then
        if premium then
            if Config.Debug then  print('Premium OK') end
            
            Notify(5000, 'yellow', ('Premium Account %s'):format(Config.Translation[component]), ('Bộ phận %s (#%s) chỉ dành cho Premium Account sử dụng.'):format(Config.Translation[component], id))
            result = true
        else
            Notify(5000, 'yellow', ('Không thể thay %s'):format(Config.Translation[component]), ('Bộ phận %s (#%s) chỉ dành cho Premium Account sử dụng.'):format(Config.Translation[component], id))
            return false
        end
    end

    if not required.Users and not required.Group and not required.Premium then
        result = true

        if Config.Debug then  print('No restriction') end
    end

    return result
end



RegisterNUICallback('clothing-store-finished', function(data, callback)
    local playerId = GetPlayerServerId(PlayerId())

    local alert = lib.alertDialog({
        header = 'Xác nhận mua trang phục',
        content = ('Bạn có muốn thay đổi trang phục trên người không?  \nChi phí: $%s/1 lần mua sắm.'):format(ClothesData.Buy),
        centered = true,
        cancel = true,
        labels = {
            confirm = 'Mua',
            cancel  = 'Hủy bỏ',
        }
    })

    if alert == 'confirm' then
        if exports.core_function:GetPlayerCash(playerId) < ClothesData.Buy then
            return v:Notify(playerId, 6000, 'error', 'Bạn không có đủ tiền!', ('Bạn cần có %s để tiến thành mua quần áo.'):format(ClothesData.Buy))
        end

        local Clothing = DefaultClothing
        local sex = GetPedSex()

        print('next(Config.Whitelist) == nil không?', next(Config.Whitelist) == nil)
        -- if next(Config.Whitelist) == nil then
        --     DefaultClothing = {
        --         mask                    = GetPedDrawableVariation(PlayerPedId(), 1),
        --         maskTexture             = GetPedTextureVariation(PlayerPedId(), 1),
        --         scarfAndChains          = GetPedDrawableVariation(PlayerPedId(), 7),
        --         scarfAndChainsTexture   = GetPedTextureVariation(PlayerPedId(), 7),
        --         jackets                 = GetPedDrawableVariation(PlayerPedId(), 11),
        --         jacketsTexture          = GetPedTextureVariation(PlayerPedId(), 11),
        --         shirt                   = GetPedDrawableVariation(PlayerPedId(), 8),
        --         shirtTexture            = GetPedTextureVariation(PlayerPedId(), 8),
        --         bodyArmor               = GetPedDrawableVariation(PlayerPedId(), 9),
        --         bodyArmorTexture        = GetPedTextureVariation(PlayerPedId(), 9),
        --         bagsAndParachute        = GetPedDrawableVariation(PlayerPedId(), 5),
        --         bagsAndParachuteTexture = GetPedTextureVariation(PlayerPedId(), 5),
        --         hands                   = GetPedDrawableVariation(PlayerPedId(), 3),
        --         handsTexture            = GetPedTextureVariation(PlayerPedId(), 3),
        --         pants                   = GetPedDrawableVariation(PlayerPedId(), 4),
        --         pantsTexture            = GetPedTextureVariation(PlayerPedId(), 4),
        --         shoes                   = GetPedDrawableVariation(PlayerPedId(), 6),
        --         shoesTexture            = GetPedTextureVariation(PlayerPedId(), 6),
        --         decals                  = GetPedDrawableVariation(PlayerPedId(), 10),
        --         decalsTexture           = GetPedTextureVariation(PlayerPedId(), 10),

        --         hatsAndHelmets          = GetPedPropIndex(PlayerPedId(), 0),
        --         hatsAndHelmetsTexture   = GetPedPropTextureIndex(PlayerPedId(), 0),
        --         glasses                 = GetPedPropIndex(PlayerPedId(), 1),
        --         glassesTexture          = GetPedPropTextureIndex(PlayerPedId(), 1),
        --         ear                     = GetPedPropIndex(PlayerPedId(), 2),
        --         earTexture              = GetPedPropTextureIndex(PlayerPedId(), 2),
        --         watches                 = GetPedPropIndex(PlayerPedId(), 6),
        --         watchesTexture          = GetPedPropTextureIndex(PlayerPedId(), 6),
        --         bracelets               = GetPedPropIndex(PlayerPedId(), 7),
        --         braceletsTexture        = GetPedPropTextureIndex(PlayerPedId(), 7),
        --     }
        -- else
            for component, drawable in pairs(Config.Whitelist) do
                if json.encode(drawable[sex]) ~= '[]' then
                    local Results = false
                    for id, required in pairs(drawable[sex]) do
                        if ComponentIsProp(component) then
                            if GetPedPropIndex(PlayerPedId(), Config.Props[component]) == id then
                                print('Checking prop component:', component, 'with id:', id)
                                Results = ComponentValid(required, component, id)

                                if Results then
                                    DefaultClothing[component] = GetPedPropIndex(PlayerPedId(), Config.Props[component])
                                else
                                    if required.Premium then
                                        if required.Group then
                                            v:Notify(12000, 'yellow', ('Không thể thay %s'):format(Config.Translation[component]), ('Bộ phận %s (#%s) chỉ dành cho Faction %s sử dụng.'):format(Config.Translation[component], id, required.Group))
                                        else
                                            v:Notify(12000, 'yellow', ('Không thể thay %s'):format(Config.Translation[component]), ('Bộ phận %s (#%s) chỉ dành cho Premium Account sử dụng.'):format(Config.Translation[component], id))
                                        end
                                    else
                                        if required.Users and type(required.Users) == 'object' then
                                            v:Notify(12000, 'yellow', ('Không thể thay %s'):format(Config.Translation[component]), ('Bộ phận %s (#%s) không khả dụng với bạn.'):format(Config.Translation[component], id))
                                        end
                                        if required.Group then
                                            v:Notify(12000, 'yellow', ('Không thể thay %s'):format(Config.Translation[component]), ('Bộ phận %s (#%s) chỉ dành cho Faction %s sử dụng.'):format(Config.Translation[component], id, required.Group))
                                        end
                                    end
                                    DefaultClothing[component] = 0
                                    break
                                end
                            else
                                if not Results then
                                    DefaultClothing[component] = GetPedPropIndex(PlayerPedId(), Config.Props[component])
                                end
                            end
                        end

                        if not ComponentIsProp(component) then
                            if GetPedDrawableVariation(PlayerPedId(), Config.Drawable[component]) == id then
                                print('Checking drawable component:', component, 'with id:', id)
                                Results = ComponentValid(required, component, id)

                                if Results then
                                    DefaultClothing[component] = GetPedDrawableVariation(PlayerPedId(), Config.Drawable[component])
                                else
                                    if required.Premium then
                                        if required.Group then
                                            v:Notify(12000, 'yellow', ('Không thể thay %s'):format(Config.Translation[component]), ('Bộ phận %s (#%s) chỉ dành cho Faction %s sử dụng.'):format(Config.Translation[component], id, required.Group))
                                        else
                                            v:Notify(12000, 'yellow', ('Không thể thay %s'):format(Config.Translation[component]), ('Bộ phận %s (#%s) chỉ dành cho Premium Account sử dụng.'):format(Config.Translation[component], id))
                                        end
                                    else
                                        if required.Users and type(required.Users) == 'object' then
                                            v:Notify(12000, 'yellow', ('Không thể thay %s'):format(Config.Translation[component]), ('Bộ phận %s (#%s) không khả dụng với bạn.'):format(Config.Translation[component], id))
                                        end
                                        if required.Group then
                                            v:Notify(12000, 'yellow', ('Không thể thay %s'):format(Config.Translation[component]), ('Bộ phận %s (#%s) chỉ dành cho Faction %s sử dụng.'):format(Config.Translation[component], id, required.Group))
                                        end
                                    end
                                    DefaultClothing[component] = 0
                                    break
                                end
                            else
                                if not Results then
                                    DefaultClothing[component] = GetPedDrawableVariation(PlayerPedId(), Config.Drawable[component])
                                end
                            end
                        end
                    end
                else
                    if ComponentIsProp(component) then
                        DefaultClothing[component] = GetPedPropIndex(PlayerPedId(), Config.Drawable[component])
                    else
                        DefaultClothing[component] = GetPedDrawableVariation(PlayerPedId(), Config.Drawable[component])
                    end
                end
            end
        -- end
        data = {
            mask                    = DefaultClothing['mask'],
            maskTexture             = GetPedTextureVariation(PlayerPedId(), 1),
            scarfAndChains          = DefaultClothing['scarfAndChains'],
            scarfAndChainsTexture   = GetPedTextureVariation(PlayerPedId(), 7),
            jackets                 = DefaultClothing['jackets'],
            jacketsTexture          = GetPedTextureVariation(PlayerPedId(), 11),
            shirt                   = DefaultClothing['shirt'],
            shirtTexture            = GetPedTextureVariation(PlayerPedId(), 8),
            bodyArmor               = DefaultClothing['bodyArmor'],
            bodyArmorTexture        = GetPedTextureVariation(PlayerPedId(), 9),
            bagsAndParachute        = DefaultClothing['bagsAndParachute'],
            bagsAndParachuteTexture = GetPedTextureVariation(PlayerPedId(), 5),
            hands                   = DefaultClothing['hands'],
            handsTexture            = GetPedTextureVariation(PlayerPedId(), 3),
            pants                   = DefaultClothing['pants'],
            pantsTexture            = GetPedTextureVariation(PlayerPedId(), 4),
            shoes                   = DefaultClothing['shoes'],
            shoesTexture            = GetPedTextureVariation(PlayerPedId(), 6),
            decals                  = DefaultClothing['decals'],
            decalsTexture           = GetPedTextureVariation(PlayerPedId(), 10),

            hatsAndHelmets          = DefaultClothing['hatsAndHelmets'],
            hatsAndHelmetsTexture   = GetPedPropTextureIndex(PlayerPedId(), 0),
            glasses                 = DefaultClothing['glasses'],
            glassesTexture          = GetPedPropTextureIndex(PlayerPedId(), 1),
            ear                     = DefaultClothing['ear'],
            earTexture              = GetPedPropTextureIndex(PlayerPedId(), 2),
            watches                 = DefaultClothing['watches'],
            watchesTexture          = GetPedPropTextureIndex(PlayerPedId(), 6),
            bracelets               = DefaultClothing['bracelets'],
            braceletsTexture        = GetPedPropTextureIndex(PlayerPedId(), 7),
        }

        local response = lib.callback.await('ClothingStore:server:UpdatePlayerClothes', source, data)

        if response then
            Wait(1000)
            FreezeEntityPosition(PlayerPedId(), true)
            FreezeEntityPosition(PlayerPedId(), false)
            ExitClothingStore()
            exports.core_function:FinePlayerCash(playerId, ClothesData.Buy)
            ExecuteCommand('reloadskin')
        end

    else
        TriggerEvent('v-appearance:client:LoadPlayerSkinFromServerId', playerId)
        for _, v in pairs(GetGamePool("CObject")) do
            if IsEntityAttachedToEntity(PlayerPedId(), v) then
                SetEntityAsMissionEntity(v, true, true)
                DeleteObject(v)
                DeleteEntity(v)
            end
        end
        FreezeEntityPosition(PlayerPedId(), true)
        Wait(2000)
        FreezeEntityPosition(PlayerPedId(), false)
        ExitClothingStore()
    end

    camCoords = {
        zoom = 0,
        height = 0,
        slide = 0,
        forwardVector = 0,
        rightVector = 0
    }
    callback('')
end)
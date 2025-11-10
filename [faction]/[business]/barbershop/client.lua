local v = exports.core_function

local cam
local camCoords = {
    zoom = 0,
    height = 0,
    slide = 0,
    forwardVector = 0,
    rightVector = 0
}

local heading

local onBarbershop = false

local BarberData = {
    Buy = 50,
}

Citizen.CreateThread(function()
    GarbageBlip = AddBlipForCoord(vector3(-662.182, -885.542, 24.649))
    SetBlipSprite(GarbageBlip, 355)
    SetBlipDisplay(GarbageBlip, 4)
    SetBlipScale(GarbageBlip, 0.8)
    SetBlipColour(GarbageBlip, 0)
    SetBlipAsShortRange(GarbageBlip, true)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString("Dimsum A Cau")
    EndTextCommandSetBlipName(GarbageBlip)


    GarbageBlip = AddBlipForCoord(vector3(148.53, -1054.52, 22.96))
    SetBlipSprite(GarbageBlip, 293)
    SetBlipDisplay(GarbageBlip, 4)
    SetBlipScale(GarbageBlip, 0.8)
    SetBlipColour(GarbageBlip, 0)
    SetBlipAsShortRange(GarbageBlip, true)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString("SOUTHSIDE BAKERY")
    EndTextCommandSetBlipName(GarbageBlip)


    -- GarbageBlip = AddBlipForCoord(vector3(-212.21, -318.26, 29.51))
    -- SetBlipSprite(GarbageBlip, 121)
    -- SetBlipDisplay(GarbageBlip, 27)
    -- SetBlipScale(GarbageBlip, 0.8)
    -- SetBlipColour(GarbageBlip, 0)
    -- SetBlipAsShortRange(GarbageBlip, true)
    -- BeginTextCommandSetBlipName("STRING")
    -- AddTextComponentString("MOREO CLUB")
    -- EndTextCommandSetBlipName(GarbageBlip)
    
    

    -- GarbageBlip4 = AddBlipForCoord(vector3(-705.130, 268.773, 83.107))
    -- SetBlipSprite(GarbageBlip4, 375)
    -- SetBlipDisplay(GarbageBlip4, 4)
    -- SetBlipScale(GarbageBlip4, 0.8)
    -- SetBlipColour(GarbageBlip4, 0)
    -- SetBlipAsShortRange(GarbageBlip4, true)
    -- BeginTextCommandSetBlipName("STRING")
    -- AddTextComponentString("V:Realestate")
    -- EndTextCommandSetBlipName(GarbageBlip4)


    -- GarbageBlip2 = AddBlipForCoord(vector3(144.741, -3031.105, 7.720))
    -- SetBlipSprite(GarbageBlip2, 488)
    -- SetBlipDisplay(GarbageBlip2, 4)
    -- SetBlipScale(GarbageBlip2, 0.8)
    -- SetBlipColour(GarbageBlip2, 0)
    -- SetBlipAsShortRange(GarbageBlip2, true)
    -- BeginTextCommandSetBlipName("STRING")
    -- AddTextComponentString("Tunershop")
    -- EndTextCommandSetBlipName(GarbageBlip2)


    GarbageBlip3 = AddBlipForCoord(vector3(-556.899, -598.571, 30.447))
    SetBlipSprite(GarbageBlip3, 326)
    SetBlipDisplay(GarbageBlip3, 4)
    SetBlipScale(GarbageBlip3, 1.0)
    SetBlipColour(GarbageBlip3, 9)
    SetBlipAsShortRange(GarbageBlip3, true)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString("~b~Driftwood Dealership")
    EndTextCommandSetBlipName(GarbageBlip3)

    -- GarbageBlip4 = AddBlipForCoord(vector3(1223.727, -418.603, 68.564))
    -- SetBlipSprite(GarbageBlip4, 463)
    -- SetBlipDisplay(GarbageBlip4, 4)
    -- SetBlipScale(GarbageBlip4, 1.0)
    -- SetBlipColour(GarbageBlip4, 0)
    -- SetBlipAsShortRange(GarbageBlip4, true)
    -- BeginTextCommandSetBlipName("STRING")
    -- AddTextComponentString("Chernyy Medved Pub")
    -- EndTextCommandSetBlipName(GarbageBlip4)

    -- GarbageBlip4 = AddBlipForCoord(vector3(926.47, -1560.25, 30.74))
    -- SetBlipSprite(GarbageBlip4, 566)
    -- SetBlipDisplay(GarbageBlip4, 4)
    -- SetBlipScale(GarbageBlip4, 0.8)
    -- SetBlipColour(GarbageBlip4, 5)
    -- SetBlipAsShortRange(GarbageBlip4, true)
    -- BeginTextCommandSetBlipName("STRING")
    -- AddTextComponentString("~y~Builder Job")
    -- EndTextCommandSetBlipName(GarbageBlip4)


    -- GarbageBlip2 = AddBlipForCoord(vector3(926.146, -1560.034, 30.744))
    -- SetBlipSprite(GarbageBlip2, 566)
    -- SetBlipDisplay(GarbageBlip2, 4)
    -- SetBlipScale(GarbageBlip2, 0.8)
    -- SetBlipColour(GarbageBlip2, 0)
    -- SetBlipAsShortRange(GarbageBlip2, true)
    -- BeginTextCommandSetBlipName("STRING")
    -- AddTextComponentString("~b~Builder")
    -- EndTextCommandSetBlipName(GarbageBlip2)

end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 100
        if onBarbershop then
            local playerPed = PlayerPedId()
            TaskStandStill(playerPed, 1000)
            SetPedCanHeadIk(playerPed, false)
            if not cam then SetCameraInFront() end
            Sleep = 0
        end
        Citizen.Wait(Sleep)
    end
end)

RegisterNetEvent('Business:client:OpenBarbershop', OpenBarbershop)

function OpenBarbershop()    
    onBarbershop = true
    SendNUIMessage({
        type = 'MOUNT_BARBERSHOP'
    })
    UpdateAppearanceData()
    SetNuiFocus(true, true)
    LocalPlayer.state:set('onBarbershop', 1, true)
    SetCameraInFront()
    local AnimDict = 'missfam5_yoga'
    RequestAnimDict(AnimDict)
    while not HasAnimDictLoaded(AnimDict) do Citizen.Wait(0) end
    TaskPlayAnim(PlayerPedId(), AnimDict, "a2_pose", 8.0, 8.0, -1, 50, 0, false, false, false)
    Wait(500)
end

function ExitBarbershop()
    SendNUIMessage({
        type = 'UNMOUNT_BARBERSHOP'
    })
    SetNuiFocus(false, false)
    onBarbershop = false
    LocalPlayer.state:set('onBarbershop', 0, true)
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

local hairFade = -1

function UpdateAppearanceData()
    local playerPed = PlayerPedId()
    local headOverlay = GetPedHeadOverlay()
    headOverlay = GetPedHeadOverlay()


    ESX.TriggerServerCallback('BarberShop:server:GetPlayerHairFade', function(cb)
        local hair_fade = cb
        SendNUIMessage({
            type = "BARBERSHOP_SET_DATA",
            name = "appearance",
            value = {
                hair                    = GetPedDrawableVariation(playerPed, 2),
                hairColour              = GetPedHairColor(playerPed),
                hairHighlight           = GetPedHairHighlightColor(playerPed),
                hairFade                = hair_fade,
                blemishes               = headOverlay['blemishes'].index,
                blemishesOpacity        = headOverlay['blemishes'].opacity,
                facialHair              = headOverlay['facialHair'].index,
                facialHairOpacity       = tonumber(headOverlay['facialHair'].opacity),
                facialHairColour        = headOverlay['facialHair'].color,
                eyeBrows                = headOverlay['eyeBrows'].index,
                eyeBrowsOpacity         = headOverlay['eyeBrows'].opacity,
                eyeBrowsColour          = headOverlay['eyeBrows'].color,
                ageing                  = headOverlay['ageing'].index,
                ageingOpacity           = headOverlay['ageing'].opacity,
                makeup                  = headOverlay['makeup'].index,
                makeupOpacity           = headOverlay['makeup'].opacity,
                makeupColour            = headOverlay['makeup'].color,
                blush                   = headOverlay['blush'].index,
                blushOpacity            = headOverlay['blush'].opacity,
                blushColour             = headOverlay['blush'].color,
                complexion              = headOverlay['complexion'].index,
                complexionOpacity       = headOverlay['complexion'].opacity,
                lipstick                = headOverlay['lipstick'].index,
                lipstickOpacity         = headOverlay['lipstick'].opacity,
                lipstickColour          = headOverlay['lipstick'].color,
                sunDamage               = headOverlay['sunDamage'].index,
                sunDamageOpacity        = headOverlay['sunDamage'].opacity,
                freckles                = headOverlay['freckles'].index,
                frecklesOpacity         = headOverlay['freckles'].opacity,
                chestHair               = headOverlay['chestHair'].index,
                chestHairOpacity        = headOverlay['chestHair'].opacity,
                chestHairColour         = headOverlay['chestHair'].color,
                bodyBlemishes           = headOverlay['bodyBlemishes'].index,
                bodyBlemishesOpacity    = headOverlay['bodyBlemishes'].opacity,
            }
        })
    end, GetPlayerServerId(PlayerId()))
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

RegisterNUICallback('barbershop-changed', function(data, callback)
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

local overlayId = {
    ['blemishes'] = 0,
    ['blemishesOpacity'] = 0,
    ['facialHair'] = 1,
    ['facialHairOpacity'] = 1,
    ['facialHairColour'] = 1,
    ['eyeBrows'] = 2,
    ['eyeBrowsOpacity'] = 2,
    ['eyeBrowsColour'] = 2,
    ['ageing'] = 3,
    ['ageingOpacity'] = 3,
    ['makeup'] = 4,
    ['makeupOpacity'] = 4,
    ['makeupColour'] = 4,
    ['blush'] = 5,
    ['blushOpacity'] = 5,
    ['blushColour'] = 5,
    ['complexion'] = 6,
    ['complexionOpacity'] = 6,
    ['sunDamage'] = 7,
    ['sunDamageOpacity'] = 7,
    ['lipstick'] = 8,
    ['lipstickOpacity'] = 8,
    ['lipstickColour'] = 8,
    ['freckles'] = 9,
    ['frecklesOpacity'] = 9,
    ['chestHair'] = 10,
    ['chestHairOpacity'] = 10,
    ['chestHairColour'] = 10,
    ['addBodyBlemishes'] = 12,
    ['addBodyBlemishesOpacity'] = 12,
    ['bodyBlemishes'] = 11,
    ['bodyBlemishesOpacity'] = 11,
}

local headOverlayID = {
    ['blemishes'] = 0,
    ['facialHair'] = 1,
    ['eyeBrows'] = 2,
    ['ageing'] = 3,
    ['makeup'] = 4,
    ['blush'] = 5,
    ['complexion'] = 6,
    ['sunDamage'] = 7,
    ['lipstick'] = 8,
    ['freckles'] = 9,
    ['chestHair'] = 10,
    ['bodyBlemishes'] = 11,
}

local fade = {
    male = {
        [0] = { `mpbeach_overlays`, `FM_Hair_Fuzz` },
        [1] = { `multiplayer_overlays`, `NG_M_Hair_001` },
        [2] = { `multiplayer_overlays`, `NG_M_Hair_002` },
        [3] = { `multiplayer_overlays`, `NG_M_Hair_003` },
        [4] = { `multiplayer_overlays`, `NG_M_Hair_004` },
        [5] = { `multiplayer_overlays`, `NG_M_Hair_005` },
        [6] = { `multiplayer_overlays`, `NG_M_Hair_006` },
        [7] = { `multiplayer_overlays`, `NG_M_Hair_007` },
        [8] = { `multiplayer_overlays`, `NG_M_Hair_008` },
        [9] = { `multiplayer_overlays`, `NG_M_Hair_009` },
        [10] = { `multiplayer_overlays`, `NG_M_Hair_013` },
        [11] = { `multiplayer_overlays`, `NG_M_Hair_002` },
        [12] = { `multiplayer_overlays`, `NG_M_Hair_011` },
        [13] = { `multiplayer_overlays`, `NG_M_Hair_012` },
        [14] = { `multiplayer_overlays`, `NG_M_Hair_014` },
        [15] = { `multiplayer_overlays`, `NG_M_Hair_015` },
        [16] = { `multiplayer_overlays`, `NGBea_M_Hair_000` },
        [17] = { `multiplayer_overlays`, `NGBea_M_Hair_001` },
        [18] = { `multiplayer_overlays`, `NGBus_M_Hair_000` },
        [19] = { `multiplayer_overlays`, `NGBus_M_Hair_001` },
        [20] = { `multiplayer_overlays`, `NGHip_M_Hair_000` },
        [21] = { `multiplayer_overlays`, `NGHip_M_Hair_001` },
        [22] = { `multiplayer_overlays`, `NGInd_M_Hair_000` },
        [24] = { `mplowrider_overlays`, `LR_M_Hair_000` },
        [25] = { `mplowrider_overlays`, `LR_M_Hair_001` },
        [26] = { `mplowrider_overlays`, `LR_M_Hair_002` },
        [27] = { `mplowrider_overlays`, `LR_M_Hair_003` },
        [28] = { `mplowrider2_overlays`, `LR_M_Hair_004` },
        [29] = { `mplowrider2_overlays`, `LR_M_Hair_005` },
        [30] = { `mplowrider2_overlays`, `LR_M_Hair_006` },
        [31] = { `mpbiker_overlays`, `MP_Biker_Hair_000_M` },
        [32] = { `mpbiker_overlays`, `MP_Biker_Hair_001_M` },
        [33] = { `mpbiker_overlays`, `MP_Biker_Hair_002_M` },
        [34] = { `mpbiker_overlays`, `MP_Biker_Hair_003_M` },
        [35] = { `mpbiker_overlays`, `MP_Biker_Hair_004_M` },
        [36] = { `mpbiker_overlays`, `MP_Biker_Hair_005_M` },
        [37] = { `multiplayer_overlays`, `NG_M_Hair_001` },
        [38] = { `multiplayer_overlays`, `NG_M_Hair_002` },
        [39] = { `multiplayer_overlays`, `NG_M_Hair_003` },
        [40] = { `multiplayer_overlays`, `NG_M_Hair_004` },
        [41] = { `multiplayer_overlays`, `NG_M_Hair_005` },
        [42] = { `multiplayer_overlays`, `NG_M_Hair_006` },
        [43] = { `multiplayer_overlays`, `NG_M_Hair_007` },
        [44] = { `multiplayer_overlays`, `NG_M_Hair_008` },
        [45] = { `multiplayer_overlays`, `NG_M_Hair_009` },
        [46] = { `multiplayer_overlays`, `NG_M_Hair_013` },
        [47] = { `multiplayer_overlays`, `NG_M_Hair_002` },
        [48] = { `multiplayer_overlays`, `NG_M_Hair_011` },
        [49] = { `multiplayer_overlays`, `NG_M_Hair_012` },
        [50] = { `multiplayer_overlays`, `NG_M_Hair_014` },
        [51] = { `multiplayer_overlays`, `NG_M_Hair_015` },
        [52] = { `multiplayer_overlays`, `NGBea_M_Hair_000` },
        [53] = { `multiplayer_overlays`, `NGBea_M_Hair_001` },
        [54] = { `multiplayer_overlays`, `NGBus_M_Hair_000` },
        [55] = { `multiplayer_overlays`, `NGBus_M_Hair_001` },
        [56] = { `multiplayer_overlays`, `NGHip_M_Hair_000` },
        [57] = { `multiplayer_overlays`, `NGHip_M_Hair_001` },
        [58] = { `multiplayer_overlays`, `NGInd_M_Hair_000` },
        [59] = { `mplowrider_overlays`, `LR_M_Hair_000` },
        [60] = { `mplowrider_overlays`, `LR_M_Hair_001` },
        [61] = { `mplowrider_overlays`, `LR_M_Hair_002` },
        [62] = { `mplowrider_overlays`, `LR_M_Hair_003` },
        [63] = { `mplowrider2_overlays`, `LR_M_Hair_004` },
        [64] = { `mplowrider2_overlays`, `LR_M_Hair_005` },
        [65] = { `mplowrider2_overlays`, `LR_M_Hair_006` },
        [66] = { `mpbiker_overlays`, `MP_Biker_Hair_000_M` },
        [67] = { `mpbiker_overlays`, `MP_Biker_Hair_001_M` },
        [68] = { `mpbiker_overlays`, `MP_Biker_Hair_002_M` },
        [69] = { `mpbiker_overlays`, `MP_Biker_Hair_003_M` },
        [70] = { `mpbiker_overlays`, `MP_Biker_Hair_004_M` },
        [71] = { `mpbiker_overlays`, `MP_Biker_Hair_005_M` },
        [72] = { `mpgunrunning_overlays`, `MP_Gunrunning_Hair_M_000_M` },
        [73] = { `mpgunrunning_overlays`, `MP_Gunrunning_Hair_M_001_M` },
        [74] = { `mpVinewood_overlays`, `MP_Vinewood_Hair_M_000_M` },
        [75] = { `mptuner_overlays`, `MP_Tuner_Hair_001_M` },
        [76] = { `mpsecurity_overlays`, `MP_Security_Hair_001_M` },
    },

    female = {
        [0] = { `mpbeach_overlays`, `FM_Hair_Fuzz` },
        [1] = { `multiplayer_overlays`, `NG_F_Hair_001` },
        [2] = { `multiplayer_overlays`, `NG_F_Hair_002` },
        [3] = { `multiplayer_overlays`, `NG_F_Hair_003` },
        [4] = { `multiplayer_overlays`, `NG_F_Hair_004` },
        [5] = { `multiplayer_overlays`, `NG_F_Hair_005` },
        [6] = { `multiplayer_overlays`, `NG_F_Hair_006` },
        [7] = { `multiplayer_overlays`, `NG_F_Hair_007` },
        [8] = { `multiplayer_overlays`, `NG_F_Hair_008` },
        [9] = { `multiplayer_overlays`, `NG_F_Hair_009` },
        [10] = { `multiplayer_overlays`, `NG_F_Hair_010` },
        [11] = { `multiplayer_overlays`, `NG_F_Hair_011` },
        [12] = { `multiplayer_overlays`, `NG_F_Hair_012` },
        [13] = { `multiplayer_overlays`, `NG_F_Hair_013` },
        [14] = { `multiplayer_overlays`, `NG_M_Hair_014` },
        [15] = { `multiplayer_overlays`, `NG_M_Hair_015` },
        [16] = { `multiplayer_overlays`, `NGBea_F_Hair_000` },
        [17] = { `multiplayer_overlays`, `NGBea_F_Hair_001` },
        [18] = { `multiplayer_overlays`, `NG_F_Hair_007` },
        [19] = { `multiplayer_overlays`, `NGBus_F_Hair_000` },
        [20] = { `multiplayer_overlays`, `NGBus_F_Hair_001` },
        [21] = { `multiplayer_overlays`, `NGBea_F_Hair_001` },
        [22] = { `multiplayer_overlays`, `NGHip_F_Hair_000` },
        [23] = { `multiplayer_overlays`, `NGInd_F_Hair_000` },
        [25] = { `mplowrider_overlays`, `LR_F_Hair_000` },
        [26] = { `mplowrider_overlays`, `LR_F_Hair_001` },
        [27] = { `mplowrider_overlays`, `LR_F_Hair_002` },
        [28] = { `mplowrider2_overlays`, `LR_F_Hair_003` },
        [29] = { `mplowrider2_overlays`, `LR_F_Hair_003` },
        [30] = { `mplowrider2_overlays`, `LR_F_Hair_004` },
        [31] = { `mplowrider2_overlays`, `LR_F_Hair_006` },
        [32] = { `mpbiker_overlays`, `MP_Biker_Hair_000_F` },
        [33] = { `mpbiker_overlays`, `MP_Biker_Hair_001_F` },
        [34] = { `mpbiker_overlays`, `MP_Biker_Hair_002_F` },
        [35] = { `mpbiker_overlays`, `MP_Biker_Hair_003_F` },
        [36] = { `multiplayer_overlays`, `NG_F_Hair_003` },
        [37] = { `mpbiker_overlays`, `MP_Biker_Hair_006_F` },
        [38] = { `mpbiker_overlays`, `MP_Biker_Hair_004_F` },
        [39] = { `multiplayer_overlays`, `NG_F_Hair_001` },
        [40] = { `multiplayer_overlays`, `NG_F_Hair_002` },
        [41] = { `multiplayer_overlays`, `NG_F_Hair_003` },
        [42] = { `multiplayer_overlays`, `NG_F_Hair_004` },
        [43] = { `multiplayer_overlays`, `NG_F_Hair_005` },
        [44] = { `multiplayer_overlays`, `NG_F_Hair_006` },
        [45] = { `multiplayer_overlays`, `NG_F_Hair_007` },
        [46] = { `multiplayer_overlays`, `NG_F_Hair_008` },
        [47] = { `multiplayer_overlays`, `NG_F_Hair_009` },
        [48] = { `multiplayer_overlays`, `NG_F_Hair_010` },
        [49] = { `multiplayer_overlays`, `NG_F_Hair_011` },
        [50] = { `multiplayer_overlays`, `NG_F_Hair_012` },
        [51] = { `multiplayer_overlays`, `NG_F_Hair_013` },
        [52] = { `multiplayer_overlays`, `NG_M_Hair_014` },
        [53] = { `multiplayer_overlays`, `NG_M_Hair_015` },
        [54] = { `multiplayer_overlays`, `NGBea_F_Hair_000` },
        [55] = { `multiplayer_overlays`, `NGBea_F_Hair_001` },
        [56] = { `multiplayer_overlays`, `NG_F_Hair_007` },
        [57] = { `multiplayer_overlays`, `NGBus_F_Hair_000` },
        [58] = { `multiplayer_overlays`, `NGBus_F_Hair_001` },
        [59] = { `multiplayer_overlays`, `NGBea_F_Hair_001` },
        [60] = { `multiplayer_overlays`, `NGHip_F_Hair_000` },
        [61] = { `multiplayer_overlays`, `NGInd_F_Hair_000` },
        [62] = { `mplowrider_overlays`, `LR_F_Hair_000` },
        [63] = { `mplowrider_overlays`, `LR_F_Hair_001` },
        [64] = { `mplowrider_overlays`, `LR_F_Hair_002` },
        [65] = { `mplowrider2_overlays`, `LR_F_Hair_003` },
        [66] = { `mplowrider2_overlays`, `LR_F_Hair_003` },
        [67] = { `mplowrider2_overlays`, `LR_F_Hair_004` },
        [68] = { `mplowrider2_overlays`, `LR_F_Hair_006` },
        [69] = { `mpbiker_overlays`, `MP_Biker_Hair_000_F` },
        [70] = { `mpbiker_overlays`, `MP_Biker_Hair_001_F` },
        [71] = { `mpbiker_overlays`, `MP_Biker_Hair_002_F` },
        [72] = { `mpbiker_overlays`, `MP_Biker_Hair_003_F` },
        [73] = { `multiplayer_overlays`, `NG_F_Hair_003` },
        [74] = { `mpbiker_overlays`, `MP_Biker_Hair_006_F` },
        [75] = { `mpbiker_overlays`, `MP_Biker_Hair_004_F` },
        [76] = { `mpgunrunning_overlays`, `MP_Gunrunning_Hair_F_000_F` },
        [77] = { `mpgunrunning_overlays`, `MP_Gunrunning_Hair_F_001_F` },
        [78] = { `mpVinewood_overlays`, `MP_Vinewood_Hair_F_000_F` },
        [79] = { `mptuner_overlays`, `MP_Tuner_Hair_000_F` },
        [80] = { `mpsecurity_overlays`, `MP_Security_Hair_000_F` },
    },
}

function GetPedHeadOverlay()
    local headOverlays = {}
    for i, v in pairs(headOverlayID) do
        local success, overlayValue, colourType, firstColour, secondColour, overlayOpacity = GetPedHeadOverlayData(PlayerPedId(), tonumber(v))
        opacity = ('%.1f'):format(overlayOpacity)
        if overlayValue ~= 255 then overlayValue = overlayValue + 1
        else overlayValue = 0 end
        headOverlays[i] = {index = overlayValue, color = firstColour, opacity = tonumber(opacity*10)}
    end
    return headOverlays
end

RegisterNUICallback('barbershop-changed', function(data, callback)
    local playerPed = PlayerPedId()
    if data.name == 'hair' then
        SetPedComponentVariation(playerPed, 2, data.value, 0, 0)
        SetPedHairTint(playerPed, GetPedHairColor(playerPed) or 0, GetPedHairHighlightColor(playerPed) or 0)
    elseif data.name == 'hairFade' then
       
        local sex = 'male'
        if GetEntityModel(PlayerPedId()) == 'mp_f_freemode_01' then sex = 'female' end

        print(data.value)
        if hairFade == -1 then
            local hairDecoration = fade[sex][GetPlayerHairFade()]
            if(hairDecoration) then
                ClearPedDecorations(playerPed)
                AddPedDecorationFromHashes(playerPed, hairDecoration[1], hairDecoration[2])
            end
            hairFade = 0
            return
        end

        local hairDecoration = fade[sex][data.value]
        hairFade = data.value
        if(hairDecoration) then
            ClearPedDecorations(playerPed)
            TriggerEvent('TattooShop:client:ReloadTattoo')
            AddPedDecorationFromHashes(playerPed, hairDecoration[1], hairDecoration[2])
        end

    elseif data.name == 'hairColour'    then
        return SetPedHairTint(playerPed, data.value, GetPedHairHighlightColor(playerPed))
    elseif data.name == 'hairHighlight' then
        return SetPedHairTint(playerPed, GetPedHairColor(playerPed), data.value)
    end

    if overlayId[data.name] then
        if string.find(data.name, 'Colour') then
            local success, overlayValue, colourType, firstColour, secondColour, overlayOpacity = GetPedHeadOverlayData(PlayerPedId(), overlayId[data.name])
            SetPedHeadOverlayColor(playerPed, overlayId[data.name], colourType or 0, data.value, data.value)
            SetPedHeadOverlay(playerPed, overlayId[data.name], overlayValue, overlayOpacity);

        else
            local success, overlayValue, colourType, firstColour, secondColour, overlayOpacity = GetPedHeadOverlayData(PlayerPedId(), overlayId[data.name])
            local findText = string.find(data.name, 'Opacity')
            if findText then
                local name = findText and string.sub(data.name, 0, findText-1) or data.name
                overlayOpacity = findText and data.value/10 or data.value == 0 and 255 or data.value - 1
                if overlayOpacity then
                    SetPedHeadOverlay(playerPed, overlayId[name], overlayValue, overlayOpacity)  
                end
            else
                overlayValue = findText and data.value/10 or data.value == 0 and 255 or data.value - 1
                SetPedHeadOverlay(playerPed, overlayId[data.name], overlayValue, overlayOpacity)
            end
        end
    else
        return
    end
    callback('')
end)

RegisterNUICallback('barbershop-finished', function(data, callback)

    local alert = lib.alertDialog({
        header = 'Xác nhận dịch vụ Barber',
        content = ('Bạn có muốn thay đổi các chi tiết trên khuôn mặt?  \nChi phí: $%s/1 lần.'):format(BarberData.Buy),
        centered = true,
        cancel = true,
        labels = {
            confirm = 'Mua',
            cancel  = 'Hủy bỏ',
        }
    })
    if alert == 'confirm' then
        local playerPed = PlayerPedId()

        local sex = 'mp_m_freemode_01'
        if GetEntityModel(PlayerPedId()) == 'mp_f_freemode_01' then sex = 'mp_f_freemode_01' end
    
        local headOverlays = {}
        for i, v in pairs(headOverlayID) do
            local success, overlayValue, colourType, firstColour, secondColour, overlayOpacity = GetPedHeadOverlayData(PlayerPedId(), tonumber(v))
            opacity = ('%.1f'):format(overlayOpacity)
            headOverlays[i] = {index = overlayValue, color = firstColour, opacity = tonumber(opacity)}
        end
    
        local data = {
            model = sex,
            hair = {
                style = GetPedDrawableVariation(playerPed, 2),
                texture = 0,
                fade = hairFade or 0,
                color = GetPedHairColor(playerPed),
                highlight = GetPedHairHighlightColor(playerPed)
            },
            eyeColor = GetPedEyeColor(playerPed),
            headOverlays = {
                sunDamage       = {
                    style = headOverlays['sunDamage'].index,  opacity = headOverlays['sunDamage'].opacity,  color = headOverlays['sunDamage'].color, secondColor = headOverlays['sunDamage'].color},
                blush           = {
                    style = headOverlays['blush'].index,  opacity = headOverlays['blush'].opacity,  color = headOverlays['blush'].color, secondColor = headOverlays['blush'].color},
                eyebrows        = {
                    style = headOverlays['eyeBrows'].index,  opacity = headOverlays['eyeBrows'].opacity,  color = headOverlays['eyeBrows'].color, secondColor = headOverlays['eyeBrows'].color},
                moleAndFreckles = {
                    style = headOverlays['freckles'].index,  opacity = headOverlays['freckles'].opacity,  color = headOverlays['freckles'].color, secondColor = headOverlays['freckles'].color},
                beard           = {
                    style = headOverlays['facialHair'].index,  opacity = headOverlays['facialHair'].opacity,  color = headOverlays['facialHair'].color, secondColor = headOverlays['facialHair'].color},
                ageing          = {
                    style = headOverlays['ageing'].index,  opacity = headOverlays['ageing'].opacity,  color = headOverlays['ageing'].color, secondColor = headOverlays['ageing'].color},
                blemishes       = {
                    style = headOverlays['blemishes'].index,  opacity = headOverlays['blemishes'].opacity,  color = headOverlays['blemishes'].color, secondColor = headOverlays['blemishes'].color},
                bodyBlemishes   = {
                    style = headOverlays['bodyBlemishes'].index,  opacity = headOverlays['bodyBlemishes'].opacity,  color = headOverlays['bodyBlemishes'].color, secondColor = headOverlays['bodyBlemishes'].color},
                complexion      = {
                    style = headOverlays['complexion'].index,  opacity = headOverlays['complexion'].opacity,  color = headOverlays['complexion'].color, secondColor = headOverlays['complexion'].color},
                lipstick        = {
                    style = headOverlays['lipstick'].index,  opacity = headOverlays['lipstick'].opacity,  color = headOverlays['lipstick'].color, secondColor = headOverlays['lipstick'].color},
                makeUp          = { 
                    style = headOverlays['makeup'].index,  opacity = headOverlays['makeup'].opacity,  color = headOverlays['makeup'].color, secondColor = headOverlays['makeup'].color},
                chestHair       = { 
                    style = headOverlays['chestHair'].index,  opacity = headOverlays['chestHair'].opacity,  color = headOverlays['chestHair'].color, secondColor = headOverlays['chestHair'].color},
            },
        }
        ESX.TriggerServerCallback('BarberShop:server:UpdatePlayerApperance', function(cb)
            if cb then
                FreezeEntityPosition(PlayerPedId(), true)
                Wait(2000)
                FreezeEntityPosition(PlayerPedId(), false)
                ExitBarbershop()
            end
        end, data)
        exports.core_function:FinePlayerCash(playerId, BarberData.Buy)
    else
        TriggerEvent('v-appearance:client:LoadPlayerSkinFromServerId', GetPlayerServerId(PlayerId()))
        FreezeEntityPosition(PlayerPedId(), true)
        Wait(2000)
        FreezeEntityPosition(PlayerPedId(), false)
        ExitBarbershop()
    end

    callback('')
end)

function GetPlayerHairFade()
    ESX.TriggerServerCallback('BarberShop:server:GetPlayerHairFade', function(cb)
        return cb
    end, GetPlayerServerId(PlayerId()))
end

RegisterNetEvent('BarberShop:client:UpdateHairFade', function(id)
    Wait(5000)
    if id ~= -1 then
        local sex = 'male'
        if GetEntityModel(PlayerPedId()) == 'mp_f_freemode_01' then sex = 'female' end

        local hairDecoration = fade[sex][id]
        if(hairDecoration) then
            AddPedDecorationFromHashes(PlayerPedId(), hairDecoration[1], hairDecoration[2])
        end
    end
end)
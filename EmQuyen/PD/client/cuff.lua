local isCuffed = false
local cuffObject = nil
local isGettingCuffed = false

local function LoadAnim(dict)
    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do Wait(10) end
end

local function PlayAnim(dict, anim, duration, flag)
    LoadAnim(dict)
    TaskPlayAnim(PlayerPedId(), dict, anim, 8.0, -8.0, duration or -1, flag or 1, 0, false, false, false)
end

local function AttachCuffObject()
    local ped = PlayerPedId()
    local model = Config.CuffModels and Config.CuffModels.cuffs or `police_cuffs`
    local offset = Config.AttachOffset and Config.AttachOffset.cuffs or {
        x = 0.0, y = 0.07, z = 0.03, rotX = 10.0, rotY = 115.0, rotZ = -65.0
    }

    RequestModel(model)
    while not HasModelLoaded(model) do Wait(10) end

    cuffObject = CreateObject(model, 0, 0, 0, true, true, true)
    AttachEntityToEntity(cuffObject, ped, GetPedBoneIndex(ped, 0x49D9),
        offset.x, offset.y, offset.z,
        offset.rotX, offset.rotY, offset.rotZ,
        true, true, false, true, 1, true
    )
end

local function DetachCuffObject()
    if DoesEntityExist(cuffObject) then
        DeleteEntity(cuffObject)
        cuffObject = nil
    end
end

CreateThread(function()
    while true do
        local sleep = 1000
        
        if isCuffed then
            sleep = 5

            local blocked = {
                24, 25, 47, 263, 140, 141, 142, 143,
                37, 44, 23, 21, 38, 73, 257
            }
            for _, control in pairs(blocked) do
                DisableControlAction(0, control, true)
            end
        end
        Wait(sleep)
    end
end)

RegisterNetEvent("pd:client:setCuffed", function(state, cuffType)
    local ped = PlayerPedId()
    isCuffed = state
    Entity(ped).state:set("isCuffed", state, true)

    if state then
        AttachCuffObject()
        local anim = Config.CuffAnims and Config.CuffAnims.Idle or { dict = "mp_arresting", anim = "idle" }
        PlayAnim(anim.dict, anim.anim)

        SetEnableHandcuffs(ped, true)
        SetCurrentPedWeapon(ped, `WEAPON_UNARMED`, true)
        DisablePlayerFiring(ped, true)
        SetPedCanPlayGestureAnims(ped, false)

        TriggerEvent('ox_lib:notify', {
            title = 'PD',
            description = 'Bạn đã bị còng tay!',
            type = 'error'
        })
    else
        local anim = Config.CuffAnims and Config.CuffAnims.UncuffReaction or { dict = "mp_arresting", anim = "b_uncuff", duration = 2000 }
        PlayAnim(anim.dict, anim.anim, anim.duration or 2000, 33)
        Wait(anim.duration or 2000)

        ClearPedTasksImmediately(ped)
        SetEnableHandcuffs(ped, false)
        DisablePlayerFiring(ped, false)
        SetPedCanPlayGestureAnims(ped, true)
        DetachCuffObject()

        TriggerEvent('ox_lib:notify', {
            title = 'PD',
            description = 'Bạn đã được tháo còng!',
            type = 'success'
        })
    end
end)

RegisterNetEvent("pd:client:playCuffAnimPolice", function()
    local anim = Config.CuffAnims and Config.CuffAnims.Aggressive and Config.CuffAnims.Aggressive.Cop or
        { dict = "mp_arrest_paired", anim = "cop_p2_back_left", duration = 2000 }
    PlayAnim(anim.dict, anim.anim, anim.duration, 33)
end)

RegisterNetEvent("pd:client:playUncuffAnimPolice", function()
    local anim = Config.CuffAnims and Config.CuffAnims.Normal and Config.CuffAnims.Normal.Cop or
        { dict = "mp_arresting", anim = "a_uncuff", duration = 2000 }
    PlayAnim(anim.dict, anim.anim, anim.duration, 33)
end)

RegisterNetEvent("pd:client:playAggressiveCuff", function(heading)
    local ped = PlayerPedId()
    isGettingCuffed = true

    SetEntityHeading(ped, heading)
    Wait(10)

    local anim = Config.CuffAnims and Config.CuffAnims.Aggressive and Config.CuffAnims.Aggressive.Target or
        { dict = "mp_arrest_paired", anim = "crook_p2_back_left", duration = 2000 }
    PlayAnim(anim.dict, anim.anim, anim.duration, 33)
    Wait(anim.duration)

    isGettingCuffed = false
end)

exports("IsHandcuffed", function()
    return isCuffed
end)

local isTalking = false
local prop = 0
local isAnimating = false

Config.DisableInVehicle = Config.DisableInVehicle == nil and true or Config.DisableInVehicle
Config.DisableWhenDead = Config.DisableWhenDead == nil and true or Config.DisableWhenDead

Citizen.CreateThread(function()
    Citizen.Wait(2000)
    local savedAnimStyle = lib.callback.await('vRadioAnimation:getAnimChoice', false)
    if savedAnimStyle and Config.Anims[savedAnimStyle] then
        Config.CurrentAnim = Config.Anims[savedAnimStyle]
        lib.notify({
            title = '[vRadioAnimation]',
            description = 'Đã load anim radio: ' .. Config.CurrentAnim.name,
            type = 'inform'
        })
    end
end)

AddEventHandler('pma-voice:radioActive', function(state)
    isTalking = state
end)

CreateThread(function()
    while true do
        local ped = PlayerPedId()
        local shouldAnimate = isTalking

        if Config.DisableInVehicle and IsPedInAnyVehicle(ped, false) then
            shouldAnimate = false
        end

        if Config.DisableWhenDead and IsEntityDead(ped) then
            shouldAnimate = false
        end

        if shouldAnimate and not isAnimating then
            isAnimating = true
            startAnimation()
        elseif not shouldAnimate and isAnimating then
            isAnimating = false
            stopAnimation()
        end

        if isAnimating or isTalking then
            Wait(100)
        else
            Wait(500)
        end
    end
end)

function startAnimation()
    CreateThread(function()
        local currentAnim = Config.CurrentAnim
        if not currentAnim then return end

        RequestAnimDict(currentAnim.animDict)
        if currentAnim.prop then
            RequestModel(currentAnim.prop)
        end

        local waited = 0
        while not HasAnimDictLoaded(currentAnim.animDict) or (currentAnim.prop and not HasModelLoaded(currentAnim.prop)) do
            Wait(50)
            waited = waited + 50
            if waited > 3000 then
                isAnimating = false
                return
            end
        end

        if not isAnimating then
            return
        end

        local ped = PlayerPedId()
        if currentAnim.prop then
            prop = CreateObject(GetHashKey(currentAnim.prop), 0.0, 0.0, 0.0, true, true, false)
            AttachEntityToEntity(prop, ped, GetPedBoneIndex(ped, currentAnim.AttachArguments.Bone), currentAnim.AttachArguments.xPos, currentAnim.AttachArguments.yPos, currentAnim.AttachArguments.zPos, currentAnim.AttachArguments.xRot, currentAnim.AttachArguments.yRot, currentAnim.AttachArguments.zRot, true, true, false, true, 1, true)
        end

        local playSpeed = currentAnim.playAnimArgs and currentAnim.playAnimArgs[1] or 8.0
        local playSpeedMultiplier = currentAnim.playAnimArgs and currentAnim.playAnimArgs[2] or -8.0
        local playDuration = currentAnim.playAnimArgs and currentAnim.playAnimArgs[3] or -1
        local playFlag = currentAnim.playAnimArgs and currentAnim.playAnimArgs[4] or 49
        local playPlaybackRate = currentAnim.playAnimArgs and currentAnim.playAnimArgs[5] or 0
        local playLockX = currentAnim.playAnimArgs and currentAnim.playAnimArgs[6] or false
        local playLockY = currentAnim.playAnimArgs and currentAnim.playAnimArgs[7] or false
        local playLockZ = currentAnim.playAnimArgs and currentAnim.playAnimArgs[8] or false

        TaskPlayAnim(ped, currentAnim.animDict, currentAnim.animAnim, playSpeed, playSpeedMultiplier, playDuration, playFlag, playPlaybackRate, playLockX, playLockY, playLockZ)
    end)
end

function stopAnimation()
    local ped = PlayerPedId()
    local currentAnim = Config.CurrentAnim
    if not currentAnim then return end

    RequestAnimDict(currentAnim.animDict)
    local waited = 0
    while not HasAnimDictLoaded(currentAnim.animDict) and waited < 1000 do
        Wait(50)
        waited = waited + 50
    end

    local stopBlendOut = currentAnim.stopAnimArgs and currentAnim.stopAnimArgs[1] or 2.0
    StopAnimTask(ped, currentAnim.animDict, currentAnim.animAnim, stopBlendOut)
    if DoesEntityExist(prop) then
        DetachEntity(prop, true, false)
        DeleteEntity(prop)
        prop = 0
    end
end

function openAnimMenu()
    local options = {}
    for key, animData in pairs(Config.Anims) do
        table.insert(options, {
            title = animData.name,
            description = key,
            onSelect = function()
                Config.CurrentAnim = Config.Anims[key]
                
                TriggerServerEvent('vRadioAnimation:saveAnimChoice', key)

                lib.notify({
                    title = '[vRadioAnimation]',
                    description = 'Bạn đã chọn và lưu anim: ' .. Config.CurrentAnim.name,
                    type = 'success'
                })

                if isAnimating then
                    stopAnimation()
                    Wait(100)
                    startAnimation()
                end
            end
        })
    end

    lib.registerContext({
        id = 'vradio_anim_menu',
        title = 'Chọn hoạt ảnh radio',
        options = options
    })

    lib.showContext('vradio_anim_menu')
end

RegisterCommand('animradio', function()
    openAnimMenu()
end, false)

AddEventHandler('onClientResourceStop', function(resourceName)
    if GetCurrentResourceName() == resourceName then
        stopAnimation()
    end
end)
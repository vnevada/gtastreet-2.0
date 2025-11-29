local taserModel = `WEAPON_STUNGUN`
local itemAmmo = 'ammo-taser'
local isStunned = false
local hasAmmo = false
local checkingAmmo = false

local config = {
    stunTime = 15000,
    effectName = "Dont_tazeme_bro",
    animDict = "random@arrests",
    animName = "shocked_on_ground"
}

local function loadAnimDict(dict)
    while not HasAnimDictLoaded(dict) do
        RequestAnimDict(dict)
        Citizen.Wait(10)
    end
end

local function stopEffects()
    local ped = PlayerPedId()
    ClearTimecycleModifier()
    StopGameplayCamShaking(true)
    SetPedCanRagdoll(ped, false)
    ClearPedTasks(ped)
    isStunned = false
end

local function startStunEffect()
    if isStunned then return end
    isStunned = true
    
    Citizen.CreateThread(function()
        local ped = PlayerPedId()
        
        SetTimecycleModifier(config.effectName)
        SetTimecycleModifierStrength(1.0)
        ShakeGameplayCam("FAMILY5_DRUG_TRIP_SHAKE", 2.5)
        
        SetPedCanRagdoll(ped, true)
        SetPedToRagdoll(ped, 1000, 1000, 0, 0, 0, 0)
        
        Citizen.Wait(1000)
        
        loadAnimDict(config.animDict)
        
        local endTime = GetGameTimer() + config.stunTime
        while GetGameTimer() < endTime do
            if not IsEntityPlayingAnim(ped, config.animDict, config.animName, 3) then
                TaskPlayAnim(ped, config.animDict, config.animName, 8.0, -8.0, -1, 1, 0, false, false, false)
            end
            
            DisablePlayerFiring(ped, true)
            DisableControlAction(0, 24, true)
            DisableControlAction(0, 257, true)
            DisableControlAction(0, 25, true)
            DisableControlAction(0, 263, true)
            
            if math.random(1, 100) > 95 then
                 SetPedToRagdoll(ped, 500, 500, 0, 0, 0, 0)
            end
            
            Citizen.Wait(0)
        end
        
        stopEffects()
    end)
end

Citizen.CreateThread(function()
    while true do
        local sleep = 1000
        local ped = PlayerPedId()
        
        if IsPedBeingStunned(ped, 0) then
            startStunEffect()
            sleep = 100
        end
        
        SetPedMinGroundTimeForStungun(ped, 1000)
        
        Citizen.Wait(sleep)
    end
end)

RegisterNetEvent('tasergun:client:SetPlayerBeanbagEffect', function()
    startStunEffect()
end)

Citizen.CreateThread(function()
    while true do
        local sleep = 1000
        local ped = PlayerPedId()
        local selectedWeapon = GetSelectedPedWeapon(ped)
        
        if selectedWeapon == taserModel then
            sleep = 0
            
            if not checkingAmmo then
                checkingAmmo = true
                Citizen.CreateThread(function()
                    while GetSelectedPedWeapon(PlayerPedId()) == taserModel do
                        local count = exports.ox_inventory:GetItemCount(itemAmmo)
                        hasAmmo = (count > 0)
                        Citizen.Wait(500)
                    end
                    checkingAmmo = false
                end)
            end

            if hasAmmo then
                if IsPedShooting(ped) then
                    TriggerServerEvent('tasergun:server:RemoveAmmo')
                    Citizen.SetTimeout(100, function()
                        local count = exports.ox_inventory:GetItemCount(itemAmmo)
                        hasAmmo = (count > 0)
                    end)
                end
            else
                DisablePlayerFiring(ped, true)
                DisableControlAction(0, 24, true)
                DisableControlAction(0, 257, true)
                DisableControlAction(0, 142, true)
        else
            sleep = 1500
        end
        
        Citizen.Wait(sleep)
    end
end)
RegisterCommand('givetaser', function()
    local ped = PlayerPedId()
    startStunEffect(ped)
end, false)

AddEventHandler('gameEventTriggered', function(name, args)
    if name == 'CEventNetworkEntityDamage' then
        local victim = args[1]
        local weapon = args[7]
        
        if (weapon == `WEAPON_LESSLAUNCHER` or weapon == `WEAPON_LESSLETHAL`) and IsEntityAPed(victim) then
            local victimId = GetPlayerServerId(NetworkGetPlayerIndexFromPed(victim))
            local attacker = args[2]
            if attacker == PlayerPedId() and victimId > 0 then
                 TriggerServerEvent('tasergun:server:SetPlayerBeanbagEffect', victimId)
            end
        end
    end
end)
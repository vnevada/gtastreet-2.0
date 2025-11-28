local maxTaserCarts = 2
local longerTazeTime = false
local longerTazeSecTime = 20
local taserModel = `WEAPON_STUNGUN`
local isStunned = false

local function stopEffects()
    local ped = PlayerPedId()
    SetTimecycleModifier("")
    SetTransitionTimecycleModifier("")
    StopGameplayCamShaking(true)
    SetPedCanRagdoll(ped, false)
    isStunned = false
end

local function startStunEffect()
    if isStunned then return end
    isStunned = true
    
    Citizen.CreateThread(function()
        local ped = PlayerPedId()
        SetPedCanRagdoll(ped, true)
        
        -- Apply initial effects
        SetPedToRagdoll(ped, 20000, 20000, 0, 0, 0, 0)
        SetTimecycleModifier("REDMIST_blend")
        ShakeGameplayCam("FAMILY5_DRUG_TRIP_SHAKE", 1.0)
        
        -- Wait 5 seconds before changing visual style (matching original beanbag logic)
        Citizen.Wait(5000)
        
        -- Change to Trevor effect
        SetEntityInvincible(ped, false) -- Ensure damage is possible again if it was disabled
        SetTimecycleModifier("hud_def_desat_Trevor")
        
        -- Wait remaining time (Original: timeBeanbag(20000) + 25000 = 45000)
        Citizen.Wait(45000)
        
        stopEffects()
    end)
end

Citizen.CreateThread(function()
    while true do
        local sleep = 1000
        local ped = PlayerPedId()
        
        -- Check for native taser stun
        if IsPedBeingStunned(ped, 0) then
            startStunEffect()
        end
        
        if longerTazeTime then
            SetPedMinGroundTimeForStungun(ped, longerTazeSecTime * 1000)
        else
            SetPedMinGroundTimeForStungun(ped, 6000)
        end
        
        Citizen.Wait(sleep)
    end
end)

-- Event handler for Less Lethal / Beanbag
RegisterNetEvent('tasergun:client:SetPlayerBeanbagEffect', function()
    startStunEffect()
end)

-- Ammo and Weapon Handling Thread
Citizen.CreateThread(function()
    if not HasStreamedTextureDictLoaded("mpweaponsgang0") then
        RequestStreamedTextureDict("mpweaponsgang0", true)
        while not HasStreamedTextureDictLoaded("mpweaponsgang0") do
            Citizen.Wait(10)
        end
    end
    while true do
        local sleep = 1000
        if LocalPlayer.state.factionType ~= 'gov' then
            local ped = PlayerPedId()
            if GetSelectedPedWeapon(ped) == taserModel then
                sleep = 0
                if IsPedShooting(ped) then
                    TriggerServerEvent('tasergun:server:RemoveAmmo', GetPlayerServerId(PlayerId()))
                end
                if exports.ox_inventory:GetItemCount('ammo-taser') <= 0 then
                    DisablePlayerFiring(ped, true)
                end
            else
                sleep = 1000
            end
        else
            sleep = 2000
        end
        Citizen.Wait(sleep)
    end
end)

AddEventHandler('gameEventTriggered', function(name, args)
    if name == 'CEventNetworkEntityDamage' then
        local victim = args[1]
        local weapon = args[7]
        if (weapon == `WEAPON_LESSLAUNCHER` or weapon == `WEAPON_LESSLETHAL`) and IsEntityAPed(victim) then
            local victimId = GetPlayerServerId(NetworkGetPlayerIndexFromPed(victim))
            if victimId > 0 then
                TriggerServerEvent('tasergun:server:SetPlayerBeanbagEffect', victimId)
            end
        end
    end
end)
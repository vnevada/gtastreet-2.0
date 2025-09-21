-----------------------------
--- Taser Cartridge Limit ---
---     Made by FAXES     ---
-----------------------------

--- Config ---

maxTaserCarts = 2 -- The amount of taser cartridges a person can have.
refillCommand = "refill" -- The command to refill taser cartridges
longerTazeTime = false -- Want longer taze times? true/false
longerTazeSecTime = 20 -- Time in SECONDS to extend the longer taze time.
PoliceVehicle = true -- If player needs to be in a police vehicle to obtain new carts.

--- Code ---

local taserCartsLeft = maxTaserCarts

function ShowNotification(text)
    SetNotificationTextEntry("STRING")
	AddTextComponentString(text)
	DrawNotification(false, false)
end

local timeTaser = 20000
local isTaser = false
Citizen.CreateThread(function()
	while true do
		Citizen.Wait(0)
		SetPedMinGroundTimeForStungun(PlayerPedId(), 6000)
		if IsPedBeingStunned(GetPlayerPed(-1)) then
            SetEntityInvincible(PlayerPedId(), true)
			SetPedToRagdoll(GetPlayerPed(-1), timeTaser, timeTaser, 0, 0, 0, 0)
		end
		if IsPedBeingStunned(GetPlayerPed(-1)) and not isTaser then
			isTaser = true
			SetTimecycleModifier("REDMIST_blend")
			ShakeGameplayCam("FAMILY5_DRUG_TRIP_SHAKE", 1.0)
		elseif not IsPedBeingStunned(GetPlayerPed(-1)) and isTaser then
			isTaser = false
			Wait(5000)
			SetEntityInvincible(PlayerPedId(), false)
			-- SetTimecycleModifier("hud_def_desat_Trevor")
			
			Wait(timeTaser + 20000)
			
      		SetTimecycleModifier("")
			SetTransitionTimecycleModifier("")
			StopGameplayCamShaking()
		end
	end
end)

AddEventHandler('gameEventTriggered', function (name, args)
    if name == 'CEventNetworkEntityDamage' then
        local hit, bone = GetPedLastDamageBone(args[1])
        local victim = GetPlayerServerId(NetworkGetPlayerIndexFromPed(args[1]))
        local attacker = GetPlayerServerId(NetworkGetPlayerIndexFromPed(args[2]))

        if args[7] == `WEAPON_LESSLAUNCHER` or args[7] == `WEAPON_LESSLETHAL` then
            if IsEntityAPed(args[1]) then
                TriggerServerEvent('tasergun:server:SetPlayerBeanbagEffect', victim)
            end
        end
    end
end)

local timeBeanbag = 20000
local isBeanbag = false
RegisterNetEvent('tasergun:client:SetPlayerBeanbagEffect', function()
    while true do
        Citizen.Wait(0)
        if not isBeanbag then
            SetPedCanRagdoll(PlayerPedId(), true)
            SetPedToRagdoll(PlayerPedId(), timeBeanbag, timeBeanbag, 0, 0, 0, 0)
            isBeanbag = true
            SetTimecycleModifier("REDMIST_blend")
            ShakeGameplayCam("FAMILY5_DRUG_TRIP_SHAKE", 1.0)
        elseif isBeanbag then
            isBeanbag = false
            Wait(5000)
            SetEntityInvincible(PlayerPedId(), false)
            SetTimecycleModifier("hud_def_desat_Trevor")
            
            Wait(timeBeanbag + 25000)
            
            SetTimecycleModifier("")
            SetTransitionTimecycleModifier("")
            StopGameplayCamShaking(false)
            SetPedCanRagdoll(PlayerPedId(), false)
            break
        end
    end
end)


Citizen.CreateThread(function()
    while true do
        local Sleep = 10000 
        if LocalPlayer.state.factionType ~= 'gov' then
            Sleep = 1000
            local ped = PlayerPedId()
            local taserModel = GetHashKey("WEAPON_STUNGUN")

            if not HasStreamedTextureDictLoaded("mpweaponsgang0") then
                RequestStreamedTextureDict("mpweaponsgang0", true)
                while not HasStreamedTextureDictLoaded("mpweaponsgang0") do
                    Wait(1)
                end
            end 

            if GetSelectedPedWeapon(ped) == taserModel then
                if IsPedShooting(ped) then
                    TriggerServerEvent('tasergun:server:RemoveAmmo', cache.serverId)
                end
            end

            local ammo = exports.ox_inventory:GetItemCount('ammo-taser')
            if ammo <= 0 then
                if GetSelectedPedWeapon(ped) == taserModel then
                    SetPlayerCanDoDriveBy(ped, false)
                    DisablePlayerFiring(ped, true)
                end
            end

            if longerTazeTime then
                SetPedMinGroundTimeForStungun(ped, longerTazeSecTime * 1000)
            end
        end
        Citizen.Wait(Sleep)
    end
end)

function draw(text, posx, posy)
    SetTextFont(4);
    SetTextScale(0.0, 0.55);
    SetTextJustification(1);
    SetTextColour(250, 250, 120, 255);
    SetTextDropshadow(1, 255, 255, 255, 255);
    SetTextEdge(1, 0, 0, 0, 205);
    BeginTextCommandDisplayText("STRING");
    AddTextComponentSubstringPlayerName(text);
    EndTextCommandDisplayText(posx, posy);
end

function draw2(text, posx, posy)
    SetTextFont(4);
    SetTextScale(0.0, 0.55);
    SetTextJustification(1);
    SetTextColour(255, 0, 0, 255)
    SetTextDropshadow(1, 255, 255, 255, 255);
    SetTextEdge(1, 0, 0, 0, 205);
    BeginTextCommandDisplayText("STRING");
    AddTextComponentSubstringPlayerName(text);
    EndTextCommandDisplayText(posx, posy);
end
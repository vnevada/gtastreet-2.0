if not lib then return end

local Weapon = {}
local Items = require 'modules.items.client'
local Utils = require 'modules.utils.client'

local anims = {}
anims[`GROUP_MELEE`] = { 'melee@holster', 'unholster', 200, 'melee@holster', 'holster', 600 }
anims[`GROUP_STUNGUN`] = { 'reaction@intimidation@cop@unarmed', 'intro', 200, 'reaction@intimidation@cop@unarmed', 'outro', 200 }
anims[`GROUP_PISTOL`] = { 'weaponanimation@wlz', 'wlz_clip', 400, 'weaponanimation@wlz', 'wlz_clip', 450 }
anims[`GROUP_RIFLE`] = { 'wlz_weaponanimation2@animation', 'wlz_clip', 400, 'wlz_weaponanimation2@animation', 'wlz_clip', 450 }
anims[`GROUP_SMG`] = anims[`GROUP_RIFLE`] 
anims[`GROUP_SHOTGUN`] = anims[`GROUP_RIFLE`]

local policeRifleAnim = { 'move_action@p_m_zero@holster', '2h_holster_2h', 649, 'move_action@p_m_zero@holster', 'unarmed_holster_2h', 649 }
local policeHolsterAnim = { 'reaction@intimidation@cop@unarmed', 'intro', 174, 'reaction@intimidation@cop@unarmed', 'outro', 174 }

local function vehicleIsCycle(vehicle)
    local class = GetVehicleClass(vehicle)
    return class == 8 or class == 13
end

function Weapon.Equip(item, data, noWeaponAnim)
    local playerPed = cache.ped
    local coords = GetEntityCoords(playerPed, true)
    local sleep

    if client.weaponanims then
        if noWeaponAnim or (cache.vehicle and vehicleIsCycle(cache.vehicle)) then
            goto skipAnim
        end

        local isPolice = LocalPlayer.state.factionCategory == 'police' -- client.hasGroup(shared.police)
        local anim = data.anim or anims[GetWeapontypeGroup(data.hash)]

        if GetWeapontypeGroup(data.hash) == `GROUP_RIFLE` or GetWeapontypeGroup(data.hash) == `GROUP_SMG` or GetWeapontypeGroup(data.hash) == `GROUP_HEAVY` then
            if isPolice then
                anim = policeRifleAnim 
            end
        end

        sleep = anim and anim[3] or 1200

		if GetWeapontypeGroup(data.hash) == `GROUP_PISTOL` and LocalPlayer.state.factionCategory == 'police' then
			dist = 'reaction@intimidation@cop@unarmed'
			while not HasAnimDictLoaded(dist) do RequestAnimDict(dist) Citizen.Wait(0) end
			Utils.PlayAnimAdvanced(600, dist, 'intro', coords.x, coords.y, coords.z, 0, 0, GetEntityHeading(playerPed), 8.0, 3.0, 600, 50, 0.1)
		else
			Utils.PlayAnimAdvanced(sleep, anim and anim[1] or 'reaction@intimidation@1h', anim and anim[2] or 'intro', coords.x, coords.y, coords.z, 0, 0, GetEntityHeading(playerPed), 8.0, 3.0, sleep * 2, 50, 0.1)
		end
    end

    ::skipAnim::

    item.hash = data.hash
    item.ammo = data.ammoname
    item.melee = GetWeaponDamageType(data.hash) == 2 and 0
    item.timer = 0
    item.throwable = data.throwable
    item.group = GetWeapontypeGroup(item.hash)

    GiveWeaponToPed(playerPed, data.hash, 0, false, true)

    if item.metadata.tint then
        SetPedWeaponTintIndex(playerPed, data.hash, item.metadata.tint)
    end

    if item.metadata.components then
        for i = 1, #item.metadata.components do
            local components = Items[item.metadata.components[i]].client.component
            for v = 1, #components do
                local component = components[v]
                if DoesWeaponTakeWeaponComponent(data.hash, component) then
                    if not HasPedGotWeaponComponent(playerPed, data.hash, component) then
                        GiveWeaponComponentToPed(playerPed, data.hash, component)
                    end
                end
            end
        end
    end

    if item.metadata.specialAmmo then
        local clipComponentKey = ('%s_CLIP'):format(data.model:gsub('WEAPON_', 'COMPONENT_'))
        local specialClip = ('%s_%s'):format(clipComponentKey, item.metadata.specialAmmo:upper())

        if DoesWeaponTakeWeaponComponent(data.hash, specialClip) then
            GiveWeaponComponentToPed(playerPed, data.hash, specialClip)
        end
    end

    local ammo = item.metadata.ammo or item.throwable and 1 or 0

    SetCurrentPedWeapon(playerPed, data.hash, true)
    SetPedCurrentWeaponVisible(playerPed, true, false, false, false)
    SetWeaponsNoAutoswap(true)
    SetPedAmmo(playerPed, data.hash, ammo)
    SetTimeout(0, function() RefillAmmoInstantly(playerPed) end)

    if item.group == `GROUP_PETROLCAN` or item.group == `GROUP_FIREEXTINGUISHER` then
        item.metadata.ammo = item.metadata.durability
        SetPedInfiniteAmmo(playerPed, true, data.hash)
    end

    TriggerEvent('ox_inventory:currentWeapon', item)



    return item, sleep
end

function Weapon.Disarm(currentWeapon, noAnim)
    if currentWeapon?.timer then
        currentWeapon.timer = nil

        TriggerServerEvent('ox_inventory:updateWeapon')
        SetPedAmmo(cache.ped, currentWeapon.hash, 0)

        if client.weaponanims and not noAnim then
            if cache.vehicle and vehicleIsCycle(cache.vehicle) then
                goto skipAnim
            end

            ClearPedSecondaryTask(cache.ped)

            local item = Items[currentWeapon.name]
            local coords = GetEntityCoords(cache.ped, true)
            local anim = item.anim or anims[GetWeapontypeGroup(currentWeapon.hash)]

            local isPolice = LocalPlayer.state.factionCategory == 'police' -- client.hasGroup(shared.police)

            if GetWeapontypeGroup(currentWeapon.hash) == `GROUP_RIFLE` or GetWeapontypeGroup(currentWeapon.hash) == `GROUP_SMG` then
                if isPolice then
                    anim = policeRifleAnim
                end
            end

            local sleep = anim and anim[6] or 1400

			if GetWeapontypeGroup(currentWeapon.hash) == `GROUP_PISTOL` and LocalPlayer.state.factionCategory == 'police' then
				DQ = 'reaction@intimidation@cop@unarmed'
				while not HasAnimDictLoaded(dist) do RequestAnimDict(dist) Citizen.Wait(0) end
				sleep = 1000
				-- TaskPlayAnim(PlayerPedId(), "reaction@intimidation@cop@unarmed", "outro", 8.0, 2.0, -1, 48, 10, 0, 0, 0 )
				Utils.PlayAnimAdvanced(100, 'reaction@intimidation@cop@unarmed', 'outro', coords.x, coords.y, coords.z, 0, 0, GetEntityHeading(cache.ped), 8.0, 3.0, sleep, 50, 0)
			else
            	Utils.PlayAnimAdvanced(sleep, anim and anim[4] or 'reaction@intimidation@1h', anim and anim[5] or 'outro', coords.x, coords.y, coords.z, 0, 0, GetEntityHeading(cache.ped), 8.0, 3.0, sleep, 50, 0)
			end
        end

        ::skipAnim::

        TriggerEvent('ox_inventory:currentWeapon')
    end

    Utils.WeaponWheel()
    RemoveAllPedWeapons(cache.ped, true)

    if client.parachute then
        local chute = `GADGET_PARACHUTE`
        GiveWeaponToPed(cache.ped, chute, 0, true, false)
        SetPedGadget(cache.ped, chute, true)
        SetPlayerParachuteTintIndex(PlayerData.id, client.parachute?[2] or -1)
    end
end

function Weapon.ClearAll(currentWeapon)
    Weapon.Disarm(currentWeapon)

    if client.parachute then
        local chute = `GADGET_PARACHUTE`
        GiveWeaponToPed(cache.ped, chute, 0, true, false)
        SetPedGadget(cache.ped, chute, true)
    end
end

Utils.Disarm = Weapon.Disarm
Utils.ClearWeapons = Weapon.ClearAll

return Weapon
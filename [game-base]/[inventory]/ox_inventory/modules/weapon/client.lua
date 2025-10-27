if not lib then return end

local Weapon = {}
local Items = require 'modules.items.client'
local Utils = require 'modules.utils.client'

--[[
    Configuration Table
    - Add new animations to the 'Animations' table.
    - Add new weapon groups to the 'Groups' table.
    - Set the default animation for each group in the 'DefaultAnimations' table.
--]]
local Config = {
    Animations = {
        police = {
            title = 'Rút từ hông của bạn',
            description = 'Thiết lập animation rút súng kiểu cảnh sát!',
            anim = { 'reaction@intimidation@cop@unarmed', 'intro', 200, 'reaction@intimidation@cop@unarmed', 'outro', 200 }
        },
        default_ox = {
            title = 'Rút từ phía sau lưng',
            description = 'Thiết lập animation mặc định!',
            anim = { 'reaction@intimidation@1h', 'intro', 1200, 'reaction@intimidation@1h', 'outro', 1400 }
        },
        pistol = {
            title = 'Rút từ phía trước',
            description = 'Thiết lập animation rút súng ngắn từ trước!',
            anim = { 'weaponanimation@wlz', 'wlz_clip', 400, 'weaponanimation@wlz', 'wlz_clip', 450 }
        },
        rifle = {
            title = 'Rút từ ngực',
            description = 'Thiết lập animation rút súng từ trước ngực!',
            anim = { 'wlz_weaponanimation2@animation', 'wlz_clip', 400, 'wlz_weaponanimation2@animation', 'wlz_clip', 450 }
        },
        heavy = {
            title = 'Heavy Weapon Animation',
            description = 'Animation for heavy weapons',
            anim = { 'wlz_weaponanimation2@animation', 'wlz_clip', 400, 'wlz_weaponanimation2@animation', 'wlz_clip', 450 }
        },
        shotgun = {
            title = 'Shotgun Animation',
            description = 'Animation dành cho các loại shotgun',
            anim = { 'wlz_weaponanimation2@animation', 'wlz_clip', 400, 'wlz_weaponanimation2@animation', 'wlz_clip', 450 }
        },
        smg = {
            title = 'SMG Animation',
            description = 'Animation dành cho các loại súng tiểu liên (SMG)',
            anim = { 'wlz_weaponanimation2@animation', 'wlz_clip', 400, 'wlz_weaponanimation2@animation', 'wlz_clip', 450 }
        },
        melee = {
            title = 'Melee Animation',
            description = 'Animation dành cho các loại vũ khí cận chiến',
            anim = { 'melee@holster', 'unholster', 200, 'melee@holster', 'holster', 600 }
        }
    },
    Groups = {
        "GROUP_PISTOL",
        "GROUP_HEAVY",
        "GROUP_SHOTGUN",
        "GROUP_RIFLE",
        "GROUP_SMG",
        "GROUP_MELEE"
    },
    DefaultAnimations = {
        [`GROUP_PISTOL`] = 'pistol',
        [`GROUP_HEAVY`] = 'heavy',
        [`GROUP_SHOTGUN`] = 'shotgun',
        [`GROUP_RIFLE`] = 'rifle',
        [`GROUP_SMG`] = 'smg',
        [`GROUP_MELEE`] = 'melee'
    }
}

-- Initialize selected animations from config
local selectedAnimations = {}
for group, animKey in pairs(Config.DefaultAnimations) do
    if Config.Animations[animKey] then
        selectedAnimations[group] = Config.Animations[animKey].anim
    end
end

local defaultAnim = {
    'weaponanimation@wlz',
    'wlz_clip',
    400,
    'weaponanimation@wlz',
    'wlz_clip',
    450
}

local function openGroupAnimationMenu(group)
    local options = {}
    for animKey, animData in pairs(Config.Animations) do
        table.insert(options, {
            title = animData.title,
            description = animData.description,
            onSelect = function()
                selectedAnimations[GetHashKey(group)] = animData.anim
                lib.notify({
                    title = 'Animation Set',
                    description = ('%s animation set for %s'):format(animData.title, group),
                    type = 'success'
                })
            end
        })
    end

    lib.registerContext({
        id = 'group_animation_menu',
        title = 'Select Animation for ' .. group,
        options = options
    })

    lib.showContext('group_animation_menu')
end

local function openAnimationMenu()
    local options = {}
    for _, groupName in ipairs(Config.Groups) do
        table.insert(options, {
            title = groupName,
            description = "Select animation for this group",
            onSelect = function()
                openGroupAnimationMenu(groupName)
            end
        })
    end

    lib.registerContext({
        id = 'animation_menu',
        title = 'Select Animation Group',
        options = options
    })

    lib.showContext('animation_menu')
end

local function vehicleIsCycle(vehicle)
	local class = GetVehicleClass(vehicle)
	return class == 8 or class == 13
end

RegisterCommand('selanim', function()
    openAnimationMenu()
end, false)

function Weapon.Equip(item, data, noWeaponAnim)
	local playerPed = cache.ped
	local coords = GetEntityCoords(playerPed, true)
    local sleep

	if client.weaponanims then
		if noWeaponAnim or (cache.vehicle and vehicleIsCycle(cache.vehicle)) then
			goto skipAnim
		end

        item.group = GetWeapontypeGroup(data.hash)
		local anim = selectedAnimations[item.group] or defaultAnim
		sleep = anim and anim[3] or 1200

		Utils.PlayAnimAdvanced(sleep, anim and anim[1] or 'reaction@intimidation@1h', anim and anim[2] or 'intro', coords.x, coords.y, coords.z, 0, 0, GetEntityHeading(playerPed), 8.0, 3.0, sleep*2, 50, 0.1)
	end

	::skipAnim::

	item.hash = data.hash
	item.ammo = data.ammoname
	item.melee = GetWeaponDamageType(data.hash) == 2 and 0
	item.timer = 0
	item.throwable = data.throwable
    if not item.group then
	    item.group = GetWeapontypeGroup(item.hash)
    end

	GiveWeaponToPed(playerPed, data.hash, 0, false, true)

	if item.metadata.tint then SetPedWeaponTintIndex(playerPed, data.hash, item.metadata.tint) end

	if item.metadata.components then
		for i = 1, #item.metadata.components do
			local components = Items[item.metadata.components[i]].client.component
			for v=1, #components do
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

	if client.weaponnotify then
		Utils.ItemNotify({ item, 'ui_equipped' })
	end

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

			local coords = GetEntityCoords(cache.ped, true)
            local anim = selectedAnimations[currentWeapon.group] or defaultAnim

			local sleep = anim and anim[6] or 1400

			Utils.PlayAnimAdvanced(sleep, anim and anim[4] or 'reaction@intimidation@1h', anim and anim[5] or 'outro', coords.x, coords.y, coords.z, 0, 0, GetEntityHeading(cache.ped), 8.0, 3.0, sleep, 50, 0)
		end

		::skipAnim::

		if client.weaponnotify then
			Utils.ItemNotify({ currentWeapon, 'ui_holstered' })
		end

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
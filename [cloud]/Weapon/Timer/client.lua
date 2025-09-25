-- local hashLast = nil
CurrentPedGunSkill = CurrentPedGunSkill or 0

-- CreateThread(function()
-- 	while true do
-- 		Wait(1000)

-- 		local ped = PlayerPedId()
-- 		if ped and DoesEntityExist(ped) then
-- 			local hashCurrent = GetSelectedPedWeapon(ped)

-- 			if hashCurrent ~= hashLast then
-- 				TriggerEvent('chat:addMessage', {color = {255, 255, 0},multiline = true,args = {"weapon:changed", "hashLast " .. tostring(hashLast) .. " | hashCurrent " .. tostring(hashCurrent)}})
-- 				TriggerServerEvent("weapon:changed", hashLast, hashCurrent, CurrentPedGunSkill)

-- 				-- Trigger client-side event for callbacks
-- 				-- TriggerEvent("weapon:changed", hashLast, hashCurrent)
-- 				-- TriggerEvent('chat:addMessage', { args = {"weapon:changed", "Calling TriggerEvent"}})

-- 				hashLast = hashCurrent
-- 			end
-- 		end
-- 	end
-- end)



function DumpTable(table, nb)
    if nb == nil then
        nb = 0
    end

    if type(table) == 'table' then
        local s = ''
        for _ = 1, nb + 1, 1 do
        s = s .. "    "
        end

        s = '{\n'
        for k, v in pairs(table) do
        if type(k) ~= 'number' then k = '"' .. k .. '"' end
        for _ = 1, nb, 1 do
            s = s .. "    "
        end
        s = s .. '[' .. k .. '] = ' .. DumpTable(v, nb + 1) .. ',\n'
        end

        for _ = 1, nb, 1 do
        s = s .. "    "
        end

        return s .. '}'
    else
        return tostring(table)
    end
end


-- AddEventHandler('ox_inventory:currentWeapon', function(currentWeapon)
	
-- 	local ped = PlayerPedId()
-- 	local weapon = GetSelectedPedWeapon(ped)
-- 	local data = weapons[weapon]

-- 	if data and IsPedShooting(ped) then
-- 		local Component = false
-- 		for i, v in pairs(CurrentWeapon.metadata.components or {}) do
-- 			if string.match(v, 'sup') then
-- 				Component = true
-- 				break
-- 			end
-- 		end

-- 		if Component then
-- 			ShakeGameplayCam('SMALL_EXPLOSION_SHAKE', data.shake - 0.02)
-- 		else
-- 			ShakeGameplayCam('SMALL_EXPLOSION_SHAKE', data.shake)
-- 		end
-- 	end
-- end)

-- function OnWeaponChanged(callback)
-- 	if type(callback) == "function" then
-- 		AddEventHandler("weapon:changed", callback)
-- 	else
-- 		print("[weapon-export] Warning: callback must be a function")
-- 	end
-- end

-- exports("OnWeaponChanged", OnWeaponChanged)


RegisterCommand("checkskill", function(src, args)
	local weapon = args[1] or "WEAPON_GLOCK20"
	local license = exports.identifier:GetIdentifier(src, "license")
	
	SQL_GetWeaponSkill(license, weapon, function(value)
		-- print(("Player %s skill for %s = %d"):format(src, weapon, value))
	end)
end)


RegisterNetEvent("weapon:returnSkill")
AddEventHandler("weapon:returnSkill", function(weapon, skill)
		-- print(("Got skill for %s: %d"):format(weapon, skill))
	CurrentPedGunSkill = skill
end)

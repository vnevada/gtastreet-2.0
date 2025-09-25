RegisterNetEvent("weapon:changed")
AddEventHandler("weapon:changed", function(oldWeapon, newWeapon, OldSkill)
	local src = source
	if not src then
		-- print("[weapon:changed] Warning: source is nil")
		return
	end

	local license = exports.identifier:GetIdentifier(src, "license")
	if not license then
		-- print(("[weapon:changed] Could not get license for player %s"):format(src))
		return
	end

	local nameLast = "WEAPON_UNARMED"
	local nameCurrent = "WEAPON_UNARMED"

	local dataLast = WeaponsByHash[oldWeapon]
	if dataLast then
		nameLast = dataLast.NameSec
	end

	local dataCurrent = WeaponsByHash[newWeapon]
	if dataCurrent then
		nameCurrent = dataCurrent.NameSec
	end


	-- TriggerClientEvent("chat:addMessage", src, {
	-- 	multiline = true,
	-- 	args = {"weapon:changed", "nameLast " .. nameLast .. " | nameCurrent " .. nameCurrent.. 'skill: '..OldSkill}
	-- })

	SQL_UpdateWeaponSkill(license, nameLast, OldSkill)

	SQL_GetWeaponSkill(license, nameCurrent, function(skill)
		-- print(("Skill for %s (license %s): %d"):format(nameCurrent, license, skill))
		TriggerClientEvent("weapon:returnSkill", src, nameCurrent, skill)
	end)
end)

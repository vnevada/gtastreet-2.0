
function SQL_UpdateWeaponSkill(license, nameWeapon, value)
    if value == nil then
        value = 0
    end
	
	MySQL.query.await('INSERT INTO skill_weapons (weapon_name, identifier, skill) VALUES (?, ?, ?) ON DUPLICATE KEY UPDATE skill = VALUES(skill)', { nameWeapon, license, value })
	
	-- exports.oxmysql:execute(
	-- 	[[
	-- 	INSERT INTO skill_weapons (weapon_name, identifier, skill)
	-- 	VALUES (?, ?, ?)
	-- 	ON DUPLICATE KEY UPDATE skill = VALUES(skill)
	-- 	]],
	-- 	{ nameWeapon, license, value }
    -- )
	-- print(string.format("[SQL_UpdateWeaponSkill] license: %s | weapon: %s | value: %d", license, nameWeapon, value))
end


function SQL_GetWeaponSkill(license, nameWeapon, cb)
    -- print(string.format("[SQL_GetWeaponSkill] license: %s | weapon: %s", license, nameWeapon))

    if not cb then
        -- print("[SQL_GetWeaponSkill] Missing callback!")
        return
    end

    if not license then
        cb(0)
        return
    end

    local result = MySQL.query.await([[
        SELECT skill FROM skill_weapons WHERE identifier = ? AND weapon_name = ?
    ]], { license, nameWeapon })

    local value = 0
    if result and result[1] then
        value = result[1].skill or 0
    end

    cb(value)
end



function SQL_CreateTable()
	exports.oxmysql:execute([[
		CREATE TABLE IF NOT EXISTS skill_weapons (
			id INT AUTO_INCREMENT PRIMARY KEY,
			identifier VARCHAR(128) NOT NULL,
			weapon_name VARCHAR(64) NOT NULL,
			skill INT DEFAULT 0,
			UNIQUE KEY unique_player_weapon (identifier, weapon_name)
		)
	]], {})
end



function IsTableExists(tableName, cb)
	local query = [[
		SELECT COUNT(*) AS count
		FROM information_schema.tables 
		WHERE table_schema = DATABASE() AND table_name = ?
	]]

	exports.oxmysql:fetch(query, {tableName}, function(result)
		if result and result[1] and result[1].count > 0 then
			cb(true) 
		else
			cb(false)
		end
	end)
end


IsTableExists("skill_weapons", function(exists)
	if exists then
		-- print("Table skill_weapons exists!")
	else
		-- print("Table skill_weapons does NOT exist!")
		SQL_CreateTable()
	end
end)


-- exports["Weapon"]:OnWeaponChanged(function(oldWeapon, newWeapon)
-- 	-- print("Weapon changed from", oldWeapon, "to", newWeapon)

-- end)
local MySQL = MySQL

SQL = {}

-- Chuẩn hoá biển số: cắt khoảng trắng 2 đầu + viết hoa
local function NormalizePlate(p)
	if type(p) ~= "string" then
		return p
	end
	return (p:gsub("^%s+", ""):gsub("%s+$", "")):upper()
end

---@class CitizenData
---@field identifier string
---@field firstname string
---@field lastname string
---@field dateofbirth string
---@field sex 'M' | 'F'

---@param identifier string
---@param cb function(CitizenData[])
SQL.GetCitizenByIdentifier = function(identifier, cb)
	if Config.Frameworks.ESX.enabled then
		MySQL.query(
			"SELECT u.identifier, u.firstname, u.lastname, u.dateofbirth, u.sex AS sex, q.picture, q.wanted, q.dangerous FROM users u LEFT JOIN qf_mdt_database q ON u.identifier = q.identifier WHERE u.identifier = ? LIMIT 1",
			{ identifier },
			function(results)
				for k, v in pairs(results) do
					if v.sex == Config.GenderTable.sqlNames["male"] then
						v.sex = TRANSLATIONS[Config.Locale].FILES_SEX_MALE
					elseif v.sex == Config.GenderTable.sqlNames["female"] then
						v.sex = TRANSLATIONS[Config.Locale].FILES_SEX_FEMALE
					else
						v.sex = "UNKNOWN"
					end
				end
				cb(results)
			end
		)
	elseif Config.Frameworks.QBCore.enabled then
		MySQL.query(
			"SELECT p.citizenid AS identifier, p.charinfo, q.picture, q.wanted, q.dangerous FROM players p LEFT JOIN qf_mdt_database q ON p.citizenid = q.identifier WHERE p.citizenid = ? LIMIT 1",
			{ identifier },
			function(results)
				local data = {}
				for k, v in pairs(results) do
					local charinfo = json.decode(v.charinfo)
					table.insert(data, {
						identifier = v.identifier,
						firstname = charinfo.firstname,
						lastname = charinfo.lastname,
						dateofbirth = charinfo.birthdate,
						sex = charinfo.gender == Config.GenderTable.sqlNames["male"]
								and TRANSLATIONS[Config.Locale].FILES_SEX_MALE
							or charinfo.gender == Config.GenderTable.sqlNames["female"] and TRANSLATIONS[Config.Locale].FILES_SEX_MALE
							or "UNKNOWN",
						wanted = v.wanted,
						dangerous = v.dangerous,
						picture = v.picture,
					})
				end
				cb(data)
			end
		)
	elseif Config.Frameworks.QBox.enabled then
		MySQL.query(
			"SELECT p.citizenid AS identifier, p.charinfo, q.picture, q.wanted, q.dangerous FROM players p LEFT JOIN qf_mdt_database q ON p.citizenid = q.identifier WHERE p.citizenid = ? LIMIT 1",
			{ identifier },
			function(results)
				local data = {}
				for k, v in pairs(results) do
					local charinfo = json.decode(v.charinfo)
					table.insert(data, {
						identifier = v.identifier,
						firstname = charinfo.firstname,
						lastname = charinfo.lastname,
						dateofbirth = charinfo.birthdate,
						sex = charinfo.gender == Config.GenderTable.sqlNames["male"]
								and TRANSLATIONS[Config.Locale].FILES_SEX_MALE
							or charinfo.gender == Config.GenderTable.sqlNames["female"] and TRANSLATIONS[Config.Locale].FILES_SEX_MALE
							or "UNKNOWN",
						wanted = v.wanted,
						dangerous = v.dangerous,
						picture = v.picture,
					})
				end
				cb(data)
			end
		)
	else
		print(
			"[^2INFO] ^0[^5QF_MDT^0] encountered a problem at [^5GetCitizenByIdentifier^0], please open a ticket on our discord server and wait for help with configuration!"
		)
	end
end

---@param plate string
---@param cb function(VehicleData | nil)
SQL.GetVehicle = function(plate, cb, source)
	-- Bảo vệ tham số
	if not plate or plate == "" then
		cb(nil)
		return
	end

	-- Chuẩn hoá biển số: cắt khoảng trắng 2 đầu + viết hoa
	local norm = (tostring(plate):gsub("^%s+", ""):gsub("%s+$", "")):upper()

	----------------------------------------------------------------
	-- ƯU TIÊN: tra theo vehicle_core -> users (đúng schema hiện tại)
	----------------------------------------------------------------
	do
		-- (bên trong nhánh do ... end ở đầu hàm SQL.GetVehicle)
		local row = MySQL.single.await(
			[[
    SELECT
        vc.plate,
        vc.name AS vname,
        u.firstname, u.lastname,
        u.identifier AS ident
    FROM vehicle_core vc
    JOIN users u ON u.id = vc.identifier
    WHERE UPPER(TRIM(vc.plate)) = ?
    LIMIT 1
]],
			{ norm }
		)

		if row then
			local result = {}
			result.type = "vehicle"
			result.plate = row.plate
			-- ƯU TIÊN: dùng vehicle_core.name; nếu rỗng thì fallback resolve từ owned_vehicles/player_vehicles
			if row.vname and tostring(row.vname) ~= "" then
				result.model = tostring(row.vname)
			else
				-- nếu bạn đã có helper này, dùng luôn; nếu chưa có thì để "UNKNOWN"
				if ResolveModelByPlate then
					result.model = ResolveModelByPlate(row.plate, source)
				else
					result.model = "UNKNOWN"
				end
			end
			result.owner = {
				identifier = row.ident or "",
				firstname = row.firstname or "",
				lastname = row.lastname or "",
			}
			result.subowner = {
				identifier = "",
				firstname = "",
				lastname = "",
			}
			local notes = MySQL.query.await(
				"SELECT * FROM qf_mdt_vehicle_notes WHERE UPPER(TRIM(plate)) = ? ORDER BY date DESC",
				{ norm }
			)
			result.notes = notes or {}

			cb(result)
			return
		end
	end

	---------------------------------------------------------
	-- Fallback: giữ nguyên logic gốc theo từng framework
	---------------------------------------------------------
	local data = {}
	data.type = "vehicle"
	data.plate = plate

	if Config.Frameworks.ESX.enabled then
		MySQL.query(
			"SELECT owner, plate, vehicle FROM owned_vehicles WHERE plate = ? LIMIT 1",
			{ norm },
			function(results)
				local result = {}

				if not results[1] then
					cb(nil)
					return
				end

				local vehicleModelHash = json.decode(results[1].vehicle).model
				result.plate = results[1].plate
				result.type = "vehicle"
				result.model = SERVER.getVehicleModel(source, vehicleModelHash)

				for i = 1, #results, 1 do
					local owner = MySQL.single.await(
						"SELECT identifier, firstname, lastname FROM users WHERE identifier = ?",
						{ results[i].owner }
					)
					if not owner then
						cb(nil)
						return
					end
					result["owner"] = owner
				end

				-- Subowner trống (nếu có hệ thống thì map thêm)
				result.subowner = {
					identifier = "",
					firstname = "",
					lastname = "",
				}

				local notes =
					MySQL.query.await("SELECT * FROM qf_mdt_vehicle_notes WHERE plate = ? ORDER BY date DESC", { norm })
				result.notes = notes or {}
				cb(result)
			end
		)
	elseif Config.Frameworks.QBCore.enabled then
		MySQL.query(
			"SELECT citizenid AS owner, plate, UPPER(vehicle) AS model FROM player_vehicles WHERE plate = ? LIMIT 1",
			{ norm },
			function(results)
				if not results[1] then
					cb(nil)
					return
				end
				data.model = results[1].model
				data.owner = SQL.GetOwner(results[1].owner)

				data.subowner = {
					identifier = "",
					firstname = "",
					lastname = "",
				}

				local notes =
					MySQL.query.await("SELECT * FROM qf_mdt_vehicle_notes WHERE plate = ? ORDER BY date DESC", { norm })
				data.notes = notes or {}
				cb(data)
			end
		)
	elseif Config.Frameworks.QBox.enabled then
		MySQL.query(
			"SELECT citizenid AS owner, plate, UPPER(vehicle) AS model FROM player_vehicles WHERE plate = ? LIMIT 1",
			{ norm },
			function(results)
				if not results[1] then
					cb(nil)
					return
				end
				data.model = results[1].model
				data.owner = SQL.GetOwner(results[1].owner)

				data.subowner = {
					identifier = "",
					firstname = "",
					lastname = "",
				}

				local notes =
					MySQL.query.await("SELECT * FROM qf_mdt_vehicle_notes WHERE plate = ? ORDER BY date DESC", { norm })
				data.notes = notes or {}
				cb(data)
			end
		)
	else
		print(
			"[^2INFO] ^0[^5QF_MDT^0] encountered a problem at [^5GetVehicle^0], please open a ticket on our discord server and wait for help with configuration!"
		)
	end
end

---@param identifier string
---@return {[string]: boolean}
SQL.GetPlayerLicenses = function(identifier)
	if Config.Frameworks.ESX.enabled then
		if Config.Licenses.esx_license then
			return MySQL.query.await("SELECT type FROM user_licenses WHERE owner = ?", { identifier })
		elseif Config.Licenses.bcs_license then
			return MySQL.query.await("SELECT license FROM licenses WHERE owner = ?", { identifier })
		elseif Config.Licenses.cs_license then
			return exports["cs_license"]:GetPlayerLicenses(identifier)
		end
	elseif Config.Frameworks.QBCore.enabled then
		if Config.Licenses.qb_license then
			return MySQL.query.await(
				'SELECT JSON_EXTRACT(metadata, "$.licences") AS licenses FROM players WHERE citizenid = ?',
				{ identifier }
			)
		elseif Config.Licenses.bcs_license then
			return MySQL.query.await("SELECT license FROM licenses WHERE owner = ?", { identifier })
		elseif Config.Licenses.cs_license then
			return exports["cs_license"]:GetPlayerLicenses(identifier)
		end
	elseif Config.Frameworks.QBox.enabled then
		if Config.Licenses.qb_license then
			return MySQL.query.await(
				'SELECT JSON_EXTRACT(metadata, "$.licences") AS licenses FROM players WHERE citizenid = ?',
				{ identifier }
			)
		elseif Config.Licenses.bcs_license then
			return MySQL.query.await("SELECT license FROM licenses WHERE owner = ?", { identifier })
		elseif Config.Licenses.cs_license then
			return exports["cs_license"]:GetPlayerLicenses(identifier)
		end
	else
		print(
			"[^2INFO] ^0[^5QF_MDT^0] encountered a problem at [^5GetPlayerLicenses^0], please open a ticket on our discord server and wait for help with configuration!"
		)
	end
end

---@param value string
---@param cb function(CitizenData[])
SQL.SearchCitizen = function(value, cb)
	if Config.Frameworks.ESX.enabled then
		MySQL.query(
			'SELECT u.identifier, u.firstname, u.lastname, u.dateofbirth, u.sex AS sex, q.picture, q.wanted, q.dangerous FROM users u LEFT JOIN qf_mdt_database q ON u.identifier = q.identifier WHERE LOWER(CONCAT(u.firstname, " ", u.lastname)) LIKE "%'
				.. value
				.. '%" LIMIT 30',
			{},
			function(results)
				for k, v in pairs(results) do
					if v.sex == Config.GenderTable.sqlNames["male"] then
						v.sex = TRANSLATIONS[Config.Locale].FILES_SEX_MALE
					elseif v.sex == Config.GenderTable.sqlNames["female"] then
						v.sex = TRANSLATIONS[Config.Locale].FILES_SEX_FEMALE
					else
						v.sex = "UNKNOWN"
					end
				end
				cb(results)
			end
		)
	elseif Config.Frameworks.QBCore.enabled then
		MySQL.query(
			'SELECT p.citizenid AS identifier, p.charinfo, q.wanted, q.dangerous, q.picture FROM players p LEFT JOIN qf_mdt_database q ON p.citizenid = q.identifier WHERE CONCAT(LOWER(JSON_UNQUOTE(JSON_EXTRACT(p.charinfo, "$.firstname"))), " ", LOWER(JSON_UNQUOTE(JSON_EXTRACT(p.charinfo, "$.lastname")))) LIKE "%'
				.. value
				.. '%" LIMIT 30',
			function(results)
				local data = {}
				for k, v in pairs(results) do
					local charinfo = json.decode(v.charinfo)
					if charinfo then
						table.insert(data, {
							identifier = v.identifier,
							firstname = charinfo.firstname,
							lastname = charinfo.lastname,
							dateofbirth = charinfo.birthdate,
							sex = charinfo.gender == Config.GenderTable.sqlNames["male"]
									and TRANSLATIONS[Config.Locale].FILES_SEX_MALE
								or charinfo.gender == Config.GenderTable.sqlNames["female"] and TRANSLATIONS[Config.Locale].FILES_SEX_MALE
								or "UNKNOWN",
							wanted = v.wanted,
							dangerous = v.dangerous,
							picture = v.picture,
						})
					end
				end
				cb(data)
			end
		)
	elseif Config.Frameworks.QBox.enabled then
		MySQL.query(
			'SELECT p.citizenid AS identifier, p.charinfo, q.wanted, q.dangerous, q.picture FROM players p LEFT JOIN qf_mdt_database q ON p.citizenid = q.identifier WHERE CONCAT(LOWER(JSON_UNQUOTE(JSON_EXTRACT(p.charinfo, "$.firstname"))), " ", LOWER(JSON_UNQUOTE(JSON_EXTRACT(p.charinfo, "$.lastname")))) LIKE "%'
				.. value
				.. '%" LIMIT 30',
			function(results)
				local data = {}
				for k, v in pairs(results) do
					local charinfo = json.decode(v.charinfo)
					if charinfo then
						table.insert(data, {
							identifier = v.identifier,
							firstname = charinfo.firstname,
							lastname = charinfo.lastname,
							dateofbirth = charinfo.birthdate,
							sex = charinfo.gender == Config.GenderTable.sqlNames["male"]
									and TRANSLATIONS[Config.Locale].FILES_SEX_MALE
								or charinfo.gender == Config.GenderTable.sqlNames["female"] and TRANSLATIONS[Config.Locale].FILES_SEX_MALE
								or "UNKNOWN",
							wanted = v.wanted,
							dangerous = v.dangerous,
							picture = v.picture,
						})
					end
				end
				cb(data)
			end
		)
	else
		print(
			"[^2INFO] ^0[^5QF_MDT^0] encountered a problem at [^5SearchCitizen^0], please open a ticket on our discord server and wait for help with configuration!"
		)
	end
end

SQL.SearchCitizenIdentifier = function(value, cb)
	if Config.Frameworks.ESX.enabled then
		MySQL.query(
			"SELECT u.identifier, u.firstname, u.lastname, u.dateofbirth, u.sex AS sex, q.picture, q.wanted, q.dangerous FROM users u LEFT JOIN qf_mdt_database q ON u.identifier = q.identifier WHERE u.identifier = ? LIMIT 1",
			{ value },
			function(results)
				for k, v in pairs(results) do
					if v.sex == Config.GenderTable.sqlNames["male"] then
						v.sex = TRANSLATIONS[Config.Locale].FILES_SEX_MALE
					elseif v.sex == Config.GenderTable.sqlNames["female"] then
						v.sex = TRANSLATIONS[Config.Locale].FILES_SEX_FEMALE
					else
						v.sex = "UNKNOWN"
					end
				end
				cb(results)
			end
		)
	elseif Config.Frameworks.QBCore.enabled then
		MySQL.query(
			"SELECT p.citizenid AS identifier, p.charinfo, q.picture, q.wanted, q.dangerous FROM players p LEFT JOIN qf_mdt_database q ON p.citizenid = q.identifier WHERE p.citizenid = ? LIMIT 1",
			{ value },
			function(results)
				local data = {}
				for k, v in pairs(results) do
					local charinfo = json.decode(v.charinfo)
					table.insert(data, {
						identifier = v.identifier,
						firstname = charinfo.firstname,
						lastname = charinfo.lastname,
						dateofbirth = charinfo.birthdate,
						sex = charinfo.gender == Config.GenderTable.sqlNames["male"]
								and TRANSLATIONS[Config.Locale].FILES_SEX_MALE
							or charinfo.gender == Config.GenderTable.sqlNames["female"] and TRANSLATIONS[Config.Locale].FILES_SEX_MALE
							or "UNKNOWN",
						wanted = v.wanted,
						dangerous = v.dangerous,
						picture = v.picture,
					})
				end
				cb(data)
			end
		)
	elseif Config.Frameworks.QBox.enabled then
		MySQL.query(
			"SELECT p.citizenid AS identifier, p.charinfo, q.picture, q.wanted, q.dangerous FROM players p LEFT JOIN qf_mdt_database q ON p.citizenid = q.identifier WHERE p.citizenid = ? LIMIT 1",
			{ value },
			function(results)
				local data = {}
				for k, v in pairs(results) do
					local charinfo = json.decode(v.charinfo)
					table.insert(data, {
						identifier = v.identifier,
						firstname = charinfo.firstname,
						lastname = charinfo.lastname,
						dateofbirth = charinfo.birthdate,
						sex = charinfo.gender == Config.GenderTable.sqlNames["male"]
								and TRANSLATIONS[Config.Locale].FILES_SEX_MALE
							or charinfo.gender == Config.GenderTable.sqlNames["female"] and TRANSLATIONS[Config.Locale].FILES_SEX_MALE
							or "UNKNOWN",
						wanted = v.wanted,
						dangerous = v.dangerous,
						picture = v.picture,
					})
				end
				cb(data)
			end
		)
	else
		print(
			"[^2INFO] ^0[^5QF_MDT^0] encountered a problem at [^5SearchCitizenIdentifier^0], please open a ticket on our discord server and wait for help with configuration!"
		)
	end
end

---@param identifier string
---@return VehicleSearched[]
SQL.GetPlayerVehicles = function(identifier)
	if Config.Frameworks.ESX.enabled then
		return MySQL.query.await("SELECT plate, vehicle FROM owned_vehicles WHERE owner = ?", { identifier })
	elseif Config.Frameworks.QBCore.enabled then
		return MySQL.query.await(
			"SELECT plate, vehicle AS model, hash FROM player_vehicles WHERE citizenid = ?",
			{ identifier }
		)
	elseif Config.Frameworks.QBox.enabled then
		return MySQL.query.await(
			"SELECT plate, vehicle AS model, hash FROM player_vehicles WHERE citizenid = ?",
			{ identifier }
		)
	else
		print(
			"[^2INFO] ^0[^5QF_MDT^0] encountered a problem at [^5GetPlayerVehicles^0], please open a ticket on our discord server and wait for help with configuration!"
		)
	end
end

---@class OwnerTable
---@field identifier string
---@field firstname string
---@field lastname string

---@param identifier string
---@return OwnerTable
SQL.GetOwner = function(identifier)
	if Config.Frameworks.ESX.enabled then
		return MySQL.single.await(
			"SELECT identifier, firstname, lastname FROM users WHERE identifier = ?",
			{ identifier }
		)
	elseif Config.Frameworks.QBCore.enabled then
		return MySQL.single.await(
			'SELECT citizenid AS identifier, JSON_UNQUOTE(JSON_EXTRACT(charinfo, "$.firstname")) AS firstname, JSON_UNQUOTE(JSON_EXTRACT(charinfo, "$.lastname")) AS lastname FROM players WHERE citizenid = ?',
			{ identifier }
		)
	elseif Config.Frameworks.QBox.enabled then
		return MySQL.single.await(
			'SELECT citizenid AS identifier, JSON_UNQUOTE(JSON_EXTRACT(charinfo, "$.firstname")) AS firstname, JSON_UNQUOTE(JSON_EXTRACT(charinfo, "$.lastname")) AS lastname FROM players WHERE citizenid = ?',
			{ identifier }
		)
	else
		print(
			"[^2INFO] ^0[^5QF_MDT^0] encountered a problem at [^5GetOwner^0], please open a ticket on our discord server and wait for help with configuration!"
		)
	end
end

---@param identifier string
---@return string
SQL.GetName = function(identifier)
	if Config.Frameworks.ESX.enabled then
		return MySQL.scalar.await(
			'SELECT CONCAT(firstname, " ", lastname) FROM users WHERE identifier = ?',
			{ identifier }
		)
	elseif Config.Frameworks.QBCore.enabled then
		return MySQL.scalar.await(
			'SELECT CONCAT(JSON_UNQUOTE(JSON_EXTRACT(charinfo, "$.firstname")), " ", JSON_UNQUOTE(JSON_EXTRACT(charinfo, "$.lastname"))) FROM players WHERE citizenid = ?',
			{ identifier }
		)
	elseif Config.Frameworks.QBox.enabled then
		return MySQL.scalar.await(
			'SELECT CONCAT(JSON_UNQUOTE(JSON_EXTRACT(charinfo, "$.firstname")), " ", JSON_UNQUOTE(JSON_EXTRACT(charinfo, "$.lastname"))) FROM players WHERE citizenid = ?',
			{ identifier }
		)
	else
		print(
			"[^2INFO] ^0[^5QF_MDT^0] encountered a problem at [^5GetName^0], please open a ticket on our discord server and wait for help with configuration!"
		)
	end
end

---@param plate string
---@return string
SQL.GetVehicleOwnerIdentifier = function(plate)
	if not plate or plate == "" then
		return nil
	end

	-- Chuẩn hoá biển số: cắt khoảng trắng 2 đầu + viết hoa
	local norm = (tostring(plate):gsub("^%s+", ""):gsub("%s+$", "")):upper()
	print("[MDT] GetVehicleOwnerIdentifier IN =", plate)
	-- ƯU TIÊN: cơ chế hiện tại của bạn (vehicle_core -> users)
	local row = MySQL.single.await(
		[[
        SELECT u.identifier AS ident
FROM vehicle_core vc
JOIN users u ON u.id = vc.identifier
WHERE UPPER(TRIM(vc.plate)) = ?
LIMIT 1
    ]],
		{ norm }
	)
	print("[MDT] GetVehicleOwnerIdentifier OUT =", row and row.ident or "nil")
	if row and row.ident and row.ident ~= "" then
		return row.ident
	end

	-- Fallback theo framework gốc nếu không có bản ghi trong vehicle_core
	if Config.Frameworks.ESX.enabled then
		return MySQL.scalar.await("SELECT owner FROM owned_vehicles WHERE plate = ?", { plate })
	elseif Config.Frameworks.QBCore.enabled then
		return MySQL.scalar.await("SELECT citizenid FROM player_vehicles WHERE plate = ?", { plate })
	elseif Config.Frameworks.QBox.enabled then
		return MySQL.scalar.await("SELECT citizenid FROM player_vehicles WHERE plate = ?", { plate })
	else
		print(
			"[^2INFO] ^0[^5QF_MDT^0] encountered a problem at [^5GetVehicleOwnerIdentifier^0], please open a ticket on our discord server and wait for help with configuration!"
		)
	end

	return nil
end

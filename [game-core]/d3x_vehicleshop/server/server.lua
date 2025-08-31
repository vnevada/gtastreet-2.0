local Categories = {}
local Vehicles   = {}

Citizen.CreateThread(function()
	local char = Config.PlateLetters
	char = char + Config.PlateNumbers
	if Config.PlateUseSpace then char = char + 1 end

	if char > 8 then
		print(('d3x_vehicleshop: ^1WARNING^7 plate character count reached, %s/8 characters.'):format(char))
	end
	
end)

function RemoveOwnedVehicle(plate)
	MySQL.Async.execute('DELETE FROM owned_vehicles WHERE plate = @plate', {
		['@plate'] = plate
	})
end

MySQL.ready(function()
	Categories     = MySQL.Sync.fetchAll('SELECT * FROM vehicle_categories')
	local vehicles = MySQL.Sync.fetchAll('SELECT * FROM vehicles WHERE enabled = 1')

	for i=1, #vehicles, 1 do
		local vehicle = vehicles[i]

		for j=1, #Categories, 1 do
			if Categories[j].name == vehicle.category then
				vehicle.categoryLabel = Categories[j].label
				break
			end
		end

		-- ✅ Gắn stock (nếu thiếu thì mặc định là 0)
		vehicle.stock = tonumber(vehicle.stock) or 0

		table.insert(Vehicles, vehicle)
	end

	-- send information after db has loaded, making sure everyone gets vehicle information
	TriggerClientEvent('d3x_vehicleshop:sendCategories', -1, Categories)
	TriggerClientEvent('d3x_vehicleshop:sendVehicles', -1, Vehicles)
end)

function GetRandomVehicles(amount)
	local vehicles = MySQL.Sync.fetchAll('SELECT * FROM vehicles WHERE enabled = 1')
	local randomVehicles = {}

	math.randomseed(os.time())
	for i = 1, amount do
		local index = math.random(1, #vehicles)
		local vehicle = vehicles[index]

		for j=1, #Categories do
			if Categories[j].name == vehicle.category then
				vehicle.categoryLabel = Categories[j].label
				break
			end
		end

		-- ✅ Gắn stock nếu có
		vehicle.stock = tonumber(vehicle.stock) or 0

		table.insert(randomVehicles, vehicle)
	end

	return randomVehicles
end



function MapToRGBColour(colour)
    local r, g, b = nil, nil, nil
    local count = 1
    for token in string.gmatch(colour, "[^%s]+") do
        if r == nil and count == 1 then r = token:gsub(',', '') end
        if g == nil and count == 2 then g = token:gsub(',', '') end
        if b == nil and count == 3 then b = token:gsub(',', '') end
        count = count + 1  
    end
    local colour = {r = r, g = g, b = b}
    return colour
end

function format_int(amount)
	local formatted = amount
	while true do  
		formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1,%2')
		if (k==0) then
			break
		end
	end
	return formatted
end

function GetSQLId(xPlayer)
    local pData = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
    return pData[1].id
end

ESX.RegisterServerCallback('d3x_vehicleshop:buyVehicle', function(src, cb, vehicleModel, color, price)
	local xPlayer = ESX.GetPlayerFromId(src)

	print("[DEBUG] Người chơi:", xPlayer.getName(), "| Mua model:", vehicleModel)

	MySQL.Async.fetchScalar('SELECT stock FROM vehicles WHERE model = @model', {
		['@model'] = vehicleModel
	}, function(stock)
		stock = tonumber(stock) or 0
		print("[DEBUG] Stock hiện tại:", stock)

		if stock <= 0 then
			cb({ success = false, message = 'Xe này đã hết hàng!' })
			return
		end

		if xPlayer.getMoney() < price then
			cb({ success = false, message = 'Không đủ tiền để mua xe!' })
			return
		end

		local chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789'
		local length = 8
		local randomString = ''
		local charTable = {}
		for c in chars:gmatch"." do table.insert(charTable, c) end
		for i = 1, length do randomString = randomString .. charTable[math.random(1, #charTable)] end

		color = string.gsub(color, 'rgb', ''):gsub('%(', ''):gsub('%)', '')
		color = MapToRGBColour(color)
		color = {r = color.r, g = color.g, b = color.b}

		local coords = {
			posX = -58.255501,
			posY = -1108.519653,
			posZ = 26.435665,
			heading = 72.101615905762,
		}
		local vehicleHealth = {
			engine = 1000.0,
			body = 1000.0,
			tank = 1000.0,
		}

		MySQL.insert.await('INSERT INTO vehicle_core (identifier, name, type, plate, status, colour, coords, health) VALUES\n\
			(@identifier, @name, @type, @plate, 0, @colour, @coords, @health)', {
			['@identifier'] = GetSQLId(xPlayer),
			['@name'] = vehicleModel,
			['@type'] = 'personal',
			['@plate'] = randomString,
			['@colour'] = json.encode(color),
			['@coords'] = json.encode(coords),
			['@health'] = json.encode(vehicleHealth)
		})

		xPlayer.removeMoney(price)

		MySQL.Async.execute('UPDATE vehicles SET stock = stock - 1 WHERE model = @model', {
			['@model'] = vehicleModel
		}, function()
			-- ✅ Cập nhật lại Vehicles để khi sendVehicles gửi thì đúng stock mới
			local vehicles = MySQL.Sync.fetchAll('SELECT * FROM vehicles WHERE enabled = 1')
			Vehicles = {} -- clear
			for i=1, #vehicles, 1 do
				local vehicle = vehicles[i]
				for j=1, #Categories, 1 do
					if Categories[j].name == vehicle.category then
						vehicle.categoryLabel = Categories[j].label
						break
					end
				end
				vehicle.stock = tonumber(vehicle.stock) or 0
				table.insert(Vehicles, vehicle)
			end
		end)

		cb({ success = true, plate = randomString })
	end)
end)




ESX.RegisterServerCallback('d3x_vehicleshop:getRandomVehicles', function(source, cb)
	local randomVehicles = GetRandomVehicles(9)
	cb(randomVehicles)
end)

RegisterServerEvent('vehicleshop:server:removevehicle')
AddEventHandler('vehicleshop:server:removevehicle', function (plate)
	local vehicle = GetAllVehicles()

	for i, v in pairs(vehicle) do
		if string.match(GetVehicleNumberPlateText(v), plate) then
			DeleteEntity(v)
		end
	end
end)

RegisterServerEvent("d3x_vehicleshop:RequestVehicleData")
AddEventHandler("d3x_vehicleshop:RequestVehicleData", function()
    local src = source
    MySQL.Async.fetchAll("SELECT * FROM vehicles", {}, function(result)
        TriggerClientEvent("d3x_vehicleshop:ShowVehicleShop", src, result)
    end)
end)


RegisterServerEvent('d3x_vehicleshop:setVehicleOwnedPlayerId')
AddEventHandler('d3x_vehicleshop:setVehicleOwnedPlayerId', function (playerId, vehicleProps)
	local xPlayer = ESX.GetPlayerFromId(playerId)

	MySQL.Async.execute('INSERT INTO owned_vehicles (owner, plate, vehicle) VALUES (@owner, @plate, @vehicle)',
	{
		['@owner']   = xPlayer.identifier,
		['@plate']   = vehicleProps.plate,
		['@vehicle'] = json.encode(vehicleProps)
	}, function (rowsChanged)
		TriggerClientEvent('esx:showNotification', playerId, _U('vehicle_belongs', vehicleProps.plate))
	end) 
end)

RegisterServerEvent('d3x_vehicleshop:setVehicleOwnedSociety')
AddEventHandler('d3x_vehicleshop:setVehicleOwnedSociety', function (society, vehicleProps)
	local _source = source
	local xPlayer = ESX.GetPlayerFromId(_source)

	MySQL.Async.execute('INSERT INTO owned_vehicles (owner, plate, vehicle) VALUES (@owner, @plate, @vehicle)',
	{
		['@owner']   = 'society:' .. society,
		['@plate']   = vehicleProps.plate,
		['@vehicle'] = json.encode(vehicleProps),
	}, function (rowsChanged)

	end)
end)

ESX.RegisterServerCallback('d3x_vehicleshop:getCategories', function (source, cb)
	cb(Categories)
end)

ESX.RegisterServerCallback('d3x_vehicleshop:getVehicles', function (source, cb)
	local vehicles = MySQL.Sync.fetchAll('SELECT * FROM vehicles WHERE enabled = 1')
	for i=1, #vehicles, 1 do
		local vehicle = vehicles[i]
		for j=1, #Categories, 1 do
			if Categories[j].name == vehicle.category then
				vehicle.categoryLabel = Categories[j].label
				break
			end
		end
		vehicle.stock = tonumber(vehicle.stock) or 0
	end

	cb(vehicles)
end)


ESX.RegisterServerCallback('d3x_vehicleshop:getPlayerInventory', function (source, cb)
	local xPlayer = ESX.GetPlayerFromId(source)
	local items   = xPlayer.inventory

	cb({ items = items })
end)

ESX.RegisterServerCallback('d3x_vehicleshop:isPlateTaken', function (source, cb, plate)
	MySQL.Async.fetchAll('SELECT * FROM vehicle_core WHERE plate = @plate', {
		['@plate'] = plate
	}, function (result)
		cb(result[1] ~= nil)
	end)
end)

ESX.RegisterServerCallback('d3x_vehicleshop:retrieveJobVehicles', function (source, cb, type)
	local xPlayer = ESX.GetPlayerFromId(source)

	MySQL.Async.fetchAll('SELECT * FROM owned_vehicles WHERE owner = @owner AND type = @type AND job = @job', {
		['@owner'] = xPlayer.identifier,
		['@type'] = type,
		['@job'] = xPlayer.job.name
	}, function (result)
		cb(result)
	end)
end)

RegisterServerEvent('d3x_vehicleshop:setJobVehicleState')
AddEventHandler('d3x_vehicleshop:setJobVehicleState', function(plate, state)
	local xPlayer = ESX.GetPlayerFromId(source)

	MySQL.Async.execute('UPDATE owned_vehicles SET `stored` = @stored WHERE plate = @plate AND job = @job', {
		['@stored'] = state,
		['@plate'] = plate,
		['@job'] = xPlayer.job.name
	}, function(rowsChanged)
		if rowsChanged == 0 then
			print(('d3x_vehicleshop: %s exploited the garage!'):format(xPlayer.identifier))
		end
	end)
end)

RegisterNetEvent("d3x_vehicleshop:PreviewVehicle")
AddEventHandler("d3x_vehicleshop:PreviewVehicle", function(model)
    local src = source

    -- GỠ BỎ CHẶN BUCKET — vì mỗi người đã ở bucket riêng
    print("[DEBUG] PreviewVehicle request từ người chơi", src, "model:", model)

    -- GỬI ĐẾN CLIENT ĐỂ SPAWN PREVIEW
    TriggerClientEvent("d3x_vehicleshop:SpawnPreviewVehicle", src, model)
end)

RegisterNetEvent("d3x_vehicleshop:SetPreviewBucket")
AddEventHandler("d3x_vehicleshop:SetPreviewBucket", function()
    local src = source
    local bucket = 1000 + src
    SetPlayerRoutingBucket(src, bucket)
    print("[DEBUG] SetPreviewBucket → player", src, "đã vào bucket", bucket)
end)

RegisterNetEvent("d3x_vehicleshop:endTestDrive")
AddEventHandler("d3x_vehicleshop:endTestDrive", function()
    TriggerClientEvent("d3x_vehicleshop:resetTestDrive", source)
end)


RegisterNetEvent("d3x_vehicleshop:ResetBucket")
AddEventHandler("d3x_vehicleshop:ResetBucket", function()
    local src = source
    print("[DEBUG] ResetBucket received from player:", src)
    CreateThread(function()
        Wait(500) -- đợi client hoàn tất tele và xử lý
        SetPlayerRoutingBucket(src, 0)
        print("[DEBUG] [FORCE] Reset bucket for player", src, "→", GetPlayerRoutingBucket(src))
    end)
end)

local lastRun = 0

function IsWednesdayNoonVN()
    local now = os.date("!*t") -- UTC time
    now.hour = now.hour + 7    -- Chuyển sang giờ Việt Nam (GMT+7)

    -- Điều chỉnh khi giờ vượt quá 24
    if now.hour >= 24 then
        now.hour = now.hour - 24
        now.wday = now.wday + 1
        if now.wday > 7 then now.wday = 1 end
    end

    return now.wday == 4 and now.hour == 12 -- Thứ 4 là wday = 4
end

Citizen.CreateThread(function()
    while true do
        Wait(60000) -- kiểm tra mỗi phút

        if IsWednesdayNoonVN() then
            local now = os.time()

            if now - lastRun > 3600 then -- đảm bảo chỉ random 1 lần trong 1 giờ
                print("[VEHICLESHOP] Đang random danh sách xe mới (Thứ 4 12h VN)")

                local randomVehicles = GetRandomVehicles(9)
                Vehicles = randomVehicles -- cập nhật list
                TriggerClientEvent('d3x_vehicleshop:sendVehicles', -1, Vehicles)

                lastRun = now
            end
        end
    end
end)

RegisterServerEvent("d3x_vehicleshop:updateStockBatch")
AddEventHandler("d3x_vehicleshop:updateStockBatch", function(updates)
    if type(updates) ~= "table" then return end

    for _, v in ipairs(updates) do
        local model = type(v.model) == "string" and v.model:lower():gsub("^%s+",""):gsub("%s+$","")
        local stock = tonumber(v.stock)
        if model and stock then
            MySQL.Async.execute([[
                UPDATE vehicles
                SET stock = @stock
                WHERE model = @model
            ]],
            { ['@model'] = model, ['@stock'] = stock },
            function(rows)
                if rows > 0 then
                    print(('[VEHICLESHOP] Stock updated: %s → %d (rows=%d)'):format(model, stock, rows))
                else
                    print(('[VEHICLESHOP][WARN] No row matched for model="%s"'):format(model))
                end
            end)
        end
    end
end)


RegisterNetEvent("d3x_vehicleshop:updateSellList")
AddEventHandler("d3x_vehicleshop:updateSellList", function(model, enabled, price)
    if type(model) == "string" and type(enabled) == "boolean" then
        model  = model:lower():gsub("^%s+", ""):gsub("%s+$", "")  -- trim + lowercase
        price  = tonumber(price) or 0
        local en = enabled and 1 or 0

        MySQL.Async.execute([[
            UPDATE vehicles
            SET enabled = @enabled, price = @price
            WHERE model = @model
        ]],
        { ['@enabled'] = en, ['@price'] = price, ['@model'] = model },
        function(rows)
            print(('[VEHICLESHOP] Bán xe cập nhật: %s → %s, giá: %s$ (rows=%d)')
              :format(model, enabled and "BÁN" or "KHÔNG", price, rows))
        end)
    end
end)

RegisterCommand("checkDirtyModels", function(source)
    if source ~= 0 then
        local xPlayer = ESX.GetPlayerFromId(source)
        if not xPlayer or xPlayer.getGroup() ~= "admin" then
            TriggerClientEvent("chat:addMessage", source, {
                color = {255, 0, 0},
                args = {"System", "Bạn không có quyền dùng lệnh này"}
            })
            return
        end
    end

    MySQL.Async.fetchAll([[
      SELECT model
      FROM vehicles
      WHERE model IS NULL OR model='' OR model<>TRIM(model)
         OR BINARY model REGEXP '[A-Z ]$'
      LIMIT 50
    ]], {}, function(rows)
        for _, r in ipairs(rows) do
            print(('[VEHICLESHOP][DIRTY] model="%s"'):format(r.model or 'NULL'))
        end
    end)
end)

RegisterCommand("adminsellcars", function(source)
    if source ~= 0 then -- Nếu không phải console
        local xPlayer = ESX.GetPlayerFromId(source)
        if not xPlayer or xPlayer.getGroup() ~= "admin" then
            TriggerClientEvent("chat:addMessage", source, {
                color = {255, 0, 0},
                multiline = true,
                args = {"System", "Bạn không có quyền sử dụng lệnh này!"}
            })
            return
        end
    end

    MySQL.Async.fetchAll([[
	SELECT
		TRIM(LOWER(model)) AS model,
		name,
		COALESCE(enabled, 0) AS enabled,
		COALESCE(price, 0) AS price
	FROM vehicles
	ORDER BY name
	]], {}, function(result)
		print(('[VEHICLESHOP] sending %d vehicles to %s'):format(#result, source))
		TriggerClientEvent("showSellManagerUI", source, result)
	end)
end)



RegisterCommand("forcerandomvehicles", function(source, args, rawCommand)
    -- Nếu từ trong game, kiểm tra quyền admin (nếu có)
    if source ~= 0 then
        local xPlayer = ESX.GetPlayerFromId(source)
        if not xPlayer or xPlayer.getGroup() ~= "admin" then
            TriggerClientEvent("chat:addMessage", source, {
                color = {255, 0, 0},
                multiline = true,
                args = {"System", "Bạn không có quyền sử dụng lệnh này!"}
            })
            return
        end
    end

    print("[ADMIN] Đang ép random danh sách xe...")

    local randomVehicles = GetRandomVehicles(9)
    Vehicles = randomVehicles
    TriggerClientEvent('d3x_vehicleshop:sendVehicles', -1, Vehicles)

    print("[ADMIN] Danh sách xe đã được random và gửi cho client.")
end, false)


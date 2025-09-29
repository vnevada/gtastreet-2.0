



function Initialized()
	if Config.framework == 'ESX' then
		ESX = exports['es_extended']:getSharedObject()
		RegisterServerCallBack_ = function(...)
			ESX.RegisterServerCallback(...)
		end
	
	elseif Config.framework == 'QBCORE' then
		QBCore = exports['qb-core']:GetCoreObject()
		RegisterServerCallBack_ =  function(...)
			QBCore.Functions.CreateCallback(...)
		end
		
	end
end





function GetPlayerFromId(src)
	self = {}
	self.src = src
	if Config.framework == 'ESX' then
		selfcore = {}
		selfcore.data = ESX.GetPlayerFromId(self.src)

		if selfcore.data == nil then 
			return nil
		end
		selfcore.data.getMoney = function(value)
			local money = selfcore.data.getAccount('money').money
			return money
		end
		selfcore.data.getBank = function(value)
			local money = selfcore.data.getAccount('bank').money
			return money
		end

		selfcore.data.removeMoney = function(value)
			selfcore.data.removeAccountMoney('money', tonumber(value))
		return true
		end
		selfcore.data.removeBank = function(value)
			selfcore.data.removeAccountMoney('bank', tonumber(value))

		  return true
		end

		selfcore.data.addMoney = function(value)
			selfcore.data.addAccountMoney('money', tonumber(value))
			return true
		end
		
		selfcore.data.addBank = function(value)
			selfcore.data.addAccountMoney('bank', tonumber(value))
			return true
		end

	
		selfcore.data.getPlayerName = function()
		  return selfcore.data.getName()
		end
		selfcore.data.getBirthDate = function()
			return selfcore.data.variables.dateofbirth
		end

		selfcore.data.additem = function(item,count,metadata)

			if Config.inventory == 'esx' then 
				selfcore.data.addInventoryItem(tostring(item), tonumber(count), metadata)
			elseif Config.inventory == 'ox' then 
				exports.ox_inventory:AddItem(self.src, tostring(item), tonumber(count), metadata)
			elseif Config.inventory == 'qs' then 
				exports['qs-inventory']:AddItem(self.src, tostring(item), tonumber(count), metadata)
			end
			
			

		  return true
		end

		
		selfcore.data.removeitem = function(come)

			if Config.inventory == 'esx' then 
				selfcore.data.removeInventoryItem(come, 1)
			elseif Config.inventory == 'ox' then 
				exports.ox_inventory:RemoveItem(self.src, tostring(come), 1, false)
			elseif Config.inventory == 'qs' then 
				exports['qs-inventory']:RemoveItem(self.src, tostring(come), 1, false)
			end

			
			
		  return true
		end

		selfcore.data.getplayerjob = function()
		  return selfcore.data.getJob().name
		end

        selfcore.data.getplayergrade = function()
		  return selfcore.data.getJob().grade
		end


		return selfcore.data
	elseif Config.framework == 'QBCORE' then
		selfcore = {}
		selfcore.data = QBCore.Functions.GetPlayer(self.src)
		
		if selfcore.data == nil then 
			return nil
		end
		
		if selfcore.data.identifier == nil then
			selfcore.data.identifier = selfcore.data.PlayerData.citizenid
		end
		if selfcore.data.job == nil then
			selfcore.data.job = selfcore.data.PlayerData.job
		end
		selfcore.data.getGroup = function(src)
			return QBCore.Functions.HasPermission(src, 'god')
		end
		selfcore.data.getMoney = function(value)
			return selfcore.data.PlayerData.money['cash']
		end

		selfcore.data.getBank = function(value)
			return selfcore.data.PlayerData.money['bank']
		end
		selfcore.data.removeMoney = function(value)
				QBCore.Functions.GetPlayer(tonumber(self.src)).Functions.RemoveMoney('cash',tonumber(value))
			return true
		end
		selfcore.data.removeBank = function(value)
			QBCore.Functions.GetPlayer(tonumber(self.src)).Functions.RemoveMoney('bank',tonumber(value))
		   return true
	    end

		selfcore.data.addMoney = function(value)
			QBCore.Functions.GetPlayer(tonumber(self.src)).Functions.AddMoney('cash', tonumber(value))
			return true
		end
		
		selfcore.data.addBank = function(value)
			QBCore.Functions.GetPlayer(tonumber(self.src)).Functions.AddMoney('bank', tonumber(value))
			return true
		end

		selfcore.data.getPlayerName = function()
			return selfcore.data.PlayerData.charinfo.firstname .. " " .. selfcore.data.PlayerData.charinfo.lastname
		end

		selfcore.data.getBirthDate = function()
			return selfcore.data.PlayerData.charinfo.birthdate
		end

		selfcore.data.additem = function(item,count,metadata)

			if Config.inventory == 'qb' then 
				selfcore.data.Functions.AddItem(tostring(item), tonumber(count), false, metadata)
		
			elseif Config.inventory == 'ox' then 
				exports.ox_inventory:AddItem(self.src, tostring(item), tonumber(count), metadata)
			end
			
			

		  return true
		end

		selfcore.data.removeitem = function(come)
			
			
			if Config.inventory == 'qb' then 
				exports['qb-inventory']:RemoveItem(self.src, come, 1, false, "sds")
			elseif Config.inventory == 'ox' then 
				exports.ox_inventory:RemoveItem(self.src, tostring(come), 1, metadata)
			end
			

		  return true
		end

		selfcore.data.getplayerjob = function()
			return selfcore.data.PlayerData.job.name
		end

        selfcore.data.getplayergrade = function()
			return selfcore.data.PlayerData.job.grade.level
		end
		
		
		return selfcore.data
	end
end



function CustomsSQL(plugin, type, query, var)
    if type == 'fetchAll' and plugin == 'mysql-async' then
        local result = MySQL.Sync.fetchAll(query, var)
        return result
    end

    if type == 'execute' and plugin == 'mysql-async' then
        MySQL.Sync.execute(query, var)
    end

    if type == 'fetchAll' and plugin == 'ghmattisql' then
        local data = nil
        exports.ghmattimysql:execute(query, var, function(result)
            data = result
        end)
        while data == nil do Wait(0) end
        return data
    end

    if type == 'execute' and plugin == 'ghmattisql' then
        exports.ghmattimysql:execute(query, var)
    end

    if type == 'fetchAll' and plugin == 'oxmysql' then
        local result = exports.oxmysql:fetchSync(query, var)
        return result
    end

    if type == 'execute' and plugin == 'oxmysql' then
        exports.oxmysql:execute(query, var)
    end


    if type == 'insert' and plugin == 'oxmysql' then
        local id = exports.oxmysql:insertSync(query, var)
        return id
    end

    if type == 'insert' and plugin == 'mysql-async' then
        
        print('^1[CustomsSQL] mysql-async does not support insertSync. Use oxmysql or switch to manual ID generation.^0')
        return nil
    end

    if type == 'insert' and plugin == 'ghmattisql' then
       
        print('^1[CustomsSQL] ghmattisql does not support insertSync. Use oxmysql or switch to manual ID generation.^0')
        return nil
    end
end

------------------------------------ GET VEHICLE DATA FUNCT--------------------------------------------------------------------------


function GetPlayerVehicles(source)
    local src = source 
    local identifier = GetPlayerFromId(src).identifier
    if not identifier then return {} end

    local query = string.format("SELECT * FROM %s WHERE %s = @identifier", Config.DataType, Config.Columns.identifier)
    local result = CustomsSQL(Config.SQLPlugin, 'fetchAll', query, {
        ['@identifier'] = identifier
    })

    return result or {}
end


function GetOutsideVehicles(source)
    local src = source
    local identifier = GetPlayerFromId(src).identifier
    if not identifier then return {} end

    local tableName = Config.DataType
    local identCol = Config.Columns.identifier or "owner"
    local plateCol = Config.Columns.plate or "plate"
    local vehicleCol = Config.Columns.vehicle or "vehicle"

    local condition = ""

    -- ESX system (owned_vehicles)
    if tableName == "owned_vehicles" then
        condition = "(stored = 0 OR stored = 2)"

    -- QB system (player_vehicles)
    elseif tableName == "player_vehicles" then
        condition = "(state = 0 OR state = 2)"

    else
        -- Custom system varsayımı
        condition = "(state = 0 OR state = 2)"
    end

    local query = string.format([[
        SELECT * FROM %s
        WHERE %s = @identifier AND %s
    ]], tableName, identCol, condition)

    local result = CustomsSQL(Config.SQLPlugin, 'fetchAll', query, {
        ['@identifier'] = identifier
    })

    local vehicles = {}

    for _, row in pairs(result or {}) do
        local vehicleData = row[vehicleCol] and json.decode(row[vehicleCol])
        local plate = row[plateCol]

        if vehicleData and plate then
            vehicleData.plate = plate
            vehicleData.displayname = vehicleData.displayname or GetDisplayNameFromVehicleModel(vehicleData.model)

            vehicleData.impoundPrice = GetImpoundPrice(row)
			
            if GetAllVehicleFromPool(plate) == false then
                table.insert(vehicles, vehicleData)
            end
        end
    end

    return vehicles
end

function GetImpoundPrice(row)
    local price

    if Config.DataType == "owned_vehicles" then
        
        price = row.impound_price or 0

    elseif Config.DataType == "player_vehicles" then
        
        price = row.depotprice or 0
    else
       
        price = row.impound or 0
    end

   
    if not price or price <= 0 then
        price = Config.DefaultImpoundPrice or 1000
    end

    return price
end


function UpdateOwnedVehicle(garageid, vehicleProps, state)
    if Config.DataType == "owned_vehicles" then
        local tableName = Config.DataType                      
        local plateCol = Config.Columns.plate or "plate"       
        local vehicleCol = Config.Columns.vehicle or "vehicle"
		if state == 0 then 
			garageid = nil
		end

        local query = string.format([[
            UPDATE %s
            SET %s = @vehicle,
                stored = @stored,
                parking = @parking,
                pound = @impound
            WHERE %s = @plate
        ]], tableName, vehicleCol, plateCol)

        return CustomsSQL(Config.SQLPlugin, 'execute', query, {
            ['@vehicle'] = json.encode(vehicleProps),
            ['@stored'] = state,
            ['@parking'] = garageid,
            ['@impound'] = 0,
            ['@plate'] = vehicleProps.plate
        })

    elseif Config.DataType == "player_vehicles" then
        local query = [[
            UPDATE player_vehicles
            SET garage = @garage,
                state = @state,
                mods = @mods
            WHERE plate = @plate
        ]]

        return CustomsSQL(Config.SQLPlugin, 'execute', query, {
            ['@garage'] = garageid,
            ['@state'] = state,
            ['@mods'] = json.encode(vehicleProps),
            ['@plate'] = vehicleProps.plate
        })

    elseif Config.DataType == "vehicle_core" then
        local tableName = Config.DataType                      
        local plateCol = Config.Columns.plate or "plate"       
        local vehicleCol = Config.Columns.vehicle or "vehicle"
		if state == 0 then 
			garageid = nil
		end

        local query = string.format([[
            UPDATE %s
            SET %s = @vehicle,
                stored = @stored,
                parking = @parking,
                pound = @impound
            WHERE %s = @plate
        ]], tableName, vehicleCol, plateCol)

        return CustomsSQL(Config.SQLPlugin, 'execute', query, {
            ['@vehicle'] = json.encode(vehicleProps),
            ['@stored'] = state,
            ['@parking'] = garageid,
            ['@impound'] = 0,
            ['@plate'] = vehicleProps.plate
        })

    else
        print("[WARNING] Unknown DataType in UpdateOwnedVehicle: " .. tostring(Config.DataType))
        return nil
    end
end


function GetVehicleByPlate(plate)
    if not plate then return false end

    local query = string.format("SELECT * FROM %s WHERE %s = @plate", Config.DataType, Config.Columns.plate)
    local result = CustomsSQL(Config.SQLPlugin, 'fetchAll', query, {
        ['@plate'] = plate
    })

    if result and #result > 0 then
        return result[1]
    else
        return false
    end
end


function UpdateVehicleOwnership(plate, identifier)
    if Config.DataType == "owned_vehicles" then
        CustomsSQL(Config.SQLPlugin, 'execute', [[
            UPDATE owned_vehicles SET owner = @identifier WHERE plate = @plate
        ]], {
            ['@identifier'] = identifier,
            ['@plate'] = plate
        })

    elseif Config.DataType == "player_vehicles" then
        CustomsSQL(Config.SQLPlugin, 'execute', [[
            UPDATE player_vehicles SET citizenid = @identifier WHERE plate = @plate
        ]], {
            ['@identifier'] = identifier,
            ['@plate'] = plate
        })

    elseif Config.DataType == "vehicle_core" then
        CustomsSQL(Config.SQLPlugin, 'execute', [[
            UPDATE vehicle_core SET owner = @identifier WHERE plate = @plate
        ]], {
            ['@identifier'] = identifier,
            ['@plate'] = plate
        })

    else
        print("[WARNING] Unknown Config.DataType in UpdateVehicleOwnership: " .. tostring(Config.DataType))
    end
end


function GetAllVehicles()
    local query = string.format("SELECT * FROM %s", Config.DataType)
    local result = CustomsSQL(Config.SQLPlugin, 'fetchAll', query, {})

    return result or {}
end


function UpdateVehicleModsOnly(vehicleProps)
    if not vehicleProps.plate then
        print("[ERROR] Vehicle plate is missing!")
        return
    end

    if Config.DataType == "owned_vehicles" then
        
        local tableName = Config.DataType
        local plateCol = Config.Columns.plate or "plate"
        local vehicleCol = Config.Columns.vehicle or "vehicle"

        local query = string.format([[
            UPDATE %s
            SET %s = @vehicle
            WHERE %s = @plate
        ]], tableName, vehicleCol, plateCol)

        return CustomsSQL(Config.SQLPlugin, 'execute', query, {
            ['@vehicle'] = json.encode(vehicleProps),
            ['@plate'] = vehicleProps.plate
        })

    elseif Config.DataType == "player_vehicles" then
        local query = [[
            UPDATE player_vehicles
            SET mods = @mods
            WHERE plate = @plate
        ]]

        return CustomsSQL(Config.SQLPlugin, 'execute', query, {
            ['@mods'] = json.encode(vehicleProps),
            ['@plate'] = vehicleProps.plate
        })
    elseif Config.DataType == 'vehicle_core' then
        local query = [[
            UPDATE vehicle_core
            SET mods = @mods
            WHERE plate = @plate
        ]]

        return CustomsSQL(Config.SQLPlugin, 'execute', query, {
            ['@mods'] = json.encode(vehicleProps),
            ['@plate'] = vehicleProps.plate
        })

    else
        print("[WARNING] Unknown DataType in UpdateVehicleModsOnly: " .. tostring(Config.DataType))
        return nil
    end
end




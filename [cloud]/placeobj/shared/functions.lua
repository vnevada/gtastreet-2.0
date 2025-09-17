if Config.Framework == "qbcore" then
    QBCore = exports['qb-core']:GetCoreObject()
end


-----------------------------------------------------------------------------------------------------------------------------------------
-- FUNCTIONS
-----------------------------------------------------------------------------------------------------------------------------------------


function DumpTable(tbl, indent)
    indent = indent or 0
    local spacing = string.rep("  ", indent)

    if type(tbl) ~= "table" then
        print(spacing .. tostring(tbl))
        return
    end

    for k, v in pairs(tbl) do
        if type(v) == "table" then
            print(spacing .. tostring(k) .. " = {")
            DumpTable(v, indent + 1)
            print(spacing .. "}")
        else
            print(spacing .. tostring(k) .. " = " .. tostring(v))
        end
    end
end

Framework = {
	["standalone"] = {
		Identifier = function(source)
			-- Basic identifier, for example license
			local ids = GetPlayerIdentifiers(source)
			for _, id in pairs(ids) do
				if id:find("license:") then
					return id
				end
			end
			return "unknown:"..source
		end,

		Permission = function(source, Permission)
			-- Always allow
			return true
		end,

		AddItem = function(source, Item, Amount)
			-- Do nothing (or hook into your own inventory)
			return true
		end,

		RemoveItem = function(source, Item, Amount)
			-- Always succeed (or check your own inventory system)
			return true
		end,

		CanCarryItem = function(source, Item, Amount)
			return true
		end,

		CountItem = function(source, Item)
			return 0
		end,

		Connect = function()
			AddEventHandler("playerJoining", function()
				local src = source
				TriggerEvent("placeobj:server:Connect", src)
			end)
		end
	},
	["qbcore"] = {
		Identifier = function(source)
			local Player = QBCore.Functions.GetPlayer(source)
			if Player and Player.PlayerData then
				return Player.PlayerData.citizenid
			end
			return nil
		end,

		Permission = function(source, Permission)
			
			if not Permission or Permission == "" then
				return true
			end

			
			return QBCore.Functions.HasPermission(source, Permission) or false
		end,

		AddItem = function(source, Item, Amount)
			local Player = QBCore.Functions.GetPlayer(source)
			if Player then
				return Player.Functions.AddItem(Item, Amount)
			end
			return false
		end,

		RemoveItem = function(source, Item, Amount)
			local Player = QBCore.Functions.GetPlayer(source)
			if not Player then return false end

			local itemData = Player.Functions.GetItemByName(Item)
			if itemData and itemData.amount and itemData.amount >= Amount then
				Player.Functions.RemoveItem(Item, Amount)
				return true
			end

			return false
		end,

		CanCarryItem = function(source, Item, Amount)
			local Player = QBCore.Functions.GetPlayer(source)
			if not Player then return false end

			
			
			return true
		end,

		CountItem = function(source, Item)
			local Player = QBCore.Functions.GetPlayer(source)
			if not Player then return 0 end

			local itemData = Player.Functions.GetItemByName(Item)
			if itemData and itemData.amount then
				return itemData.amount
			end
			return 0
		end,

		Connect = function()
			RegisterNetEvent("QBCore:Server:OnPlayerLoaded", function()
				local src = source
				if src then
					TriggerEvent("placeobj:server:Connect", src)
				end
			end)
		end
	},


	["esx"] = {
		Identifier = function(source)
			local Player = ESX.GetPlayerFromId(source)
			return Player.identifier
		end,

        Permission = function(source,Permission)
			local Player = ESX.GetPlayerFromId(source)
			return Player.getGroup() == Permission
		end,

		AddItem = function(source,Item,Amount)
			local Player = ESX.GetPlayerFromId(source)
			Player.addInventoryItem(Item,Amount)
		end,

		RemoveItem = function(source,Item,Amount)
			local Player = ESX.GetPlayerFromId(source)
			local Consult = Player.getInventoryItem(Item)
			if Consult.count >= Amount then
				Player.removeInventoryItem(Item,Amount)
				return true
			end

			return false
        end,

		CanCarryItem = function(source,Item,Amount)
			return true
		end,

		CountItem = function(source,Item)
			local Amount = 0
			local Player = ESX.GetPlayerFromId(source)
			local Consult = Player.getInventoryItem(Item)
			if Consult and Consult.count then
				Amount = Consult.count
			end

			return Amount
		end,

		Connect = function()
			RegisterNetEvent("esx:playerLoaded",function(playerId,xPlayer)
                TriggerEvent("placeobj:server:Connect",playerId)
            end)
		end
	},
    ["flexin"] = {
		Identifier = function(source)
			return vRP.Passport(source)
		end,

        Permission = function(source,Permission)
			local Identifier = vRP.Passport(source)
			return vRP.HasGroup(Identifier,Permission)
		end,

        AddItem = function(source,Item,Amount)
			return exports.ox_inventory:AddItem(source,Item,Amount)
		end,

		RemoveItem = function(source,Item,Amount)
			return exports.ox_inventory:RemoveItem(source,Item,Amount)
		end,

		CanCarryItem = function(source,Item,Amount)
			return exports.ox_inventory:CanCarryItem(source,Item,Amount)
		end,

		CountItem = function(source,Item)
			return exports.ox_inventory:Search(source,"count",Item)
		end,

		Connect = function()
			RegisterNetEvent("Connect",function(Passport,source)
                TriggerEvent("placeobj:server:Connect",source)
            end)
		end
	},
	["creative_network"] = {
		Identifier = function(source)
			return vRP.Passport(source)
		end,

        Permission = function(source,Permission)
			local Identifier = vRP.Passport(source)
			return vRP.HasGroup(Identifier,Permission)
		end,

        AddItem = function(source,Item,Amount)
			local Identifier = vRP.Passport(source)
			return vRP.GenerateItem(Identifier,Item,Amount,true)
		end,

		RemoveItem = function(source,Item,Amount)
			local Identifier = vRP.Passport(source)
			return vRP.TakeItem(Identifier,Item,Amount,true)
		end,

		CanCarryItem = function(source,Item,Amount)
			local Identifier = vRP.Passport(source)
			return (vRP.InventoryWeight(Identifier) + itemWeight(Item) * Amount) <= vRP.GetWeight(Identifier)
		end,

		CountItem = function(source,Item)
			local Identifier = vRP.Passport(source)
			return vRP.InventoryItemAmount(Identifier,Item)[1]
		end,

		Connect = function()
			RegisterNetEvent("Connect",function(Passport,source)
                TriggerEvent("placeobj:server:Connect",source)
            end)
		end
	},
	["creative_v5"] = {
		Identifier = function(source)
			return vRP.getUserId(source)
		end,

        Permission = function(source,Permission)
			local Identifier = vRP.getUserId(source)
			return vRP.hasGroup(Identifier,Permission)
		end,

        AddItem = function(source,Item,Amount)
			local Identifier = vRP.getUserId(source)
			return vRP.generateItem(Identifier,Item,Amount,true)
		end,

		RemoveItem = function(source,Item,Amount)
			local Identifier = vRP.getUserId(source)
			return vRP.tryGetInventoryItem(Identifier,Item,Amount,true)
		end,

		CanCarryItem = function(source,Item,Amount)
			local Identifier = vRP.getUserId(source)
			return (vRP.inventoryWeight(Identifier) + itemWeight(Item) * Amount) <= vRP.getWeight(Identifier)
		end,

		CountItem = function(source,Item)
            local Identifier = vRP.getUserId(source)
			return vRP.getInventoryItemAmount(Identifier,Item)[1]
		end,

		Connect = function()
			RegisterNetEvent("playerConnect",function(Passport,source)
                TriggerEvent("placeobj:server:Connect",source)
            end)
		end
	},
	["vrpex"] = {
		Identifier = function(source)
			return vRP.getUserId(source)
		end,

        Permission = function(source,Permission)
			local Identifier = vRP.getUserId(source)
			return vRP.hasPermission(Identifier,Permission)
		end,

        AddItem = function(source,Item,Amount)
			local Identifier = vRP.getUserId(source)
			return vRP.giveInventoryItem(Identifier,Item,Amount,true)
		end,

		RemoveItem = function(source,Item,Amount)
			local Identifier = vRP.getUserId(source)
			return vRP.tryGetInventoryItem(Identifier,Item,Amount,false)
		end,

		CanCarryItem = function(source,Item,Amount)
			local Identifier = vRP.getUserId(source)
			return (vRP.getInventoryWeight(Identifier) + vRP.getItemWeight(Item) * Amount) <= vRP.getInventoryMaxWeight(Identifier)
		end,

		CountItem = function(source,Item)
            local Identifier = vRP.getUserId(source)
			return vRP.getInventoryItemAmount(Identifier,Item)
		end,

		Connect = function()
			RegisterNetEvent("playerJoining",function()
				local src = source
                TriggerEvent("placeobj:server:Connect",src)
            end)
		end
	}
}

Functions = Framework[Config.Framework] or {}
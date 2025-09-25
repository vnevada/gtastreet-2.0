Database = {}
Database.VehiclesTable = "vehicle_core"  -- "player_vehicles" in qb/qbox or "owned_vehicles" in ESX
Database.OwnerColumn = "identifier"  -- "citizenid" in qb/qbox or "owner" in ESX
Database.ModsColumn = "mods"    -- column where vehicle mods are stored, "vehicle" in ESX and "mods" for qb/qbox
Database.ModelColumn = "name"    -- "vehicle" for qb/qbox and "model" in ESX (import esx_db.sql first!!)
Database.PlatesColumn = "plate" -- Plate column

CreateThread(function()
    Config = Config or {}
    while not Config.Framework do Wait(1) end
    if Config.Framework == "esx" then
        Database.VehiclesTable = "owned_vehicles"
        Database.OwnerColumn = "owner"
        Database.ModsColumn = "vehicle"
        Database.ModelColumn = "model"
    end
end)


-- NOTE Edit [cloud]\av_dealership\server\editable\_functions.lua
-- function generatePlate()
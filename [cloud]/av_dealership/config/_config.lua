Config = {}
Config.Debug = false -- Use it to find and debug possible errors, it will print info client and server side
Config.ZonesDebug = false -- Use it to draw the interactive zones for debug only
Config.AdminCommand = "admin:dealership" -- Command used to open the admin panel /admin:dealership by default
Config.AdminGroups = {"group.admin", "group.god"} -- Admin groups with access to AdminCommand, groups are based on your ACE Permissions
Config.TargetSystem = "ox_target" -- Available options: "qb-target", "ox_target" or false (without " " Config.TargetSystem = false) to use TextUI
Config.BankAccount = "bank" -- Account used to add/remove money from players when adding/removing funds to a dealership
Config.PlayerCommand = "paycar" -- Command for players to pay their financing / you can set to false (without " ") and just use the finance desk zones
Config.UseFrameworkVehicles = false -- true it will import the vehicles (and info) from Core.Shared.Vehicles table (qb and qbox) / ESX WILL NOT RETURN ANY VEHICLES
Config.SpeedUnit = "mph" -- "mph" or "kph" (miles or kilometers)
Config.BlipsAlwaysOn = true -- true will make dealerships available by default, they still can turn it off/on
Config.DisableVehiclesWithWeapons = true -- If true it will ignore all vehicles with weapons
Config.ShowroomRenderDistance = 100 -- Distance between you and the showroom so the vehicles can be rendered
Config.UnemployedJobName = "unemployed" -- If a player gets fired he will get this job
Config.BossGrades = { -- This only applies for ESX, many ppl uses different boss grade names (boss, owner, chief, etc) add them here
    ['boss'] = true,
    ['owner'] = true,
}
Config.blacklisted = { -- Import All will ignore the vehicles that belongs to this categories
    ["10"] = true, --industrial
    ["11"] = true, --utility
    ["17"] = true, --service
    ["18"] = true, --emergency
    ["19"] = true, --military
    ["21"] = true, --trains
}
Config.AvailableAccounts = {
    {value = "bank", label = "Bank Account", canUse = function() return true end},
    {value = "money", label = "Cash", canUse = function() return true end}, -- change value to money if using esx
    -- Make sure to edit server/editable/_framework > getSociety() and removeSociety() functions to work with your society script
    -- Uncomment the following option if u want players with boss grade be able to play vehicles using society funds:

--    {value = "society", label = "Society Funds", canUse = function() return isBoss() end},
}
function dbug(...)
    if Config.Debug then print('^3[DEBUG]^7', ...) end
end

function warn(...)
    print('^1[WARNING]^7', ...)
end
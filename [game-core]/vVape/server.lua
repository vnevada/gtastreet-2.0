


RegisterNetEvent("Vape:Failure")
RegisterServerEvent("eff_smokes")

-- if Config.VapePermission == true then
-- 	RegisterCommand("vape", function(source, args, rawCommand)
-- 		if IsPlayerAceAllowed(source, Config.PermissionsGroup) then
-- 			if (tostring(args[1]) == "start") then
-- 				TriggerClientEvent("Vape:StartVaping", source, 0)
-- 			elseif (tostring(args[1]) == "stop") then
-- 				TriggerClientEvent("Vape:StopVaping", source, 0)
-- 			elseif (tostring(args[1])) ~= nil then
-- 				TriggerClientEvent("chatMessage", source, "^1 Vaping: Error, Wrong Command must use /vape <start/stop>")
-- 			end
-- 			if Config.Debug then
-- 				if (tostring(args[1]) == "fix") then
-- 					TriggerClientEvent("Vape:VapeAnimFix", source, 0)
-- 				elseif (tostring(args[1]) == "drag") then
-- 					TriggerClientEvent("Vape:Drag", source, 0)
-- 				end
-- 			end
-- 		else
-- 			TriggerClientEvent("chatMessage", source, Config.InsufficientMessage)
-- 		end
-- 	end)
-- else
-- 	RegisterCommand("vape", function(source, args, rawCommand)
-- 		if (tostring(args[1]) == "start") then
-- 			TriggerClientEvent("Vape:StartVaping", source, 0)
-- 		elseif (tostring(args[1]) == "stop") then
-- 			TriggerClientEvent("Vape:StopVaping", source, 0)
-- 		elseif (tostring(args[1])) ~= nil then
-- 			TriggerClientEvent("chatMessage", source, "^1 Vaping: Error, Wrong Command must use /vape <start/stop>")
-- 		end
-- 		if Config.Debug then
-- 			if (tostring(args[1]) == "fix") then
-- 				TriggerClientEvent("Vape:VapeAnimFix", source, 0)
-- 			elseif (tostring(args[1]) == "drag") then
-- 				TriggerClientEvent("Vape:Drag", source, 0)
-- 			end
-- 		end
-- 	end)
-- end

AddEventHandler("Vape:Failure", function()
	_s = source
	Player = GetPlayerName(_s)
	TriggerClientEvent("chatMessage", -1, " ^3>>> ^2Well, it seems that ^4@"..Player.."^2's vape has exploded in their face, The odds of that are ^31 ^2in ^310,594")
end)



RegisterNetEvent("vVape:server:eff_smokes")
AddEventHandler("vVape:server:eff_smokes", function(entity)
	local xPlayer = ESX.GetPlayerFromId(source)
    local pCoords   = xPlayer.getCoords()
    local playerCoords = vec3(pCoords.x, pCoords.y, pCoords.z)
    for i, v in pairs(GetPlayers()) do
        local xTarget = ESX.GetPlayerFromId(v)
        if xTarget then
            local xCoords   = xTarget.getCoords()
            local targetCoords = vector3(xCoords.x, xCoords.y, xCoords.z)
            local dist      = #(targetCoords - playerCoords)
            if dist < 10 then
                TriggerClientEvent("vVape:client:c_eff_smokes", v, entity)
            end
        end
    end
end)

local allEvents = {
    ["vVape:server:UpdateDurability"]   = false,
}
local fiveguard_resource = ""
AddEventHandler("fg:ExportsLoaded", function(fiveguard_res, res)
    if res == "*" or res == GetCurrentResourceName() then
        fiveguard_resource = fiveguard_res
        for event,cross_scripts in pairs(allEvents) do
            local retval, errorText = exports[fiveguard_res]:RegisterSafeEvent(event, {
                ban = true,
                log = true
            }, cross_scripts)
            if not retval then
                print("[fiveguard safe-events] "..errorText)
            end
        end
    end
end)


RegisterServerEvent('vVape:server:UpdateDurability', function(slot, durability)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end
    local ox_inventory = exports.ox_inventory
 
    ox_inventory:SetDurability(source, slot, durability)
end)
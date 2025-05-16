-- RegisterCommand("repair",function(source, args)
-- 	CancelEvent()
-- 		TriggerClientEvent('iens:repair', source)
-- end,false)

RegisterServerEvent('RealisticVehicleFailure:server:RemoveMoney', function(playerId, value)
    exports.ox_inventory:RemoveItem(playerId, 'money', value)
end)

lib.callback.register('RealisticVehicleFailure:client:GetTime', function()
    return tonumber(os.date('%H'))
end)

-- Citizen.CreateThread(function()
-- 	while true do
-- 		Wait(1000)
-- 		local vehicle = GetAllVehicles()
-- 		for i = 1, #vehicle, 1 do
-- 			if DoesEntityExist(vehicle[i]) then
-- 				if Entity(vehicle[i]).state.RepairTimeleft ~= nil then
-- 					if Entity(vehicle[i]).state.RepairTimeleft >= 0 then

-- 						for _, item in pairs(repairCfg.zone) do
-- 							local coords = vector3(item.x, item.y, item.z)
-- 							local distance = #(coords - GetEntityCoords(vehicle[i]))
-- 							if distance <= 5 then
-- 								local timeLeft = Entity(vehicle[i]).state.RepairTimeleft
-- 								if timeLeft > 0 then
-- 									Entity(vehicle[i]).state:set('RepairTimeleft', timeLeft - 1, true)
-- 								else
-- 									Entity(vehicle[i]).state:set('RepairTimeleft', -1, true)
-- 									Entity(vehicle[i]).state:set('RepairVehicle', false, true)
-- 									TriggerClientEvent('RealisticVehicleFailure:client:CompleteRepair', -1, GetVehicleNumberPlateText(vehicle[i]), true)
-- 									Wait(1000)
-- 								end
-- 							else
-- 								Entity(vehicle[i]).state:set('RepairTimeleft', -1, true)
-- 								Entity(vehicle[i]).state:set('RepairVehicle', false, true)
-- 								TriggerClientEvent('RealisticVehicleFailure:client:CompleteRepair', -1, GetVehicleNumberPlateText(vehicle[i]), false)
-- 								Wait(1000)
-- 							end
-- 						end
-- 					end
-- 				end
-- 			end
-- 		end
-- 	end
-- end)


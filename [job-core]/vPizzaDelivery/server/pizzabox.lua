local ox_inventory = exports.ox_inventory

CreateThread(function()
	while GetResourceState('ox_inventory') ~= 'started' do Wait(500) end
	local swapHook = ox_inventory:registerHook('swapItems', function(payload)
		local start, destination, move_type = payload.fromInventory, payload.toInventory, payload.toType

        local results = false
        for i, v in pairs(GetAllVehicles()) do
            if string.gmatch(GetVehicleNumberPlateText(v), payload.toInventory) then
                for model, status in pairs(Config.VehiclesAllow) do
                    if status then
                        if GetEntityModel(v) == model then
                            results = true
                            break
                        end
                    end
                end
            end
        end

        if type(start) == 'number' then
            local xPlayer = ESX.GetPlayerFromId(start)
            if xPlayer then
                if results and Player(start).state.sideJob == Config.JobName then
                    TriggerClientEvent('PizzaDelivery:client:FindHouse', start)
                end
            end
        end

        return results

	end, {
		print = false,
		itemFilter = {
			pizzabox = true,
		},
	})
end)
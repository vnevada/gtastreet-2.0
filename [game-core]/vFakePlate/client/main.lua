exports('PlacePlate', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
		if data then
            PlacePlate()
		end
	end)
end)

RegisterCommand('fakeplate', function(source)
    if v:GetPlayerAdmin() < 5 then return v:noAccess(5) end

    PlacePlate()
end)

RegisterCommand('removeplate', function(source)
    if v:GetPlayerAdmin() < 5 then return v:noAccess(5) end

    RemovePlate()
end)
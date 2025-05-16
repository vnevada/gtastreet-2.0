exports('Standard', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
		if data then            
			InstallAlarm('Standard Alarm')
		end
	end)
end)

exports('Advanced', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
		if data then
			InstallAlarm('Advanced Alarm')
		end
	end)
end)

exports('HighClass', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
		if data then
			InstallAlarm('High-class Alarm')
		end
	end)
end)


exports('StandardLock', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
		if data then            
			InstallLock('Standard Lock')
		end
	end)
end)

exports('AdvancedLock', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
		if data then
			InstallLock('Advanced Lock')
		end
	end)
end)

exports('HighClassLock', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
		if data then
			InstallLock('High-class Lock')
		end
	end)
end)

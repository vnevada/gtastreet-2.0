

RegisterNetEvent("giveWeaponFromClient", function(weaponHash)
	print(('called giveWeaponFromClient %d'):format(weaponHash))

		if type(weaponHash) == "number" then
			GiveWeaponToPed(GetPlayerPed(source), weaponHash, 1000, false, true)
		-- TriggerClientEvent("spawnWeaponPickup", source, weaponHash)
		TriggerClientEvent('chat:addMessage', source, { args = { '[Server] You have spawn Gun ^*' .. WeaponNamesByHash[weaponHash] }})
		else
				TriggerClientEvent('chat:addMessage', source, { args = { '[Server] Invalid weapon request from^*' .. source }})
		print(("Invalid weapon request from %s"):format(source))
		end
end)
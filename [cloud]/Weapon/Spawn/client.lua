-- Command to give a weapon by partial name
RegisterCommand("gun", function(_, args)
    local searchName = table.concat(args, " ")
    local hash, data = FindWeaponByName(searchName)

    if hash and data then
        TriggerEvent('chat:addMessage', {
            args = { '[Server] Found Gun Name ^*' .. data.Name }
        })
        print(string.format("Found: %s | Hash: 0x%X", data.Name, hash))
        TriggerServerEvent("giveWeaponFromClient", hash)
    else
        TriggerEvent('chat:addMessage', {
            args = { '[Server] No weapon match found' }
        })
        print("No weapon match found.")
        exports["Notify"]:Warning("No weapon " ..searchName.. ' Found', 5000)
    end
end)

-- Event to spawn a weapon pickup in front of the player
RegisterNetEvent("spawnWeaponPickup", function(weaponHash)
    local playerPed = PlayerPedId()
    local coords = GetEntityCoords(playerPed)
    local forward = GetEntityForwardVector(playerPed)
    local dropPos = coords + (forward * 2.0)

    local weaponName = WeaponNamesByHash[weaponHash]
    if not weaponName then
        print("Invalid weapon hash: " .. tostring(weaponHash))
        return
    end

    -- Example: PICKUP_WEAPON_PISTOL
    -- local pickupName = "PICKUP_WEAPON_" .. string.upper(weaponName)
	print(WeaponPickupNamesByHash[weaponHash])
	local pickupName = WeaponPickupNamesByHash[weaponHash]
    local pickupHash = GetHashKey(pickupName)

    CreatePickupRotate(
        pickupHash,
        dropPos.x, dropPos.y, dropPos.z,
        0.0, 0.0, 0.0,
        8,       -- flags
        1000,    -- ammo
        false,   -- p8
        weaponHash
    )

    exports["Notify"]:Success("You received: " .. weaponName, 5000)
    print("Spawned pickup for: " .. weaponName)
end)

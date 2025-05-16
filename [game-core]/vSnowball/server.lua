RegisterNetEvent('vSnowball:server:AddSnowball', function()
    print(source)
    exports.ox_inventory:AddItem(source, 'WEAPON_SNOWBALL', 1)
end)
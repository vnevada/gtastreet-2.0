local function getIdentifier(source)
    return GetPlayerIdentifier(source, 0)
end

RegisterNetEvent('lavie_animdraw:server:loadAnims', function()
    local src = source
    local identifier = getIdentifier(src)
    local result = MySQL.query.await('SELECT weapongroup, animkey FROM player_weapon_anims WHERE identifier = ?', { identifier })
    
    local anims = {}
    if result and #result > 0 then
        for _, row in ipairs(result) do
            anims[row.weapongroup] = row.animkey
        end
    end
    TriggerClientEvent('lavie_animdraw:client:loadAnims', src, anims)
end)

RegisterNetEvent('lavie_animdraw:server:saveAnim', function(group, animKey)
    local src = source
    local identifier = getIdentifier(src)

    MySQL.insert.await(
        'INSERT INTO player_weapon_anims (identifier, weapongroup, animkey) VALUES (?, ?, ?) ON DUPLICATE KEY UPDATE animkey = ?',
        { identifier, group, animKey, animKey }
    )
end)

RegisterServerEvent('FactionLocker:server:CreateStash', function(playerId, badgeNum, tag)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local stash = {
        id = ('%s'):format(badgeNum),
        label = ('%s'):format(badgeNum),
        slots = 50,
        weight = 100000,
        owner = tag
    }
    exports.ox_inventory:RegisterStash(stash.id, stash.label, stash.slots, stash.weight, stash.owner)
end)

RegisterServerEvent('FactionLocker:server:GivePlayerTaser', function(playerId, category, data)
    local text = ''
    if data[1] then
        exports.ox_inventory:AddItem(playerId, 'ammo-taser', data[1])
        text = ('**%s viên đạn** Taser'):format(data[1])
    end

    if not data[2] then
        exports.ox_inventory:AddItem(playerId, 'WEAPON_STUNGUN', 1)
        text = ('**1 khẩu Taser** & **%s hộp đạn** Taser'):format(data[1])
    end

    local xPlayer = ESX.GetPlayerFromId(playerId)
    local content = ('%s **%s** (#%s) đã lấy %s từ trong tủ đồ.'):format(Player(playerId).state.factionRank, xPlayer.getName(), Player(playerId).state.factionBadgeNum, text)
    TriggerEvent('Faction:server:LockerLogs', category, 10236197, 'Locker - Take Taser', content)
end)

RegisterServerEvent('FactionLocker:server:GivePlayerBeanbag', function(playerId, category, data)
    local text = ''
    if data[1] then
        exports.ox_inventory:AddItem(playerId, 'ammo-beanbag', data[1])
        text = ('**%s viên đạn** Beanbag'):format(data[1])
    end

    print(not data[2])
    if not data[2] then
        exports.ox_inventory:AddItem(playerId, 'WEAPON_LESSLETHAL', 1)
        text = ('**1 khẩu Beanbag** & **%s viên đạn** Beanbag'):format(data[1])
    end

    local xPlayer = ESX.GetPlayerFromId(playerId)
    local content = ('%s **%s** (#%s) đã lấy %s từ trong tủ đồ.'):format(Player(playerId).state.factionRank, xPlayer.getName(), Player(playerId).state.factionBadgeNum, text)
    TriggerEvent('Faction:server:LockerLogs', category, 10236197, 'Locker - Take Beanbag', content)
end)

RegisterServerEvent('FactionLocker:server:GivePlayerHandcuff', function(playerId, category, amount)
    if amount then
        exports.ox_inventory:AddItem(playerId, 'handcuff', amount)
    else
        exports.ox_inventory:AddItem(playerId, 'handcuff', 1)
    end

    local xPlayer = ESX.GetPlayerFromId(playerId)
    local content = ('%s **%s** (#%s) đã lấy **%s Handcuff** từ trong tủ đồ.'):format(Player(playerId).state.factionRank, xPlayer.getName(), Player(playerId).state.factionBadgeNum, amount or 1)
    TriggerEvent('Faction:server:LockerLogs', category, 10236197, 'Locker - Take Handcuff', content)
end)

RegisterServerEvent('FactionLocker:server:GivePlayerSpikes', function(id, playerId, category)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    if id == 4 then
        exports.ox_inventory:AddItem(playerId, 'spike2', 1)
        local content = ('%s **%s** (#%s) đã lấy **1 Spike Long** từ trong tủ đồ.'):format(Player(playerId).state.factionRank, xPlayer.getName(), Player(playerId).state.factionBadgeNum)
        TriggerEvent('Faction:server:LockerLogs', category, 10236197, 'Locker - Take Spike', content)
    elseif id == 204 then
        exports.ox_inventory:AddItem(playerId, 'spike_strip_long', 1)
    elseif id == 308 then
        exports.ox_inventory:AddItem(playerId, 'spikestrip', 1)    
    else
        exports.ox_inventory:AddItem(playerId, 'spike', 1)
        local content = ('%s **%s** (#%s) đã lấy **1 Spike Short** từ trong tủ đồ.'):format(Player(playerId).state.factionRank, xPlayer.getName(), Player(playerId).state.factionBadgeNum)
        TriggerEvent('Faction:server:LockerLogs', category, 10236197, 'Locker - Take Spike', content)
    end
end)

RegisterServerEvent('FactionLocker:server:GivePlayerBinoculars', function(playerId, category)
    exports.ox_inventory:AddItem(playerId, 'binoculars', 1)

    local xPlayer = ESX.GetPlayerFromId(playerId)
    local content = ('%s **%s** (#%s) đã lấy **1 Binocular** từ trong tủ đồ.'):format(Player(playerId).state.factionRank, xPlayer.getName(), Player(playerId).state.factionBadgeNum)
    TriggerEvent('Faction:server:LockerLogs', category, 10236197, 'Locker - Take Binocular', content)
end)

RegisterServerEvent('FactionLocker:server:GivePlayerParachute', function(playerId, category)
    exports.ox_inventory:AddItem(playerId, 'parachute', 1)

    local xPlayer = ESX.GetPlayerFromId(playerId)
    local content = ('%s **%s** (#%s) đã lấy **1 Parachute** từ trong tủ đồ.'):format(Player(playerId).state.factionRank, xPlayer.getName(), Player(playerId).state.factionBadgeNum)
    TriggerEvent('Faction:server:LockerLogs', category, 10236197, 'Locker - Take Parachute', content)
end)

RegisterServerEvent('FactionLocker:server:GivePlayerArmour', function(playerId, category)
    exports.ox_inventory:AddItem(playerId, 'armour', 1)

    local xPlayer = ESX.GetPlayerFromId(playerId)
    local content = ('%s **%s** (#%s) đã lấy **1 Armour** từ trong tủ đồ.'):format(Player(playerId).state.factionRank, xPlayer.getName(), Player(playerId).state.factionBadgeNum)
    TriggerEvent('Faction:server:LockerLogs', category, 10236197, 'Locker - Take Armour', content)
end)

RegisterServerEvent('FactionLocker:server:GivePlayerArmourEx', function(playerId, category, type)
    exports.ox_inventory:AddItem(playerId, type, 1)

    local name = {
        ['armour_light'] = 'Light Armour',
        ['armour_medium'] = 'Medium Armour',
        ['armour_heavy'] = 'Heavy Armour',
    }

    local xPlayer = ESX.GetPlayerFromId(playerId)
    local content = ('%s **%s** (#%s) đã lấy **1 %s** từ trong tủ đồ.'):format(Player(playerId).state.factionRank, xPlayer.getName(), Player(playerId).state.factionBadgeNum, name[type])
    TriggerEvent('Faction:server:LockerLogs', category, 10236197, 'Locker - Take Armour', content)
end)

RegisterServerEvent('FactionLocker:server:GivePlayerComponent', function(playerId, category, component)
    exports.ox_inventory:AddItem(playerId, component, 1)

    local comp = ''
    if component == 'at_flashlight' then comp = 'Flashlight'
    elseif component == 'at_grip' then comp = 'Grip'
    elseif component == 'at_clip_extended_shotgun' then comp = 'Extended Shotgun Clip'
    elseif component == 'at_clip_extended_rifle' then comp = 'Extended Rifle Clip'
    elseif component == 'at_scope_medium' then comp = '6x Scope'
    end

    local xPlayer = ESX.GetPlayerFromId(playerId)
    local content = ('%s **%s** (#%s) đã lấy 1 phụ kiện %s từ trong tủ đồ.'):format(Player(playerId).state.factionRank, xPlayer.getName(), Player(playerId).state.factionBadgeNum, comp)
    TriggerEvent('Faction:server:LockerLogs', category, 10236197, ('Locker - Take %s'):format(comp), content)
end)

RegisterServerEvent('FactionLocker:server:GivePlayerNightstick', function(playerId, category)
    exports.ox_inventory:AddItem(playerId, 'WEAPON_BATON', 1)

    local xPlayer = ESX.GetPlayerFromId(playerId)
    local content = ('%s **%s** (#%s) đã lấy **1 Nightstick** từ trong tủ đồ.'):format(Player(playerId).state.factionRank, xPlayer.getName(), Player(playerId).state.factionBadgeNum)
    TriggerEvent('Faction:server:LockerLogs', category, 10236197, 'Locker - Take Baton', content)
end)

RegisterServerEvent('FactionLocker:server:GivePlayerFlashlight', function(playerId, category)
    exports.ox_inventory:AddItem(playerId, 'WEAPON_FLASHLIGHT', 1)

    local xPlayer = ESX.GetPlayerFromId(playerId)
    local content = ('%s **%s** (#%s) đã lấy **1 Flashlight** từ trong tủ đồ.'):format(Player(playerId).state.factionRank, xPlayer.getName(), Player(playerId).state.factionBadgeNum)
    TriggerEvent('Faction:server:LockerLogs', category, 10236197, 'Locker - Take Flashlight', content)
end)

RegisterServerEvent('FactionLocker:server:GivePlayerPoliceShield', function(playerId, category)
    exports.ox_inventory:AddItem(playerId, 'policeshield', 1)

    local xPlayer = ESX.GetPlayerFromId(playerId)
    local content = ('%s **%s** (#%s) đã lấy **1 Police Shield** từ trong tủ đồ.'):format(Player(playerId).state.factionRank, xPlayer.getName(), Player(playerId).state.factionBadgeNum)
    TriggerEvent('Faction:server:LockerLogs', category, 10236197, 'Locker - Take Police Shield', content)
end)

RegisterServerEvent('FactionLocker:server:GivePlayerWeapon', function(playerId, wep, amountWep, ammo, amountAmmo)
    print(wep, amountWep, ammo, amountAmmo)
    exports.ox_inventory:AddItem(playerId, wep, 1)
    if amountAmmo then exports.ox_inventory:AddItem(playerId, ammo, amountAmmo) end

    local xPlayer = ESX.GetPlayerFromId(playerId)
    local content = ('%s **%s** (#%s) đã lấy **1 khẩu %s** từ trong tủ đồ.'):format(Player(playerId).state.factionRank, xPlayer.getName(), Player(playerId).state.factionBadgeNum, wep)
    TriggerEvent('Faction:server:LockerLogs', category, 10236197, 'Locker - Take Weapons', content)
end)

RegisterServerEvent('FactionLocker:server:GivePlayerAmmo', function(playerId, category, ammo, amountAmmo)
    exports.ox_inventory:AddItem(playerId, ammo, amountAmmo)

    local xPlayer = ESX.GetPlayerFromId(playerId)
    local content = ('%s **%s** (#%s) đã lấy **%s viên đạn %s** từ trong tủ đồ.'):format(Player(playerId).state.factionRank, xPlayer.getName(), Player(playerId).state.factionBadgeNum, amountAmmo, ammo)
    TriggerEvent('Faction:server:LockerLogs', category, 10236197, 'Locker - Take Weapons', content)
end)

RegisterServerEvent('FactionLocker:server:GivePlayerFireExt', function(playerId, category)
    exports.ox_inventory:AddItem(playerId, 'WEAPON_FIREEXTINGUISHER', 1)

    local xPlayer = ESX.GetPlayerFromId(playerId)
    local content = ('%s **%s** (#%s) đã lấy **1 Fire Extinguisher** từ trong tủ đồ.'):format(Player(playerId).state.factionRank, xPlayer.getName(), Player(playerId).state.factionBadgeNum)
    TriggerEvent('Faction:server:LockerLogs', category, 10236197, 'Locker - Take Fire Extinguisher', content)
end)

RegisterServerEvent('FactionLocker:server:GivePlayerWrench', function(playerId, category)
    exports.ox_inventory:AddItem(playerId, 'WEAPON_WRENCH', 1)

    local xPlayer = ESX.GetPlayerFromId(playerId)
    local content = ('%s **%s** (#%s) đã lấy **1 Wrench** từ trong tủ đồ.'):format(Player(playerId).state.factionRank, xPlayer.getName(), Player(playerId).state.factionBadgeNum)
    TriggerEvent('Faction:server:LockerLogs', category, 10236197, 'Locker - Take Wrench', content)
end)

RegisterServerEvent('FactionLocker:server:GivePlayerMedkit', function(playerId, category)
    exports.ox_inventory:AddItem(playerId, 'medkit', 1)

    local xPlayer = ESX.GetPlayerFromId(playerId)
    local content = ('%s **%s** (#%s) đã lấy **1 Medkit** từ trong tủ đồ.'):format(Player(playerId).state.factionRank, xPlayer.getName(), Player(playerId).state.factionBadgeNum)
    TriggerEvent('Faction:server:LockerLogs', category, 10236197, 'Locker - Take Medkit', content)
end)


RegisterServerEvent('FactionLocker:server:GivePlayerBattleaxe', function(playerId, category)
    exports.ox_inventory:AddItem(playerId, 'WEAPON_BATTLEAXE', 1)

    local xPlayer = ESX.GetPlayerFromId(playerId)
    local content = ('%s **%s** (#%s) đã lấy **1 Battleaxe** từ trong tủ đồ.'):format(Player(playerId).state.factionRank, xPlayer.getName(), Player(playerId).state.factionBadgeNum)
    TriggerEvent('Faction:server:LockerLogs', category, 10236197, 'Locker - Take Battleaxe', content)
end)

RegisterServerEvent('FactionLocker:server:GivePlayerSpraycan', function(playerId, category)
    exports.ox_inventory:AddItem(playerId, 'WEAPON_SPRAYCAN', 1)

    local xPlayer = ESX.GetPlayerFromId(playerId)
    local content = ('%s **%s** (#%s) đã lấy **1 Spraycan** từ trong tủ đồ.'):format(Player(playerId).state.factionRank, xPlayer.getName(), Player(playerId).state.factionBadgeNum)
    TriggerEvent('Faction:server:LockerLogs', category, 10236197, 'Locker - Take Spraycan', content)
end)


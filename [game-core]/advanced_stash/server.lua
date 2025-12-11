local Stash = {
    -- { hook =    'jgm', stash = 'JGM001',  password =       'none',    coords = vector3(-1378.219, -594.601, 30.216), weight =   50000, slot =  30},
    -- { hook =    'jgm', stash = 'JGM002',  password =    'JGM2404',    coords = vector3(-1378.168, -625.674, 35.896), weight =  100000, slot = 100},
    -- { hook =    'jgm', stash = 'JGM003',  password =    'JGM1503',    coords = vector3(-1388.683, -632.066, 30.214), weight =  1000000, slot = 100},
    -- { hook =    'jgm', stash = 'JGM004',  password =  'JGMMoneyy',    coords = vector3(-1375.408, -602.859, 30.217), weight =       1, slot =   2},

    -- { hook =  'hayes', stash = 'HAYES01', password =    '9628447',    coords = vector3(-196.019, -1340.242, 34.899), weight =  100000, slot = 100},
    -- { hook =  'hayes', stash = 'HAYES02', password =       'none',    coords = vector3(-224.226, -1319.968, 30.890), weight =   50000, slot =  30},
    -- { hook =  'hayes', stash = 'HAYES03', password =       '2109',     coords = vector3(-196.862, -1332.128, 30.890), weight =   50000, slot =  50},

    { hook = 'dimsum', stash = 'Dimsum',  password =       'kdimsum8',    coords = vector3(-672.557, -882.952, 24.644),  weight = 500000, slot = 100},
    { hook =   'lspd', stash = 'LSPD',    password =     '397989',    coords = vector3(465.82, -984.99, 37.26),   weight = 1000000, slot = 100},
    { hook =   'taco', stash = 'Taco',    password =     'Micheal1234',    coords = vector3(10.06, -1600.94, 29.39),   weight = 500000, slot = 30},
    { hook =   'YKN', stash = 'ykncasa',    password =     '2805',    coords = vector3(-1789.40, 446.17, 132.37),   weight = 100000, slot = 100},
    { hook =   'dimsum', stash = 'Dimsumketsat',    password =     'street>nova',    coords = vector3(-663.58, -881.15, 28.89),   weight = 100000, slot = 100},
    { hook =   'LTD', stash = 'Davis LTD',    password =     'gasstation198',    coords = vector3(-43.48, -1748.48, 29.42),   weight = 100000, slot = 100},
    { hook =   'LTD', stash = 'Mirror Park LTD',    password =     'gasstation198',    coords = vector3(1159.50, -314.08, 69.21),   weight = 100000, slot = 100},
    





    -- { hook =   'tdc', stash = 'TDC001',  password =    'Casin0@@',    coords = vector3(964.583, 21.815, 81.804),    weight = 0, slot = 3},
    -- { hook =   'tdc', stash = 'TDC002',  password =  'Casinolock',    coords = vector3(948.553, 23.348, 78.794),    weight = 1000000, slot = 100},
    -- { hook =   'tdc', stash = 'TDC003',  password =     'Barlock',    coords = vector3(964.583, 21.815, 81.804),    weight = 1000000, slot = 100},
    -- { hook =   'tdc', stash = 'TDC004',  password =   'Chieflock',    coords =  vector3(931.038, 8.125, 81.106),    weight = 1000000, slot = 100},

    -- { hook =   'krall', stash = 'CMBBPUB',  password =   'CMBKR',    coords =  vector3(1223.234, -420.747, 67.776),    weight = 1000000, slot = 100},

    -- { hook =   'tuner', stash = 'TUNER1',   password = 'none', business = 'tuner', coords = vector3(123.991, -3007.784, 7.040), weight = 1000000, slot = 500}

    { hook =   'diftwood', stash = 'diftwood1',  password =   '4539',    coords =  vector3(-561.56, -598.52, 33.72),    weight = 50000, slot = 30},
    { hook =   'diftwood', stash = 'diftwood2',  password =   '3721',    coords =  vector3(-520.36, -617.62, 41.37),    weight = 100000, slot = 100},
    -- { hook =   'Moreo', stash = 'Moreo1',    password =     'MichealTCT',    coords = vector3(-225.52, -333.60, 30.08),   weight = 50000, slot = 30},
    -- { hook =   'Moreo', stash = 'Moreo2',    password =     'MichealTCT',    coords = vector3(-218.80, -297.23, 30.08),   weight = 50000, slot = 30},
    { hook =   'Tuner', stash = 'Tuner01',    password =     '9111',    coords = vector3(812.30, -1995.10, 29.34),   weight = 1000000, slot = 100},
    { hook =   '220Blocc', stash = '220B01',    password =     '1812',    coords = vector3(227.83, -1762.92, 28.70),   weight = 500000, slot = 100},
    { hook =   '666Flexing', stash = '666F01',    password =     'uvuwevwe',    coords = vector3(-187.23, -1563.30, 39.13),   weight = 500000, slot = 100},
    { hook =   'Chingtown', stash = 'ChingT01',    password =     'missyumi',    coords = vector3(-784.24, -900.15, 21.61),   weight = 500000, slot = 100},
    { hook =   'Maico', stash = 'Maico',    password =     'misscfbacxiu',    coords = vector3(3536.47, 3668.68, 28.12),   weight = 500000, slot = 100},

    -- { hook =   'Gumi', stash = 'Gumi01',    password =     'aibietchetlien1@',    coords = vector3(-601.59, -1030.45, 22.54),   weight = 500000, slot = 100},
    -- { hook =   '108Cribb', stash = '108th01',    password =     'bloxccrip037535212',    coords = vector3(308.59, -1936.88, 24.83),   weight = 500000, slot = 100},
    
}

lib.callback.register('AdvancedStash:server:GetStashes', function()
    return Stash
end)

AddEventHandler('ox_inventory:closedInventory', function(playerId, inventoryId)
    for i, v in pairs(Stash) do
        if v.stash == inventoryId then
            Player(playerId).state:set('OpenStash', false, true)
            TriggerClientEvent('AdvancedStash:client:ClosedStash', playerId)
        end
    end
end)

AddEventHandler('onResourceStart', function(resourceName)
    if resourceName == GetCurrentResourceName() then
        for _, v in pairs(Stash) do
            local stash = {
                id = v.stash,
                label = v.stash,
                slots = v.slot,
                weight = v.weight,
                owner = false
            }
            -- print(stash.id, stash.label)
            exports.ox_inventory:RegisterStash(stash.id, stash.label, stash.slots, stash.weight, stash.owner)
        end
    end
end)

AddEventHandler('ox_inventory:openedInventory', function(playerId, inventoryId)
    for _, v in pairs(Stash) do
        if inventoryId == v.stash then
            local xPlayer = ESX.GetPlayerFromId(playerId)
            local title = ('%s - Open Stash: %s'):format(xPlayer.getName(), v.stash)
            local content = ('%s đã mở tủ đồ %s.'):format(xPlayer.getName(), v.stash)
            AddLog(v.hook, 'green', title, content)         
        end
    end
end)

AddEventHandler('ox_inventory:closedInventory', function(playerId, inventoryId)
    for _, v in pairs(Stash) do
        if inventoryId == v.stash then
            local xPlayer = ESX.GetPlayerFromId(playerId)
            local title = ('%s - Closed Stash: %s'):format(xPlayer.getName(), v.stash)
            local content = ('%s đã đóng tủ đồ %s.'):format(xPlayer.getName(), v.stash)
            AddLog(v.hook, 'red', title, content)
        end
    end
end)

Citizen.CreateThread(function()
    while GetResourceState('ox_inventory') ~= 'started' do Wait(500) end
	exports.ox_inventory:registerHook('swapItems', function(payload)
		local start, destination, move_type = payload.fromInventory, payload.toInventory, payload.toType
		local count_bagpacks = exports.ox_inventory:GetItem(payload.source, 'backpack', nil, true)
	
        for _, v in pairs(Stash) do
            if payload.fromInventory == v.stash then
                local xPlayer = ESX.GetPlayerFromId(payload.source)

                local metadata
                if payload.fromSlot.name == 'vehiclekey' then
                    metadata = ('\n\nChìa khóa xe: %s'):format(payload.fromSlot.metadata.plate)
                end

                local title = ('%s - Take from Stash: %s'):format(xPlayer.getName(), v.stash)
                local content = ('%s đã lấy %s %s từ tủ đồ %s.%s'):format(xPlayer.getName(), payload.count, payload.fromSlot.label, v.stash, metadata)
                AddLog(v.hook, 'red', title, content)
            end

            if payload.toInventory == v.stash then
                local xPlayer = ESX.GetPlayerFromId(payload.source)

                local metadata
                if payload.fromSlot.name == 'vehiclekey' then
                    metadata = ('\n\nChìa khóa xe: %s'):format(payload.fromSlot.metadata.plate)
                end

                local title = ('%s - Put to Stash: %s'):format(xPlayer.getName(), v.stash)
                local content = ('%s đã cất %s %s vào tủ đồ %s.%s'):format(xPlayer.getName(), payload.count, payload.fromSlot.label, v.stash, metadata)
                AddLog(v.hook, 'yellow', title, content)
            end
        end
		
		return true
	end, {
		print = false,
	})
end)

local DiscordHook = {
	['jgm'] 	= 'https://discord.com/api/webhooks/1242387936486625363/gzjLnbgCl3Yyof52CP-ekTZpBhOyorBXFPqbxxKZiPmQpMczjp6Vfj_gHn1pFrRlKnCP',
    ['tdc'] 	= 'https://discord.com/api/webhooks/1280548767191269438/jESCQd5z_WUb9Fhoo4yoD7k3RB0fiCVSx_npzOUv3mZmLcDG8GDZkHFRN5-sBhy1DTCL',
	['hayes'] 	= 'https://discord.com/api/webhooks/1242395147673796671/_tF_YFVZxEfDyhBIgSdII51VYvcJuzuT0j0t0TCwqDlKgVaa_KedKcxZKi3v19VXPX7A',
	['lspd'] 	= 'https://discord.com/api/webhooks/1221271772536508566/TiOBm3pKhtKTpgeRPT28VS-gh1eIv5u1ZFrZstQE5GhaBxGd23dFlQ4OWsxHYTkgpeRb',
}

local hex = {
	['green'] 	= 6533230,
	['yellow'] 	= 16763661,
	['red']		= 10375233,
}

function AddLog(hook, color, title, content)
    if DiscordHook[hook] then
        local timestamp = os.date("%X - %d/%m/%Y");
        local embed = {
                {
                    ['color']       = hex[color],
                    ['title']       = title,
                    ['description'] = content,
                    ['footer']      = {
                        ['text']    = timestamp,
                    },
                }
            }
        PerformHttpRequest(DiscordHook[hook], function(err, text, headers)
        end, 'POST', json.encode({username = 'GTA:S @ Stash Logs', embeds = embed}), { ['Content-Type'] = 'application/json' })
    end
end

RegisterServerEvent('AdvacnedStash:server:AddLog', function(hook, color, title, content)
	AddLog(hook, color, title, content)
end)

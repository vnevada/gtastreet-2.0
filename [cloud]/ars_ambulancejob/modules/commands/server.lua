local adminGroups = lib.load("config").adminGroup
local reviveCommand = lib.load("config").reviveCommand




RegisterCommand("getstate", function(source, args)
    local targetId = tonumber(args[1]) or source
    local key = args[2]  -- optional: state key name

    if not Player(targetId) then
        return print(("^1[ERROR]^7 Player %s not found."):format(targetId))
    end

    local state = Player(targetId).state

    if key then
        print(("^3[STATE]^7 %s [%s] = %s"):format(targetId, key, json.encode(state[key])))
    else
        print(("^3[STATE]^7 Dump for player %s: %s"):format(targetId, json.encode(state)))
    end
end, true)

-- RegisterCommand("setstate", function(source, args)
--     local targetId = tonumber(args[1]) or source
--     local key = args[2]
--     local rawValue = args[3]
--     local replicate = args[4] == "true"

--     if not key or not rawValue then
--         return print("^1Usage:^7 /setstate [playerId] [key] [value or JSON] [replicate(true/false)]")
--     end

--     if not Player(targetId) then
--         return print(("^1[ERROR]^7 Player %s not found."):format(targetId))
--     end

--     local parsedValue = nil

--     local ok, jsonValue = pcall(json.decode, rawValue)
--     if ok and jsonValue ~= nil then
--         parsedValue = jsonValue
--     else
--         if rawValue == "true" then
--             parsedValue = true
--         elseif rawValue == "false" then
--             parsedValue = false
--         elseif tonumber(rawValue) then
--             parsedValue = tonumber(rawValue)
--         else
--             parsedValue = rawValue
--         end
--     end

--     Player(targetId).state:set(key, parsedValue, replicate)

--     print(("^2[STATE]^7 Set %s[%s] = %s (replicate: %s)"):format(
--         targetId, key, json.encode(parsedValue), tostring(replicate)
--     ))
-- end, true)


lib.addCommand(reviveCommand, {
    help = locale("revive_player"),
    params = {
        {
            name = 'target',
            type = 'playerId',
            help = 'Target player\'s server id',
            optional = true,
        },
    },
    restricted = adminGroups
}, function(source, args, raw)
    if not args.target then args.target = source end

    local data = {}
    data.revive = true

    TriggerClientEvent('ars_ambulancejob:healPlayer', args.target, data)
    TriggerServerEvent('s4-realisticdisease:fastTreatPlayer', args.target)
    -- Sync with vInjury



    if source > 0 then
        TriggerClientEvent("ars_ambulancejob:showNotification", source, (locale("revived_player")):format(args.target))
    else
        print("^4ars_ambulancejob > ^0", (locale("revived_player")):format(args.target))
    end
end)

local reviveAreaCommand = lib.load("config").reviveAreaCommand
lib.addCommand(reviveAreaCommand, {
    help = locale("revive_area"),
    params = {
        {
            name = 'radius',
            type = 'number',
            help = 'to revive players in radius',
            optional = false,
        },
    },
    restricted = adminGroups
}, function(source, args, raw)
    if source <= 0 then return print("^4ars_ambulancejob > ^0", "You cant run this command from console") end

    local players = GetPlayers()

    local playerPed = GetPlayerPed(source)
    local playerCoords = GetEntityCoords(playerPed)

    for i = 1, #players do
        local player = players[i]
        local ped    = GetPlayerPed(player)
        local coords = GetEntityCoords(ped)
        local dist   = #(playerCoords - coords)

        if dist <= args.radius then
            TriggerClientEvent('ars_ambulancejob:healPlayer', player, { revive = true })
        end
    end
    TriggerClientEvent("ars_ambulancejob:showNotification", source, (locale("revived_area")):format(args.radius))
end)

local healCommand = lib.load("config").healCommand
lib.addCommand(healCommand, {
    help = locale("heal_player"),
    params = {
        {
            name = 'target',
            type = 'playerId',
            help = 'Target player\'s server id',
            optional = true,
        },
    },
    restricted = adminGroups
}, function(source, args, raw)
    if not args.target then args.target = source end

    local data = {}
    data.heal = true
    TriggerClientEvent('ars_ambulancejob:healPlayer', args.target, data)

    if source > 0 then
        TriggerClientEvent("ars_ambulancejob:showNotification", source, (locale("healed_player")):format(args.target))
    else
        print("^4ars_ambulancejob > ^0", (locale("healed_player")):format(args.target))
    end
end)

local healAreaCommand = lib.load("config").healAreaCommand
lib.addCommand(healAreaCommand, {
    help = locale("heal_area"),
    params = {
        {
            name = 'radius',
            type = 'number',
            help = 'to revive players in radius',
            optional = false,
        },
    },
    restricted = adminGroups
}, function(source, args, raw)
    if source <= 0 then return print("^4ars_ambulancejob > ^0", "You cant run this command from console") end

    local players = GetPlayers()

    local playerPed = GetPlayerPed(source)
    local playerCoords = GetEntityCoords(playerPed)

    for i = 1, #players do
        local player = players[i]
        local ped    = GetPlayerPed(player)
        local coords = GetEntityCoords(ped)
        local dist   = #(coords - playerCoords)
        if dist <= args.radius then
            TriggerClientEvent('ars_ambulancejob:healPlayer', player, { heal = true })
        end
    end
    TriggerClientEvent("ars_ambulancejob:showNotification", source, (locale("healed_area")):format(args.radius))
end)

local reviveAllCommand = lib.load("config").reviveAllCommand
lib.addCommand(reviveAllCommand, {
    help = locale("revive_all"),
    restricted = adminGroups
}, function(source, args, raw)
    local players = GetPlayers()

    for i = 1, #players do
        local player = players[i]
        TriggerClientEvent('ars_ambulancejob:healPlayer', player, { revive = true })
    end

    if source > 0 then
        TriggerClientEvent("ars_ambulancejob:showNotification", source, locale("revived_all"))
    else
        print("^4ars_ambulancejob > ^0", locale("revived_all"))
    end
end)

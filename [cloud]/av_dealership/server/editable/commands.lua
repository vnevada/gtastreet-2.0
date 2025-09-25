lib.addCommand(Config.AdminCommand, {
    help = 'Dealership Admin Panel',
    params = {},
    restricted = Config.AdminGroups
}, function(source)
    openAdmin(source)
end)

if Config.PlayerCommand then
    lib.addCommand(Config.PlayerCommand, {
        help = 'Financed Vehicles',
        params = {},
    }, function(source)
        TriggerClientEvent('av_dealership:financeDesk', source)
    end)
end
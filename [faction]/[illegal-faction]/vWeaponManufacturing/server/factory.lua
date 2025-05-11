local FactoryData = {
    ['Paleto Bay']      = { 
        ['Frame'] = Config.Factory.Include['Frame'].Stock,
        ['Weapons'] = Config.Factory.Include['Weapons'].Stock
    },
    ['Strawberry']      = {
        ['Frame'] = Config.Factory.Include['Frame'].Stock,
        ['Weapons'] = Config.Factory.Include['Weapons'].Stock
    },
    ['Cypress Flats']   = {
        ['Frame'] = Config.Factory.Include['Frame'].Stock,
        ['Weapons'] = Config.Factory.Include['Weapons'].Stock
    },
}

lib.callback.register('WeaponManu:callback:GetCountFromFactory', function(source, factory, type)
    local results = false
    if factory then
        if FactoryData[factory][type] > 0 then
            results = true
        end
    end
    if not Config.Factory.Limit then
        results = true
    end
    return results
end)

lib.callback.register('WeaponManu:callback:UpdateFactoryData', function(source, factory, type, count)
    local results = false
    if factory then
        FactoryData[factory][type] -= count
    end
    if Config.Logs.Enable then
        local xPlayer = ESX.GetPlayerFromId(source)
        local content = ('Factory: %s\nCurrent Count: %s'):format(factory, FactoryData[factory][type])
        TriggerEvent('WeaponManu:server:SendDiscordEmbed', 'count', 'green', ('%s tiến hành Craft %s'):format(xPlayer.getName(), type), content)
    end
    return results
end)

lib.callback.register('WeaponManu:callback:GetPlayerSkill', function(source, pid)
    local xPlayer = ESX.GetPlayerFromId(source)
    local response = MySQL.query.await('SELECT WeaponCraft FROM users WHERE identifier = ?', {xPlayer.identifier})
    return response
end)
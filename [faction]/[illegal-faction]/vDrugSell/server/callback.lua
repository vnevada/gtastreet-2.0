lib.callback.register('DrugSell:server:GetSellCount', function(source, inZone)
    local ZoneData = MySQL.query.await('SELECT * FROM DrugSell WHERE zone = ?', {inZone})
    local count = 0
    if ZoneData[1] then
        count = ZoneData[1].count
    end
    return count
end)

lib.callback.register('DrugSell:callback:GetZoneData', function(source)
    local ZoneData = MySQL.query.await('SELECT * FROM DrugSell')
    return ZoneData
end)

lib.callback.register('DrugSell:callback:GetZoneDataFromZone', function(source, zone)
    local ZoneData = MySQL.query.await('SELECT * FROM DrugSell WHERE zone = ?', {zone})
    return ZoneData[1]
end)

lib.callback.register('DrugSell:callback:CheckZoneName', function(source, zone)
    local ZoneData = MySQL.query.await('SELECT * FROM DrugSell WHERE zone = ?', {zone})
    return not ZoneData[1]
end)

lib.callback.register('DrugSell:callback:CheckZoneIsHood', function(source, zone)
    local ZoneData = MySQL.query.await('SELECT hood FROM DrugSell WHERE zone = ?', {zone}) 
    local results = 0
    if ZoneData[1] and ZoneData[1].hood then
        results = ZoneData[1].hood
    end
    return results
end)
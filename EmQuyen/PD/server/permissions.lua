local ESX = exports['es_extended']:getSharedObject()

exports('isPolice', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    return xPlayer and xPlayer.getJob().name == "police"
end)



ESX.RegisterServerCallback('hydrus-shop:buyItem', function(source,cb, item, amount, value)
    local Player = GetPlayerFromId(source)
    if removePlayerMoney(Player, value) then 
        addPlayerItem(Player, item, amount)
        cb(true)
    end 
    cb(false)
end)
--[[QBCore.Functions.CreateCallback('hydrus-shop:buyItem', function(source,cb, item, amount, value)
    local Player = GetPlayerFromId(source)

    if removePlayerMoney(Player, value) then 
        addPlayerItem(Player, item, amount)
        cb(true)
    end 
    cb(false)
end)--]]




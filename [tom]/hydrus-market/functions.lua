



SERVER = IsDuplicityVersion()

if SERVER then 
    ESX = nil
    TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
else 
    ESX = nil
    CreateThread(function()
        while ESX == nil do
            TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
            Wait(0)
        end
    end)

end 

GetPlayerFromId = function(source)
    return ESX.GetPlayerFromId(source)
end 

getPlayerName = function(source)
    local xPlayer = GetPlayerFromId(source)
    return xPlayer.getName()
end 

getPlayerData = function()
    return ESX.GetPlayerData()
end 

getPlayerMoney = function(PlayerData, type)
    if type == 'cash' then 
        for k, v in pairs(PlayerData.accounts) do 
            if v.name == 'money' then 
                return v.money 
            end 
        end 
        return 0
    else 
        for k, v in pairs(PlayerData.accounts) do 
            if v.name == 'bank' then 
                return v.money 
            end 
        end 
        return 0
    end 
end 

getPlayerWeight = function(PlayerData)
    local weight = 0
    for k, v in pairs(PlayerData.inventory) do 
        if v.count > 0 then 
            weight = weight + v.weight
        end 
    end 
    return weight
end 


getPlayerMaxWeight = function(PlayerData)
    return 10000 --
end 

getPlayerIdentity = function(PlayerData)
   -- print(ESX.DumpTable(PlayerData))
    return PlayerData.firstname..' '..PlayerData.lastname
end 

listItems = function(shop)
    for l,w in pairs(config.shops[shop]['itens']) do
        w['itemWeight'] = getItemWeight(w['itemIndex'])
    end
    listItem = config.shops[shop]['itens']
    return listItem
end 

getItemWeight = function(item)
    local PlayerData = getPlayerData()

    for k,v in pairs(PlayerData.inventory) do 
        if v.name == item then 
            return v.weight 
        end 
    end 

    return 0
end 

buyItem = function(item, amount, value)
    local PlayerData = getPlayerData()
    if getPlayerWeight(PlayerData) >= getItemWeight(item) * amount then 
        local wait = true 

        ESX.TriggerServerCallback('hydrus-shop:buyItem', function(result)
            wait = false  
            if result then 
                shopNotify('sucess', 'Your buy: '..item..' x'..amount)
            else 
                shopNotify('denied', 'You do not have money')
            end 
        end, item, amount, value * amount)

        while wait do 
            Wait(10)
        end 
        
        return true 
    else 
        shopNotify('denied', 'your backpack is full')
        return false 
    end 
end 

removePlayerMoney = function(Player, value)
   
    if Player.getAccount('money').money >= value then  
        Player.removeAccountMoney('money', value)
        return true 
    end 
    return false 
end 

addPlayerItem = function(Player, item, amount)
    Player.addInventoryItem(item, amount)
end 
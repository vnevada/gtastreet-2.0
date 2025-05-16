local Boombox = {}

RegisterServerEvent('Boombox:server:PlaceBoombox', function(data)
    ESX.OneSync.SpawnObject(data.props, data.coords, 0, function(object)
        table.insert(Boombox, {
            id = data.identifier,
            owner = data.id,
            props = data.props,
            coords = data.coords,
            volume = 0.1,
            name   = ('boombox_%s'):format(data.id),
            url    = '',
            resume = false,
            pause  = false,
            loop   = false,
            entity = object
        })
        TriggerClientEvent('Boombox:client:SyncBoombox', -1, Boombox)
        TriggerClientEvent('Boombox:client:CreateBoombox', -1, data.identifier)
    end)
end)

RegisterServerEvent('Boombox:server:UpdateBoombox', function(id, type, data)

    for i, v in pairs(Boombox) do
        if v.id == id then
            if type == 'url'    then v.url    = data end
            if type == 'volume' then v.volume = data end
            if type == 'resume' then v.resume = data end
            if type == 'pause'  then v.pause  = data end
            if type == 'loop'   then v.loop   = data end
        end
    end

    TriggerClientEvent('Boombox:client:UpdateBoombox', -1, id, type, Boombox)
end)

RegisterServerEvent('Boombox:server:DestroyBoombox', function(id)

    for i, v in pairs(Boombox) do
        if v.owner == id then
            TriggerClientEvent('Boombox:client:DestroyBoombox', -1, id)
            DeleteEntity(NetworkGetEntityFromNetworkId(v.entity))
            table.remove(Boombox, i)
            TriggerClientEvent('Boombox:client:SyncBoombox', -1, Boombox)
        end
    end
end)

RegisterServerEvent('Boombox:server:DestroyAllBoombox', function()
    for i, v in pairs(Boombox) do
        TriggerClientEvent('Boombox:client:DestroyBoombox', -1, v.owner)
        DeleteEntity(NetworkGetEntityFromNetworkId(v.entity))
        table.remove(Boombox, i)
    end
    TriggerClientEvent('Boombox:client:SyncBoombox', -1, Boombox)
end)

RegisterServerEvent('Boombox:server:SetPlayerBoombox', function(playerId)
    local xPlayer = ESX.GetPlayerFromId(tonumber(playerId))
    if xPlayer then
        TriggerClientEvent('Boombox:client:SetPlayerBoombox', tonumber(playerId))    
    end
end)

AddEventHandler('onResourceStop', function(resourceName)
    if (GetCurrentResourceName() ~= resourceName) then
        return
    end
    for i, v in pairs(Boombox) do
        TriggerClientEvent('Boombox:client:DestroyBoombox', -1, v.owner)
        DeleteEntity(NetworkGetEntityFromNetworkId(v.entity))
        table.remove(Boombox, i)
    end
    TriggerClientEvent('Boombox:client:SyncBoombox', -1, Boombox)
end)


RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    if xPlayer then
        TriggerClientEvent('Boombox:client:SyncBoombox', -1, Boombox)
        for i, v in pairs(Boombox) do
            TriggerClientEvent('Boombox:client:UpdateBoombox', player, v.id, 'url', Boombox)
            TriggerClientEvent('Boombox:client:UpdateBoombox', player, v.id, 'volume', Boombox)
            TriggerClientEvent('Boombox:client:UpdateBoombox', player, v.id, 'resume', Boombox)
            TriggerClientEvent('Boombox:client:UpdateBoombox', player, v.id, 'pause', Boombox)
            TriggerClientEvent('Boombox:client:UpdateBoombox', player, v.id, 'loop', Boombox)
        end
    end
end)
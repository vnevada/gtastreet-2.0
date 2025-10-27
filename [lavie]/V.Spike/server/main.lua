ESX = exports["es_extended"]:getSharedObject()

local spikeItems = {
    'spike_strip',
    'spike_strip_long'
}

local serverSpikes = {}

for _, itemName in ipairs(spikeItems) do
    ESX.RegisterUsableItem(itemName, function(source)
        local xPlayer = ESX.GetPlayerFromId(source)
        if xPlayer.getInventoryItem(itemName).count > 0 then
            TriggerClientEvent('spike_strip:use', source, itemName)
        else
            lib.notify({
                title = 'V-Spike System',
                description = 'Bạn không có spike trong người',
                type = 'error'
            })
        end
    end)
end

RegisterNetEvent('spike_strip:removeItem', function(itemName)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        xPlayer.removeInventoryItem(itemName, 1)
    end
end)

RegisterNetEvent('spike_strip:addItem', function(itemName, netId)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        xPlayer.addInventoryItem(itemName, 1)
    end
    if serverSpikes[netId] then
        serverSpikes[netId] = nil
    end
end)

CreateThread(function()
    while true do
        Wait(1000) 
        local currentTime = GetGameTimer()

        for netId, spikeData in pairs(serverSpikes) do
            if spikeData.despawnTime and currentTime >= spikeData.despawnTime then
                serverSpikes[netId] = nil
                TriggerClientEvent('V.Spike:removeSpikeClient', -1, netId)
            end
        end
    end
end)

RegisterNetEvent('V.Spike:addSpikeServer', function(netId)
    local despawnTime = GetGameTimer() + (Config.DespawnTime * 1000)
    serverSpikes[netId] = {
        owner = source,
        despawnTime = despawnTime
    }
end)

RegisterNetEvent('V.Spike:syncBurst', function(vehicleNetId, wheelId)
    TriggerClientEvent('V.Spike:syncBurst', -1, vehicleNetId, wheelId)
end)
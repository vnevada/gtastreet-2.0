local ESX = exports['es_extended']:getSharedObject()

ESX.RegisterUsableItem('spikespack', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        -- -- trừ 1 spikespack khi dùng
        -- xPlayer.removeInventoryItem('spikespack', 1)
        -- gửi event chỉ cho chính người dùng đó
        TriggerClientEvent('c_setSpike', source)
        -- thông báo
        TriggerClientEvent('esx:showNotification', source, 'Bạn đã đặt Spike.')
    end
end)

-- Broadcast vị trí spike cho tất cả client
RegisterServerEvent('police:spikesLocation')
AddEventHandler('police:spikesLocation', function(positions, heading)
    TriggerClientEvent('addSpikes', -1, positions, heading)
end)

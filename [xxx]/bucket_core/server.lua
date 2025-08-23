local ESX = exports['es_extended']:getSharedObject()

RegisterNetEvent('bucket_core:getPlayerRoutingBucket', function(targetId)
    local src = source

    targetId = tonumber(targetId) or src
    
    if not GetPlayerName(targetId) then
        return TriggerClientEvent('bucket_core:notifyError', src, 'ID người chơi không tồn tại.')
    end

    local bucket = GetPlayerRoutingBucket(targetId)
    TriggerClientEvent('bucket_core:replyRoutingBucket', src, targetId, bucket)
end)

RegisterNetEvent('bucket_core:getEntityRoutingBucketByNetId', function(netId)
    local src = source
    local ent = NetworkGetEntityFromNetworkId(netId)
    if not ent or ent == 0 or not DoesEntityExist(ent) then
        return TriggerClientEvent('bucket_core:notifyError', src, 'Entity không hợp lệ.')
    end
    local bucket = GetEntityRoutingBucket(ent)
    TriggerClientEvent('bucket_core:replyRoutingBucket', src, ('Entity NetID %s'):format(netId), bucket)
end)
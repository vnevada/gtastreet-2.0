lib.callback.register('vFixbug:callback:SetPlayerRoutingBucket', function(source)
    SetPlayerRoutingBucket(source, 0)
    return GetPlayerRoutingBucket(source)
end)
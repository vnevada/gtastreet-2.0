RegisterNetEvent('RRP_BODYBAG:Trigger', function(targetSrc)
    if targetSrc and tonumber(targetSrc) then
        TriggerClientEvent('RRP_BODYBAG:PutInBag', targetSrc)
    end
end)
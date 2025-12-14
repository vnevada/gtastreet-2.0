local n = vCore.UI.Notify



RegisterNetEvent('ActorInteract:server:openShop', function(npcId, shopType)
    local src = source
    
    
    print(('Server: Opening shop "%s" for player %s (NPC: %s)'):format(shopType, src, npcId))

    -- OPTIONAL: Check Reputation before opening
    -- local rep = exports.vCore:GetActorReputation(src, npcId)
    -- if rep < 0 then return TriggerClientEvent('ox_lib:notify', src, {type='error', description='He refuses to trade!'}) end

    -- 3. Force Open the Shop from Server Side
    -- This commands the client to open the inventory UI
    exports.ox_inventory:forceOpenInventory(src, 'shop', { type = shopType })
end)


RegisterNetEvent('ActorInteract:server:chat', function(npcId, chatType)
    local src = source
    local newRep = vCore.Actor.AddReputation(src, npcId, 10)
    n(source, {title = 'Chat', description = 'You chatted with '..npcId..'. Rep is now: '..newRep, type = 'success'})
end)



RegisterNetEvent('ActorInteract:server:healPlayer', function(data)
    local src = source
    local npcId = data.args.npcId 
    local xPlayer = ESX.GetPlayerFromId(src)

    if xPlayer.getMoney() >= 100 then
        xPlayer.removeMoney(100)
        TriggerClientEvent('esx_ambulancejob:heal', src, 'full')
        n(src, { description = 'You were healed for $100' })
    else
        n(src, { type = 'error', description = 'Not enough money!' })
    end
end)
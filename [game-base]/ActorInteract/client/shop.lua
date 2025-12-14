RegisterNetEvent('ActorInteract:client:openShop', function(data)
    local npcId = data.args.npcId
    local shopType = data.args.shopType

    Debug(vCore.Util.dumpTable(data))

    TriggerServerEvent('ActorInteract:server:openShop', npcId, shopType)
end)

-- 2. Handler for "Talk (+Rep)"
RegisterNetEvent('ActorInteract:client:chat', function(data)
    Debug(vCore.Util.dumpTable(data))

    local npcId = data.args.npcId
    local chatType = data.args.type

    local playerPed = PlayerPedId()
    TaskStartScenarioInPlace(playerPed, "WORLD_HUMAN_STAND_MOBILE", 0, true)
    
    
    TriggerServerEvent('ActorInteract:server:chat', npcId, chatType)

    SetTimeout(3000, function()
        ClearPedTasks(playerPed)
    end)
end)

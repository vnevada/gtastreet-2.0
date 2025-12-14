local spawnedActors = {}


local function CleanupActors()
    for _, actorId in pairs(spawnedActors) do
        vCore.Actor.Delete(actorId)
    end
    spawnedActors = {}
end


RegisterNetEvent('ActorInteract:client:receiveActors', function(serverActors)
    CleanupActors()
    Debug(vCore.Util.dumpTable(serverActors))
    print('Received ' .. #serverActors .. ' actors from server.')

    for _, actorData in ipairs(serverActors) do
        local internalId = vCore.Actor.Create({
            name = actorData.id,
            model = actorData.model,
            coords = actorData.coords,
            renderDistance = actorData.renderDistance or 30,
            options = actorData.options,
            anim = actorData.anim,
            scenario = actorData.scenario
        })

        table.insert(spawnedActors, internalId)
    end
end)


RegisterNetEvent('esx:playerLoaded', function(xPlayer)
    TriggerServerEvent('ActorInteract:server:requestActors')
end)


AddEventHandler('onResourceStart', function(resourceName)
    if GetCurrentResourceName() ~= resourceName then return end
    Wait(500)
    TriggerServerEvent('ActorInteract:server:requestActors')
end)


AddEventHandler('onResourceStop', function(resourceName)
    if GetCurrentResourceName() ~= resourceName then return end
    CleanupActors()
end)
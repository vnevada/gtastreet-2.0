RegisterNetEvent('ActorInteract:server:requestActors', function()
    local src = source
    local actorsToSend = Config.Actors

    TriggerClientEvent('ActorInteract:client:receiveActors', src, actorsToSend)
end)



local function SetupShops()
    exports.ox_inventory:RegisterShop('parts', {
        name = 'Mechanic Parts',
        inventory = {
            { name = 'repairkit', price = 250 },
            { name = 'bandage', price = 10 },
            { name = 'phone', price = 500 },
            { name = 'water', price = 5 },
        }
    })
    print('[vCore] Shop "parts" registered successfully.')
end

CreateThread(SetupShops)



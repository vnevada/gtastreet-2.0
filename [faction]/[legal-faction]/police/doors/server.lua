
Citizen.CreateThread(function()
    GlobalState.doors = Config.Doors
end)

RegisterServerEvent('PoliceDoor:server:UseDoor', function(playerId)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local coords = xPlayer.getCoords(true)
    local doors = GlobalState.doors

    for i, v in pairs(GlobalState.doors) do
        if #(coords - v.Coords) < v.dist then
            doors[i].Locked = not v.Locked
            GlobalState.doors = doors
            TriggerClientEvent('PoliceDoors:client:UpdateDoors', -1, v.name, not v.Locked)
        end
    end
end)

-- RegisterCommand('doorpd', function(source, args, rawCommand)
--     local xPlayer = ESX.GetPlayerFromId(source)
--     local coords = xPlayer.getCoords(true)
--     local doors = GlobalState.doors

--     for i, v in pairs(GlobalState.doors) do
--         if #(coords - v.Coords) < v.dist then
--             doors[i].Locked = not v.Locked
--             GlobalState.doors = doors
--             TriggerClientEvent('PoliceDoors:client:UpdateDoors', -1, v.name, not v.Locked)
--         end
--     end
-- end)
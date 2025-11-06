local carrying = {}
--carrying[source] = targetSource, source is carrying targetSource
local carried = {}
--carried[targetSource] = source, targetSource is being carried by source

RegisterServerEvent("CarryPeople:sync")
AddEventHandler("CarryPeople:sync", function(targetSrc)
    local source = source
    local sourcePed = GetPlayerPed(source)
    local sourceCoords = GetEntityCoords(sourcePed)
    local targetPed = GetPlayerPed(targetSrc)
    local targetCoords = GetEntityCoords(targetPed)
    if #(sourceCoords - targetCoords) <= 3.0 then
        TriggerClientEvent("CarryPeople:syncTarget", targetSrc, source)
        carrying[source] = targetSrc
        carried[targetSrc] = source
    end
end)

RegisterServerEvent("CarryPeople:stop")
AddEventHandler("CarryPeople:stop", function(targetSrc)
    local source = source

    if carrying[source] then
        TriggerClientEvent("CarryPeople:cl_stop", targetSrc)
        carrying[source] = nil
        carried[targetSrc] = nil
    elseif carried[source] then
        local xPlayer = ESX.GetPlayerFromId(source)
        if xPlayer then
            local Coords = xPlayer.getCoords()
            Player(carried[source]).state:set('DeadthCoords', {X = Coords.x, Y = Coords.y, Z = Coords.z-0.8})

            TriggerClientEvent("CarryPeople:cl_stop", carried[source])

            carrying[carried[source]] = nil
            carried[source] = nil
        end
    end
end)

AddEventHandler('playerDropped', function(reason)
    local source = source
    local sourcePlayer = Player(source)

    if sourcePlayer.state.isCarrying then
        local target = sourcePlayer.state.isCarrying
        local targetPlayer = Player(target)

        sourcePlayer.state.isCarrying = nil
        targetPlayer.state.isBeingCarried = nil
    end

    if sourcePlayer.state.isBeingCarried then
        local carrier = sourcePlayer.state.isBeingCarried
        local carrierPlayer = Player(carrier)

        carrierPlayer.state.isCarrying = nil
        sourcePlayer.state.isBeingCarried = nil
    end
end)

ESX.RegisterServerCallback('CarryPeople:server:GetPlayerStatus', function(source, cb, playerId)
    local targetPlayer = Player(playerId)
    if targetPlayer.state.isDead or targetPlayer.state.Injured or targetPlayer.state.Helpup then
        cb(true)
    else
        cb(false)
    end
end)
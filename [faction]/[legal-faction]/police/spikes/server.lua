local spikeModel = joaat("p_ld_stinger_s")
local spikes = {}

RegisterNetEvent('spikes:server:Add', function(playerId, position)
    local spike = CreateObjectNoOffset(spikeModel, position.x, position.y, position.z, true, true, false)
    SetEntityHeading(spike, position.w)
    FreezeEntityPosition(spike, true)

    spikes[NetworkGetNetworkIdFromEntity(spike)] = {
        ['byID'] = playerId,
        ['position'] = position
    }
    TriggerClientEvent('spikes:client:Sync', -1, spikes)
end)

RegisterNetEvent('spikes:server:Remove', function(netId, toRemove)
    if spikes[netId] then
        DeleteEntity(NetworkGetEntityFromNetworkId(netId))
        spikes[netId] = nil
        TriggerClientEvent('spikes:client:Sync', -1, spikes)
        if toRemove then

        end
    end
end)

AddEventHandler('esx:playerDropped', function(playerId, reason)
	for _, results in pairs(spikes) do
        if spikes[_].byID == playerId then
            TriggerEvent("spikes:server:Remove", _, false)
        end
    end
end)
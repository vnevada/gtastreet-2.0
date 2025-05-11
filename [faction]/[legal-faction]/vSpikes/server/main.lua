RegisterNetEvent('vSpikes:server:UpdateSpike', function(entity, netId, tag)
    entity = NetworkGetEntityFromNetworkId(entity)
    netId = NetworkGetEntityFromNetworkId(netId)
    if DoesEntityExist(entity) then

        Entity(entity).state:set('Spikes', {CreatedBy = source, CreatedName = Player(source).state.playerName, Tag = tag}, true)
    end
    if DoesEntityExist(netId) then
        Entity(netId).state:set('Spikes', {CreatedBy = source, CreatedName = Player(source).state.playerName, Tag = tag}, true)
    end
end)

RegisterNetEvent('vSpikes:server:TakeSpikes', function(id, tag, backItem)
    local count = 0
    for i, v in pairs(GetAllObjects()) do
        if GetEntityModel(v) == `P_ld_stinger_s` then
            if id then
                local State = Entity(v).state.Spikes
                if State and State.CreatedBy == id and State.Tag == tag then
                    DeleteEntity(v)
                    count += 1
                end
            else
                local State = Entity(v).state.Spikes
                if not State then
                    DeleteEntity(v)
                    count += 1
                end
            end
        end
    end

    if backItem then
        if count >= 5 then
            exports.ox_inventory:AddItem(source, 'spike2', 1)
        else
            exports.ox_inventory:AddItem(source, 'spike', 1)
        end
    end
end)
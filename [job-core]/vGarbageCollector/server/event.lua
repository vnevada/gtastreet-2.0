local allEvents = {
    ["GarbageCollector:server:UpdateMemberFromParty"]   = false,
    ["GarbageCollector:server:StartJobFromParty"]       = false,
    ["GarbageCollector:server:GivePlayerKeys"]          = false,
    ["GarbageCollector:server:SendPartyMessage"]        = false,
    ["GarbageCollector:server:ResetVehicleFromParty"]   = false,
}
local fiveguard_resource = ""
AddEventHandler("fg:ExportsLoaded", function(fiveguard_res, res)
    if res == "*" or res == GetCurrentResourceName() then
        fiveguard_resource = fiveguard_res
        for event,cross_scripts in pairs(allEvents) do
            local retval, errorText = exports[fiveguard_res]:RegisterSafeEvent(event, {
                ban = true,
                log = true
            }, cross_scripts)
            if not retval then
                print("[fiveguard safe-events] "..errorText)
            end
        end
    end
end)

RegisterNetEvent('GarbageCollector:server:SetEntityStatebag', function(entity, statebag, data)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    entity = NetworkGetEntityFromNetworkId(entity)
    if DoesEntityExist(entity) then
        Entity(entity).state:set(statebag, data, true)
    end
end)

RegisterNetEvent('GarbageCollector:server:SetPartyCash', function(PartyTag, cash)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    for i, v in pairs(GetPlayers()) do
        if Player(v).state.GarbageCollector then
            local xPlayer = ESX.GetPlayerFromId(v)
            if xPlayer then
                local Data = Player(v).state.GarbageCollector
                if Data.Party then
                    if Data.Party.ID ~= '' then
                        if Data.Party.ID == PartyTag then
                            TriggerClientEvent('GarbageCollector:client:SetPartyCash', v, cash)
                        end
                    end
                end
            end
        end
    end
end)


RegisterNetEvent('GarbageCollector:server:UpdateMemberFromParty', function(PartyTag)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    local results = {}
    for i, v in pairs(GetPlayers()) do
        if Player(v).state.GarbageCollector then
            local xPlayer = ESX.GetPlayerFromId(v)
            local Data = Player(v).state.GarbageCollector
            if Data.Party then
                if Data.Party.ID ~= '' then
                    if Data.Party.ID == PartyTag then
                        table.insert(results, xPlayer.getName())
                    end
                end
            end
        end
    end

    if json.encode(results) ~= '[]' then
        for i, v in pairs(GetPlayers()) do
            if Player(v).state.GarbageCollector then
                local Data = Player(v).state.GarbageCollector
                if Data.Party then
                    if Data.Party.ID ~= '' then
                        if Data.Party.ID == PartyTag then
                            TriggerClientEvent('GarbageCollector:client:UpdateMemberFromParty', v, results)
                        end
                    end
                end
            end
        end
    end
end)

RegisterNetEvent('GarbageCollector:server:StartJobFromParty', function(PartyTag, plate)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    for i, v in pairs(GetPlayers()) do
        if Player(v).state.GarbageCollector then
            local Data = Player(v).state.GarbageCollector
            if Data.Party then
                if Data.Party.ID ~= '' then
                    if Data.Party.ID == PartyTag and tonumber(v) ~= tonumber(source) then
                        TriggerClientEvent('GarbageCollector:client:StartJobFromParty', v, source, plate)
                    end
                end
            end
        end
    end
end)

RegisterNetEvent('GarbageCollector:server:GivePlayerKeys', function(plate)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    exports.ox_inventory:AddItem(source, 'vehiclekey', 1, {
        description = 'Chìa khóa xe '.. plate .. ' - Auth: Garbage Collector',
        plate = plate})
end)

RegisterNetEvent('GarbageCollector:server:SendPartyMessage', function(PartyTag, message)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    for i, v in pairs(GetPlayers()) do
        if Player(v).state.GarbageCollector then
            local Data = Player(v).state.GarbageCollector
            if Data.Party then
                if Data.Party.ID ~= '' then
                    if Data.Party.ID == PartyTag then
                        TriggerClientEvent('GarbageCollector:client:SendClientMessage', v, message)
                    end
                end
            end
        end
    end
end)

RegisterNetEvent('GarbageCollector:server:ResetVehicleFromParty', function(PartyTag)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    for i, v in pairs(GetPlayers()) do
        if Player(v).state.GarbageCollector then
            local Data = Player(v).state.GarbageCollector
            if Data.Party then
                if Data.Party.ID ~= '' then
                    if Data.Party.ID == PartyTag and tonumber(v) ~= tonumber(source) then
                        TriggerClientEvent('GarbageCollector:client:ResetVehicleFromParty', v, source)
                    end
                end
            end
        end
    end
end)
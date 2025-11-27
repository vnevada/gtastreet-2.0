function GetClosetPlayer(serverId, distance)
    local results = false
    local pName = nil
    for i, v in pairs(lib.getNearbyPlayers(GetEntityCoords(PlayerPedId()), distance)) do
        local id = GetPlayerServerId(v.id)
        local name = Player(GetPlayerServerId(v.id)).state.playerName
        if id == serverId then
            results = true
            pName = name
            break
        end
    end
    return results, pName
end

function TriggerNetEvent(event, ...)
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        exports["fiveguard"]:ExecuteServerEvent(event, ...)
    else TriggerServerEvent(event, ...)
    end
end

function GetPlayerData()
    local data = LocalPlayer.state.Business
    if LocalPlayer.state.Business then
        return { inputType = 'Business', name = data.name, tag = data.tag, rank = data.rank, division = data.division, colour = data.colour }
    else
        return { inputType = 'Job' }
    end
    
end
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
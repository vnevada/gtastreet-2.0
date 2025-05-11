RegisterCommand('createplan', function(source)
    
    local pCoords = GetEntityCoords(PlayerPedId())
    local found, groundZ = GetGroundZFor_3dCoord(pCoords.x, pCoords.y, pCoords.z, false)
    if found then
        cObject(tostring(Config.Pot.Growth[1]), pCoords.x, pCoords.y, groundZ-0.479, nil, false)
    end
end)
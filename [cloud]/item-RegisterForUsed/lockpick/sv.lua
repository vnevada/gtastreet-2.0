local ox = exports.ox_doorlock


lib.callback.register('item-RegisterForUsed:getDoorData', function(source, doorId)
    local doorData = ox:getDoor(doorId)
    return doorData
end)


lib.callback.register('item-RegisterForUsed:setDoorState', function(source, doorId, state)
    local doorData = ox:setDoorState(doorId, state)
    return doorData
end)
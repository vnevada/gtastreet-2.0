--[[ Contains server-side helper functions. ]]

local Utils = {}

-- Deletes a networked object by its network ID(s)
function Utils.deleteNetworkedObject(objectNetId)
    if (type(objectNetId) ~= "table") then
        objectNetId = { objectNetId }
    end
    if #objectNetId == 0 then return false end

    for _, netId in ipairs(objectNetId) do
        local entity = NetworkGetEntityFromNetworkId(netId)
        if DoesEntityExist(entity) then
            DeleteEntity(entity)
        end
    end
    
    return true
end

return Utils

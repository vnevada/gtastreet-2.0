Utils = {
    SpawnPoints = {},

    GetSpawnPoint = function(type)
        if not type then return end

        local points = Config.Center.Spawns[type]
        if not points then return end

        if not Utils.SpawnPoints[type] then 
            return 1, points[1]
        end

        for point, data in pairs(points) do
            if not Utils.SpawnPoints[type][point] then
                return point, data
            end
        end

        return nil, nil
    end,

    ---Sets spawn point as used
    ---@param type string
    ---@param id number?
    ---@return boolean
    SetSpawnPointUsed = function(type, id)
        if not type or not id then return false end

        id = tonumber(id)
        if not id then return false end

        if not Utils.SpawnPoints[type] then
            Utils.SpawnPoints[type] = {}
        end

        if Utils.SpawnPoints[type][id] then
            return false
        end

        local points = Config.Center.Spawns[type]
        if not points then return false end

        Utils.SpawnPoints[type][id] = points[id]

        return true
    end,

    RemoveSpawnPoint = function(type, id)
        if not type or not id then return false end

        id = tonumber(id)
        if not id then return false end

        if not Utils.SpawnPoints[type] then
            return false
        end

        if not Utils.SpawnPoints[type][id] then
            return false
        end

        Utils.SpawnPoints[type][id] = nil
        return true
    end,

    DeepCopy = function(data)
        local dType = type(data)
        local copy
        if dType == 'table' then
            copy = {}
            for k, v in next, data, nil do
                copy[Utils.DeepCopy(k)] = Utils.DeepCopy(v)
            end
            setmetatable(copy, Utils.DeepCopy(getmetatable(data)))
        else -- number, string, boolean, etc
            copy = data
        end
        return copy
    end,
}
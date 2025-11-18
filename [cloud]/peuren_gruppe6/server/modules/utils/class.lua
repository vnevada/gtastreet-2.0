Utils = {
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

    GetCargoTrunkOffset = function(data, offsets)
        if not data then return end

        local offset = vec3(0.0, 0.0, 0.0)
        if next(offsets) then offset = offsets[#offsets].offset end
        local result = {}

        if math.abs(offset.x) <= data.areaSize.x and math.abs(offset.y) <= data.areaSize.y and offset.z <= data.areaSize.z then
            result = vec3(offset.x - data.offsetPos.x, offset.y - data.offsetPos.y, offset.z + data.offsetPos.z)
    
            offset = vec3(offset.x + data.spacing.x, offset.y, offset.z)
            if offset.x > data.areaSize.x then
                offset = vec3(0.0, offset.y + data.spacing.y, offset.z)
                if offset.y > data.areaSize.y then
                    offset = vec3(0.0, 0.0, offset.z + data.spacing.z)
                end
            end
        else
            offset = vec3(0.0, 0.0, offset.z + data.spacing.z)
            result = vec3(offset.x - data.offsetPos.x, offset.y - data.offsetPos.y, offset.z + data.offsetPos.z)
        end

        offsets[#offsets + 1] = {
            offset = offset,
            result = result,
            netId = nil,
            states = {}
        }

        return result, offsets
    end,
}
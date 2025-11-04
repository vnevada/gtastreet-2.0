Electrician = {
    Data = {},

    Create = function(source, groupId, stops)
        if not source or not groupId or not stops then return false end

        local locations = Electrician.GetLocations(stops)
        if not locations then return false end

        Electrician.Data[groupId] = {
            stops = stops,
            locations = locations,
        }

        return Electrician.SetTask(source, groupId)
    end,

    SetTask = function(source, groupId)
        if not source or not groupId then return false end

        local data = Electrician.Data[groupId]
        if not data then return false end

        local length = next(data.locations)
        if not length then
            lib.Groups.SendEvent(source, groupId, 'peuren_electricianjob:Electrician:GetBackToCenter')
            return false
        end

        local locationId = math.random(1, tonumber(length))
        local nextLocation = data.locations[tostring(locationId)]
        lib.Groups.SendEvent(source, groupId, 'peuren_electricianjob:Electrician:NewTask', nextLocation)
        Electrician.Data[groupId].locations[tostring(locationId)] = nil

        return true
    end,

    GetLocations = function(stops)
        if not stops then return end

        local result = {}

        if stops > #Config.Locations then
            stops = #Config.Locations
        end

        for i = 1, stops do
            if stops <= #result then
                return result
            end

            local locationId = math.random(1, #Config.Locations)

            if not result[tostring(locationId)] then
                result[tostring(locationId)] = Config.Locations[locationId]
            end
        end

        return result
    end
}
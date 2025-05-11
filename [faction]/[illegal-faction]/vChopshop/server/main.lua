function RandomString(len)
    math.randomseed(os.time())
    local character_set = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"
    
    local string_sub = string.sub
    local math_random = math.random
    local table_concat = table.concat
    local character_set_amount = #character_set
    local number_one = 1
    local default_length = len
    
    local function generate_key(length)
        local random_string = {}
    
        for int = number_one, length or default_length do
            local random_number = math_random(number_one, character_set_amount)
            local character = string_sub(character_set, random_number, random_number)
    
            random_string[#random_string + number_one] = character
        end
    
        return table_concat(random_string)
    end

    return generate_key(default_length)
end

local Data = {}

Citizen.CreateThread(function()
    while true do
        local Sleep = Config.MinutesBetweenGeneration * 60000 * 2
        
        local count = 0
        for i, v in pairs(Data) do count += 1 end
        if count < Config.MissionLimit then
            local random = math.random() * 100
            local nData = Config.Missions[1]
            for i, v in pairs(Config.Missions) do
                if random < v.Chance then
                    nData = v
                end
            end
            if nData then
                nData.Status = true
                Data[RandomString(5):upper()] = nData
            end
            Sleep = Config.MinutesBetweenGeneration * 60000
        end
        Wait(Sleep)
    end
end)

function GetMissionData()
    return Data
end

function GetMissionDataFromKey(key)
    return Data[key]
end

function SetMissionForPlayer(playerId, data, key)
    local results = false
    if data == Data[key] then

        local Vehicles = {}
        for i = 1, Data[key].FindVehicle do
            local random = math.random(#Data[key].Vehicles)            
            for _, vData in pairs(Vehicles) do
                while vData.Model == Data[key].Vehicles[random].Model do
                    random = math.random(#Data[key].Vehicles)
                    Wait(100)
                end
            end
            table.insert(Vehicles, i, Data[key].Vehicles[random])
        end

        Data[key] = {
            Key     = key,
            Class   = Data[key].Class, 
            Status  = false,
            Invite  = Config.CanInvite,
            Starter = playerId,
            Rewards = Data[key].Rewards,
            Item    = Data[key].Item,
            FindVehicle = Data[key].FindVehicle,
            Vehicle = Vehicles,
            Delivery = Config.Delivery[math.random(#Config.Delivery)],
        }
        results = Data[key]
    end
    return results
end

function RemoveMissionFromKey(key)
    Data[key] = nil
end
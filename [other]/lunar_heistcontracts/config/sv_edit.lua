Editable = {}

local databaseTables = {
    [[
    CREATE TABLE IF NOT EXISTS lunar_contracts (
        id INT AUTO_INCREMENT PRIMARY KEY,
        data LONGTEXT,
        extra_data LONGTEXT
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
    ]],
    [[
    CREATE TABLE IF NOT EXISTS lunar_contracts_profiles (
        identifier VARCHAR(50) PRIMARY KEY,
        username VARCHAR(255) NOT NULL UNIQUE,
        image VARCHAR(255),
        firstLogin INT,
        completedContracts INT,
        lastActive INT,
        crypto INT,
        xp INT
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
    ]]
}

MySQL.ready(function()
    for i = 1, #databaseTables do
        MySQL.query.await(databaseTables[i])
    end
end)

-- Only works if Config.overrideCrypto is true 
function Editable.getPlayerCrypto(identifier)
    -- Add your export here
end

-- Only works if Config.overrideCrypto is true 
function Editable.addPlayerCrypto(identifier, amount)
    -- Add your export here
end

-- Only works if Config.overrideCrypto is true 
function Editable.removePlayerCrypto(identifier, amount)
    -- Add your export here
end

-- Only works if Config.overrideExperience is true 
function Editable.getPlayerExperience(identifier)
    -- Add your export here
end

-- Only works if Config.overrideExperience is true 
function Editable.addPlayerExperience(identifier, amount)
    -- Add your export here
end

-- Only works if Config.overrideExperience is true 
function Editable.removePlayerExperience(identifier, amount)
    -- Add your export here
end

function Utils.createVehicle(model, coords, type)
    local vCoords = vec3(coords.x, coords.y, coords.z - 0.70)    
    local vehicles = {
        [`premier`] = 'premier',
        [`dilettante`] = 'dilettante',
        [`asbo`] = 'asbo',
        [`panto`] = 'panto',
        [`blista`] = 'blista',
        [`blista2`] = 'blista2',
    }

    for i, v in pairs(vehicles) do
        if i == model then
            model = v
            break
        end
    end

    local Vehicle = nil
    ESX.OneSync.SpawnVehicle(model, vCoords, coords.w, {}, function(NetworkId)
        Vehicle = NetworkGetEntityFromNetworkId(NetworkId) -- returns the vehicle handle, from the NetworkId.
        for seatIndex = -1, 6 do
            local ped = GetPedInVehicleSeat(Vehicle, seatIndex)
            local type = GetEntityPopulationType(ped)
    
            if type > 0 and type < 6 then
                DeleteEntity(ped)
            end
        end

    end)
    while not Vehicle do
        Wait(100)
    end

    local players = ESX.OneSync.GetPlayersInArea(vec3(coords.x, coords.y, coords.z), 200)

    for i, v in pairs(players) do
        TriggerClientEvent('LunarHeistcontract:client:SetVehiclePlate', v.id, NetworkGetNetworkIdFromEntity(Vehicle))
    end

    return Vehicle
end
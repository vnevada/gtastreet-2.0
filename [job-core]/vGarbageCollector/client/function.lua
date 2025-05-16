--- @param hash: Ped Models
--- @param coords: vector4
--- @param isNetwork: boolen
--- @return PedId (and netId if isNetwork == true)

CreateNPC = function(model, coords, isNetwork)
    RequestModel(model)
    while not HasModelLoaded(model) do
        Wait(0)
    end

    RemoveNPC(ped)

    local ped = CreatePed(1, model, coords.x, coords.y, coords.z, coords.w, isNetwork, true)

    while not DoesEntityExist(ped) do
        Wait(5)
    end

    SetPedDefaultComponentVariation(ped)
    SetModelAsNoLongerNeeded(model)

    FreezeEntityPosition(ped, true)
    local Height = coords.z - GetEntityHeightAboveGround(ped)
    SetEntityCoords(ped, coords.x, coords.y, Height + 1.0)
    JobInteraction(ped)
    return ped
end

RemoveNPC = function(entity)
    if DoesEntityExist(entity) then
        exports["is_interaction"]:removeLocalEntity(entity, Config.NPC.Interaction)
        DeleteEntity(entity)
    end
end

ResetVehicleData = function(incParty)
    local Data = LocalPlayer.state.GarbageCollector
    if incParty then
        TriggerNetEvent('GarbageCollector:server:ResetVehicleFromParty', Data.Party.ID)
        Data.IsVehicle = nil
        LocalPlayer.state:set(Config.Personal.StateBag.Name, Data, true)
        RemoveBlips(1)
    else
        Data.IsVehicle = nil
        LocalPlayer.state:set(Config.Personal.StateBag.Name, Data, true)
        RemoveBlips(2)
    end
end

GetGarbageData = function(gType, vehicleId)
    gType = tonumber(gType)

    local Garbage = {}
    local GarbageData = Entity(vehicleId).state.TrashData.Garbage

    if gType == 1 then
        Garbage = {
            ['Recycling'] = {Bag = 0, Weight = 0},
            ['Organic']   = {Bag = 0, Weight = 0},
            ['Inorganic'] = {Bag = 0, Weight = 0},
        }
    elseif gType == 2 then
        Garbage = {
            ['Trashbag'] = {Bag = 0, Weight = 0},
        }
    end
    for i, v in pairs(GarbageData) do
        for garbage, value in pairs(Garbage) do
            if i == garbage then
                if json.encode(v) ~= '[]' then
                    for id, data in pairs(v) do
                        if data then
                            if json.encode(data) ~= '[]' then
                                local mapData = nil
                                if type(data) ~= 'number' then
                                    if data.Weight then
                                        Garbage[i].Weight = Garbage[i].Weight + data.Weight
                                    else
                                        Garbage[i].Weight = Garbage[i].Weight + data.weight
                                    end
                                else
                                    Garbage[i].Weight = Garbage[i].Weight + data
                                end
                            else
                                Garbage[i].Weight = Garbage[i].Weight + data
                            end
                            Garbage[i].Bag += 1
                        end
                    end
                end
            end
        end
    end
    return Garbage
end

GenerateGarbage = function(weight)
    local Results = {
        Garbage = nil,
        Weight  = math.random(math.floor(weight/Config.Classify.GarbageRate), weight),
    }
    local GarbageRand = math.random(Config.Disposal.RandomMax)
    for i, v in pairs(Config.Disposal.Data) do
        if GarbageRand >= v.Random.Min and GarbageRand <= v.Random.Max then
            Results.Garbage = i
            SendDiscordLog('yellow', ('%s Random %s (Results: %s)'):format(LocalPlayer.state.playerName, GarbageRand, GarbageRand >= v.Random.Min and GarbageRand <= v.Random.Max), '')
        end
    end
    if not Results.Garbage then Results.Garbage = 'Inorganic' end

    return Results
end

GenerateParty = function()
    local charset = "QWERTYUIOPASDFGHJKLZXCVBNM1234567890"
    local results = {}
    local length, r = 4, nil
    for i = 1, length do
        r = math.random(1, #charset)
        table.insert(results, charset:sub(r, r))
    end
    
    return table.concat(results)
end

GeneratePlate = function()
    local charset = "QWERTYUIOPASDFGHJKLZXCVBNM1234567890"
    local results = {}
    local length, r = 3, nil
    for i = 1, length do
        r = math.random(1, #charset)
        table.insert(results, charset:sub(r, r))
    end
    
    return table.concat(results)
end


CheckVehicleSpawn = function()
    local results = nil

    for i, v in pairs(Config.Job.VehicleSpawn) do
        if ESX.Game.IsSpawnPointClear(vec3(v.x, v.y, v.z) , 3.0) then
            results = v
            break
        end
    end
    return results
end

Draw3DText = function(coords, alpha, scale, text)
    SetTextColour(95, 123, 153, alpha)
    SetTextScale(scale, scale)
    SetTextFont(4)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(coords.x, coords.y, coords.z, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

SendDiscordLog = function(color, title, content)
    if Config.Logs.Enable then
        TriggerServerEvent('GarbageCollector:server:SendDiscordEmbed', color, title, content)
    end
end
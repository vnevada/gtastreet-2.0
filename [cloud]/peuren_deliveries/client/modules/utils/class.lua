Utils = {
    Ped = {},
    Data = {
        Blips = {},
        RadiusBlips = {},
        Markers = {},
    },
    
    ---Laods model
    ---@param model string
    LoadModel = function(model)
        RequestModel(model)
        while not HasModelLoaded(model) do
            Wait(0)
        end
    end,

    ---Loads animation dictionaries
    ---@param dict string
    LoadAnimDict = function(dict)
        while not HasAnimDictLoaded(dict) do
            RequestAnimDict(dict)
            Wait(100)
        end
    end,

    ---Creates blip
    ---@param type string 
    ---@param pos vector3 
    CreateBlip = function(type, pos)
        local blip = Config.Blips[type]

        local xPos = blip.radius.enabled and pos.x + blip.radius.offsets or pos.x 
        local yPos = blip.radius.enabled and pos.y + blip.radius.offsets or pos.y

        if not Utils.Data.blip then Utils.Data.blip = {} end 
        if not Utils.Data.radiusBlip then Utils.Data.radiusBlip = {} end 
    
        if blip.radius.enabled then 
            Utils.Data.radiusBlip[type] = {}
            local Radius = AddBlipForRadius(xPos, yPos, 0.0, blip.radius.radius + 0.0)
            SetBlipSprite(Radius, blip.radius.sprite)
            SetBlipColour(Radius, blip.radius.color)
            SetBlipAlpha(Radius, 80) 
            Utils.Data.radiusBlip[type] = Radius
        end
    
        Utils.Data.blip[type] = {}
        local Blip = AddBlipForCoord(xPos, yPos, pos.z)
        SetBlipSprite(Blip, blip.sprite)
        SetBlipDisplay(Blip, 4)
        SetBlipColour(Blip, blip.color)
        SetBlipScale(Blip, blip.scale + 0.0)
        SetBlipAsShortRange(Blip, true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString(blip.label)
        EndTextCommandSetBlipName(Blip)

        if blip.route then 
            SetBlipRoute(Blip, true)
        end
        Utils.Data.blip[type] = Blip
    end, 

    ---Removes created blips
    ---@param type string
    RemoveBlip = function(type)
        if not Utils.Data then return end

        if Utils.Data.radiusBlip then 
            if Utils.Data.radiusBlip[type] then
                RemoveBlip(Utils.Data.radiusBlip[type])        
            end
        end

        if Utils.Data.blip then 
            if Utils.Data.blip[type] then         
                RemoveBlip(Utils.Data.blip[type])
            end
        end
    end,

    ---Gets if a spawnpoint is clear of vehicles or objects
    ---@param pos vector3
    ---@param radius number
    ---@return boolean
    ---@return string 
    IsSpawnPointClear = function(pos, radius)
        for _, vehicle in pairs(GetGamePool('CVehicle')) do
            local distance = #(pos - GetEntityCoords(vehicle))
            if distance < radius then
                return false, "Vehicle nearby"
            end
        end

        for _, object in pairs(GetGamePool('CObject')) do
            local distance = #(pos - GetEntityCoords(object))
            if distance < radius then
                return false, "Object nearby"
            end
        end

        return true, "Spawn point clear"
    end,

    ---Gets available spawnpoints to spawn vehicles, packages, pallets, etc.
    ---@param spawns table
    ---@return vector3 | nil
    ---@return number | nil
    GetAvailableSpawn = function(spawns)
        local pos, heading = nil, nil
    
        for _,v in pairs(spawns) do
            if Utils.IsSpawnPointClear(v.pos, 2) then
                pos = v.pos
                heading = v.heading
                return pos, heading
            end
        end
    
        return pos, heading
    end,

    RemoveObject = function(entity)
        local netId = NetworkGetNetworkIdFromEntity(entity)
        if not NetworkDoesNetworkIdExist(netId) then return end
        TriggerServerEvent('peuren_deliveries:removeObject', netId)
    end,

    RemoveVehicle = function(vehicle)
        if not vehicle then return end 
        local netId = NetworkGetNetworkIdFromEntity(vehicle)
        if not NetworkDoesNetworkIdExist(netId) then return end
        TriggerServerEvent('peuren_deliveries:removeVehicle', netId)
    end,

    ---Spawns ped
    ---@param type string
    ---@param pos vector4
    ---@param args table | nil
    ---@return number | nil
    SpawnPed = function(type, pos, cb, args)
        if not pos then return end

        local model = Config.Peds[math.random(1, #Config.Peds)]
        if not model then return end

        Utils.Ped[type] = {}

        local poly = lib.Poly.AddCircularZone(pos, Config.PedRenderDistance, function(entered)
            if entered then
                Utils.LoadModel(model)
                local ped, attempts = CreatePed(4, GetHashKey(model), pos.x, pos.y, pos.z - 1.0, pos.w, false, true), 30

                while not DoesEntityExist(ped) and attempts > 0 do
                    Wait(100)
                    attempts -= 1
                end

                SetEntityAsMissionEntity(ped, true, false)
                FreezeEntityPosition(ped, true)
                SetPedCanRagdoll(ped, false)
                SetBlockingOfNonTemporaryEvents(ped, true)
                SetPedFleeAttributes(ped, 0, false)
                SetPedCombatAttributes(ped, 17, true)
                SetEntityInvincible(ped, true)
                SetPedSeeingRange(ped, 0)

                Interactions.Set[type](Jobs.Data.args.groupId, ped, args)
                Jobs.Data.args.ped = ped
                Utils.Ped[type].entity = ped
                return cb(ped)
            end

            if not Jobs.Data.args.ped then
                return cb(false)
            end

            DeleteEntity(Utils.Ped[type].entity)
            Utils.Ped[type].entity = nil
            Jobs.Data.args.ped = nil
            cb(false)
        end)

        Utils.Ped[type].poly = poly
        return Jobs.Data.args.ped
    end,

    ---Removes spawned ped
    ---@param type string
    RemovePed = function(type, ped)
        if not type then return end

        if Utils.Ped[type].poly then
            lib.Poly.RemoveZone(Utils.Ped[type].poly)
        end

        if ped then
            Interactions.Remove[type](Jobs.Data.args.groupId, ped)
            CreateThread(function()
                Wait(Config.DeletionTimeout or 30000)
                if DoesEntityExist(ped) then
                    DeletePed(ped)
                end
            end)
        end
    end,

    FormatArray = function(data)
        if not data then return end

        table.sort(data, function(a, b)
            return a.level < b.level
        end)

        return data
    end,

    CreateMarker = function(data)
        if not data then return end

        if not Utils.Data.Markers then Utils.Data.Markers = {} end
        if Utils.Data.Markers[data.id] then return end

        Utils.Data.Markers[data.id] = true

        CreateThread(function()
            while Utils.Data.Markers[data.id] do
                DrawMarker(data.sprite, data.pos.x, data.pos.y, data.pos.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, data.size.x or 1.0, data.size.y or 1.0, data.size.y or 1.0, data.color.r, data.color.g, data.color.b, data.color.a, data.move, true, 2, false, nil, nil, false)
                Wait(1)
            end
        end)
    end,

    RemoveMarker = function(id)
        if not id then return end
        Utils.Data.Markers[id] = nil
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
Utils = {
    Data = {},
    Ped = {},
    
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

    WaitForSyncNet = function(netId, tries) 
        if not netId then return false end 
        if not tries then tries = 10 end 

        local originalTries = tries
        while not NetworkDoesNetworkIdExist(netId) and tries > 0 do 
            Wait(250)
            tries -= 1
        end
        
        local success = NetworkDoesNetworkIdExist(netId)
        if not success then
            print('WaitForSyncNet failed for netId:', netId, 'after', originalTries, 'attempts')
        end
        
        return success
    end,

    ---Creates blip
    ---@param type string 
    ---@param pos vector3 
    CreateBlip = function(type, pos)
        local blip = Config.Blips[type]
        if blip.disable then return end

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

        if Utils.Data?.radiusBlip and Utils.Data.radiusBlip?[type] then
            RemoveBlip(Utils.Data.radiusBlip[type])   
        end

        if Utils.Data?.blip and Utils.Data.blip[type] then
            RemoveBlip(Utils.Data.blip[type])
        end
    end,

    ---Spawns ped
    ---@param type string
    ---@param model string
    ---@param pos vector4
    ---@return number | nil
    SpawnPed = function(type, model, pos)
        if not model or not pos then return end

        local poly = lib.Poly.AddCircularZone(pos, Config.PedRenderDistance, function(entered)
            if entered then
                Utils.LoadModel(model)
                local ped, attempts = CreatePed(4, model, pos.x, pos.y, pos.z - 1.0, pos.w, false, true), 30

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

                Interactions.Set[type](Jobs.Data.args.groupId, ped, nil)
                Jobs.Data.args.ped = ped
                Utils.Ped.entity = ped
                return
            end

            if not Jobs.Data.args.ped then
                return
            end

            DeleteEntity(Utils.Ped.entity)
            Utils.Ped.entity = nil
            Jobs.Data.args.ped = nil
        end)

        Utils.Ped.poly = poly
    end,

    ---Removes spawned ped
    ---@param type string
    RemovePed = function(type)
        if not type then return end

        if Utils.Ped.poly then
            lib.Poly.RemoveZone(Utils.Ped.poly)
        end

        if Utils.Ped.entity then
            Interactions.Remove[type](Jobs.Data.args.groupId, Utils.Ped.entity)
            CreateThread(function()
                Wait(Config.PedDeletionTimeout or 30000)
                if DoesEntityExist(Utils.Ped.entity) then
                    DeletePed(Utils.Ped.entity)
                end
            end)
        end
    end,

    ---Gets if a spawnpoint is clear of vehicles or objects
    ---@param pos vector3
    ---@param radius number
    ---@return boolean
    ---@return string 
    IsSpawnPointClear = function(pos, radius)
        -- Check for vehicles in the vicinity
        for _, vehicle in pairs(GetGamePool('CVehicle')) do
            local distance = #(pos - GetEntityCoords(vehicle))
            if distance < radius then
                return false, "Vehicle nearby"
            end
        end

        -- Check for objects in the vicinity
        for _, object in pairs(GetGamePool('CObject')) do
            local distance = #(pos - GetEntityCoords(object))
            if distance < radius then
                return false, "Object nearby"
            end
        end

        return true, "Spawn point clear"
    end,

    ---Gets available spawnpoints to spawn vehicles and cargo.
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

    SpawnBag = function(pos, interactions)
        if not pos then return end

        local attempts = 0
        local id = Jobs.Data.groupId
        local model = Config.Contracts[Jobs.Data.args.job].bag.model

        -- Ensure model is loaded before spawning
        Utils.LoadModel(model)
        local metadata = Jobs.Data.args
        metadata.freeze = true

        local result = lib.EntitySync.CreateEntity(model, pos, metadata)
        while not result and attempts < 60 do
            Wait(100)
            attempts += 1
        end

        if not result or not result.netId then
            print('Failed to create bag entity after 6 seconds')
            return
        end

        -- Extended wait for better network sync
        Wait(1500)

        local success = lib.EntitySync.RequestEntityControl(result.netId)
        if not success then
            print('Failed to request control of bag entity:', result.netId)
            return
        end

        local bag = NetworkGetEntityFromNetworkId(result.netId)
        attempts = 0

        while not DoesEntityExist(bag) and attempts < 60 do
            Wait(100)
            bag = NetworkGetEntityFromNetworkId(result.netId)
            attempts += 1
        end

        if not DoesEntityExist(bag) then
            print('Bag entity failed to spawn after 6 seconds')
            return
        end

        -- Enhanced entity setup for better persistence
        SetEntityCollision(bag, false, false)
        PlaceObjectOnGroundProperly(bag)
        SetEntityHeading(bag, pos.w or 0.0)
        FreezeEntityPosition(bag, true)
        SetEntityAsMissionEntity(bag, true, false)
        
        -- Set entity as persistent to help with streaming
        SetEntityAsNoLongerNeeded(bag)
        SetNetworkIdCanMigrate(result.netId, false) -- Prevent migration issues
        
        -- Add to entity state tracking
        Entity(bag).state:set('isCargo', true, true)
        Entity(bag).state:set('spawnTime', GetGameTimer(), true)

        if interactions then
            Entity(bag).state:set('busy', false, true)
            Interactions.Register(id, 'bag', result.netId)
        end
        
        return bag
    end,

    RemoveObject = function(entity)
        local netId = NetworkGetNetworkIdFromEntity(entity)
        if not NetworkDoesNetworkIdExist(netId) then return end
        TriggerServerEvent('peuren_gruppe6:removeObject', netId)
    end,

    RemoveVehicle = function(vehicle)
        if not vehicle then return end 
        local netId = NetworkGetNetworkIdFromEntity(vehicle)
        if not NetworkDoesNetworkIdExist(netId) then return end
        TriggerServerEvent('peuren_gruppe6:removeVehicle', netId)
    end,
    
    TabletAnimation = function()
        if not Interface.States.open then return end
        local tabletDict = "amb@code_human_in_bus_passenger_idles@female@tablet@base"
        local tabletAnim = "base"
        local tabletProp = `prop_cs_tablet`
        local tabletBone = 60309
        local tabletOffset = vector3(0.03, 0.002, -0.0)
        local tabletRot = vector3(10.0, 160.0, 0.0)

        Utils.LoadAnimDict(tabletDict)
        Utils.LoadModel(tabletProp)
    
        local plyPed = PlayerPedId()
        local tabletObj = CreateObject(tabletProp, 0.0, 0.0, 0.0, true, true, false)
        local tabletBoneIndex = GetPedBoneIndex(plyPed, tabletBone)
    
        AttachEntityToEntity(tabletObj, plyPed, tabletBoneIndex, tabletOffset.x, tabletOffset.y, tabletOffset.z, tabletRot.x, tabletRot.y, tabletRot.z, true, false, false, false, 2, true)
        SetModelAsNoLongerNeeded(tabletProp)
    
        CreateThread(function()
            while Interface.States.open do
                Wait(0)
                if not IsEntityPlayingAnim(plyPed, tabletDict, tabletAnim, 3) then
                    TaskPlayAnim(plyPed, tabletDict, tabletAnim, 3.0, 3.0, -1, 49, 0, false, false, false)
                end
            end
    
            ClearPedSecondaryTask(plyPed)
            Citizen.Wait(250)
            DetachEntity(tabletObj, true, false)
            DeleteEntity(tabletObj)
        end)
    end,

    GiveBag = function()
        local result = lib.Framework.Callbacks.Trigger("peuren_gruppe6:job:AddBag", Jobs.Data.groupId)
        return result
    end,

    RemoveBag = function()
        local result = lib.Framework.Callbacks.Trigger("peuren_gruppe6:job:RemoveBag", Jobs.Data.groupId)
        return result
    end,

    FormatArray = function(data)
        if not data then return {} end

        local result = {}

        for _, v in pairs(data) do
            result[#result + 1] = v
        end

        return result
    end,

    CreateMarker = function(type, pos)
        if not type or not pos then return end 
        if not Utils.Data.markers then Utils.Data.markers = {} end

        Utils.Data.markers[type] = true

        CreateThread(function()
            while Utils.Data.markers and Utils.Data?.markers[type] do
                DrawMarker(39, pos.x, pos.y, pos.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 1.0, 1.0, 81, 145, 107, 250, true, true, 2, false, nil, nil, false)
                Wait(1)
            end
        end)
    end,

    RemoveMarker = function(type)
        if not type then return end 
        if not Utils.Data.markers then return end
        if not Utils.Data.markers[type] then return end
        Utils.Data.markers[type] = false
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
    end
}
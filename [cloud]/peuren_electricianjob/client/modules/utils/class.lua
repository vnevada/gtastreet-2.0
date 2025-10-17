Utils = {
    Data = {
        Blips = {},
        RadiusBlips = {},
        Markers = {},
        Prompts = {}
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

    WaitForSyncNet = function(netId, tries) 
        if not netId then return end 
        if not tries then tries = 20 end 

        while not NetworkDoesNetworkIdExist(netId) and tries > 0 do 
            Wait(250)
            tries -= 1
        end
    end,

    WaitForSyncEntity = function(entity, tries) 
        if not entity then return end 
        if not tries then tries = 100 end 

        while DoesEntityExist(entity) and not NetworkGetEntityIsNetworked(entity) and tries > 0 do 
            NetworkRegisterEntityAsNetworked(entity) 
            Wait(100) 
            tries -= 1
        end
    end,

    Lerp = function(a, b, t)
        return a + (b - a) * t
    end,

    ---Creates blip
    ---@param type string 
    ---@param pos vector3 
    ---@param index number
    CreateBlip = function(type, pos, index)
        local blip = Config.Blips[type]
        if blip.disable then return end
    
        local Radius = nil
        if blip.radius?.enabled then
            Radius = AddBlipForRadius(pos.x, pos.y, 0.0, blip.radius.radius + 0.0)
            SetBlipSprite(Radius, blip.radius.sprite)
            SetBlipColour(Radius, blip.radius.color + 0.0)
            SetBlipAlpha(Radius, 80) 
        end  

        local Blip = AddBlipForCoord(pos.x, pos.y, pos.z)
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

        if index then 
            if Utils.Data.Blips then
                if not Utils.Data.Blips[type] then 
                    Utils.Data.Blips[type] = {}
                    Utils.Data.Blips[type][index] = {}
                end
            end

            if Utils.Data.RadiusBlips then 
                if not Utils.Data.RadiusBlips[type] then 
                    Utils.Data.RadiusBlips[type] = {}
                    Utils.Data.RadiusBlips[type][index] = {}
                end
            end

            Utils.Data.Blips[type][index] = Blip
            if not Radius then return end
            Utils.Data.RadiusBlips[type][index] = Radius
        else
            if not Utils.Data.Blips[type] then
                Utils.Data.Blips[type] = {}
            end

            if not Utils.Data.RadiusBlips[type] then
                Utils.Data.RadiusBlips[type] = {}
            end

            Utils.Data.Blips[type] = Blip
            if not Radius then return end
            Utils.Data.RadiusBlips[type] = Radius
        end

        return Blip
    end,

    ---Removes created blips
    ---@param type string
    ---@param index number
    RemoveBlip = function(type, index)
        if not Utils.Data then return end
        local blip = Config.Blips[type]

        if index then 
            if Utils.Data.RadiusBlips[type] and blip.radius?.enabled then 
                if Utils.Data.RadiusBlips[type][index] then
                    RemoveBlip(Utils.Data.RadiusBlips[type][index])      
                    Utils.Data.RadiusBlips[type][index] = nil
                end
            end

            if Utils.Data.Blips[type] then 
                if Utils.Data.Blips[type][index] then   
                    RemoveBlip(Utils.Data.Blips[type][index])
                    Utils.Data.Blips[type][index] = nil
                end
            end
        else 
            if Utils.Data.RadiusBlips[type] and blip.radius?.enabled then
                RemoveBlip(Utils.Data.RadiusBlips[type])        
                Utils.Data.RadiusBlips[type] = nil
            end

            if Utils.Data.Blips[type] then         
                RemoveBlip(Utils.Data.Blips[type])
                Utils.Data.Blips[type] = nil
            end
        end
    end,

    ---Spawns ped
    ---@param type string
    ---@param model string
    ---@param pos vector4
    ---@return number
    SpawnPed = function(type, model, pos)     
        if not Utils.Data.ped then Utils.Data.ped = {} end        

        Utils.LoadModel(model)        
        local ped = CreatePed(4, model, pos.x, pos.y, pos.z - 1.0, pos.w, false, false)
        while not DoesEntityExist(ped) do Wait(100) end
        
        Utils.Data.ped[type] = ped     

        FreezeEntityPosition(ped, true)
        SetPedCanRagdoll(ped, false)
        SetBlockingOfNonTemporaryEvents(ped, true)
        SetPedFleeAttributes(ped, 0, false)
        SetPedCombatAttributes(ped, 17, true)
        SetEntityInvincible(ped, true)
        SetPedSeeingRange(ped, 0)
        return ped
    end,

    ---Removes spawned ped
    ---@param type string
    RemovePed = function(type)
        if not type then return end
        if not Utils.Data then return end
        if not Utils.Data.ped[type] then return end
        local entity = Utils.Data.ped[type]                    
        Interactions.Delete(Jobs.Data.args.groupId, 'pickup', entity)
        ClearPedTasks(entity)
        FreezeEntityPosition(entity, false)
        TaskWanderStandard(entity, 10.0, 10)
        Utils.Data.ped[type] = nil
    end,

    ---Gets if a spawnpoint is clear of entities
    IsSpawnPointClear = function(entities, isPlayerEntities, coords, maxDistance)
        local nearbyEntities = {}

        if coords then
            coords = vector3(coords.x, coords.y, coords.z)
        else
            local playerPed = PlayerPedId()
            coords = GetEntityCoords(playerPed)
        end
    
        for k, entity in pairs(entities) do
            local distance = #(coords - GetEntityCoords(entity))
    
            if distance <= maxDistance then
                nearbyEntities[#nearbyEntities + 1] = isPlayerEntities and k or entity
            end
        end
    
        return #nearbyEntities == 0
    end,   

    ---Gets available spawnpoints to spawn vehicles, packages, pallets, etc.
    ---@param spawns table
    ---@return vector3 | nil
    ---@return number | nil
    GetAvailableSpawn = function(spawns)
        local pos, heading = nil, nil
    
        for _,v in pairs(spawns) do
            local result = Utils.IsSpawnPointClear(GetGamePool("CVehicle"), false, v.pos, 5.0)
            if result then 
                pos = v.pos
                heading = v.heading
                return pos, heading
            end
            Wait(100)
        end
    
        return pos, heading
    end,
    
    CreateObject = function(data, freeze, networked)
        Utils.LoadModel(data.prop)
        local prop = CreateObject(data.prop, data.pos.x, data.pos.y, data.pos.z - 1.0, networked or false, networked or false, false)
        SetEntityHeading(prop, data.pos.w + 180.0)
        FreezeEntityPosition(prop, freeze or 0)
        return prop
    end,

    CreatePed = function(data, freeze, networked)
        Utils.LoadModel(data.model)        
        local ped = CreatePed(4, data.model, data.pos.x, data.pos.y, data.pos.z - 1.0, networked or false, networked or false, false)
        SetEntityHeading(ped, data.pos.w + 180.0)
        FreezeEntityPosition(ped, freeze or 0)
        return ped
    end,

    DestroyObject = function(entity)
        if not entity then return end
        SetEntityAsMissionEntity(entity, false, false)
        DetachEntity(entity, true, true)
        DeleteObject(entity)
    end,

    LoadDrillSound = function()        
        RequestAmbientAudioBank("DLC_HEIST_FLEECA_SOUNDSET", false)
        RequestAmbientAudioBank("DLC_MPHEIST\\HEIST_FLEECA_DRILL", false)
        RequestAmbientAudioBank("DLC_MPHEIST\\HEIST_FLEECA_DRILL_2", false)
    end,

    UnloadDrillSound = function()
        ReleaseAmbientAudioBank("DLC_HEIST_FLEECA_SOUNDSET")
        ReleaseAmbientAudioBank("DLC_MPHEIST\\HEIST_FLEECA_DRILL")
        ReleaseAmbientAudioBank("DLC_MPHEIST\\HEIST_FLEECA_DRILL_2")
    end,

    LoadPtfxDict = function(dict)	
        if not dict then return end 

        if not HasNamedPtfxAssetLoaded(dict) then 
            while not HasNamedPtfxAssetLoaded(dict) do 
                RequestNamedPtfxAsset(dict) 
                Wait(5) 
            end 
        end 
    end,

    ForceHeading = function(entity)
        if not entity then return end 

        if type(entity) == "vec3" then
            local pos = entity
            if not IsPedHeadingTowardsPosition(PlayerPedId(), pos.x, pos.y, pos.z, 10.0) then
                TaskTurnPedToFaceCoord(PlayerPedId(), pos.x, pos.y, pos.zz, 1500)
                Wait(1500)
            end
        else
            if DoesEntityExist(entity) then
                local pos = GetEntityCoords(entity)
                if not IsPedHeadingTowardsPosition(PlayerPedId(), pos.x, pos.y, pos.z, 30.0) then
                    TaskTurnPedToFaceCoord(PlayerPedId(), pos.x, pos.y, pos.z, 1500)
                    Wait(1500)
                end
            end
        end
    end,

    ---Gets closest object to player
    ---@return table | nil
    GetClosestObject = function(coords)
        local pPos = coords or GetEntityCoords(PlayerPedId())
        local result = nil
        local closestDistance = math.huge
    
        for model, data in pairs(Config.TrashModels) do
            local object = GetClosestObjectOfType(pPos.x, pPos.y, pPos.z, 25.0, GetHashKey(model), false, false, false)
            if object and #(GetEntityCoords(object) - pPos) < closestDistance then
                closestDistance = #(GetEntityCoords(object) - pPos)
                result = { entity = object, data = data }
            end
        end
    
        lib.Print("FOUND CLOSEST TRASH OBJECT TO PLAYER: ", json.encode(result, {indent = true}))
        return result
    end,

    GetObjData = function(entity)
        if not entity then return end

        local model = GetEntityModel(entity)

        for k,v in pairs(Config.TrashModels) do
            if model == GetHashKey(k) then return v end
        end

        return nil
    end,

    UpdateWorldObject = function(entity, pos)
        if not DoesEntityExist(entity) then
            lib.Print("CANT EXECUTE FUNCTION: Utils.UpdateWorldObject, INVALID ENTITY PROVIDED,  "..entity)
            return
        end
        
        local netId = NetworkGetNetworkIdFromEntity(entity)
        Utils.WaitForSyncNet(netId, 20)
        if not NetworkDoesNetworkIdExist(netId) then return end
        TriggerServerEvent('peuren_electricianjob:updateWorldObject', netId, pos)
    end,

    RemoveObject = function(netId)
        TriggerServerEvent('peuren_electricianjob:removeObject', netId)
    end,

    RemoveVehicle = function(vehicle)
        if not vehicle then return end
        if not DoesEntityExist(vehicle) then
            lib.Print("CANT EXECUTE FUNCTION: Utils.RemoveVehicle, INVALID ENTITY PROVIDED,  "..vehicle)
            return
        end
        local netId = NetworkGetNetworkIdFromEntity(vehicle)
        Utils.WaitForSyncNet(netId, 20)
        if not NetworkDoesNetworkIdExist(netId) then return end
        TriggerServerEvent('peuren_electricianjob:removeVehicle', netId)
    end,

    DeletePed = function(ped)
        if not ped then return end
        if not DoesEntityExist(ped) then
            lib.Print("CANT EXECUTE FUNCTION: Utils.DeletePed, INVALID ENTITY PROVIDED,  "..ped)
            return
        end
        local netId = NetworkGetNetworkIdFromEntity(ped)
        Utils.WaitForSyncNet(netId, 20)
        if not NetworkDoesNetworkIdExist(netId) then return end
        TriggerServerEvent('peuren_electricianjob:removePed', netId)
    end,

    TabletAnimation = function()
        if not Interface.States.open then return end
        local tabletDict = "amb@code_human_in_bus_passenger_idles@female@tablet@base"
        local tabletAnim = "base"
        local tabletProp = `prop_cs_tablet`
        local tabletBone = 60309
        local tabletOffset = vector3(0.03, 0.002, -0.0)
        local tabletRot = vector3(10.0, 160.0, 0.0)
        -- Animation
        RequestAnimDict(tabletDict)
        while not HasAnimDictLoaded(tabletDict) do Citizen.Wait(100) end
        -- Model
        RequestModel(tabletProp)
        while not HasModelLoaded(tabletProp) do Citizen.Wait(100) end
    
        local plyPed = PlayerPedId()
        local tabletObj = CreateObject(tabletProp, 0.0, 0.0, 0.0, true, true, false)
        local tabletBoneIndex = GetPedBoneIndex(plyPed, tabletBone)
    
        AttachEntityToEntity(tabletObj, plyPed, tabletBoneIndex, tabletOffset.x, tabletOffset.y, tabletOffset.z, tabletRot.x, tabletRot.y, tabletRot.z, true, false, false, false, 2, true)
        SetModelAsNoLongerNeeded(tabletProp)
    
        CreateThread(function()
            while Interface.States.open do
                Wait(0)
                if not IsEntityPlayingAnim(plyPed, tabletDict, tabletAnim, 3) then
                    TaskPlayAnim(plyPed, tabletDict, tabletAnim, 3.0, 3.0, -1, 49, 0, 0, 0, 0)
                end
            end    
    
            ClearPedSecondaryTask(plyPed)
            Citizen.Wait(250)
            DetachEntity(tabletObj, true, false)
            DeleteEntity(tabletObj)
        end)
    end,

    ---Spawn entity 
    ---@param data any
    ---@return integer
    ---@return integer
    SpawnEntity = function(data)
        if not data then return nil, nil end

        Utils.LoadModel(data.model)
        local prop = CreateObject(data.model, data.pos.x, data.pos.y, data.pos.z - 1.0, data.networked or false, data.networked or false, false)

        while DoesEntityExist(prop) and not NetworkGetEntityIsNetworked(prop) do
            NetworkRegisterEntityAsNetworked(prop)
            Wait(100)
        end

        SetEntityHeading(prop, data.pos.w or 0)
        FreezeEntityPosition(prop, data.freeze or false)

        if data.collision then
            SetEntityCollision(prop, true, true)
        end

        if data.placeOnGround then
            PlaceObjectOnGroundProperly(prop)
        end

        local netId = NetworkGetNetworkIdFromEntity(prop)
        if not netId then return nil, nil end

        return prop, netId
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

    CreatePrompt = function(data)
        if not data then return end

        if not Utils.Data.Prompts then Utils.Data.Prompts = {} end
        if Utils.Data.Prompts[data.id] then return end

        Utils.Data.Prompts[data.id] = true
    
        CreateThread(function()
            while Utils.Data.Prompts[data.id] do
                local wait = 500
                local ped = PlayerPedId()
                local pPos = GetEntityCoords(ped)
                local pos = vector3(data.pos.x, data.pos.y, data.pos.z)
                
                if #(pos - pPos) < 3 and data.canInteract(ped) then
                    lib.TextUI.Draw(data.label)
                    wait = 0       
                    if IsControlJustPressed(0, 38) then
                        if not data.server then 
                            TriggerEvent(data.event, data.args)
                        else
                            TriggerServerEvent(data.event, data.args)
                        end

                        Utils.Data.Prompts[data.id] = nil
                        return
                    end
                elseif #(pos - pPos) > 3 or not data.canInteract(ped) then
                    lib.TextUI.Stop()
                    wait = 500
                end                

                Wait(wait)
            end
            lib.TextUI.Stop()
        end)
    end,

    RemovePrompt = function(id)
        if not id then return end
        Utils.Data.Prompts[id] = nil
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
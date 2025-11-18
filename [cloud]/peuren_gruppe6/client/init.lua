lib = exports.peuren_lib:Core()
lib.LoadLocales()

local loaded = false

local function AddGlobalOptions()
    local targetBones = {}
    local vehicleModels = {}
    local bones = {}

    for _,v in pairs(Config.Contracts) do
        for id, bone in pairs(v.vehicle.cargo.trunkBones) do
            if not targetBones[id] then
                targetBones[id] = bone
            end
        end

        local vehModel = GetHashKey(v.vehicle.model)
        if not vehicleModels[vehModel] then
            vehicleModels[vehModel] = true
        end
    end

    for _, bone in pairs(targetBones) do
        bones[#bones + 1] = "door_"..bone
        bones[#bones + 1] = "seat_"..bone
    end

    lib.Target.AddBone(bones, {
        {
            name = 'robbery_vehicle',
            label = lib.Locale("interaction_rob_vehicle"),
            icon = 'fas fa-mask',
            canInteract = function(entity)
                if not entity then return false end

                local model = GetEntityModel(entity)
                if not vehicleModels[model] then return false end

                if Jobs.Data.groupId then return false end
                if not Config.Robbery.enabled then return false end

                local state = Entity(entity).state
                return not state.isBeingRobbed
            end,
            onSelect = function(entity)
                if not entity then return false end

                if Config.Robbery.requiredWeapon then
                    local ped = PlayerPedId()
                    local _, currentWeapon = GetCurrentPedWeapon(ped, true)
                    if not currentWeapon then return false end
                end
    
                local netId = NetworkGetNetworkIdFromEntity(entity)
                local id = Entity(entity).state.id
                
                if not id or not netId then return end
                TriggerServerEvent('peuren_gruppe6:server:robbery:requestConfirm', id, netId)
                lib.Notify(lib.Locale('robbery_request_sent'), nil, "success")
            end
        }
    }, 1.2)
end

local function ConfigureBagItems()
    for _,v in pairs(Config.Contracts) do
        if v.bag.item then
            if not v.bag.clothing then
                v.bag.prop = v.bag.model
                v.bag.anim = "idle"
                v.bag.animDict = "anim@heists@box_carry@"
                v.bag.boneIndex = v.bag.carrying.bone
                local offset = v.bag.carrying.offset
                v.bag.offsets = {
                    [1] = offset.x, [2] = offset.y, [3] = offset.z, [4] = 0.0, [5] = 0.0, [6] = 181.0
                }
            end
            lib.Inventory.AddCarriableItem(v.bag.item, v.bag)
        end
    end
end

local function Initialize()
    Center.SpawnNpc()
    Center.CreatePoly()
    AddGlobalOptions()
    ConfigureBagItems()
end

AddEventHandler('onResourceStart', function(resource)
    if resource == GetCurrentResourceName() and not loaded then     
        loaded = true
        Initialize()
    end
end)

RegisterNetEvent('peuren_lib:PlayerLoaded', function()
    if loaded then return end
    loaded = true
    Initialize()
end)

AddEventHandler('onResourceStop', function(resource)
    if resource == GetCurrentResourceName() and loaded then
        Center.Clear()
    end
end)

AddEventHandler('peuren_lib:AddedItem', function(item)
    local job = Jobs.Data.args
    if not job then return end
    if job.job == "" then return end

    local data = Config.Contracts[job.job].bag
    if not data.item then return end
    if data.item ~= item then return end
    
    Cache.Set(job.groupId, 'carrying', { state = true, pickedUp = true  })
end)

AddEventHandler('peuren_lib:RemovedItem', function(item)
    local job = Jobs.Data.args
    if not job then return end
    if job.job == "" then return end

    local data = Config.Contracts[job.job].bag
    if not data.item then return end
    if data.item ~= item then return end

    Cache.Set(job.groupId, 'carrying', { state = false, entity = nil, netId = nil, pickedUp = false })
end)
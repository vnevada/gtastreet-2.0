CreateNPC = function(model, coords, isNetwork)
    RequestModel(model)
    while not HasModelLoaded(model) do
        Wait(0)
    end
    
    local ped = CreatePed(1, model, coords.x, coords.y, coords.z, coords.w, isNetwork, true)

    while not DoesEntityExist(ped) do
        Wait(5)
    end

    SetPedDefaultComponentVariation(ped)
    SetModelAsNoLongerNeeded(model)
    
    FreezeEntityPosition(ped, true)
    SetEntityInvincible(ped, true)
    SetBlockingOfNonTemporaryEvents(ped, true)

    local Height = coords.z - GetEntityHeightAboveGround(ped)
    SetEntityCoords(ped, coords.x, coords.y, Height + 1.0)
    CreateInteraction(ped)
    return ped
end

RemoveNPC = function(entity)
    if DoesEntityExist(entity) then
        exports["is_interaction"]:removeLocalEntity(entity, 'BlackMarket')
        SetPedAsNoLongerNeeded(entity)
        DeletePed(entity)
        RemoveAnimDict(Config.DealerInfo.Animation.Dict)
    end
end

CreateInteraction = function(entity)
    exports["is_interaction"]:addInteractionLocalEntity('BlackMarket', entity, {
        hideSquare = false,
        checkVisibility = true,
        showInVehicle = false,
        distance = 5.0,
        offset = {
            text = {x = 0.0, y = 0.0, z = 1.0},
            target = {x = 0.0, y = 0.0, z = 0.0}
        },
        bone = nil,
        options = Config.DealerInfo.Option
    })
end

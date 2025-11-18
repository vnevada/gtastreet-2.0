AddStateBagChangeHandler('gruppe6JobTruck', '', function(bagName, _, value)
    if not bagName or not value then return end

    local entity, attempts = GetEntityFromStateBagName(bagName), 30
    while entity <= 0 and attempts > 0 do
        Wait(100)
        entity = GetEntityFromStateBagName(bagName)
        attempts -= 1
    end

    if not entity then
        return
    end

    attempts = 50
    while not Entity(entity).state.id and attempts > 0 do
        Wait(100)
        attempts -= 1
    end

    local groupId = Entity(entity).state.id
    if not groupId then return end

    if not Vehicle.Data[groupId] then
        Vehicle.Data[groupId] = {}
    end

    Vehicle.RemoveOldTrunkObjects(groupId, value)
    for k, v in pairs(value) do
        local model = GetHashKey(v.model)
        local existingCargo = Vehicle.Data[groupId][k]
        Utils.LoadModel(model)

        if existingCargo and DoesEntityExist(existingCargo) then
            goto skip
        end

        local vehCoords = GetEntityCoords(entity)
        local object = CreateObject(model, vehCoords.x, vehCoords.y, vehCoords.z, false, false, false)

        Vehicle.Data[groupId][k] = object

        AttachEntityToEntity(object, entity, 0, v.result.x, v.result.y, v.result.z, -180.0, -180.0, -90.0, false, false, true, false, 2, true)
        SetEntityInvincible(object, true)
        SetModelAsNoLongerNeeded(model)

        :: skip ::
    end

    CreateThread(function()
        while DoesEntityExist(entity) do
            Wait(0)
        end

        Vehicle.CleanUpTrunk(groupId)
    end)
end)
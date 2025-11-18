AddStateBagChangeHandler('isHoldingBag', '', function(bagName, _, value, _, replicated)
    if replicated or not bagName then return end

    local player = GetPlayerFromStateBagName(bagName)
    if player == 0 then return end

    local serverId = GetPlayerServerId(player)
    Props.CleanupCarryProp(serverId)

    if not value then
        return
    end

    local playerPed, attempts = GetPlayerPed(player), 30
    while playerPed <= 0 and attempts > 0 do
        Wait(100)
        playerPed = GetPlayerPed(player)
        attempts -= 1
    end

    local data = Config.Contracts[value].bag
    if not data then return end
    
    if not data.clothing and not data.item then
        if not data.carrying then
            return
        end

        local offset = data.carrying.offset
        local coords = GetEntityCoords(playerPed)
        local object = CreateObject(data.model, coords.x, coords.y, coords.z, false, false, false)
        
        AttachEntityToEntity(object, playerPed, GetPedBoneIndex(playerPed, data.carrying.bone), offset.x, offset.y, offset.z, 0.0, 0.0, 181.0, true, false, false, true, 1, true)
        Props.Data[serverId] = object
    end
end)

AddStateBagChangeHandler('container', '', function(bagName, _, value)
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

    local cargo = Entity(entity).state.cargo
    if not cargo then return end

    local groupId = Entity(entity).state.id
    if not groupId then return end

    local job = Entity(entity).state.job
    if not job then return end

    if not Props.Container[entity] then
        Props.Container[entity] = {
            entity = entity,
            cargo = {},
        }
    end

    local containerCoords = GetEntityCoords(entity)
    Props.RemoveOldContainerCrates(entity, cargo)

    local data = Config.Contracts[job].container
    if not data then return end

    for k, v in pairs(cargo) do
        local model = GetHashKey(v.model)
        local existingCargo = Props.Container[entity].cargo[k]
        Utils.LoadModel(model)

        if existingCargo and DoesEntityExist(existingCargo) then
            goto skip
        end

        local object = CreateObject(model, containerCoords.x, containerCoords.y, containerCoords.z, false, false, false)
        Props.Container[entity].cargo[k] = object
        Interactions.Set['money_crate'](groupId, object, entity)

        AttachEntityToEntity(object, entity, 0, v.result.x, v.result.y, v.result.z, -180.0, -180.0, -90.0, false, false, true, false, 2, true)
        SetEntityInvincible(object, true)
        SetModelAsNoLongerNeeded(model)

        :: skip ::
    end

    if not Props.Container[entity].rightDoor and not Props.Container[entity].leftDoor then
        local minimum, maximum = GetModelDimensions(GetHashKey(data.model))
        local pos = vector3(containerCoords.x, containerCoords.y, containerCoords.z)
        local rot = GetEntityHeading(entity)
        minimum = minimum + pos
        maximum = maximum + pos
        local size = maximum - minimum
        local offset = GetOffsetFromEntityInWorldCoords(entity, -size.x / 2 + 0.023, -size.y / 2, size.z)
        local lDoorPos = vector3(offset.x, offset.y, offset.z - size.z)
        offset = GetOffsetFromEntityInWorldCoords(entity, size.x / 2 - 0.023, -size.y / 2, size.z)
        local rDoorPos = vector3(offset.x, offset.y, offset.z - size.z)
        FreezeEntityPosition(entity, true)

        local leftDoor = CreateObject(data.doors.left, lDoorPos.x, lDoorPos.y, lDoorPos.z + 0.1, false, false, false)
        local rightDoor = CreateObject(data.doors.right, rDoorPos.x, rDoorPos.y, rDoorPos.z + 0.1, false, false, false)

        SetEntityHeading(leftDoor, rot)
        SetEntityHeading(rightDoor, rot)
        SetObjectTextureVariant(entity, data.color)
        SetObjectTextureVariant(leftDoor, data.color)
        SetObjectTextureVariant(rightDoor, data.color)
        Props.Container[entity].leftDoor = leftDoor
        Props.Container[entity].rightDoor = rightDoor
        Interactions.Set['container'](groupId, entity, Props.Container[entity])
    end

    CreateThread(function()
        while DoesEntityExist(entity) do
            Wait(0)
        end

        Props.CleanupContainerProps(entity)
    end)
end)

AddStateBagChangeHandler('containerDoors', '', function(bagName, _, value)
    if not bagName then return end

    local entity, attempts = GetEntityFromStateBagName(bagName), 30
    while entity <= 0 and attempts > 0 do
        Wait(100)
        entity = GetEntityFromStateBagName(bagName)
        attempts -= 1
    end

    if not entity then
        return
    end

    Props.ToggleContainerDoor(entity, value)
end)

AddStateBagChangeHandler('containerDoors', '', function(bagName, _, value)
    if not bagName then return end

    local entity, attempts = GetEntityFromStateBagName(bagName), 30
    while entity <= 0 and attempts > 0 do
        Wait(100)
        entity = GetEntityFromStateBagName(bagName)
        attempts -= 1
    end

    if not entity then
        return
    end

    Props.ToggleContainerDoor(entity, value)
end)
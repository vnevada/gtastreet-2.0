AddStateBagChangeHandler('isHoldingPackage', '', function(bagName, _, value, _, replicated)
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

    local data = Config.Jobs[value.job].cargo[value.type]
    if not data then return end
    
    if not data.clothing then
        local offset = data.carrying.offset
        local coords = GetEntityCoords(playerPed)
        local object = CreateObject(data.model, coords.x, coords.y, coords.z, false, false, false)

        AttachEntityToEntity(object, playerPed, GetPedBoneIndex(playerPed, data.carrying.bone),
            offset.x, offset.y, offset.z, 0.0, 0.0, 181.0, true, false, false, true, 1, true)

        Props.Data[serverId] = object
    end
end)

AddStateBagChangeHandler('pallet', '', function(bagName, _, value, _, replicated)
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

    local args = Entity(entity).state.args
    if not args then return end

    local groupId = Entity(entity).state.id
    if not groupId then return end

    if not Props.Pallet[groupId] then
        Props.Pallet[groupId] = {}
    end

    local model = args?.cargo?.package?.model
    if not model then return end

    local packages = Entity(entity).state.packages
    if not packages then return end

    Utils.LoadModel(model)
    Props.RemoveOldPalletObjects(groupId, packages)

    for k, v in pairs(packages) do
        local existingCargo = Props.Pallet[groupId][k]
        if existingCargo and DoesEntityExist(existingCargo) or args.packages < 0 then
            goto skip
        end
        
        local palletCoords, palletHeading = GetEntityCoords(entity), GetEntityHeading(entity)
        local object = CreateObject(GetHashKey(model), palletCoords.x, palletCoords.y, palletCoords.z, false, false, false)

        Props.Pallet[groupId][k] = object

        AttachEntityToEntity(object, entity, 0, v.result.x, v.result.y, v.result.z, 0.0, 0.0, 0.0, true, false, false, false, 1, true)
        SetEntityHeading(object, palletHeading)
        SetEntityInvincible(object, true)

        :: skip ::
    end

    SetModelAsNoLongerNeeded(GetHashKey(model))

    CreateThread(function()
        while DoesEntityExist(entity) do
            Wait(0)
        end

        Props.CleanUpPallet(groupId)
    end)
end)
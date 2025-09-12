function BlockActions(status, ignoreInv, ignoreTarget)
    LocalPlayer.state.blockHandsUp = status

    if not ignoreInv then
        LocalPlayer.state.invBusy = status
    end

    if not ignoreTarget then
        exports.ox_target:disableTargeting(status)
    end

    if GetResourceState("npwd") == "started" then
        exports.npwd:setPhoneDisabled(status)
    end
end

function Teleport(ped, coords, withVehicle)
    FreezeEntityPosition(ped, true)
    StartPlayerTeleport(cache.playerId, coords.x, coords.y, coords.z, coords.w, withVehicle, true, true)
    while IsPlayerTeleportActive() or not HasCollisionLoadedAroundEntity(ped) do Wait(10) end
end

function GetTotalDamageType(body, damageType)
    if not body then return 0 end

    local value = 0
    for _, info in pairs(body) do
        if info[damageType] then
            value += info[damageType]
        end
    end
    return value
end

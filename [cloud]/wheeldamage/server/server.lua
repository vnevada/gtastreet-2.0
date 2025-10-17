--==================================================
-- SERVER: Wheel Damage Sync + Cleanup
--==================================================

-- Sync a wheel state to all clients
RegisterNetEvent("kq_wheeldamage:wheelState", function(netId, wheelIndex)
    local src = source
    local veh = NetworkGetEntityFromNetworkId(netId)

    if not DoesEntityExist(veh) then
        print(("[WheelDamage] Player %s tried to sync invalid vehicle %s"):format(src, netId))
        return
    end

    -- Save wheel state in OneSync statebag (persists to all clients)
    local state = Entity(veh).state
    if not state.wheelDamage then
        state.wheelDamage = {}
    end

    state.wheelDamage[wheelIndex] = true

    -- Broadcast to all clients so they apply the wheel damage visually
    TriggerClientEvent("kq_wheeldamage:applyWheelState", -1, netId, wheelIndex)

    print(("[WheelDamage] Player %s broke wheel %s on vehicle %s"):format(src, wheelIndex, netId))
end)

--==================================================
-- RESET: Repair wheels + clear state
--==================================================

RegisterNetEvent("kq_wheeldamage:resetWheels", function(netId)
    local src = source
    local veh = NetworkGetEntityFromNetworkId(netId)
    if not DoesEntityExist(veh) then return end

    local state = Entity(veh).state
    state.wheelDamage = nil -- clear statebag

    TriggerClientEvent("kq_wheeldamage:resetWheelsClient", -1, netId)

    print(("[WheelDamage] Player %s repaired vehicle %s, wheel state reset"):format(src, netId))
end)

--==================================================
-- CLEANUP: Remove state when vehicle despawns
--==================================================

AddEventHandler("entityRemoved", function(entity)
    if DoesEntityExist(entity) and IsEntityAVehicle(entity) then
        local state = Entity(entity).state
        if state and state.wheelDamage then
            state.wheelDamage = nil
            local netId = NetworkGetNetworkIdFromEntity(entity)
            print(("[WheelDamage] Vehicle %s despawned, wheel state cleared"):format(netId))
        end
    end
end)

--==================================================
-- OPTIONAL: Admin / Mechanic Command
--==================================================

-- Simple server command: /fixwheels (fixes wheels of vehicle player is in)
RegisterCommand("fixwheels", function(source, args, rawCommand)
    if source == 0 then
        print("This command must be run in-game.")
        return
    end

    local ped = GetPlayerPed(source)
    if not DoesEntityExist(ped) then return end

    local veh = GetVehiclePedIsIn(ped, false)
    if not DoesEntityExist(veh) then
        TriggerClientEvent("chat:addMessage", source, { args = { "^1System", "You are not in a vehicle!" } })
        return
    end

    local netId = NetworkGetNetworkIdFromEntity(veh)
    TriggerEvent("kq_wheeldamage:resetWheels", netId)
    TriggerClientEvent("chat:addMessage", source, { args = { "^2System", "Vehicle wheels repaired." } })
end, false)

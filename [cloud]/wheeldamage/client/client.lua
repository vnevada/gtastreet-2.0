--==================================================
-- CONFIG / KEYS
--==================================================

local Keys = {
    ["R"] = 45, ["F5"] = 166, ["DELETE"] = 178,
    ["LEFTSHIFT"] = 21, ["SPACE"] = 22
}

local wheelModel = Config.wheelModel or "prop_tornado_wheel"
local rimModel   = Config.rimModel   or "prop_wheel_rim_03"

local wheelBones = {
    wheel_lf = 0,
    wheel_rf = 1,
    wheel_lr = 2,
    wheel_rr = 3
}
local indexToBone = {
    [0] = "wheel_lf",
    [1] = "wheel_rf",
    [2] = "wheel_lr",
    [3] = "wheel_rr"
}

--==================================================
-- UTILITIES
--==================================================

local function Debug(msg)
    if Config.debug then
        print("^3[kq_wheeldamage]^7 " .. tostring(msg))
    end
end

local function DebugDamage(vehicle, source, amount)
    if Config.debug then
        local plate = GetVehicleNumberPlateText(vehicle)
        print(("^1[WheelDamage]^7 %s took %s damage from %s"):format(plate, math.floor(amount), source))
    end
end

local function Contains(tbl, val)
    for _, v in pairs(tbl) do if v == val then return true end end
    return false
end

local function ContainsModel(list, vehicle)
    local model = GetEntityModel(vehicle)
    for mdl, multiplier in pairs(list) do
        if GetHashKey(mdl) == model then return multiplier end
    end
    return 0
end

local function IsBlacklistedFromCache(vehicle)
    local model = GetEntityModel(vehicle)

    if Config.blacklist and Config.blacklist.models then
        for _, name in pairs(Config.blacklist.models) do
            if GetHashKey(name) == model then return true end
        end
    end

    if Config.blacklist and Config.blacklist.classes then
        local vehClass = GetVehicleClass(vehicle)
        for _, class in pairs(Config.blacklist.classes) do
            if class == vehClass then return true end
        end
    end

    return false
end


--==================================================
-- NETWORK SYNC
--==================================================

local function SyncWheelState(vehicle, wheelIndex)
    if not DoesEntityExist(vehicle) then return end
    local netId = NetworkGetNetworkIdFromEntity(vehicle)
    TriggerServerEvent("kq_wheeldamage:wheelState", netId, wheelIndex)
end

RegisterNetEvent("kq_wheeldamage:applyWheelState", function(netId, wheelIndex)
    local veh = NetworkGetEntityFromNetworkId(netId)
    if DoesEntityExist(veh) then
        if not IsVehicleTyreBurst(veh, wheelIndex, true) then
            SetVehicleTyreBurst(veh, wheelIndex, true, 1000.0)
            SetVehicleWheelHealth(veh, wheelIndex, 0.0)
        end
        Debug(("Sync: wheel %s broke on vehicle %s"):format(wheelIndex, netId))
    end
end)

--==================================================
-- STATEBAG RESTORATION
--==================================================

AddStateBagChangeHandler("wheelDamage", nil, function(bagName, key, value)
    if not value then return end

    local netId = tonumber(bagName:gsub("entity:", ""))
    local veh = NetworkGetEntityFromNetworkId(netId)
    if not DoesEntityExist(veh) then return end

    Debug(("Restoring wheel damage for vehicle %s"):format(netId))

    for wheelIndex, broken in pairs(value) do
        if broken and not IsVehicleTyreBurst(veh, wheelIndex, true) then
            SetVehicleTyreBurst(veh, wheelIndex, true, 1000.0)
            SetVehicleWheelHealth(veh, wheelIndex, 0.0)
        end
    end
end)

--==================================================
-- RESET (from repair)
--==================================================

RegisterNetEvent("kq_wheeldamage:resetWheelsClient", function(netId)
    local veh = NetworkGetEntityFromNetworkId(netId)
    if DoesEntityExist(veh) then
        for i = 0, GetVehicleNumberOfWheels(veh) - 1 do
            SetVehicleTyreFixed(veh, i)
            SetVehicleWheelHealth(veh, i, 1000.0)
        end
        Debug(("Reset wheels for vehicle %s"):format(netId))
    end
end)

--==================================================
-- WHEEL DAMAGE LOGIC
--==================================================

local function DropWheel(vehicle, wheelIndex, source)
    Debug(("Wheel %s dropped from %s"):format(wheelIndex, source))

    SetVehicleWheelHealth(vehicle, wheelIndex, 0.0)
    SetVehicleTyreBurst(vehicle, wheelIndex, true, 1000.0)

    local coords = GetWorldPositionOfEntityBone(vehicle, GetEntityBoneIndexByName(vehicle, indexToBone[wheelIndex]))
    local wheel = CreateObject(GetHashKey(wheelModel), coords.x, coords.y, coords.z, true, true, false)
    SetEntityVelocity(wheel, GetEntityVelocity(vehicle))

    if Config.spawnRim then
        local rim = CreateObject(GetHashKey(rimModel), coords.x, coords.y, coords.z, true, true, false)
        SetEntityVelocity(rim, GetEntityVelocity(vehicle))
    end
end

local function ApplyWheelDamage(vehicle, wheelIndex, amount, source)
    if wheelIndex > GetVehicleNumberOfWheels(vehicle) - 1 then return end

    local currentHealth = GetVehicleWheelHealth(vehicle, wheelIndex)
    local newHealth = currentHealth - amount

    if newHealth <= 1 then
        if GetVehicleNumberOfWheels(vehicle) == 4 then
            if math.random(1, 100) < Config.fallOffChance then
                DropWheel(vehicle, wheelIndex, source)
                SyncWheelState(vehicle, wheelIndex)
                return
            end
        else
            if math.random(1, 100) < Config.tireBurstChance then
                if Config.respectBulletproofTires and not GetVehicleTyresCanBurst(vehicle) then return end
                SetVehicleTyreBurst(vehicle, wheelIndex, true, 1.0)
                SyncWheelState(vehicle, wheelIndex)
            end
        end
        SetVehicleWheelHealth(vehicle, wheelIndex, 250.0)
    else
        SetVehicleWheelHealth(vehicle, wheelIndex, newHealth)
    end

    DebugDamage(vehicle, source, amount)
end

--==================================================
-- DAMAGE THREADS
--==================================================

-- Fall damage
Citizen.CreateThread(function()
    local airTime = 0
    local lastZ = 0.0

    while true do
        local sleep = 2000
        local ped = PlayerPedId()

        if IsPedInAnyVehicle(ped, false) then
            local veh = GetVehiclePedIsIn(ped, false)
            if GetPedInVehicleSeat(veh, -1) == ped and not IsBlacklistedFromCache(veh) then
                sleep = 25

                local velocity = GetEntityVelocity(veh)
                local zVel = velocity.z
                local deltaZ = zVel - lastZ
                local speed = GetEntitySpeed(veh)

                if deltaZ > Config.fallThreshold and speed > 4 then
                    local secondsAir = airTime / 1000
                    if secondsAir > Config.minimumAirTime then
                        for boneName, wheelIndex in pairs(wheelBones) do
                            if wheelIndex <= GetVehicleNumberOfWheels(veh) - 1 then
                                local suspension = (GetVehicleWheelSuspensionCompression(veh, wheelIndex) + 0.05) * 5
                                suspension = math.min(suspension, 1.0)

                                local multiplier = Config.fallDamageMultiplier.classes[GetVehicleClass(veh)] or 1
                                local modelMult = ContainsModel(Config.fallDamageMultiplier.models, veh)
                                if modelMult ~= 0 then multiplier = modelMult end

                                local offroadMult = 1
                                if not Contains(Config.roadSurfaces, GetVehicleWheelSurfaceMaterial(veh, wheelIndex)) then
                                    offroadMult = Config.offroadFallDamageMultiplier.classes[GetVehicleClass(veh)] or 1
                                    local modelSpecific = ContainsModel(Config.offroadFallDamageMultiplier.models, veh)
                                    if modelSpecific ~= 0 then offroadMult = modelSpecific end
                                end

                                local damage = deltaZ * Config.fallDamageAmount * multiplier * suspension * offroadMult
                                if GetVehicleWheelType(veh) == 4 then
                                    damage = damage * Config.offroadTireFallDamageMultiplier
                                end

                                ApplyWheelDamage(veh, wheelIndex, damage, "fall")
                            end
                        end
                    end
                end

                if zVel < -1 and not IsVehicleOnAllWheels(veh) then
                    airTime = airTime + 25
                elseif airTime ~= 0 then
                    airTime = 0
                end

                lastZ = zVel
            end
        end

        Citizen.Wait(sleep)
    end
end)

-- Collision damage
Citizen.CreateThread(function()
    local lastHealth = nil

    while true do
        local sleep = 2000
        local ped = PlayerPedId()

        if IsPedInAnyVehicle(ped, false) then
            local veh = GetVehiclePedIsIn(ped, false)
            if GetPedInVehicleSeat(veh, -1) == ped and not IsBlacklistedFromCache(veh) then
                local speed = GetEntitySpeed(veh)
                local body = GetVehicleBodyHealth(veh)
                local engine = GetVehicleEngineHealth(veh) * 0.4
                local currentHealth = body + engine

                if not lastHealth or currentHealth > lastHealth then
                    lastHealth = currentHealth
                end

                local delta = (lastHealth or 0) - currentHealth
                if currentHealth < 980.0 and speed > 7 then
                    sleep = 1
                else
                    sleep = 50
                end

                if delta > 0 then
                    local multiplier = Config.collisionDamageMultiplier.classes[GetVehicleClass(veh)] or 1
                    local modelMult = ContainsModel(Config.collisionDamageMultiplier.models, veh)
                    if modelMult ~= 0 then multiplier = modelMult end

                    local damage = (math.abs(speed) * 0.1 + delta * 0.7) * 0.35 * Config.collisionDamageAmount * multiplier
                    ApplyWheelDamage(veh, 0, damage, "collision")
                end

                lastHealth = currentHealth
            end
        else
            lastHealth = nil
        end

        Citizen.Wait(sleep)
    end
end)

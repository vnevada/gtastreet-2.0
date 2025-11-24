local lib = lib
local Utils = require("modules.utils.client")
local Target = require("modules.target.client")

local builderConfig = lib.load("config.builder")

RepairHydrantsClient = {}

local state = {
    stepBlips = {},
    hydrantObjects = {},
    waterLeakEffects = {},
    isRepairing = false,
    zones = {},
}

local function __init_state__()
    state.stepBlips = {}
    state.hydrantObjects = {}
    state.waterLeakEffects = {}
    state.isRepairing = false
    state.zones = {}
end

local function createWaterLeakEffect(coords, liq)
    if not liq then return end

    local ptfxAsset = liq.dict
    lib.requestNamedPtfxAsset(ptfxAsset)
    UseParticleFxAssetNextCall(ptfxAsset)

    local effect = StartParticleFxLoopedAtCoord(
        liq.name,
        coords.x, coords.y, coords.z + 0.5,
        0.0, 0.0, 0.0,
        1.0, false, false, false, false
    )

    return effect
end

local function stopWaterLeakEffect(effect)
    if effect then
        StopParticleFxLooped(effect, false)
    end
end

local function repairHydrant(hydrantIndex)
    if state.isRepairing then
        return Utils.notify(locale("repair_hydrants.already_repairing"), "error")
    end

    state.isRepairing = true

    Utils.progressBar({
        duration = 2500,
        label = locale("repair_hydrants.repairing_hydrant"),
        useWhileDead = false,
        canCancel = false,
        disable = {
            car = true,
            move = true,
            combat = true,
        },
        anim = {
            dict = "anim@mp_fireworks",
            clip = "place_firework_box2",
            flag = 50,
        }
    })

    ClearPedTasksImmediately(cache.ped)

    if builderConfig.specialSkillbars and
        builderConfig.specialSkillbars.active and
        builderConfig.specialSkillbars.list["repair_hydrants"] and
        math.random() < (builderConfig.specialSkillbars.chance or 0)
    then
        local skillbarSuccess = SkillbarClient.show("valve")
        if not skillbarSuccess then
            state.isRepairing = false
            return Utils.notify(locale("repair_hydrants.repair_cancelled"), "error")
        end
    end

    local result = lib.callback.await(
        _e("server:builder:repair_hydrants:repairHydrant"), false,
        {
            lobbyId = client.lobby.id,
            hydrantIndex = hydrantIndex,
        })

    if result.success then
        Utils.notify(locale("repair_hydrants.hydrant_repaired"), "success")

        if state.waterLeakEffects[hydrantIndex] then
            stopWaterLeakEffect(state.waterLeakEffects[hydrantIndex])
            state.waterLeakEffects[hydrantIndex] = nil
        end

        if state.stepBlips["hydrant_" .. hydrantIndex] then
            RemoveBlip(state.stepBlips["hydrant_" .. hydrantIndex])
            state.stepBlips["hydrant_" .. hydrantIndex] = nil
        end

        local zoneName = "repair_hydrant_zone_" .. hydrantIndex
        if state.zones[zoneName] then
            Target.removeZone(state.zones[zoneName])
            state.zones[zoneName] = nil
        end
    elseif result.message then
        Utils.notify(result.message, "error")
    end

    state.isRepairing = false
end

function RepairHydrantsClient.clear(triggeredByCompletedStep)
    if state.stepBlips then
        for _, blip in pairs(state.stepBlips) do
            if DoesBlipExist(blip) then
                RemoveBlip(blip)
            end
        end
        state.stepBlips = {}
    end

    if state.waterLeakEffects then
        for _, effect in pairs(state.waterLeakEffects) do
            stopWaterLeakEffect(effect)
        end
        state.waterLeakEffects = {}
    end

    if state.zones then
        for _, zoneName in pairs(state.zones) do
            Target.removeZone(zoneName)
        end
        state.zones = {}
    end

    state.isRepairing = false

    if not triggeredByCompletedStep then
        if state.hydrantObjects then
            for hydrantIndex, hydrantObject in pairs(state.hydrantObjects) do
                if DoesEntityExist(hydrantObject) then
                    DeleteEntity(hydrantObject)
                end
            end
        end
    end

    if not triggeredByCompletedStep then
        __init_state__()
    end
end

function RepairHydrantsClient.init()
    local activeStepConfig = BuilderJobClient.getActiveStepConfig()
    if not activeStepConfig or not activeStepConfig.hydrants then return end

    local hydrants = activeStepConfig.hydrants

    client.sendReactMessage("ui:setInfoBox", {
        progress = { current = 0, total = #hydrants }
    })

    for hydrantIndex, hydrant in pairs(hydrants) do
        local blip = Utils.addBlip(hydrant.coords, builderConfig.blips.point, hydrantIndex == 1)
        state.stepBlips["hydrant_" .. hydrantIndex] = blip

        local hydrantObject = Utils.createObject({
            coords = hydrant.coords,
            model = hydrant.model,
            doorFlag = false,
            freeze = true,
            isNetwork = false,
            rotation = hydrant.coords.w,
        })

        if hydrantObject then
            SetEntityAlpha(hydrantObject, 150, false)
            SetEntityDrawOutline(hydrantObject, true)
            SetEntityDrawOutlineColor(255, 165, 0, 255)
            SetEntityDrawOutlineShader(1)
            SetEntityInvincible(hydrantObject, true)
            state.hydrantObjects[hydrantIndex] = hydrantObject

            if activeStepConfig.waterLeakParticle then
                local effect = createWaterLeakEffect(hydrant.coords, activeStepConfig.waterLeakParticle)
                state.waterLeakEffects[hydrantIndex] = effect
            end

            local zoneName = "repair_hydrant_zone_" .. hydrantIndex
            state.zones[zoneName] = zoneName

            Target.addBoxZone(zoneName, {
                name = zoneName,
                coords = vector3(hydrant.coords.x, hydrant.coords.y, hydrant.coords.z + 0.5),
                size = vector3(1.0, 1.0, 1.5),
                rotation = hydrant.coords.w or 0.0,
                debug = false,
                options = {
                    {
                        name = "repair_hydrant_" .. hydrantIndex,
                        label = locale("repair_hydrants.repair_hydrant"),
                        icon = "fa-solid fa-wrench",
                        onSelect = function()
                            repairHydrant(hydrantIndex)
                        end,
                        distance = 3.0,
                    },
                }
            })
        end
    end
end

RegisterNetEvent(_e("client:builder:repair_hydrants:hydrantRepaired"), function(data)
    if not data or not data.lobbyId or not data.hydrantIndex then
        return
    end
    if not client.lobby or client.lobby.id ~= data.lobbyId then
        return
    end

    local hydrantIndex = data.hydrantIndex

    if state.waterLeakEffects[hydrantIndex] then
        stopWaterLeakEffect(state.waterLeakEffects[hydrantIndex])
        state.waterLeakEffects[hydrantIndex] = nil
    end

    if state.stepBlips["hydrant_" .. hydrantIndex] then
        RemoveBlip(state.stepBlips["hydrant_" .. hydrantIndex])
        state.stepBlips["hydrant_" .. hydrantIndex] = nil
    end

    local currentTask = client.currentTask
    if not currentTask then return end
    local activeStep = currentTask.scenario.steps[currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "repair_hydrants" then return end

    activeStep.hydrants[hydrantIndex].isRepaired = true
    if state.hydrantObjects[hydrantIndex] then
        Target.removeLocalEntity(state.hydrantObjects[hydrantIndex],
            "repair_hydrant_" .. hydrantIndex,
            locale("repair_hydrants.repair_hydrant")
        )
        SetEntityAlpha(state.hydrantObjects[hydrantIndex], 255, false)
        SetEntityDrawOutline(state.hydrantObjects[hydrantIndex], false)
    end

    client.sendReactMessage("ui:incrementInfoBoxProgress", {
        value = 1,
    })

    local noneRepairedHydrantIndex = nil
    for index, hydrant in pairs(activeStep.hydrants) do
        if not hydrant.isRepaired then
            noneRepairedHydrantIndex = index
            break
        end
    end
    if noneRepairedHydrantIndex and state.stepBlips["hydrant_" .. noneRepairedHydrantIndex] then
        local pointCoords = activeStep.hydrants[noneRepairedHydrantIndex].coords
        SetNewWaypoint(pointCoords.x, pointCoords.y)
    end
end)

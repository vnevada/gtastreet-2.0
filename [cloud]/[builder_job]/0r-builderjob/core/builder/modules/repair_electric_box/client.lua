local lib = lib
local Utils = require("modules.utils.client")
local Target = require("modules.target.client")

local builderConfig = lib.load("config.builder")

RepairElectricBoxClient = {}

local state = {
    stepBlips = {},
    electricBoxObjects = {},
    electricLeakEffects = {},
    isRepairing = false,
    zones = {},
}

local function __init_state__()
    state.stepBlips = {}
    state.electricBoxObjects = {}
    state.electricLeakEffects = {}
    state.isRepairing = false
    state.zones = {}
end

local function createElectricLeakEffect(coords)
    local electricEffect = {
        dict = "core",
        name = "ent_amb_elec_crackle",
    }

    local ptfxAsset = electricEffect.dict
    lib.requestNamedPtfxAsset(ptfxAsset)
    UseParticleFxAssetNextCall(ptfxAsset)

    local effect = StartParticleFxLoopedAtCoord(
        electricEffect.name,
        coords.x, coords.y, coords.z + 0.5,
        0.0, 0.0, 0.0,
        1.0, false, false, false, false
    )

    return effect
end

local function stopElectricLeakEffect(effect)
    if effect then
        StopParticleFxLooped(effect, false)
    end
end

local function repairElectricBox(boxIndex)
    if state.isRepairing then return end

    state.isRepairing = true

    local playerPed = cache.ped

    if builderConfig.specialSkillbars and
        builderConfig.specialSkillbars.active and
        builderConfig.specialSkillbars.list["repair_electric_box"] and
        math.random() < (builderConfig.specialSkillbars.chance or 0)
    then
        local skillbarSuccess = SkillbarClient.show("voltage")

        if not skillbarSuccess then
            Utils.notify(locale("broken_bridge_repair.skillbar_failed"), "error")
            return
        end
    end

    Utils.progressBar({
        duration = 7000,
        label = locale("repair_electric_box.repairing_electric_box"),
        useWhileDead = false,
        canCancel = false,
        disable = {
            car = true,
            move = true,
            combat = true,
        },
        anim = {
            scenario = "WORLD_HUMAN_WELDING"
        }
    })

    ClearPedTasksImmediately(playerPed)

    local result = lib.callback.await(
        _e("server:builder:repair_electric_box:repairElectricBox"), false,
        {
            lobbyId = client.lobby.id,
            boxIndex = boxIndex,
        })

    if result.success then
        Utils.notify(locale("repair_electric_box.electric_box_repaired"), "success")

        if state.electricLeakEffects[boxIndex] then
            stopElectricLeakEffect(state.electricLeakEffects[boxIndex])
            state.electricLeakEffects[boxIndex] = nil
        end

        if state.stepBlips["repair_electric_box_" .. boxIndex] then
            RemoveBlip(state.stepBlips["repair_electric_box_" .. boxIndex])
            state.stepBlips["repair_electric_box_" .. boxIndex] = nil
        end

        local zoneName = "repair_electric_box_zone_" .. boxIndex
        if state.zones[zoneName] then
            Target.removeZone(state.zones[zoneName])
            state.zones[zoneName] = nil
        end
    elseif result.message then
        Utils.notify(result.message, "error")
    end

    state.isRepairing = false
end

function RepairElectricBoxClient.clear(triggeredByCompletedStep)
    if state.stepBlips then
        for _, blip in pairs(state.stepBlips) do
            if DoesBlipExist(blip) then
                RemoveBlip(blip)
            end
        end
        state.stepBlips = {}
    end

    if state.electricLeakEffects then
        for _, effect in pairs(state.electricLeakEffects) do
            stopElectricLeakEffect(effect)
        end
        state.electricLeakEffects = {}
    end

    if state.zones then
        for _, zoneName in pairs(state.zones) do
            Target.removeZone(zoneName)
        end
        state.zones = {}
    end

    state.isRepairing = false

    if not triggeredByCompletedStep then
        if state.electricBoxObjects then
            for boxIndex, electricBoxObject in pairs(state.electricBoxObjects) do
                if DoesEntityExist(electricBoxObject) then
                    DeleteEntity(electricBoxObject)
                end
            end
            state.electricBoxObjects = {}
        end
    end

    if not triggeredByCompletedStep then
        __init_state__()
    end
end

function RepairElectricBoxClient.init()
    local activeStepConfig = BuilderJobClient.getActiveStepConfig()
    if not activeStepConfig or not activeStepConfig.boxes then return end

    local boxes = activeStepConfig.boxes

    client.sendReactMessage("ui:setInfoBox", {
        progress = { current = 0, total = #boxes }
    })

    for boxIndex, box in pairs(boxes) do
        local blip = Utils.addBlip(box.coords, builderConfig.blips.point, boxIndex == 1)
        state.stepBlips["electric_box_" .. boxIndex] = blip

        local electricBoxObject = Utils.createObject({
            coords = box.coords,
            model = box.model,
            doorFlag = false,
            freeze = true,
            isNetwork = false,
            rotation = box.rotation or box.coords.w,
        })

        if electricBoxObject then
            SetEntityDrawOutline(electricBoxObject, true)
            SetEntityDrawOutlineColor(255, 165, 0, 255)
            SetEntityDrawOutlineShader(1)
            SetEntityInvincible(electricBoxObject, true)
            state.electricBoxObjects[boxIndex] = electricBoxObject

            local effect = createElectricLeakEffect(box.coords)
            state.electricLeakEffects[boxIndex] = effect

            local zoneName = "repair_electric_box_zone_" .. boxIndex
            state.zones[zoneName] = zoneName

            Target.addBoxZone(zoneName, {
                name = zoneName,
                coords = vector3(box.coords.x, box.coords.y, box.coords.z + 1.0),
                size = vector3(1.5, 1.5, 2.0),
                rotation = box.coords.w or 0.0,
                debug = false,
                options = {
                    {
                        name = "repair_electric_box_" .. boxIndex,
                        label = locale("repair_electric_box.repair_electric_box"),
                        icon = "fa-solid fa-bolt",
                        onSelect = function()
                            repairElectricBox(boxIndex)
                        end,
                        canInteract = function(entity, distance)
                            return distance < 3.0 and not state.isRepairing
                        end,
                    },
                }
            })
        end
    end
end

RegisterNetEvent(_e("client:builder:repair_electric_box:electricBoxRepaired"), function(data)
    if not data or not data.lobbyId or not data.boxIndex then
        return
    end
    if not client.lobby or client.lobby.id ~= data.lobbyId then
        return
    end

    local boxIndex = data.boxIndex

    if state.electricLeakEffects[boxIndex] then
        stopElectricLeakEffect(state.electricLeakEffects[boxIndex])
        state.electricLeakEffects[boxIndex] = nil
    end

    if state.stepBlips["electric_box_" .. boxIndex] then
        RemoveBlip(state.stepBlips["electric_box_" .. boxIndex])
        state.stepBlips["electric_box_" .. boxIndex] = nil
    end

    local currentTask = client.currentTask
    if not currentTask then return end
    local activeStep = currentTask.scenario.steps[currentTask.activeStepIndex]
    if not activeStep or activeStep.key ~= "repair_electric_box" then return end

    activeStep.boxes[boxIndex].isRepaired = true

    if state.electricBoxObjects[boxIndex] then
        Target.removeLocalEntity(state.electricBoxObjects[boxIndex],
            "repair_electric_box_" .. boxIndex,
            locale("repair_electric_box.repair_electric_box")
        )
        SetEntityDrawOutline(state.electricBoxObjects[boxIndex], false)
    end

    client.sendReactMessage("ui:incrementInfoBoxProgress", {
        value = 1,
    })

    local noneRepairedBoxIndex = nil
    for index, box in pairs(activeStep.boxes) do
        if not box.isRepaired then
            noneRepairedBoxIndex = index
            break
        end
    end
    if noneRepairedBoxIndex and state.stepBlips["electric_box_" .. noneRepairedBoxIndex] then
        local pointCoords = activeStep.boxes[noneRepairedBoxIndex].coords
        SetNewWaypoint(pointCoords.x, pointCoords.y)
    end
end)

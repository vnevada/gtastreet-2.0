--[[ Contains client-side helper functions. ]]

local Utils = {}

-- Notification function
---@param title string
---@param type "inform"|"error"|"success"|"warning"
---@param duration number
---@param description string
function Utils.notify(title, type, duration, description)
    lib.notify({
        title = title,
        type = type or "inform",
        duration = duration,
        description = description,
        position = "top-right",
    })
end

-- TextUI function
---@param show boolean
---@param text string
---@param options TextUIOptions
function Utils.textUI(show, text, options)
    if show then
        lib.showTextUI(text, options)
    else
        lib.hideTextUI()
    end
end

--Change HUD visibility
---@param state boolean
function Utils.toggleHud(state)
    if shared.isResourceStart("0r-hud-v3") then
        exports["0r-hud-v3"]:ToggleVisible(state)
    else
        -- ? Your hud script export
    end
end

-- Give vehicle key to player
---@param plate string
---@param entity number
function Utils.giveVehicleKey(plate, entity)
    if shared.framework ~= "esx" then --[[Qb or Qbox]]
        TriggerServerEvent("qb-vehiclekeys:server:AcquireVehicleKeys", plate)
    else
        TriggerServerEvent('VehicleControl:server:SetPlayerKeys', GetPlayerServerId(PlayerId()), plate)
    end
end

-- Remove vehicle key from player
function Utils.removeVehicleKey(plate, entity)
    TriggerServerEvent('VehicleControl:server:RemoveKeyByPlate',plate)
end

-- Set vehicle fuel level
---@param entity number
---@param level number
function Utils.setFuel(entity, level)
    if not level then level = 100.0 end
    if shared.isResourceStart("LegacyFuel") then
        exports["LegacyFuel"]:SetFuel(entity, level)
    elseif shared.isResourceStart("x-fuel") then
        exports["x-fuel"]:SetFuel(entity, level)
    elseif shared.isResourceStart("ps-fuel") then
        exports["ps-fuel"]:SetFuel(entity, level)
    elseif shared.isResourceStart("ox_fuel") then
        Entity(entity).state.fuel = level
    else
        SetVehicleFuelLevel(entity, level)
        if DecorExistOn(entity, "_FUEL_LEVEL") then
            DecorSetFloat(entity, "_FUEL_LEVEL", level)
        end
    end
end

--[[!!! It is not recommended to change the functions from here on if you are not familiar with them !!!]]

-- Create an object with specified options
---@param options CreateObjectOptions
---@return integer
function Utils.createObject(options)
    options = options or {}

    local model = options.model
    local coords = options.coords or vector3(0.0, 0.0, 0.0)
    local rotation = options.rotation or vector3(0.0, 0.0, 0.0)
    local freeze = options.freeze
    local isNetwork = options.isNetwork
    local doorFlag = options.doorFlag
    local alpha = options.alpha

    if not model then return nil end

    if freeze == nil then freeze = true end
    if isNetwork == nil then isNetwork = false end
    if doorFlag == nil then doorFlag = false end
    lib.requestModel(model)
    local object = CreateObject(model, coords.x, coords.y, coords.z, isNetwork, isNetwork, doorFlag)
    SetEntityCoords(object, coords.x, coords.y, coords.z, false, false, false, true)
    if rotation then
        if type(rotation) == "number" then
            rotation = vector3(0.0, 0.0, rotation)
        end
        SetEntityRotation(object, rotation.x, rotation.y, rotation.z, 2, false)
    end
    FreezeEntityPosition(object, freeze)
    if alpha then
        SetEntityAlpha(object, alpha, false)
    end
    SetModelAsNoLongerNeeded(model)
    return object
end

-- Create a ped with specified options
---@param options CreatePedOptions
---@return integer
function Utils.createPed(options)
    options = options or {}

    local model = options.model
    local coords = options.coords or vector4(0.0, 0.0, 0.0, 0.0)
    local freeze = options.freeze or true
    local invincible = options.invincible or true
    local blockevents = options.blockevents or true

    if not model then return nil end

    lib.requestModel(model)
    local ped = CreatePed(4, model, coords.x, coords.y, coords.z, coords.w or 0.0, false, true)
    while not DoesEntityExist(ped) do Wait(0) end

    SetEntityCoords(ped, coords.x, coords.y, coords.z)
    SetEntityHeading(ped, coords.w or 0.0)
    FreezeEntityPosition(ped, freeze)
    SetEntityInvincible(ped, invincible)
    SetPedDiesWhenInjured(ped, invincible == false and true or false)
    TaskSetBlockingOfNonTemporaryEvents(ped, blockevents)
    SetBlockingOfNonTemporaryEvents(ped, blockevents)

    return ped
end

-- Add a blip to the map
---@param target number|vector3
---@param options object
---@param route boolean
---@return number
function Utils.addBlip(target, options, route)
    local blip = type(target) == "number" and
        AddBlipForEntity(target) or
        AddBlipForCoord(vector3(target))

    SetBlipDisplay(blip, 4)
    SetBlipSprite(blip, options.sprite or 469)
    SetBlipColour(blip, options.color or 0)
    SetBlipScale(blip, options.scale or 0.85)
    SetBlipAsShortRange(blip, true)

    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString(options.name or "Undefined")
    EndTextCommandSetBlipName(blip)

    if route then
        local coords = type(target) == "number" and GetEntityCoords(target) or vector3(target)
        SetNewWaypoint(coords.x, coords.y)
    end

    return blip
end

-- Progress bar function
function Utils.progressBar(data)
    return lib.progressBar(data)
end

-- Skill check function
function Utils.skillCheck(difficulty, inputs)
    return lib.skillCheck(difficulty, inputs)
end

---@generic T
---@param cb fun(): T?
---@param timeout? number | false
---@return T
---@async
function Utils.waitFor(cb, timeout)
    local value = cb()

    if value ~= nil then return value end

    if timeout or timeout == nil then
        if type(timeout) ~= 'number' then timeout = 3000 end
    end

    local start = timeout and GetGameTimer()

    while value == nil do
        Wait(0)

        local elapsed = timeout and GetGameTimer() - start

        if elapsed and elapsed > timeout then
            return false
        end

        value = cb()
    end

    return value
end

return Utils

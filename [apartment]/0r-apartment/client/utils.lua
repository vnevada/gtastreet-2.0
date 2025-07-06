function Utils.Functions.HideHud()
    if Utils.Functions.HasResource("0r-hud") then
        exports["0r-hud"]:ToggleVisible(false)
    end
end

function Utils.Functions.VisibleHud()
    if Utils.Functions.HasResource("0r-hud") then
        exports["0r-hud"]:ToggleVisible(true)
    end
end

function Utils.Functions.LockPickGame(cb)
    if Utils.Functions.HasResource("qb-lockpick") then
        TriggerEvent("qb-lockpick:client:openLockpick", function(result)
            cb(result)
        end)
    elseif Utils.Functions.HasResource("2na_lockpick") then
        cb(exports["2na_lockpick"]:createGame(3, 2))
    else
        --[[ Custom lockpick script ]]
        cb(nil)
    end
end

---@param title string
---@param type "error" | "success" | "info" | any
---@param text string
---@param duration number miliseconds
---@param icon string
function Utils.Functions.CustomNotify(title, type, text, duration, icon)
    -- #
end

function Utils.Functions.CustomInventory.OpenInventory(type, id, options)
    local maxWeight = options.maxWeight
    local slots = options.slots
    -- #
end

function Utils.Functions.CustomTarget.AddTargetModel(models, options, onSelect)
    --[[
        The following variables will help you.
        Integrate them according to your own target script.
        !!! return created target id ! for it to be removable
        example:
            exports.ox_target:addModel(models)
    ]]
end

function Utils.Functions.CustomTarget.RemoveTargetModel(models)
    --[[
        -- models:string or table
        example:
            exports.ox_target:removeModel(models)
    ]]
end

function Utils.Functions.CustomTarget.AddTargetCoords(coords, size, options, func)
    --[[
        The following variables will help you.
        Integrate them according to your own target script.
        !!! return created target id ! for it to be removable
    ]]
    local icon = options.icon
    local label = options.label
    local onSelect = func
    --[[
        example:
        return exports.ox_target:addBoxZone({
            coords = coords,
            size = size,
            {
                icon = icon,
                label = label,
                onSelect = onSelect,
                distance = 2.5
            }
        })
    ]]
end

function Utils.Functions.CustomTarget.RemoveZone(zone)
    -- zone:string or number | zone ID
    --[[
        example:
        exports.ox_target:removeZone(zone)
    ]]
end

-- @ --
function Utils.Functions.DrawMarker(coords, sizeType)
    local size = vec3(0.15, 0.1, 0.08)
    if sizeType == 2 then
        size = vec3(0.5, 0.5, 0.5)
    elseif sizeType == 3 then
        size = vec3(0.5, 0.4, 0.25)
    end

    DrawMarker(0,
        coords.x, coords.y, coords.z - 0.5,
        0.0, 0.0, 0.0,
        0.0, 0.0, 0.0,
        size,
        255, 255, 255, 200,
        false, false, false, true, false, false, false
    )
end

function Utils.Functions.RequestModel(model)
    model = tonumber(model) or GetHashKey(model)
    if HasModelLoaded(model) then return true end
    local count = 0
    while not HasModelLoaded(model) do
        if count > 100 then
            return false
        end
        RequestModel(model)
        count = count + 1
        Wait(10)
    end
    return true
end

function Utils.Functions.LoadAnimDict(dict)
    local count = 0
    while (not HasAnimDictLoaded(dict)) do
        if count > 100 then
            return false
        end
        RequestAnimDict(dict)
        count = count + 1
        Wait(10)
    end
    return true
end

function Utils.Functions.DrawText3D(coords, text)
    SetTextScale(0.35, 0.35)
    SetTextFont(4)
    SetTextColour(255, 255, 255, 215)
    SetTextEntry("STRING")
    SetTextCentre(true)
    AddTextComponentString(text)
    SetDrawOrigin(coords.x, coords.y, coords.z, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    local factor = (string.len(text)) / 370
    DrawRect(0.0, 0.0 + 0.0125, 0.017 + factor, 0.03, 70, 134, 123, 75)
    ClearDrawOrigin()
end

function Utils.Functions.DrawTextUI(text)
    if Config.TextUIType == "ox_textui" then
        lib.hideTextUI()
        lib.showTextUI(text, { icon = "building" })
    elseif Config.TextUIType == "qb_textui" then
        exports["qb-core"]:DrawText(text, "right")
    end
end

function Utils.Functions.HideTextUI()
    if Config.TextUIType == "ox_textui" then
        lib.hideTextUI()
    elseif Config.TextUIType == "qb_textui" then
        exports["qb-core"]:HideText()
    end
end

function Utils.Functions.PointInPolygon(point, polygon)
    local minZ = polygon[1].z
    local maxZ = polygon[#polygon].z
    local oddNodes = false
    local j = #polygon

    for i = 1, #polygon do
        if (polygon[i].y < point.y and polygon[j].y >= point.y or
                polygon[j].y < point.y and polygon[i].y >= point.y) then
            if (polygon[i].x +
                    (point.y - polygon[i].y) / (polygon[j].y - polygon[i].y) *
                    (polygon[j].x - polygon[i].x) < point.x) then
                oddNodes = not oddNodes
            end
        end
        j = i
    end
    if minZ and maxZ then
        if point.z < minZ or point.z > maxZ then
            oddNodes = false
        end
    end

    return oddNodes
end

local points = Config.InteractionPoints or {}

-- ========================= Utils =========================
local function HasClearLosToPoint(fromCoords, toCoords, ignoreEnt)
    local ray = StartShapeTestRay(
        fromCoords.x, fromCoords.y, fromCoords.z,
        toCoords.x, toCoords.y, toCoords.z,
        -1, ignoreEnt or 0, 7
    )
    local _, hit, hitPos = GetShapeTestResult(ray)
    if hit == 0 then return true end
    return #(hitPos - fromCoords) >= (#(toCoords - fromCoords) - 0.05)
end

-- ========================= Anchor System =========================
local anchors, nextId = {}, 1
local function newId()
    local id = nextId
    nextId += 1
    return id
end

--- Tạo anchor (coords hoặc entity)
---@param opts table { coords=vector3 | entity=entity, label, offset, radius, maxVisibleDist, requireLos, callback, prompt }
function AddEAnchor(opts)
    if opts.entity and not DoesEntityExist(opts.entity) then return nil end
    local a = {
        id        = newId(),
        type      = opts.entity and "entity" or "coords",
        coords    = opts.coords,
        entity    = opts.entity,
        label     = opts.label or "E",
        offset    = opts.offset or vector3(0.0, 0.0, 0.0),   -- mặc định 0,0,0
        radius    = opts.radius or 2.0,
        maxVisibleDist = opts.maxVisibleDist or 10.0,
        requireLos = opts.requireLos or false,
        ignoreEnt = opts.ignoreEnt or 0,                     -- << thêm
        callback  = opts.callback,
        prompt    = opts.prompt or "",
        hideKey      = opts.hideKey == true,     -- <== thêm dòng này
        key          = opts.key or "E"          -- <== thêm dòng này (tuỳ chọn)
    }
    table.insert(anchors, a)
    return a.id
end
exports("AddEAnchor", AddEAnchor)
exports('RemoveEAnchor', RemoveEAnchor)

-- Backwards compatibility
function AddEAnchorAtCoords(coords, label, opts)
    return AddEAnchor({
        coords = coords,
        label = label,
        offset = opts and opts.offset,
        radius = opts and opts.radius,
        maxVisibleDist = opts and opts.maxVisibleDist,
        requireLos = opts and opts.requireLos,
        callback = opts and opts.callback,
        prompt = opts and opts.prompt
    })
end
exports("AddEAnchorAtCoords", AddEAnchorAtCoords)

function AddEAnchorAtEntity(entity, label, opts)
    return AddEAnchor({
        entity = entity,
        label = label,
        offset = opts and opts.offset,
        radius = opts and opts.radius,
        maxVisibleDist = opts and opts.maxVisibleDist,
        requireLos = opts and opts.requireLos,
        callback = opts and opts.callback,
        prompt = opts and opts.prompt
    })
end
exports("AddEAnchorAtEntity", AddEAnchorAtEntity)

function RemoveEAnchor(anchorId)
    for i = #anchors, 1, -1 do
        if anchors[i].id == anchorId then
            table.remove(anchors, i)
            break
        end
    end
    SendNUIMessage({ action = "updateE", visible = false })
end
exports("RemoveEAnchor", RemoveEAnchor)

-- Giữ API cũ
function AddInteractionPoint(coords, radius, text, callback)
    return AddEAnchor({
        coords = coords,
        label = text or "E",
        radius = radius or 2.0,
        maxVisibleDist = 15.0,
        callback = callback,
        prompt = text or ""
    })
end
exports("AddInteractionPoint", AddInteractionPoint)

-- Tạo từ config
CreateThread(function()
    for _, pt in ipairs(points) do
        AddEAnchor({
            coords = pt.coords,
            label = pt.text or "E",
            radius = pt.radius or 2.0,
            callback = pt.callback
        })
    end
end)

-- ========================= NUI Controls =========================
function OpenMenuOptions(optionsUI)
    SetNuiFocus(true, true)
    SendNUIMessage({ action = "setOptions", options = optionsUI })
    SendNUIMessage({ action = "openMenu" })
end
exports("OpenMenuOptions", OpenMenuOptions)

function OpenInteractionMenu()
    SetNuiFocus(true, true)
    SendNUIMessage({ action = "openMenu" })
end
exports("OpenInteractionMenu", OpenInteractionMenu)

RegisterNUICallback("PickOption", function(data, cb)
    TriggerEvent("tom_interaction:optionPicked", tonumber(data.index))
    cb("ok")
end)

RegisterNUICallback("PickOptionChild", function(data, cb)
    TriggerEvent("tom_interaction:optionPickedChild", tonumber(data.parent), tonumber(data.child))
    cb("ok")
end)

RegisterNUICallback("CloseMenu", function(_, cb)
    SetNuiFocus(false, false)
    cb("ok")
end)

-- ========================= Anchor Loop =========================
local lastState = { visible = false, x = 0, y = 0, label = "" }
local function updateE(visible, x, y, label, hideKey, key)
    if lastState.visible ~= visible or lastState.x ~= x or lastState.y ~= y or lastState.label ~= label then
        SendNUIMessage({
            action  = "updateE",
            visible = visible,
            x       = x,
            y       = y,
            label   = label,
            hideKey = hideKey or false,   -- NEW
            key     = key or "E"          -- NEW
        })
        lastState.visible, lastState.x, lastState.y, lastState.label = visible, x, y, label
    end
end


CreateThread(function()
    local cooldownMs, lastPress = 250, 0
    while true do
        Wait(0)
        local ped, pCoords = PlayerPedId(), GetEntityCoords(PlayerPedId())
        local nearestAnchor, nearestDist, anyVisible = nil, nil, false

        for _, a in ipairs(anchors) do
            local worldPos
            if a.type == "coords" then
                worldPos = a.coords + a.offset
            elseif a.type == "entity" and DoesEntityExist(a.entity) then
                worldPos = GetOffsetFromEntityInWorldCoords(a.entity, a.offset.x, a.offset.y, a.offset.z)
            else
                goto continue
            end

            local onScreen, sx, sy = World3dToScreen2d(worldPos.x, worldPos.y, worldPos.z)
            local dist = #(worldPos - pCoords)
            local visible = onScreen and dist <= (a.maxVisibleDist or 3.0)

            if visible and a.requireLos then
                visible = HasClearLosToPoint(pCoords, worldPos, a.ignoreEnt or 0)
            end

            if visible then
                anyVisible = true
                updateE(true, sx, sy, a.prompt, a.hideKey, a.key)
                if not nearestDist or dist < nearestDist then
                    nearestDist, nearestAnchor = dist, a
                end
            end
            ::continue::
        end

        if not anyVisible then
            updateE(false, 0, 0, nil, false, "E")
        end

        if nearestAnchor and nearestDist <= (nearestAnchor.radius or 2.0) then
            -- nếu hideKey=true thì **không xử lý E**
            if not nearestAnchor.hideKey and IsControlJustReleased(0, 38) then
                local now = GetGameTimer()
                if now - lastPress >= cooldownMs then
                    lastPress = now
                    if nearestAnchor.callback then
                        nearestAnchor.callback()
                    else
                        OpenInteractionMenu()
                    end
                end
            end
        end
    end
end)

-- ========================= Debug Commands =========================
RegisterCommand("getvector4", function()
    local c, h = GetEntityCoords(PlayerPedId()), GetEntityHeading(PlayerPedId())
    local str = ("vector4(%.2f, %.2f, %.2f, %.2f)"):format(c.x, c.y, c.z, h)
    print(str)
    TriggerEvent("chat:addMessage", { color = {255,255,0}, args = {"[Vector4]", str} })
end)

RegisterCommand("addehere", function(_, args)
    local c = GetEntityCoords(PlayerPedId())
    AddEAnchor({ coords = c, label = table.concat(args or {}, " "), radius = 2.0 })
    print(("Added E anchor at: (%.2f, %.2f, %.2f)"):format(c.x, c.y, c.z))
end)

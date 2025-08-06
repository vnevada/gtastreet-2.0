-- client.lua (E anchor theo toạ độ / entity + mở NUI khi bấm E)
local points    = Config.InteractionPoints or {}

-- ========================= Utils =========================
local function DrawText3D(coords, text, scale)
    local onScreen, _x, _y = World3dToScreen2d(coords.x, coords.y, coords.z)
    if not onScreen then return end
    local camCoords = GetGameplayCamCoords()
    local dist = #(coords - camCoords)
    local s = (scale or 0.36) * (1.0 / math.max(dist / 10.0, 0.8))

    SetTextScale(s, s)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextColour(255, 255, 255, 230)
    SetTextCentre(true)
    SetTextOutline()
    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    EndTextCommandDisplayText(_x, _y)

    local factor = math.min(string.len(text) / 35.0, 2.0)
    DrawRect(_x, _y + 0.015, 0.02 + factor * 0.01, 0.03, 0, 0, 0, 110)
end

-- ========================= Anchors =========================
local function HasClearLosToPoint(fromCoords, toCoords, ignoreEnt)
    local ray = StartShapeTestRay(
        fromCoords.x, fromCoords.y, fromCoords.z,
        toCoords.x, toCoords.y, toCoords.z,
        -1, -- hit tất cả
        ignoreEnt or 0, -- bỏ qua entity này (thường là player)
        7
    )
    local _, hit, hitPos = GetShapeTestResult(ray)
    if hit == 0 then
        return true -- không va chạm gì
    end
    local distHit = #(hitPos - fromCoords)
    local distDst = #(toCoords - fromCoords)
    return distHit >= (distDst - 0.05)
end

-- E bám cứng theo toạ độ hoặc entity. Không phụ thuộc zone show/hide.
-- Mỗi anchor: { id, type='coords'|'entity', coords|entity, label, offset, radius, callback }
local anchors = {}
local _nextAnchorId = 1

local function _newAnchorId()
    local id = _nextAnchorId
    _nextAnchorId = _nextAnchorId + 1
    return id
end

-- Đặt E theo toạ độ cố định
function AddEAnchorAtCoords(coords, label, opts)
    local a = {
        id        = _newAnchorId(),
        type      = 'coords',
        coords    = coords,
        label     = label or "E",
        offset    = (opts and opts.offset) or vector3(0.0, 0.0, 1.0),
        radius    = (opts and opts.radius) or 2.0,
        -- showAlways = (opts and opts.showAlways) or false, -- ❌ bỏ
        maxVisibleDist = (opts and opts.maxVisibleDist) or 10.0, -- ✅ mới
        requireLos = (opts and opts.requireLos) or false,        -- (tuỳ chọn)
        callback  = (opts and opts.callback) or nil,
        prompt         = (opts and opts.prompt) or nil,
    }
    table.insert(anchors, a)
    return a.id
end

exports('AddEAnchorAtCoords', AddEAnchorAtCoords)

-- Đặt E bám theo entity (prop/object/NPC)
function AddEAnchorAtEntity(entity, label, opts)
    if not DoesEntityExist(entity) then return nil end
    local a = {
        id        = _newAnchorId(),
        type      = 'entity',
        entity    = entity,
        label     = label or "E",
        offset    = (opts and opts.offset) or vector3(0.0, 0.0, 1.0),
        radius    = (opts and opts.radius) or 2.0,
        -- showAlways = (opts and opts.showAlways) or false, -- ❌ bỏ
        maxVisibleDist = (opts and opts.maxVisibleDist) or 10.0, -- ✅ mới
        requireLos = (opts and opts.requireLos) or false,
        callback  = (opts and opts.callback) or nil,
        prompt         = (opts and opts.prompt) or nil,
    }
    table.insert(anchors, a)
    return a.id
end
exports('AddEAnchorAtEntity', AddEAnchorAtEntity)

-- Remove anchor theo id
function RemoveEAnchor(anchorId)
    for i = #anchors, 1, -1 do
        if anchors[i].id == anchorId then
            table.remove(anchors, i)
            break
        end
    end
    SendNUIMessage({ action = "updateE", visible = false })
end
exports('RemoveEAnchor', RemoveEAnchor)


-- ========================= Back-compat: InteractionPoints =========================
-- Giữ export cũ, nhưng chuyển thành anchor để E bám đúng vị trí
function AddInteractionPoint(coords, radius, text, callback)
    local a = {
        id        = _newAnchorId(),
        type      = 'coords',
        coords    = coords,
        label     = text or "E",
        offset    = vector3(0.0, 0.0, 1.0),
        radius    = radius or 2.0,
        maxVisibleDist = 15.0,
        requireLos = false,
        callback  = callback,
        prompt    = text or ""
    }
    table.insert(anchors, a)
    return a.id
end
exports('AddInteractionPoint', AddInteractionPoint)


-- Chuyển các Config.InteractionPoints thành anchor để auto hoạt động
CreateThread(function()
    for _, pt in ipairs(points) do
        AddEAnchorAtCoords(pt.coords, pt.text or "E", {
            offset = vector3(0.0, 0.0, 1.0),
            radius = pt.radius or 2.0,
            showAlways = true,
            callback = pt.callback
        })
    end
end)

-- ======= MỞ MENU ĐỘNG VỚI DANH SÁCH OPTIONS (LABEL/ICON/HINT) =======
-- optionsUI = { {label="...", icon="fa-solid fa-truck", hint="E"}, ... }
function OpenMenuOptions(optionsUI)
    SetNuiFocus(true, true)
    SendNUIMessage({ action = "setOptions", options = optionsUI })
    SendNUIMessage({ action = "openMenu" })
end
exports('OpenMenuOptions', OpenMenuOptions)

-- Khi người chơi chọn 1 option trong UI => bắn event về client để JOB xử lý
RegisterNUICallback("PickOption", function(data, cb)
    -- data.index: 1..n
    TriggerEvent("tom_interaction:optionPicked", tonumber(data.index))
    cb("ok")
end)


-- ========================= NUI: Mở/đóng =========================
function OpenInteractionMenu()
    SetNuiFocus(true, true)
    SendNUIMessage({ action = "openMenu" })
end
exports('OpenInteractionMenu', OpenInteractionMenu)

RegisterNUICallback("CloseMenu", function(_, cb)
    SetNuiFocus(false, false)
    cb("ok")
end)

-- ========================= NUI: Click item =========================
RegisterNUICallback("MenuItemClick", function(data, cb)
    print("[Menu chọn]:", data.label)

    if data.label == "Mở Kho Đồ" then
        -- TODO: Gọi hàm mở kho đồ
    elseif data.label == "Khóa Xe" then
        -- TODO: Gọi hàm khóa xe
    elseif data.label == "Xem ID" then
        -- TODO: Gọi hàm xem ID
    elseif data.label == "Xem License" then
        -- TODO: Gọi hàm xem bằng lái
    end

    cb("ok")
end)

-- ========================= Debug =========================
CreateThread(function()
    Wait(1000)
    local dbg = {}
    for _, a in ipairs(anchors) do
        table.insert(dbg, {
            type   = a.type,
            coords = a.coords,
            hasEnt = a.entity and true or false,
            label  = a.label,
            radius = a.radius
        })
    end
    print("Loaded anchors:", json.encode(dbg))
end)

CreateThread(function()
    Wait(500) -- chờ UI load
    SendNUIMessage({ action = "hideE" })
end)

-- ========================= Loop: cập nhật E theo anchor =========================
CreateThread(function()
    local cooldownMs = 250
    local lastPress  = 0

    while true do
        Wait(0)

        local ped     = PlayerPedId()
        local pCoords = GetEntityCoords(ped)

        local anyVisible    = false
        local nearestAnchor = nil
        local nearestDist   = nil

        for _, a in ipairs(anchors) do
            local worldPos
            if a.type == 'coords' then
                worldPos = a.coords + a.offset
            elseif a.type == 'entity' then
                if DoesEntityExist(a.entity) then
                    local ePos = GetEntityCoords(a.entity)
                    worldPos = vector3(ePos.x, ePos.y, ePos.z) + a.offset
                else
                    goto continue
                end
            end

            local onScreen, sx, sy = World3dToScreen2d(worldPos.x, worldPos.y, worldPos.z)
            local distToPlayer = #(worldPos - pCoords)

            local visible = false
            if onScreen then
                local maxVisible = 3.0
                visible = (distToPlayer <= maxVisible)

                -- (tuỳ chọn) yêu cầu có line-of-sight để hiện
                if visible and a.requireLos then
                    if type(HasEntityClearLosToCoord) == "function" then
                        visible = HasEntityClearLosToCoord(ped, worldPos.x, worldPos.y, worldPos.z, 17)
                    else
                        visible = true -- bỏ qua LOS nếu server không hỗ trợ
                    end
                end
            end


            if visible then
                anyVisible = true
                -- gửi toạ độ chuẩn hoá (0..1) + label sang NUI
                SendNUIMessage({ action = "updateE", x = sx, y = sy, visible = true, label = a.prompt or "" })

                if not nearestDist or distToPlayer < nearestDist then
                    nearestDist   = distToPlayer
                    nearestAnchor = a
                end
            end

            ::continue::
        end

        if not anyVisible then
            SendNUIMessage({ action = "updateE", visible = false })
        end

        -- Nhấn E: chỉ xử lý anchor gần nhất trong bán kính
        if IsControlJustReleased(0, 38) and nearestAnchor and nearestDist and nearestDist <= (nearestAnchor.radius or 2.0) then
            local now = GetGameTimer()
            if now - lastPress >= cooldownMs then
                lastPress = now

                if nearestAnchor.callback then
                    -- callback do bạn truyền vào khi tạo anchor
                    nearestAnchor.callback()
                else
                    -- mặc định mở menu
                    SetNuiFocus(true, true)
                    SendNUIMessage({ action = "openMenu" })
                end
            end
        end
    end
end)

-- ========================= Lệnh tiện ích =========================
RegisterCommand("getvector4", function()
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    local heading = GetEntityHeading(ped)
    local vectorStr = string.format("vector4(%.2f, %.2f, %.2f, %.2f)", coords.x, coords.y, coords.z, heading)
    print(vectorStr)
    TriggerEvent("chat:addMessage", {
        color = {255, 255, 0},
        args = {"[Vector4]", vectorStr}
    })
end, false)

-- Thêm lệnh test: đặt E ngay chỗ đang đứng
RegisterCommand("addehere", function(_, args)
    local ped = PlayerPedId()
    local c = GetEntityCoords(ped)
    local label = table.concat(args or {}, " ")
    AddEAnchorAtCoords(c, (label ~= "" and label) and label or "E", {
        offset = vector3(0.0, 0.0, 1.0),
        radius = 2.0,
        showAlways = true
    })
    print(("Added E anchor at: (%.2f, %.2f, %.2f)"):format(c.x, c.y, c.z))
end, false)

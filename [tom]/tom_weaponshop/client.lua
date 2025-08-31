-- client.lua — tom_weaponshop (ox_target at coords + indicator dot + BLIP)
-- Không dùng /weaponshop; mở UI qua ox_target tại toạ độ và có blip trên map.

-- =========================
-- UI State
-- =========================
local uiOpen = false
local checkoutBusy = false

-- pending NUI getProducts: token -> { cb, timer }
local pending = {}

-- =========================
-- CONFIG VỊ TRÍ SHOP
-- Thêm/bớt điểm trong bảng WeaponShops tuỳ ý
-- =========================
local WeaponShops = {
    {
        id       = "weaponshop_vespucci",
        coords   = vec3(22.05, -1106.87, 29.80), -- <<< ĐỔI toạ độ theo shop của bạn
        radius   = 2.2,                          -- bán kính tương tác
        label    = "Cửa hàng vũ khí",
        icon     = "fa-solid fa-gun",
        zOffset  = 0.35,                         -- nâng dot lên một chút
        dotId    = "dot_weaponshop_vespucci",
        debug    = false,
        blip = {                                 -- === BLIP CONFIG ===
            enabled    = true,
            sprite     = 110,   -- Ammu-Nation
            color      = 1,     -- đỏ nhạt
            scale      = 0.8,   -- kích thước
            shortRange = true,  -- chỉ hiện khi lại gần
            name       = "Cửa hàng vũ khí"
        }
    },
    -- Ví dụ thêm 1 shop:
    -- {
    --     id     = "weaponshop_sandy",
    --     coords = vec3(1692.41, 3758.22, 34.71),
    --     radius = 2.2,
    --     label  = "Cửa hàng vũ khí",
    --     icon   = "fa-solid fa-gun",
    --     zOffset= 0.35,
    --     dotId  = "dot_weaponshop_sandy",
    --     debug  = false,
    --     blip   = { enabled=true, sprite=110, color=1, scale=0.8, shortRange=true, name="Cửa hàng vũ khí" }
    -- },
}

-- Lưu id zone, dot, blip để remove khi restart/stop
local _zones = {}
local _dots  = {}
local _blips = {}

-- =========================
-- Helpers: Open/Close UI
-- =========================
local function openUI()
    if uiOpen then return end
    uiOpen = true
    SetNuiFocus(true, true)
    SendNUIMessage({ action = 'show' })
end

local function closeUI()
    if not uiOpen then return end
    uiOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'hide' })
end

-- =========================
-- NUI Callbacks
-- =========================
RegisterNUICallback('close', function(_, cb)
    closeUI()
    cb('ok')
end)

RegisterNUICallback('getProducts', function(_, cb)
    local token = tostring(math.random(1, 2^31 - 1))
    --print(('[weaponshop] CLIENT NUI getProducts -> token=%s'):format(token))

    -- Timeout để tránh fetch lỗi nếu vì lý do gì đó không callback được
    local t = SetTimeout(5000, function()
        --print('[weaponshop] CLIENT TIMEOUT waiting products, token=', token)
        if pending[token] then
            pending[token] = nil
            cb({}) -- trả rỗng để UI không "Failed to fetch"
        end
    end)

    pending[token] = { cb = cb, timer = t }
    TriggerServerEvent('weaponshop:sv:getProducts', token)
end)

RegisterNUICallback('checkout', function(data, cb)
    if checkoutBusy then
        cb({ ok = false, message = 'Đang xử lý thanh toán...' })
        return
    end
    checkoutBusy = true
    -- data: { method='cash'|'bank', items=[{id,qty}], subtotal, vat, total }
    TriggerServerEvent('weaponshop:sv:checkout', data)
    cb({ ok = true }) -- trả ngay cho fetch của NUI
end)

-- =========================
-- Server → Client Events
-- =========================
RegisterNetEvent('weaponshop:cl:products', function(token, rows)
    --print(('[weaponshop] CLIENT received products token=%s, rows=%s'):format(token or 'nil', rows and #rows or 0))
    local p = pending[token]
    if not p then
        --print('[weaponshop] CLIENT WARNING: missing pending cb for token', token)
        return
    end
    if p.timer then ClearTimeout(p.timer) end
    pending[token] = nil
    p.cb(rows or {})
end)

RegisterNetEvent('weaponshop:cl:checkoutResult', function(ok, msg, products)
    checkoutBusy = false

    -- Notify theo hệ thống của bạn (đang dùng tNotif)
    if ok then
        TriggerEvent("tNotif:show", { type = "success", title = "Thanh toán", message = msg or "Mua hàng thành công", duration = 5 })
    else
        TriggerEvent("tNotif:show", { type = "error", title = "Thanh toán", message = msg or "Thanh toán thất bại", duration = 6 })
    end

    -- Báo lại NUI để refresh stock / clear giỏ
    SendNUIMessage({ action = 'checkoutResult', ok = ok, products = products or {} })
end)

-- =========================
-- BLIP helpers
-- =========================
local function createBlipForShop(shop)
    if not shop.blip or shop.blip.enabled == false then return end
    local b = AddBlipForCoord(shop.coords.x, shop.coords.y, shop.coords.z)
    SetBlipSprite(b, shop.blip.sprite or 110)
    SetBlipDisplay(b, 4)
    SetBlipScale(b, shop.blip.scale or 0.8)
    SetBlipColour(b, shop.blip.color or 1)
    SetBlipAsShortRange(b, shop.blip.shortRange ~= false)

    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString("<font face='Roboto'>Cửa hàng vũ khí</font>")
    EndTextCommandSetBlipName(b)

    _blips[shop.id] = b
end

local function removeBlipForShop(shopId)
    local b = _blips[shopId]
    if b then
        if DoesBlipExist(b) then RemoveBlip(b) end
        _blips[shopId] = nil
    end
end

-- =========================
-- ox_target + Indicator Dot
-- =========================
local function setupOneShop(shop)
    -- 1) BLIP
    createBlipForShop(shop)

    -- 2) DOT (đúng chữ ký bạn dùng: AddIndicatorDot(id, coords, { distance, zOffset }))
    local ok, err = pcall(function()
        exports.ox_target:AddIndicatorDot(shop.dotId, shop.coords, {
            distance = shop.radius + 0.3, -- khoảng hiển thị dot
            zOffset  = shop.zOffset or 0.0
        })
    end)
    if ok then
        _dots[shop.dotId] = true
    else
        --print("^1[weaponshop] AddIndicatorDot lỗi:^7", err or "unknown")
    end

    -- 3) ZONE tương tác
    local zid = exports.ox_target:addSphereZone({
        coords      = shop.coords,
        radius      = shop.radius,
        debug       = shop.debug or false,
        drawSprite  = false,
        showRadius  = false,
        options = {{
            name      = ('%s_open'):format(shop.id),
            icon      = shop.icon or 'fa-solid fa-gun',
            label     = shop.label or 'Mở cửa hàng vũ khí',
            distance  = shop.radius + 0.3,
            onSelect  = function(_)
                openUI()
            end,
            canInteract = function(_entity, _distance, _coords, _name)
                return not uiOpen
            end
        }}
    })
    _zones[shop.id] = zid
end

local function teardownAll()
    -- Gỡ zone
    for id, zid in pairs(_zones) do
        if zid then
            pcall(function() exports.ox_target:removeZone(zid) end)
        end
        _zones[id] = nil
    end
    -- Gỡ dot nếu ox_target có RemoveIndicatorDot
    for dotId, _ in pairs(_dots) do
        if exports.ox_target and exports.ox_target.RemoveIndicatorDot then
            pcall(function() exports.ox_target:RemoveIndicatorDot(dotId) end)
        end
        _dots[dotId] = nil
    end
    -- Gỡ blip
    for sid, blip in pairs(_blips) do
        if blip and DoesBlipExist(blip) then
            RemoveBlip(blip)
        end
        _blips[sid] = nil
    end
end

-- Setup lúc resource start
CreateThread(function()
    Wait(300) -- chờ ox_target ready
    teardownAll()
    for _, shop in ipairs(WeaponShops) do
        setupOneShop(shop)
    end
end)

-- Cleanup khi resource stop để không để lại zone/dot/blip + trả focus
AddEventHandler('onResourceStop', function(res)
    if res ~= GetCurrentResourceName() then return end
    teardownAll()
    SetNuiFocus(false, false)
end)

-- server.lua — tom_weaponshop (final, locked & optimized)
-- DB: weapon_products cần có cột `item` (tên item trong ox_inventory)

ESX = exports['es_extended']:getSharedObject()

local VAT_RATE  = 0.10
local DEBUG     = false
local processing = {} -- chống spam theo người chơi
-- ========= Firearms License (DB weapon_licenses) =========
-- Bật nếu bạn muốn yêu cầu có cả item 'firearms_license' trong túi:
local REQUIRE_ITEM_TOO  = true
local LICENSE_ITEM_NAME = 'firearms_license'

-- Bật nếu yêu cầu người chơi đã đến "nhận thẻ" (collected = 1) mới được mua:
local REQUIRE_COLLECTED = true

-- Cấu hình bảng theo DB của bạn
local LICENSE_SQL = {
    table         = 'weapon_licenses',  -- bảng
    id_col        = 'identifier',       -- cột định danh nhân vật
    status_col    = 'status',           -- trạng thái duyệt
    collected_col = 'collected',        -- tinyint(1) 0/1
    approved      = 'approved',         -- giá trị pass
    order_by      = 'created_at DESC, id DESC', -- lấy bản ghi mới nhất
}

-- Lấy identifier; với ESX multichar, thường trả về 'charX:license...'
local function getIdentifier(src)
    if ESX and ESX.GetPlayerFromId then
        local xPlayer = ESX.GetPlayerFromId(src)
        if xPlayer and xPlayer.getIdentifier then
            return xPlayer.getIdentifier()
        end
    end
    -- Fallback: dùng license: (FiveM) nếu server bạn không dùng multichar
    for _, id in ipairs(GetPlayerIdentifiers(src)) do
        if id:find('license:') == 1 then return id end
    end
    local ids = GetPlayerIdentifiers(src)
    return ids and ids[1] or nil
end

-- (tuỳ chọn) có item 'firearms_license' trong ox_inventory
local function hasLicenseItem(src)
    if not REQUIRE_ITEM_TOO then return true end
    local ok, it = pcall(function()
        return exports.ox_inventory:GetItem(src, LICENSE_ITEM_NAME, nil, true)
    end)
    if not ok then return false end
    if type(it) == 'table' then return (it.count or it.amount or 0) > 0 end
    if type(it) == 'number' then return it > 0 end
    return false
end

-- Check DB weapon_licenses: status='approved' (+ collected=1 nếu bật)
local function hasFirearmsLicense_DB(src)
    local xPlayer = ESX and ESX.GetPlayerFromId(src) or nil

    -- Thu thập các “ứng viên” identifier có thể khớp
    local charId
    if xPlayer then
        if type(xPlayer.get) == 'function' then charId = xPlayer:get('identifier') end
        if (not charId) and xPlayer.identifier then charId = xPlayer.identifier end
        if (not charId) and type(xPlayer.getIdentifier) == 'function' then
            charId = xPlayer.getIdentifier()
        end
    end

    local licenseId
    for _, id in ipairs(GetPlayerIdentifiers(src)) do
        if id:find('license:') == 1 then licenseId = id break end
    end
    local licSuffix = licenseId and licenseId:match('license:(.+)') or nil

    if DEBUG then
        --print(('[LICENSE] charId=%s | licenseId=%s | suffix=%s'):format(tostring(charId), tostring(licenseId), tostring(licSuffix)))
    end

    -- Xây WHERE động: (identifier = charId) OR (identifier = licenseId) OR (identifier LIKE 'char%:license:<suffix>')
    local whereClauses, params = {}, {}

    if charId then
        table.insert(whereClauses, LICENSE_SQL.id_col .. ' = ?')
        table.insert(params, charId)
    end

    if licenseId then
        table.insert(whereClauses, LICENSE_SQL.id_col .. ' = ?')
        table.insert(params, licenseId)
    end

    if licSuffix then
        table.insert(whereClauses, LICENSE_SQL.id_col .. ' LIKE ?')
        table.insert(params, 'char%%:license:' .. licSuffix)
    end

    if #whereClauses == 0 then return false end

    -- Bắt buộc status='approved' và (nếu bật) collected=1 ngay trong SQL
    local extra = ' AND ' .. LICENSE_SQL.status_col .. ' = ?'
    table.insert(params, LICENSE_SQL.approved)

    if REQUIRE_COLLECTED then
        extra = extra .. ' AND ' .. LICENSE_SQL.collected_col .. ' = 1'
    end

    local sql = ('SELECT %s, %s FROM %s WHERE (%s)%s ORDER BY %s LIMIT 1')
        :format(
            LICENSE_SQL.status_col,
            LICENSE_SQL.collected_col,
            LICENSE_SQL.table,
            table.concat(whereClauses, ' OR '),
            extra,
            LICENSE_SQL.order_by or 'created_at DESC, id DESC'
        )

    if DEBUG then print('[LICENSE] SQL =>', sql) end

    local row = MySQL.single.await(sql, params)
    if not row then
        if DEBUG then print('[LICENSE] NO ROW MATCH') end
        return false
    end

    -- Tới đây chắc chắn đã thoả status (và collected nếu bật)
    return true
end




-- API chung để dùng ở mọi nơi
local function hasFirearmsLicense(src)
    if not hasFirearmsLicense_DB(src) then return false end
    if not hasLicenseItem(src) then return false end
    return true
end

RegisterCommand('testlicense', function(src)
    local okDB = hasFirearmsLicense_DB(src)
    local okIt = (not REQUIRE_ITEM_TOO) or (exports.ox_inventory:GetItem(src, LICENSE_ITEM_NAME, nil, true) and true or false)
    --print(('[TEST] DB=%s, ItemRequired=%s, HasItem=%s => RESULT=%s'):format(tostring(okDB), tostring(REQUIRE_ITEM_TOO), tostring(okIt), tostring(okDB and (not REQUIRE_ITEM_TOO or okIt))))
end, false)


-- ===== Discord logging =====
local DISCORD_WEBHOOK = "https://discord.com/api/webhooks/1410277239328870451/cda-J7AqzyKNS5Q6ZPoFnl-Sgm3vfgLis04qvwZ4cRUGlWmY-7gnlUwW0UQQBYi1HZHK" -- <== ĐIỀN WEBHOOK CỦA BẠN
local DISCORD_USERNAME = "Thằng Tom Làm Log"
local DISCORD_AVATAR   = ""  -- URL ảnh avatar (tuỳ chọn)

local function discordSendEmbed(title, description, color)
    if not DISCORD_WEBHOOK or DISCORD_WEBHOOK == "" then
        --print("[weaponshop][LOG] (no webhook) " .. title .. " | " .. (description or ""))
        return
    end
    local payload = {
        username = DISCORD_USERNAME,
        avatar_url = DISCORD_AVATAR,
        embeds = {{
            title = title,
            description = description,
            color = color or 0x2ecc71, -- xanh lá
            footer = { text = os.date("%Y-%m-%d %H:%M:%S") }
        }}
    }
    PerformHttpRequest(DISCORD_WEBHOOK, function() end, "POST",
        json.encode(payload),
        { ["Content-Type"] = "application/json" }
    )
end


-- ============= Utils =============
local function j(x)
    if type(x) == 'table' then
        local ok, s = pcall(function() return json.encode(x) end)
        return ok and s or tostring(x)
    end
    return tostring(x)
end

local function dbg(fmt, ...)
    if DEBUG then
        --print(('[weaponshop][DBG] ' .. fmt):format(...))
    end
end

local function getAllProducts()
    return MySQL.query.await([[
        SELECT id, name, price, caliber, category, image, stock, stats, item
        FROM weapon_products
        ORDER BY id ASC
    ]]) or {}
end

local function getOxPlayer(src)
    local Ox = Ox or nil
    return (Ox and Ox.GetPlayer) and Ox.GetPlayer(src) or nil
end

local function describeItems(byId, items)
    local t = {}
    for _, it in ipairs(items) do
        local r = byId[tonumber(it.id)]
        t[#t+1] = string.format("{id=%s name=%s qty=%s item=%s stock=%s price=%s}",
            tostring(it.id), r and r.name or 'nil', tostring(it.qty),
            r and r.item or 'nil', r and tostring(r.stock) or 'nil', r and tostring(r.price) or 'nil'
        )
    end
    return table.concat(t, ", ")
end

-- đọc trạng thái tiền mặt (item 'money') và accounts.cash (để debug)
local function getCashState(src)
    local invCash = 0
    local it = exports.ox_inventory:GetItem(src, 'money', nil, true)
    if type(it) == 'table' then invCash = it.count or it.amount or 0
    elseif type(it) == 'number' then invCash = it
    end
    local accCash = 0
    local xPlayer = getOxPlayer(src)
    if xPlayer then
        local acc = xPlayer.get('accounts') or {}
        accCash = acc.cash or 0
    end
    return invCash, accCash
end

-- Trả kết quả + mở khóa chống spam cho người chơi
local function respond(src, ok, msg, products)
    TriggerClientEvent('weaponshop:cl:checkoutResult', src, ok, msg, products)
    processing[src] = nil
end

-- Add item; trả (refundMoney, rollbackStock)
-- Add item; trả (refundMoney, rollbackStock, logPackets)
-- logPackets: array { name, item, price, qty, serials = { ... } }
local function giveWeaponItems(src, byId, items)
    local refundMoney, rollbackStock = 0, {}
    local defs = exports.ox_inventory:Items() or {}
    local packets = {}

    for _, it in ipairs(items) do
        local r   = byId[tonumber(it.id)]
        local qty = math.max(1, math.floor(tonumber(it.qty) or 0))

        if not r or not r.item or r.item == '' then
            dbg("MISSING mapping for product id=%s", tostring(it and it.id or 'nil'))
            refundMoney = refundMoney + (r and r.price or 0) * qty
            rollbackStock[#rollbackStock+1] = { qty = qty, id = it.id }
        else
            local serials = {}
            if not defs[r.item] then
                dbg("ITEM DEF NOT FOUND in ox_inventory: %s (check items.lua/SQL)", r.item)
            else
                local def = defs[r.item]
                dbg("ITEM DEF FOUND: %s type=%s weight=%s", r.item, tostring(def.type), tostring(def.weight))
            end

            local added = 0
            for i = 1, qty do
                local serial = string.format('GS%s-%04d', os.date('%y%m%d'), math.random(0, 9999))
                local meta = { registered = true, serial = serial }
                dbg("AddItem try: src=%s item=%s meta=%s", tostring(src), r.item, json.encode(meta))
                local slotOrBool = exports.ox_inventory:AddItem(src, r.item, 1, meta)
                dbg("AddItem result: %s", tostring(slotOrBool))
                if slotOrBool then
                    added = added + 1
                    serials[#serials+1] = serial
                else
                    local remain = qty - added
                    refundMoney = refundMoney + (r.price or 0) * remain
                    rollbackStock[#rollbackStock+1] = { qty = remain, id = it.id }
                    break
                end
            end

            if added > 0 then
                packets[#packets+1] = {
                    name = r.name, item = r.item, price = r.price,
                    qty = added, serials = serials
                }
            end
        end
    end

    return refundMoney, rollbackStock, packets
end


-- ============= Events =============
RegisterNetEvent('weaponshop:sv:getProducts', function(token)
    local src = source
    TriggerClientEvent('weaponshop:cl:products', src, token, getAllProducts())
end)

RegisterNetEvent('weaponshop:sv:checkout', function(data)
    local src = source

    -- LOCK chống spam 2s
    local now = os.clock()
    if processing[src] and (now - processing[src]) < 2.0 then
        return -- bỏ qua request trùng
    end
    processing[src] = now

    if type(data) ~= 'table' then return respond(src, false, 'Payload không hợp lệ') end

    -- BẮT BUỘC CÓ GIẤY PHÉP MUA SÚNG
    if not hasFirearmsLicense(src) then
        return respond(src, false, 'Bạn không có giấy phép mua súng (firearms_license)')
    end


    local method = data.method == 'bank' and 'bank' or 'cash'
    local items  = data.items or {}
    if #items == 0 then return respond(src, false, 'Giỏ hàng trống') end

    dbg("CHECKOUT start src=%s method=%s payload=%s", tostring(src), method, j(data))

    -- Lấy rows theo id
    local ids = {}
    for _, it in ipairs(items) do
        if tonumber(it.id) and tonumber(it.qty or 0) > 0 then
            ids[#ids+1] = tonumber(it.id)
        end
    end
    if #ids == 0 then return respond(src, false, 'Giỏ hàng không hợp lệ') end

    local qMarks = ('?'):rep(#ids):gsub('.', '?, '):sub(1, -3)
    local rows = MySQL.query.await(([[SELECT id,name,price,stock,item FROM weapon_products WHERE id IN (%s)]]):format(qMarks), ids)
    if not rows or #rows == 0 then return respond(src, false, 'Sản phẩm không tồn tại') end

    local byId = {}
    for _, r in ipairs(rows) do byId[tonumber(r.id)] = r end
    dbg("MAP: %s", describeItems(byId, items))

    -- Tính tiền + check tồn + item + túi
    local subtotal = 0
    for _, it in ipairs(items) do
        local r   = byId[tonumber(it.id)]
        local qty = math.max(1, math.floor(tonumber(it.qty) or 0))
        if not r then return respond(src, false, ('Mặt hàng ID %s không tồn tại'):format(it.id)) end
        if (r.stock or 0) < qty then return respond(src, false, ('%s không đủ hàng (còn %d)'):format(r.name, r.stock or 0)) end
        if not r.item or r.item == '' then return respond(src, false, ('Sản phẩm "%s" chưa cấu hình item (ox_inventory)'):format(r.name)) end

        subtotal = subtotal + (r.price or 0) * qty
        local canCarry = exports.ox_inventory:CanCarryItem(src, r.item, qty)
        dbg("CanCarryItem src=%s item=%s qty=%s -> %s", tostring(src), r.item, tostring(qty), tostring(canCarry))
        if not canCarry then return respond(src, false, ('Túi không đủ chỗ cho %dx %s'):format(qty, r.name)) end
    end

    local vat   = math.floor(subtotal * VAT_RATE + 0.5)
    local total = subtotal + vat
    dbg("PRICE subtotal=%s vat=%s total=%s", tostring(subtotal), tostring(vat), tostring(total))

    -- Kiểm tra đủ tiền (chưa trừ)
    local canPay = false
    if method == 'cash' then
        -- Kiểm tra đủ tiền (CHƯA trừ) — CASH = item 'money'
        local invBefore, accBefore = getCashState(src)
        dbg("CASH BEFORE: inv=%s, accounts.cash=%s", tostring(invBefore), tostring(accBefore))

        local canPay = (invBefore or 0) >= total    -- chỉ kiểm tra số dư, KHÔNG RemoveItem
        if not canPay then
            return respond(src, false, 'Không đủ tiền mặt')
        end
    else
        local xPlayer = ESX.GetPlayerFromId(src)  -- hoặc getOxPlayer nếu bạn đã bridge
        if not xPlayer then
            return respond(src, false, 'Không tìm thấy người chơi')
        end

        local bankMoney = xPlayer.getAccount("bank").money
        dbg("BANK before=%s need=%s", tostring(bankMoney), tostring(total))

        if bankMoney < total then
            return respond(src, false, 'Không đủ tiền trong ngân hàng')
        end
    end

    -- Trừ stock (transaction mảng query)
    local queries = {}
    for _, it in ipairs(items) do
        local qty = math.max(1, math.floor(tonumber(it.qty) or 0))
        queries[#queries+1] = {
            'UPDATE weapon_products SET stock = stock - ? WHERE id = ? AND stock >= ?',
            { qty, it.id, qty }
        }
    end
    local txOk = MySQL.transaction.await(queries)
    if not txOk then
        dbg("TX STOCK FAIL")
        return respond(src, false, 'Có lỗi khi trừ tồn kho')
    end

    -- Trừ tiền thật (sau khi đã trừ stock)
    local paid = false
    if method == 'cash' then
        local ok2 = exports.ox_inventory:RemoveItem(src, 'money', total)
        dbg("RemoveItem real money -> %s", tostring(ok2))
        -- DEBUG: log sau khi trừ để kiểm tra chỉ trừ 1 hệ tiền
        local invAfter, accAfter = getCashState(src)
        dbg("CASH AFTER:  inv=%s, accounts.cash=%s", tostring(invAfter), tostring(accAfter))
        paid = ok2 and true or false
    else
        local xPlayer = ESX.GetPlayerFromId(src)
        if not xPlayer then
            dbg("BANK PAY: xPlayer nil -> rollback")
            paid = false
        else
            xPlayer.removeAccountMoney('bank', total)
            dbg("BANK PAY: removed %s from bank", tostring(total))
            paid = true
        end
    end
    if not paid then
        -- rollback stock
        local rb = {}
        for _, it in ipairs(items) do
            local qty = math.max(1, math.floor(tonumber(it.qty) or 0))
            rb[#rb+1] = { 'UPDATE weapon_products SET stock = stock + ? WHERE id = ?', { qty, it.id } }
        end
        MySQL.transaction.await(rb)
        return respond(src, false, 'Không trừ được tiền, đã hoàn kho')
    end

    -- Add items; nếu fail 1 phần → refund + trả stock phần lỗi
    local refundMoney, rollbackStock, packets = giveWeaponItems(src, byId, items)
    if refundMoney > 0 then
        if #rollbackStock > 0 then
            local rb = {}
            for _, r in ipairs(rollbackStock) do
                rb[#rb+1] = { 'UPDATE weapon_products SET stock = stock + ? WHERE id = ?', { r.qty, r.id } }
            end
            MySQL.transaction.await(rb)
        end

        if method == 'cash' then
            exports.ox_inventory:AddItem(src, 'money', refundMoney)
            return respond(src, false, ('Túi đầy hoặc item chưa tồn tại, hoàn lại %d$'):format(refundMoney))
        else
            local xPlayer = ESX.GetPlayerFromId(src)
            if xPlayer then
                xPlayer.addAccountMoney('bank', refundMoney)
            end
            return respond(src, false, ('Túi đầy hoặc item chưa tồn tại, hoàn lại %d$ vào ngân hàng'):format(refundMoney))
        end
    end

    -- ===== Discord log: Purchase =====
    local playerName = Player(src).state.playerName or GetPlayerName(src)
    local lines = {}
    local grand = 0
    for _, p in ipairs(packets or {}) do
        local ser = (#p.serials > 0) and table.concat(p.serials, ", ") or "N/A"
        local line = string.format("• **%s** (item: `%s`)\n  └ Số lượng: **%d** | Đơn giá: **%s** | Serial: `%s`",
            p.name, p.item, p.qty, tostring(p.price), ser)
        lines[#lines+1] = line
        grand = grand + (p.price or 0) * (p.qty or 0)
    end
    local when = os.date("%Y-%m-%d %H:%M:%S")
    local methodLabel = (method == 'cash') and "Tiền mặt" or "Ngân hàng"
    local title = "🛒 MUA VŨ KHÍ"
    local desc = string.format(
        "**Người chơi:** %s\n**Phương thức:** %s\n**Thời gian:** %s\n\n%s\n\n**Tổng tiền (chưa VAT):** %d\n**VAT (%.0f%%):** %d\n**Thanh toán:** **%d**",
        playerName, methodLabel, when, table.concat(lines, "\n"), subtotal, VAT_RATE*100, math.floor(subtotal*VAT_RATE+0.5), subtotal + math.floor(subtotal*VAT_RATE+0.5)
    )
    discordSendEmbed(title, desc, 0x2ecc71)

    -- Thành công: refresh stock cho NUI
    dbg("CHECKOUT OK, sending refresh to client")
    return respond(src, true, 'Thanh toán thành công', getAllProducts())

end)

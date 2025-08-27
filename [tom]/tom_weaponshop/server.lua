-- server.lua — tom_weaponshop (final, locked & optimized)
-- DB: weapon_products cần có cột `item` (tên item trong ox_inventory)

ESX = exports['es_extended']:getSharedObject()

local VAT_RATE  = 0.10
local DEBUG     = true
local processing = {} -- chống spam theo người chơi

-- ===== Discord logging =====
local DISCORD_WEBHOOK = "https://discord.com/api/webhooks/1410277239328870451/cda-J7AqzyKNS5Q6ZPoFnl-Sgm3vfgLis04qvwZ4cRUGlWmY-7gnlUwW0UQQBYi1HZHK" -- <== ĐIỀN WEBHOOK CỦA BẠN
local DISCORD_USERNAME = "Thằng Tom Làm Log"
local DISCORD_AVATAR   = ""  -- URL ảnh avatar (tuỳ chọn)

local function discordSendEmbed(title, description, color)
    if not DISCORD_WEBHOOK or DISCORD_WEBHOOK == "" then
        print("[weaponshop][LOG] (no webhook) " .. title .. " | " .. (description or ""))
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
        print(('[weaponshop][DBG] ' .. fmt):format(...))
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

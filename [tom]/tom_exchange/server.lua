-- =========================
-- tom_exchange/server.lua
-- =========================

-- Giữ lại Config/Webhooks do bạn đã set từ trước (đừng local Config = {} nữa)
Config = Config or {}
Config.Webhooks = Config.Webhooks or {}
Config.Webhooks.exchange = "https://discord.com/api/webhooks/1405234880647925923/rgCj6lifwcdP_DIvmETAxw_F3rMlpF6H3s3XCHhyygbzpeC5euju9dvPGyfRUcIjUg0n"

-- Mặc định cho module (chỉ set nếu chưa có)
Config.CashStore     = Config.CashStore     or 'item'      -- 'item' | 'account'
Config.CashItem      = Config.CashItem      or 'money'
Config.ChipItem      = Config.ChipItem      or 'black_chip'
Config.RateCashToChip= Config.RateCashToChip or 1.0
Config.RateChipToCash= Config.RateChipToCash or 0.9

-- ESX (tuỳ bạn có dùng account hay không)
local ESX = nil
if GetResourceState('es_extended') == 'started' then
    ESX = exports['es_extended']:getSharedObject()
end

-- BẬT/TẮT DEBUG
local DEBUG = true
local function dprint(...)
    if not DEBUG then return end
    print(("[exchange] %s"):format(table.concat({...}, " ")))
end

-- ====== Discord Webhook ======
local function sendExchangeLog(src, mode, chipsAmount, cashOut)
    -- src: player id
    -- mode: 'cash_to_chip' | 'chip_to_cash'
    -- chipsAmount: số chip (đầu vào khi chip→cash; = cash khi cash→chip vì 1:1)
    -- cashOut:    số cash thực nhận khi chip→cash; hoặc = chips khi cash→chip

    if not Config.Webhooks or not Config.Webhooks.exchange or Config.Webhooks.exchange == "" then
        dprint("Webhook chưa cấu hình -> bỏ qua gửi Discord")
        return
    end

    local name = GetPlayerName(src) or ("ID "..tostring(src))
    -- Thời gian theo múi giờ SERVER
    local now  = os.date("%H:%M:%S %d/%m/%Y")

    local typ, amountStr, color
    if mode == "cash_to_chip" then
        typ = "Cash → Chip"
        amountStr = string.format("%d cash → %d chip", chipsAmount, chipsAmount)
        color = 3066993   -- xanh lá
    else
        typ = "Chip → Cash"
        amountStr = string.format("%d chip → %d cash", chipsAmount, cashOut)
        color = 15158332  -- đỏ
    end

    local embed = {{
        title = "Quy đổi tiền/chip",
        color = color,
        fields = {
            { name = "Tên",       value = name,      inline = true },
            { name = "Type",      value = typ,       inline = true },
            { name = "Số Lượng",  value = amountStr, inline = false },
            { name = "Thời gian", value = now,       inline = true },
        }
    }}

    PerformHttpRequest(
        Config.Webhooks.exchange,
        function() end,
        "POST",
        json.encode({ embeds = embed }),
        { ["Content-Type"] = "application/json" }
    )
end

-- ====== Helpers - ox_inventory / ESX ======
local function getCash(src)
    if Config.CashStore == 'account' then
        if not ESX then dprint("getCash: ESX nil"); return 0 end
        local xPlayer = ESX.GetPlayerFromId(src)
        if not xPlayer then dprint("getCash: xPlayer nil"); return 0 end
        local money = (xPlayer.getAccount('money') or {money = 0}).money or 0
        dprint(("getCash(account): %d"):format(money))
        return money
    else
        -- item-based
        local cnt = exports.ox_inventory:Search(src, 'count', Config.CashItem) or 0
        dprint(("getCash(item:%s): %d"):format(Config.CashItem, cnt))
        return cnt
    end
end

local function removeCash(src, amount)
    amount = math.floor(tonumber(amount) or 0)
    dprint(("removeCash: request %d"):format(amount))
    if amount <= 0 then dprint("removeCash: amount <= 0"); return false end

    if Config.CashStore == 'account' then
        if not ESX then dprint("removeCash: ESX nil"); return false end
        local xPlayer = ESX.GetPlayerFromId(src)
        if not xPlayer then dprint("removeCash: xPlayer nil"); return false end
        local bal = (xPlayer.getAccount('money') or {money = 0}).money or 0
        if bal < amount then
            dprint(("removeCash: not enough (%d < %d)"):format(bal, amount))
            return false
        end
        xPlayer.removeAccountMoney('money', amount)
        dprint(("removeCash(account) OK: -%d"):format(amount))
        return true
    else
        -- item-based (KHÔNG truyền boolean ở cuối)
        local ok = exports.ox_inventory:RemoveItem(src, Config.CashItem, amount)
        ok = (ok == true) -- một số bản trả boolean
        dprint(("removeCash(item:%s) %s"):format(Config.CashItem, ok and "OK" or "FAIL"))
        return ok
    end
end

local function addCash(src, amount)
    amount = math.floor(tonumber(amount) or 0)
    dprint(("addCash: request %d"):format(amount))
    if amount <= 0 then dprint("addCash: amount <= 0"); return false end

    if Config.CashStore == 'account' then
        if not ESX then dprint("addCash: ESX nil"); return false end
        local xPlayer = ESX.GetPlayerFromId(src)
        if not xPlayer then dprint("addCash: xPlayer nil"); return false end
        xPlayer.addAccountMoney('money', amount)
        dprint(("addCash(account) OK: +%d"):format(amount))
        return true
    else
        -- item-based (KHÔNG truyền boolean ở cuối)
        local ok = exports.ox_inventory:AddItem(src, Config.CashItem, amount)
        ok = (ok == true)
        dprint(("addCash(item:%s) %s"):format(Config.CashItem, ok and "OK" or "FAIL"))
        return ok
    end
end

local function getChips(src)
    local cnt = exports.ox_inventory:Search(src, 'count', Config.ChipItem) or 0
    dprint(("getChips(%s): %d"):format(Config.ChipItem, cnt))
    return cnt
end

local function addChips(src, amount)
    amount = math.floor(tonumber(amount) or 0)
    dprint(("addChips: +%d %s"):format(amount, Config.ChipItem))
    if amount <= 0 then dprint("addChips: amount <= 0"); return false end
    -- KHÔNG truyền boolean ở cuối
    local ok = exports.ox_inventory:AddItem(src, Config.ChipItem, amount)
    ok = (ok == true)
    dprint(("addChips %s"):format(ok and "OK" or "FAIL"))
    return ok
end

local function removeChips(src, amount)
    amount = math.floor(tonumber(amount) or 0)
    dprint(("removeChips: -%d %s"):format(amount, Config.ChipItem))
    if amount <= 0 then dprint("removeChips: amount <= 0"); return false end
    -- KHÔNG truyền boolean ở cuối
    local ok = exports.ox_inventory:RemoveItem(src, Config.ChipItem, amount)
    ok = (ok == true)
    dprint(("removeChips %s"):format(ok and "OK" or "FAIL"))
    return ok
end

-- ====== HANDLER CHÍNH ======
RegisterNetEvent('tom_exchange:serverExchangeEvent', function(data)
    local src   = source
    local mode  = tostring((data and data.mode) or '')
    local amount= math.floor(tonumber((data and data.amount) or 0))
    dprint(("serverExchangeEvent: src=%s, mode=%s, amount=%d"):format(src, mode, amount))

    local res = { ok = false, message = 'Lỗi.' }
    if amount <= 0 then
        dprint("INVALID amount:", amount)
        TriggerClientEvent('tom_exchange:result', src, { ok = false, message = 'Số lượng không hợp lệ.' })
        return
    end

    if mode == 'cash_to_chip' then
        -- Tỉ lệ cash->chip (hiện tại 1:1)
        local needCash = math.floor(amount * (Config.RateCashToChip or 1.0))
        local bal = getCash(src)
        dprint(("FLOW cash_to_chip needCash=%d, bal=%d"):format(needCash, bal))

        if bal < needCash then
            res = { ok = false, message = 'Bạn không đủ cash.' }
        else
            local removed = removeCash(src, needCash)
            if not removed then
                res = { ok = false, message = 'Không trừ được cash.' }
            else
                local added = addChips(src, amount)  -- amount chip
                if not added then
                    addCash(src, needCash)           -- rollback
                    res = { ok = false, message = 'Không cộng được chip, đã hoàn lại cash.' }
                else
                    sendExchangeLog(src, 'cash_to_chip', amount, amount) -- cashOut = amount
                    res = { ok = true, message = ('Đổi %d cash → %d chip thành công.'):format(needCash, amount) }
                end
            end
        end

    elseif mode == 'chip_to_cash' then
        local needChips = amount
        local balChips  = getChips(src)
        local cashOut   = math.floor(needChips * (Config.RateChipToCash or 0.8))
        dprint(("FLOW chip_to_cash needChips=%d, balChips=%d, cashOut=%d"):format(needChips, balChips, cashOut))

        if needChips <= 0 or cashOut <= 0 then
            res = { ok = false, message = 'Số lượng chip không hợp lệ.' }
        elseif balChips < needChips then
            res = { ok = false, message = 'Bạn không đủ chip.' }
        else
            local removed = removeChips(src, needChips)
            if not removed then
                res = { ok = false, message = 'Không trừ được chip.' }
            else
                local added = addCash(src, cashOut)
                if not added then
                    addChips(src, needChips)         -- rollback
                    res = { ok = false, message = 'Không cộng được cash, đã hoàn lại chip.' }
                else
                    sendExchangeLog(src, 'chip_to_cash', needChips, cashOut)
                    res = { ok = true, message = ('Đổi %d chip → %d cash thành công.'):format(needChips, cashOut) }
                end
            end
        end

    else
        dprint("INVALID mode:", mode)
        res = { ok = false, message = 'Chế độ giao dịch không hợp lệ.' }
    end

    dprint(("RESULT ok=%s msg=%s"):format(tostring(res.ok), res.message))
    TriggerClientEvent('tom_exchange:result', src, res)
end)

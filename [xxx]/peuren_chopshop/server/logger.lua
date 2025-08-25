function LootLogger(playerId, item, amount)
    if not ApiKeys.Enabled then return end

    PerformHttpRequest(ApiKeys.LootLogs, function(err, text, header) end, 'POST', json.encode(
        {
            embeds = {
              {
                description = "",
                fields = {
                  {
                    name = "Username",
                    value = lib.Framework.GetCharName(playerId).full.." ("..playerId..")",
                    inline = false
                  },
                  {
                    name = "Identifier",
                    value = lib.Framework.GetIdentifier(playerId),
                    inline = false
                  },
                  {
                    name = "Item",
                    value = item,
                    inline = false
                  },
                  {
                    name = "Amount",
                    value = amount.."x",
                    inline = false
                  }
                },
                author = {
                  name = "peuren_chopshop"
                },
                title = "LOOTED",
                footer = {
                  text = "peuren.tebex.io"
                },
                color = 65420
              }
            },
          }
    ), {
        ['Content-Type'] = 'application/json'
    })
end

function JobLogger(playerId, dealer, shell)
    if not ApiKeys.Enabled then return end
  
    PerformHttpRequest(ApiKeys.JobLogs, function(err, text, header) end, 'POST', json.encode(
        {
            embeds = {
              {
                description = "",
                fields = {
                  {
                    name = "Username",
                    value = lib.Framework.GetCharName(playerId).full.." ("..playerId..")",
                    inline = false
                  },
                  {
                    name = "Identifier",
                    value = lib.Framework.GetIdentifier(playerId),
                    inline = false
                  },
                  {
                    name = "Dealer",
                    value = dealer,
                    inline = false
                  },
                  {
                    name = "Shell",
                    value = shell,
                    inline = false
                  }
                },
                author = {
                    name = "peuren_chopshop"
                },
                title = "RECEIVED JOB",
                footer = {
                  text = "peuren.tebex.io"
                },
                color = 14142976
              }
            },
          }
    ), {
        ['Content-Type'] = 'application/json'
    })
end

-- =========================
-- =  BASIC DEALER LOGGERS =
-- =========================

-- Định dạng tiền tệ: 1,234,567
local function _formatCurrency(n)
    n = tonumber(n) or 0
    local s = tostring(math.floor(n))
    local pos = string.len(s) % 3
    if pos == 0 then pos = 3 end
    return s:sub(1, pos) .. s:sub(pos + 1):gsub("(%d%d%d)", ",%1")
end

-- Gửi log MUA/BÁN (gom chung 1 hàm)
-- action: "BUY" | "SELL"
-- dealer: tên đại lý hoặc id (string)
-- itemLabel: nhãn hiển thị (VD: "Pistol")
-- itemName: tên item nội bộ (VD: "weapon_pistol")
-- amount: số lượng
-- price: tổng giá trị giao dịch (đã nhân amount)
function DealerLogger(playerId, action, dealer, itemLabel, itemName, amount, price)
    if not ApiKeys or not ApiKeys.Enabled then return end

    local url = ApiKeys.DealerLogs or ApiKeys.JobLogs or ApiKeys.LootLogs
    if not url then return end

    local playerName = (lib.Framework.GetCharName(playerId).full or GetPlayerName(playerId) or "Unknown") .. (" (%d)"):format(playerId)
    local identifier = lib.Framework.GetIdentifier(playerId) or "unknown"
    local isBuy = tostring(action):upper() == "BUY"

    local title = isBuy and "BASIC DEALER — MUA" or "BASIC DEALER — BÁN"
    local color = isBuy and 3066993 or 15105570 -- xanh lá cho mua, cam cho bán
    local nowText = os.date("Ngày %d/%m/%Y - %H:%M:%S")

    local embeds = {
        {
            title = title,
            author = { name = "peuren_chopshop" },
            color = color,
            footer = { text = nowText },
            fields = {
                { name = "Username",   value = playerName,              inline = false },
                { name = "Identifier", value = identifier,              inline = false },
                { name = "Hành động",  value = isBuy and "Mua" or "Bán",inline = true  },
                { name = "Dealer",     value = tostring(dealer),        inline = true  },
                { name = "Món đồ",     value = ("%s (%s)"):format(itemLabel or "N/A", itemName or "N/A"), inline = false },
                { name = "Số lượng",   value = tostring(amount or 0).."x", inline = true },
                { name = isBuy and "Giá tiền mua" or "Giá tiền bán", value = "$".._formatCurrency(price or 0), inline = true }
            }
        }
    }

    PerformHttpRequest(url, function(err, text, header) end, 'POST', json.encode({
        username = "Dealer Logs",
        embeds   = embeds
    }), { ['Content-Type'] = 'application/json' })
end

-- Wrapper tiện dùng
function DealerBuyLogger(playerId, dealer, itemLabel, itemName, amount, price)
    DealerLogger(playerId, "BUY", dealer, itemLabel, itemName, amount, price)
end

function DealerSellLogger(playerId, dealer, itemLabel, itemName, amount, price)
    DealerLogger(playerId, "SELL", dealer, itemLabel, itemName, amount, price)
end

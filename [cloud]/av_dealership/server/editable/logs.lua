local functions = {
    ['orders'] = function(...)
        return handleOrders(...)
    end,
    ['auctions'] = function(...)
        return handleAuctions(...)
    end,
    ['bank'] = function(...)
        return handleBank(...)
    end,
    ['rentals'] = function(...)
        return handleRental(...)
    end,
    ['preowned'] = function(...)
        return handleBuy(...)
    end,
}

function sendLog(dealer, type, data, source)
    if functions[type] then
        local webhook = getWebhook(dealer,type)
        dbug("Logs(type, source, dealer, webhook?)", type, source, dealer, webhook and 'yes' or 'no')
        if webhook then
            functions[type](webhook, source, dealer, data)
        end
    else
        warn(type.." doesn't exist in functions table (server/editable/logs.lua)")
    end
end

function handleOrders(webhook, source, _, data)
    dbug('handleOrders()')
    local vehicles = data and formatVehicleList(data['vehicles'])
    local name = data and data['name'] or source and getName(source) or "N/A"
    local identifier = getIdentifier(source) or "N/A"
    local description = {
        "**"..Lang['employee']..":** "..name,
        "**"..Lang['player_identifier']..":** "..identifier,
    }
    if data['total'] then
        table.insert(description, "**"..Lang['total'].."** "..Lang['money_symbol']..data['total'])
    end
    if vehicles then
        table.insert(description, vehicles)
    end
    local message = {
        {
            ['title'] = data and data['header'] or "Orders Log",
            ['description'] = table.concat(description, "\n"),
            ['color'] = data and data['color'] or "5793266",
            ['footer'] = {
                ['text'] = os.date('%c'),
            },
        }
    }
    sendDiscord(webhook, message)
end

function handleAuctions(webhook, _, _, data)
    dbug('handleAuction()')
    local description = {}
    if data['name'] then
        local msg = "**"..Lang['employee']..":** "..data['name']
        table.insert(description, msg)
    end
    if data['identifier'] then
        local msg = "**"..Lang['player_identifier']..":** "..data['identifier']
        table.insert(description, msg)
    end
    if data['vehicle'] then
        local msg = "**"..Lang['vehicle']..":** "..data['vehicle']
        table.insert(description, msg)
    end
    if data['bid'] then
        local msg = "**"..Lang['your_bid']..":** "..data['bid']
        table.insert(description, msg)
    end
    if data['current'] then
        local msg = "**"..Lang['current_bid']..":** "..data['current']
        table.insert(description, msg)
    end
    local message = {
        {
            ['title'] = data and data['header'] or "Auction System",
            ['description'] = table.concat(description, "\n"),
            ['color'] = data and data['color'] or "5793266",
            ['footer'] = {
                ['text'] = os.date('%c'),
            },
        }
    }
    sendDiscord(webhook, message)
end

function handleBank(webhook, _, _, data)
    dbug('handleBank()')
    local description = {}
    if data['employee'] then
        local msg = "**"..Lang['employee']..":** "..data['employee']
        table.insert(description, msg)
    end
    if data['identifier'] then
        local msg = "**"..Lang['player_identifier']..":** "..data['identifier']
        table.insert(description, msg)
    end
    if data['amount'] then
        local msg = "**"..Lang['amount']..":** "..data['amount']
        table.insert(description, msg)
    end
    if data['description'] then
        local msg = "**"..Lang['description']..":** "..data['description']
        table.insert(description, msg)
    end
    local message = {
        {
            ['title'] = data and data['header'] or "System",
            ['description'] = table.concat(description, "\n"),
            ['color'] = data and data['color'] or "5793266",
            ['footer'] = {
                ['text'] = os.date('%c'),
            },
        }
    }
    sendDiscord(webhook, message)
end

function handleRental(webhook, _, _, data)
    dbug('handleRental()')
    local description = {}
    if data['vehicle'] then
        local msg = "**"..Lang['vehicle']..":** "..data['vehicle']
        table.insert(description, msg)
    end
    if data['employee'] then
        local msg = "**"..Lang['employee']..":** "..data['employee']
        table.insert(description, msg)
    end
    if data['plates'] then
        local msg = "**"..Lang['plates']..":** "..data['plates']
        table.insert(description, msg)
    end
    if data['customer'] then
        local msg = "**"..Lang['customer']..":** "..data['customer']
        table.insert(description, msg)
    end
    if data['total'] then
        local msg = "**"..Lang['total']..":** $"..data['total']
        table.insert(description, msg)
    end
    if data['returnDate'] then
        local msg = "**"..Lang['return_date']..":** "..data['returnDate']
        table.insert(description, msg)
    end
    local message = {
        {
            ['title'] = data and data['header'] or "System",
            ['description'] = table.concat(description, "\n"),
            ['color'] = data and data['color'] or "5793266",
            ['footer'] = {
                ['text'] = os.date('%c'),
            },
        }
    }
    sendDiscord(webhook, message)
end

function handleBuy(webhook, _, _, data)
    dbug('handleBuy()')
    local description = {}
    if data['employee'] then
        local msg = "**"..Lang['employee']..":** "..data['employee']
        table.insert(description, msg)
    end
    if data['vehicle'] then
        local msg = "**"..Lang['vehicle']..":** "..data['vehicle']
        table.insert(description, msg)
    end
    if data['price'] then
        local msg = "**"..Lang['price']..":** "..data['price']
        table.insert(description, msg)
    end
    if data['plates'] then
        local msg = "**"..Lang['plates']..":** "..data['plates']
        table.insert(description, msg)
    end
    local message = {
        {
            ['title'] = data and data['header'] or "System",
            ['description'] = table.concat(description, "\n"),
            ['color'] = data and data['color'] or "5793266",
            ['footer'] = {
                ['text'] = os.date('%c'),
            },
        }
    }
    sendDiscord(webhook, message)
end

function sendDiscord(webhook, message)
    dbug('sendDiscord()', webhook and "webhook ok" or false, message and "message ok" or false)
    if not webhook or not message then return end
    PerformHttpRequest(webhook, function() end, 'POST', json.encode({ username = 'AV Scripts', embeds = message }),
        { ['Content-Type'] = 'application/json' })
end
local ESX = exports["es_extended"]:getSharedObject()

CreateThread(function()
    local resName = GetCurrentResourceName()
    if resName ~= 'ic3d_tax_billing' then
        print(("[^3WARNING^7] Resource is named '^5%s^7' but expected '^5ic3d_tax_billing^7'. Some NUI callbacks and URLs depend on the exact name."):format(resName))
    end
end)

local function sendDiscordLog(webhookUrl, title, description, color, jobName)
    if not LogConfig.EnableDiscordLogs then
        return
    end

    local embed = {
        {
            ["title"] = title,
            ["description"] = description,
            ["color"] = color or 16711680,
            ["footer"] = {
                ["text"] = os.date("%c")
            },
            ["fields"] = {
                {
                    ["name"] = "Job",
                    ["value"] = jobName or "N/A",
                    ["inline"] = true
                }
            }
        }
    }

    PerformHttpRequest(webhookUrl, function(err, text, headers) end, 'POST', json.encode({ embeds = embed }), { ['Content-Type'] = 'application/json' })
end

local function billPlayerByIdentifier(targetIdentifier, senderIdentifier, sharedAccountName, label, amount)
    local xTarget = ESX.GetPlayerFromIdentifier(targetIdentifier)
    amount = ESX.Math.Round(amount)

    if amount <= 0 then return end

    if string.match(sharedAccountName, "society_") then
        return TriggerEvent('esx_addonaccount:getSharedAccount', sharedAccountName, function(account)
            -- if not account then
            --     return print(("[^2ERROR^7] Player ^5%s^7 Attempted to Send bill from invalid society - ^5%s^7"):format(
            --         senderIdentifier, sharedAccountName))
            -- end

            MySQL.insert.await(
                'INSERT INTO tax_billing (identifier, sender, target_type, target, label, amount, date) VALUES (?, ?, ?, ?, ?, ?, NOW())',
                { targetIdentifier, senderIdentifier, 'society', sharedAccountName, label, amount })

            if not xTarget then return end

            xTarget.showNotification(TranslateCap('received_invoice'))

            local jobName = string.gsub(sharedAccountName, 'society_', '')
            local webhookUrl = LogConfig.Webhooks.Jobs[jobName] or LogConfig.Webhooks.General
            local xSender = ESX.GetPlayerFromIdentifier(senderIdentifier)
            local senderName

            if senderIdentifier == "Tax System" then
                senderName = "Organization Tax"
            else
                xSender = ESX.GetPlayerFromIdentifier(senderIdentifier)
                senderName = xSender and xSender.getName() or "Unknown"
            end

            local targetName = xTarget and xTarget.getName() or "Unknown"
            local description = string.format(
                "**Invoice Sent**\n" ..
                "**From:** %s\n" ..
                "**To:** %s\n" ..
                "**Amount:** $%s\n" ..
                "**Reason:** %s",
                senderName, targetName, amount, label
            )
            sendDiscordLog(webhookUrl, "Invoice Sent", description, 65280, jobName)  
        end)
    end

    MySQL.insert.await(
        'INSERT INTO tax_billing (identifier, sender, target_type, target, label, amount, date) VALUES (?, ?, ?, ?, ?, ?, NOW())',
        { targetIdentifier, senderIdentifier, 'player', senderIdentifier, label, amount })

    if not xTarget then return end

    xTarget.showNotification(TranslateCap('received_invoice'))

    local webhookUrl = LogConfig.Webhooks.General
    local xSender = ESX.GetPlayerFromIdentifier(senderIdentifier)
    local senderName = xSender and xSender.getName() or "Unknown"
    local targetName = xTarget and xTarget.getName() or "Unknown"
    local description = string.format(
        "**Invoice Sent**\n" ..
        "**From:** %s\n" ..
        "**To:** %s\n" ..
        "**Amount:** $%s\n" ..
        "**Reason:** %s",
        senderName, targetName, amount, label
    )
    sendDiscordLog(webhookUrl, "Invoice Sent", description, 65280, "N/A")  
end

local function billPlayer(targetId, senderIdentifier, sharedAccountName, label, amount)
    local xTarget = ESX.GetPlayerFromId(targetId)

    if not xTarget then return end

    billPlayerByIdentifier(xTarget.identifier, senderIdentifier, sharedAccountName, label, amount)
end

RegisterNetEvent('esx_billing:send_TaxBill', function(targetId, sharedAccountName, label, amount)
    local xPlayer = ESX.GetPlayerFromId(source)
    local jobName = string.gsub(sharedAccountName, 'society_', '')

    if xPlayer.job.name ~= jobName then
        return print(("[^2ERROR^7] Player ^5%s^7 Attempted to Send bill from a society (^5%s^7), but does not have the correct Job - Possibly Cheats")
            :format(xPlayer.source, sharedAccountName))
    end

    billPlayer(targetId, xPlayer.identifier, sharedAccountName, label, amount)
end)
exports("TaxBillPlayer", billPlayer)

RegisterNetEvent('esx_billing:send_TaxBillToIdentifier', function(targetIdentifier, sharedAccountName, label, amount)
    local xPlayer = ESX.GetPlayerFromId(source)
    local jobName = string.gsub(sharedAccountName, 'society_', '')

    if xPlayer.job.name ~= jobName then
        return print(("[^2ERROR^7] Player ^5%s^7 Attempted to Send bill from a society (^5%s^7), but does not have the correct Job - Possibly Cheats")
            :format(xPlayer.source, sharedAccountName))
    end

    billPlayerByIdentifier(targetIdentifier, xPlayer.identifier, sharedAccountName, label, amount)
end)
exports("BillPlayerByIdentifier", billPlayerByIdentifier)

ESX.RegisterServerCallback('esx_billing:get_TaxBills', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    local result = MySQL.query.await('SELECT amount, id, label FROM tax_billing WHERE identifier = ?', { xPlayer.identifier })
    cb(result)
end)

ESX.RegisterServerCallback('esx_billing:pay_TaxBill', function(source, cb, billId)
    local xPlayer = ESX.GetPlayerFromId(source)
    local result = MySQL.single.await('SELECT sender, target_type, target, amount FROM tax_billing WHERE id = ?', { billId })
    if not result then return cb(false) end

    local amount = result.amount
    local paymentAccount = 'money'

    -- Decide if money comes from cash or bank
    if xPlayer.getMoney() < amount then
        paymentAccount = 'bank'
        if xPlayer.getAccount('bank').money < amount then
            xPlayer.showNotification(TranslateCap('no_money'))
            return cb(false)
        end
    end

    -- Remove the bill row
    local rowsChanged = MySQL.update.await('DELETE FROM tax_billing WHERE id = ?', { billId })
    if rowsChanged ~= 1 then return cb(false) end

    -- Remove money from player
    xPlayer.removeAccountMoney(paymentAccount, amount, "Tax Bill Paid")

    -- CASE 1: special account society_tax_system
    if result.target == "society_tax_system" then
        MySQL.update.await(
            'UPDATE addon_account_data SET money = money + ? WHERE account_name = ?',
            { amount, "society_tax_system" }
        )
    else
        -- CASE 2: normal society account
        TriggerEvent('esx_addonaccount:getSharedAccount', result.target, function(account)
            if account then
                account.addMoney(amount)
            end
        end)
    end

    -- Notify payer
    local groupedDigits = ESX.Math.GroupDigits(amount)
    xPlayer.showNotification(TranslateCap('paid_invoice', groupedDigits))

    -- Discord logging
    local jobName = string.gsub(result.target, 'society_', '')
    local webhookUrl = LogConfig.Webhooks.Jobs[jobName] or LogConfig.Webhooks.General
    local senderName = xPlayer.getName()
    local targetName = (result.target == "society_tax_system" and "Organization Tax") or "Society Account"

    local description = string.format(
        "**Invoice Paid**\n" ..
        "**From:** %s\n" ..
        "**To:** %s\n" ..
        "**Amount:** $%s\n" ..
        "**Paid with:** %s",
        senderName, targetName, groupedDigits, paymentAccount == 'money' and "Cash" or "Bank"
    )
    sendDiscordLog(webhookUrl, "Invoice Paid", description, 32768)

    cb(true)
end)


ESX.RegisterServerCallback('esx_billing:getTarget_TaxBills', function(source, cb, target)
    local xPlayer = ESX.GetPlayerFromId(target)

    if not xPlayer then return cb({}) end

    local result = MySQL.query.await('SELECT amount, id, label FROM tax_billing WHERE identifier = ?', { xPlayer.identifier })
    cb(result)
end)




RegisterCommand("tax", function(source, args)
    local src      = source
    local xPlayer = ESX.GetPlayerFromId(src)
    local targetId = tonumber(args[1])
    local amount   = tonumber(args[2])
    local reason   = table.concat(args, " ", 3)

    if not targetId or not amount then
        return print("Usage: /tax [id] [amount]")
    end

    if not Player(src).state.factionCategory == 'police' then
        return print("You are not police!")
    end


    exports["ic3d_tax_billing"]:TaxBillPlayer( targetId, "Tax System", "society_tax_system", reason, amount)
end)
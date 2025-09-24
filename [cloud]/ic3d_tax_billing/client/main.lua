
local v = exports.core_function


CreateThread(function()
    local resName = GetCurrentResourceName()
    if resName ~= 'ic3d_tax_billing' then
        print(("[^3WARNING^7] Resource is named '^5%s^7' but expected '^5ic3d_tax_billing^7'. NUI callbacks/URLs depend on the exact name."):format(resName))
    end
end)

local isDead = false
local isUIVisible = false

local function showBillsMenu()
    ESX.TriggerServerCallback('esx_billing:get_TaxBills', function(bills)
        -- if #bills <= 0 then
        --     ESX.ShowNotification(TranslateCap('no_invoices'))
        --     return
        -- end
            
        SendNUIMessage({
            type = 'SHOW_TAX_BILLS',
            bills = bills
        })

        SetNuiFocus(true, true)
        isUIVisible = true
    end)
end

RegisterCommand('payments', function()
    if not isDead then
        showBillsMenu()
    end
end, false)


-- RegisterKeyMapping('showbills', TranslateCap('keymap_showbills'), 'keyboard', 'F7')

AddEventHandler('esx:onPlayerDeath', function() isDead = true end)
AddEventHandler('esx:onPlayerSpawn', function() isDead = false end)

RegisterNUICallback('closeUI', function(data, cb)
    SetNuiFocus(false, false)
    isUIVisible = false
    SendNUIMessage({ type = 'HIDE_TAX_BILLS' })
    cb('ok')
end)

RegisterNUICallback('payBill', function(data, cb)
    ESX.TriggerServerCallback('esx_billing:pay_TaxBill', function(resp)
        if resp then
            showBillsMenu()
        end
        cb({ success = resp })
    end, data.billId)
end)

RegisterNUICallback('getBills', function(data, cb)
    ESX.TriggerServerCallback('esx_billing:get_TaxBills', function(bills)
        cb({ bills = bills })
    end)
end)

local playerLoaded = false

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
    playerLoaded = true
end)

RegisterNetEvent('esx:onPlayerLogout')
AddEventHandler('esx:onPlayerLogout', function()
    playerLoaded = false
end)

CreateThread(function()
    while true do
        Wait(60 * 60 * 1000)
        -- Wait(1000)
        -- if playerLoaded and not isDead then
            ESX.TriggerServerCallback('esx_billing:get_TaxBills', function(bills)
                if bills and #bills > 0 then
                    ESX.ShowNotification(("You currently have ~y~%s~s~ tax bills. Use /payments to view them."):format(#bills))
                    v:SendClientMessage(GetPlayerServerId(playerId()), 255,255,255, "(( You currently have ~y~%s~s~ tax bills, Use /payments to view them ))")
                -- else
                --     ESX.ShowNotification("You currently have no tax bills.")
                --     v:SendClientMessage(playerId,255,255,255, "You currently have no tax bills.")
                end
            end)
        -- end
    end
end)


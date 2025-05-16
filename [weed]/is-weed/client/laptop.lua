local firstToggleLaptop = true
function toggleLaptop(showNUI, labName)
    local message = {
        action = "toggleLaptop",
        showNUI = showNUI,
    }

    if not showNUI then
        usingLaptop = nil
        SetNuiFocus(showNUI, showNUI)
        SendNUIMessage(message)
    else
        usingLaptop = labName
        TriggerServerCallback('Weed:GetLabData', function(data)
            if not data.isPassword and not data.isOwner then 
                clientNotify(translate("client", "notify_laptop_no_password"), 2500, "error")
                return
            end
            
            message.order = data.order
            message.login = data.isPassword
            message.labName = labName
            message.apps = {}
            message.apps["keys"] = data.keys
            message.rep = data.rep
            message.bill = data.bill

            local playerPed = PlayerPedId()
            local playerCoords = GetEntityCoords(playerPed)
            local streetHash = GetStreetNameAtCoord(playerCoords.x, playerCoords.y, playerCoords.z)
            message.bill.streetName = GetStreetNameFromHashKey(streetHash)

            if firstToggleLaptop then 
                message.apps['parts-shop'] = cfg.Laptop.apps['parts-shop']
                message.apps['darkweb'] = cfg.Seed
                message.apps['control'] = cfg.Parts
                message.temperatureUnit = cfg.Temperature_Unit
                message.keysLimit = cfg.Keys_Limit
                firstToggleLaptop = false
            end

            SetNuiFocus(showNUI, showNUI)
            SendNUIMessage(message)
        end, labName)
    end
end

RegisterNUICallback('setPassword', function(data, cb)
    TriggerServerEvent("Weed:SetPassword", data.labName, data.password)
end)

RegisterNUICallback('checkLoginPassword', function(data, cb)
    TriggerServerCallback('Weed:CheckLoginPassword', function(isCorrect)
        if isCorrect then
            cb(true)
        else
            cb(false)
        end
    end, data.labName, data.password)
end)

RegisterNUICallback('checkLaptopPermission', function(data, cb)
    TriggerServerCallback('Weed:CheckLaptopPermission', function(isCorrect)
        if isCorrect then
            cb(true)
        else
            cb(false)
        end
    end, data.labName, data.password)
end)

RegisterNUICallback('basketOrder', function(data, cb)
    TriggerServerEvent("Weed:Create_Order", usingLaptop, data)
end)

RegisterNUICallback('addKeys', function(playerID, cb)
    TriggerServerCallback("Weed:Add_Keys", function(data)
        cb(data)
    end, usingLaptop, playerID)
end)

RegisterNUICallback('removeKey', function(player, cb)
    TriggerServerCallback("Weed:Remove_Keys", function(status)
        cb(status)
    end, usingLaptop, player)
end)

RegisterNUICallback('focusOff', function(data, cb)
    usingLaptop = nil
    SetNuiFocus(false, false)
end)

RegisterNUICallback('cancelOrder', function(data, cb)
    TriggerServerEvent("Weed:Delete_Order", usingLaptop)
end)

RegisterNUICallback('BillPay', function(data, cb)
    TriggerServerCallback('Weed:BillPay', function(status)
        if not status then
            cb(false)
        end
    end, usingLaptop)
end)

RegisterNetEvent("Weed:RefreshAppKeys", function(name)
    if usingLaptop == name then
        local message = {
            action = "refreshAppKeys"
        }

        TriggerServerCallback('Weed:GetLabData', function(data)
            message.keys = data.keys

            SendNUIMessage(message)
        end, name)
    end
end)

RegisterNetEvent("Weed:RefreshAppParts", function(name)
    if usingLaptop == name then
        local message = {
            action = "refreshAppParts"
        }

        TriggerServerCallback('Weed:GetOrderData', function(data)
            message.order = data

            SendNUIMessage(message)
        end, name)
    end
end)

RegisterNetEvent("Weed:ControlAppRefresh", function(data)
    if usingLaptop then
        local message = {
            action = "ControlAppRefresh",
            controlData = data
        }

        SendNUIMessage(message)
    end
end)

RegisterNetEvent("Weed:BillAppRefresh", function(data)
    if usingLaptop then
        local message = {
            action = "BillAppRefresh",
            bill = data
        }

        SendNUIMessage(message)
    end
end)

RegisterNUICallback('sellLaboratory', function(data, cb)
    TriggerServerEvent("Weed:Send_Offer", usingLaptop, data)
    toggleLaptop(false)
end)

RegisterNetEvent("Weed:ShowModal", function(args)
    SetNuiFocus(true, true)
    local message = {
        action = "showModal",
        data = args.data,
        title = args.title,
        text = args.message,
        showCancel = true,
        showContinue = true
    }

    SendNUIMessage(message)
end)

RegisterNUICallback('modalYes', function(data, cb)
    SetNuiFocus(false, false)

    if data.name then
        TriggerServerEvent("Weed:Sell_Laboratory", data)
    end
end)   

RegisterNUICallback('modalExit', function(data, cb)
    SetNuiFocus(false, false)

    if data ~= nil then
        if data.name and data.action == "SellToPlayer" then
            TriggerServerEvent("Weed:Player_Cancel_Offer", data)
        end
    end

    cb('ok')
end)

RegisterNUICallback('notification', function(data, cb)
    clientNotify(data.message, data.duration, data.type)
    cb('ok')
end)

RegisterNUICallback('ControlAppSetStatus', function(data, cb)
    TriggerServerEvent("Weed:Change_Device_Status", usingLaptop, data.deviceType, data.status)
end)

RegisterNUICallback('ControlAppSetMode', function(data, cb)
    TriggerServerEvent("Weed:Change_Device_Mode", usingLaptop, data.deviceType, data.mode)
end)

RegisterNUICallback('GetControlAppData', function(_, cb)
    TriggerServerCallback('Weed:GetControlAppData', function(data)
       cb(data)
    end, usingLaptop)
end)

RegisterServerCallback('Weed:GetLabData', function(source, cb, labName)
    local isPassword = Lab[labName].laptop_password ~= nil
    local isOwner = Lab[labName].player == Get_Citizen(source)
    local keys = Lab[labName].lab_keys

    local data = Lab[labName].data
    local order = nil
    if data.order ~= nil then
        order = data.order
    end

    local darkwebRep = 0
    if Lab[labName].darkweb_rep ~= nil then 
        darkwebRep = Lab[labName].darkweb_rep
    end

    local bill = {
        priceToPay = Lab[labName].bill.usedWatts * cfg.Bill.pricePerWattage,
        dueDate = (Lab[labName].bill.payDate and Lab[labName].bill.payDate.date) or nil,
        dateBefore = (Lab[labName].bill.statementDate and Lab[labName].bill.statementDate.date) or nil,
        playerName = Get_Name(source)
    }

    keys[1].owner = true

    cb({isPassword = isPassword, isOwner = isOwner, keys = keys, order = order, rep = darkwebRep, bill = bill})
end)

RegisterNetEvent("Weed:SetPassword", function(labName, password)
    Lab[labName].laptop_password = password
    exports.oxmysql:execute('UPDATE weed_laboratories SET laptop_password = @laptop_password WHERE name = @name',
    {
        ['@name'] = labName,
        ['@laptop_password'] = password
    })
end)

RegisterServerCallback("Weed:CheckLaptopPermission", function(source, cb, labName, password)
    local isOwner = Lab[labName].player == Get_Citizen(source)

    local isCorrectPassword = false
    if Lab[labName].laptop_password == password then
        isCorrectPassword = true
    else
        isCorrectPassword = false
    end

    if isOwner and isCorrectPassword then
        cb(true)
    else
        cb(false)
    end
end)

RegisterNetEvent("Weed:Change_Device_Status", function(name, device, status)
    Lab[name].data[device].status = status

    if device == "heater" then
        if status == "Off" then
            if cfg.Temperature_Unit == "Celsius" then
                Lab[name].temperature = 10
            elseif cfg.Temperature_Unit == "Fahrenheit" then
                Lab[name].temperature = 50
            end
        elseif status == "On" then
            Lab[name].temperature = cfg.Parts[Lab[name].data.heater.item].mode[Lab[name].data.heater.mode].Temperature[cfg.Temperature_Unit]
        end
    elseif device == "ventilation" then
        if status == "Off" then
            Lab[name].rpm = 0
        elseif status == "On" then
            Lab[name].rpm = cfg.Parts[Lab[name].data.ventilation.item].mode[Lab[name].data.ventilation.mode].RPM
        end
    end

    exports.oxmysql:execute('UPDATE weed_laboratories SET data = @data WHERE name = @name',
    {
        ['@name'] = name,
        ['@data'] = json.encode(Lab[name].data)
    })

    local Players = GetPlayersInInterior(name)

    local simplifiedData = {
        ["ventilation"] = Lab[name].data["ventilation"],
        ["heater"] = Lab[name].data["heater"]
    }

    for _, id in pairs(Players) do
        TriggerClientEvent("Weed:ControlAppRefresh", id, simplifiedData)
    end

    TriggerClientEvent("Weed:Update_RPM", -1, name, Lab[name].rpm)
end)

RegisterNetEvent("Weed:Change_Device_Mode", function(name, device, mode)
    Lab[name].data[device].mode = mode

    if device == "heater" and Lab[name].data[device].status == "On" then
        Lab[name].temperature = cfg.Parts[Lab[name].data.heater.item].mode[mode].Temperature[cfg.Temperature_Unit]
    elseif device == "ventilation" and Lab[name].data[device].status == "On" then
        Lab[name].rpm = cfg.Parts[Lab[name].data.ventilation.item].mode[mode].RPM
    end

    exports.oxmysql:execute('UPDATE weed_laboratories SET data = @data WHERE name = @name',
    {
        ['@name'] = name,
        ['@data'] = json.encode(Lab[name].data)
    })

    local Players = GetPlayersInInterior(name)

    local simplifiedData = {
        ["ventilation"] = Lab[name].data["ventilation"],
        ["heater"] = Lab[name].data["heater"]
    }

    for _, id in pairs(Players) do
        TriggerClientEvent("Weed:ControlAppRefresh", id, simplifiedData)
    end

    TriggerClientEvent("Weed:Update_RPM", -1, name, Lab[name].rpm)
end)

RegisterServerCallback('Weed:BillPay', function(source, cb, labName)
    local price = Lab[labName].bill.usedWatts * cfg.Bill.pricePerWattage

    if Check_Bank_Cash(source) >= price then
        Remove_Bank_Cash(source, price)

        Lab[labName].bill = {usedWatts = 0}

        exports.oxmysql:execute('UPDATE weed_laboratories SET bill = @bill WHERE name = @name',
        {
            ['@name'] = labName,
            ['@bill'] = json.encode(Lab[labName].bill)
        })

        local Players = GetPlayersInInterior(labName)

        for k, v in pairs(Players) do
            TriggerClientEvent("Weed:BillAppRefresh", v, Lab[labName].bill)
        end
    else
        cb(false)
    end
end)

RegisterServerCallback('Weed:CheckLoginPassword', function(source, cb, labName, password)
    if Lab[labName].laptop_password == password then
        cb(true)
    else
        cb(false)
    end
end)

RegisterServerCallback('Weed:GetControlAppData', function(source, cb, labName)
    local simplifiedData = {
        ["ventilation"] = Lab[labName].data["ventilation"],
        ["heater"] = Lab[labName].data["heater"]
    }

    cb(simplifiedData)
end)
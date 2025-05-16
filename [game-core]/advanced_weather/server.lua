local hour, min = nil, nil

local weather = nil

AddEventHandler('onResourceStart', function(resourceName)
    if resourceName == GetCurrentResourceName() then
        local serverHour = tonumber(os.date('%H'))
        local serverMin  = tonumber(os.date('%M'))
        if serverHour == 0 or serverHour == 6 or serverHour == 12 or serverHour == 18 then
            if serverMin >=  0 and serverMin < 15 then UpdateTime(1) end
            if serverMin >= 15 and serverMin < 30 then UpdateTime(2) end
            if serverMin >= 30 and serverMin < 45 then UpdateTime(3) end
            if serverMin >= 45 and serverMin < 60 then UpdateTime(4) end
        end

        if serverHour == 1 or serverHour == 7 or serverHour == 13 or serverHour == 19 then
            if serverMin >=  0 and serverMin < 15 then UpdateTime(5) end
            if serverMin >= 15 and serverMin < 30 then UpdateTime(6) end
            if serverMin >= 30 and serverMin < 45 then UpdateTime(7) end
            if serverMin >= 45 and serverMin < 60 then UpdateTime(8) end
        end

        if serverHour == 2 or serverHour == 8 or serverHour == 14 or serverHour == 20 then
            if serverMin >=  0 and serverMin < 15 then UpdateTime(9) end
            if serverMin >= 15 and serverMin < 30 then UpdateTime(10) end
            if serverMin >= 30 and serverMin < 45 then UpdateTime(11) end
            if serverMin >= 45 and serverMin < 60 then UpdateTime(12) end
        end

        if serverHour == 3 or serverHour == 9 or serverHour == 15 or serverHour == 21 then
            if serverMin >=  0 and serverMin < 15 then UpdateTime(13) end
            if serverMin >= 15 and serverMin < 30 then UpdateTime(14) end
            if serverMin >= 30 and serverMin < 45 then UpdateTime(15) end
            if serverMin >= 45 and serverMin < 60 then UpdateTime(16) end
        end

        if serverHour == 4 or serverHour == 10 or serverHour == 16 or serverHour == 22 then
            if serverMin >=  0 and serverMin < 15 then UpdateTime(17) end
            if serverMin >= 15 and serverMin < 30 then UpdateTime(18) end
            if serverMin >= 30 and serverMin < 45 then UpdateTime(19) end
            if serverMin >= 45 and serverMin < 60 then UpdateTime(20) end
        end

        if serverHour == 5 or serverHour == 11 or serverHour == 17 or serverHour == 23 then
            if serverMin >=  0 and serverMin < 15 then UpdateTime(21) end
            if serverMin >= 15 and serverMin < 30 then UpdateTime(22) end
            if serverMin >= 30 and serverMin < 45 then UpdateTime(23) end
            if serverMin >= 45 and serverMin < 60 then UpdateTime(0) end
        end
    end
end)

RegisterNetEvent('AdvancedWeather:server:SetNewWeather', function(nWeather)
    weather = nWeather
    TriggerClientEvent('AdvancedWeather:client:UpdateTime', -1, hour, weather)
end)

function UpdateTime(data)
    hour = data
    TriggerClientEvent('AdvancedWeather:client:UpdateTime', -1, hour, weather)
end

Citizen.CreateThread(function()
    while true do
        local serverHour = tonumber(os.date('%H'))
        local serverMin  = tonumber(os.date('%M'))
        if serverHour == 0 or serverHour == 6 or serverHour == 12 or serverHour == 18 then
            if serverMin >=  0 and serverMin < 15 then UpdateTime(1) end
            if serverMin >= 15 and serverMin < 30 then UpdateTime(2) end
            if serverMin >= 30 and serverMin < 45 then UpdateTime(3) end
            if serverMin >= 45 and serverMin < 60 then UpdateTime(4) end
        end

        if serverHour == 1 or serverHour == 7 or serverHour == 13 or serverHour == 19 then
            if serverMin >=  0 and serverMin < 15 then UpdateTime(5) end
            if serverMin >= 15 and serverMin < 30 then UpdateTime(6) end
            if serverMin >= 30 and serverMin < 45 then UpdateTime(7) end
            if serverMin >= 45 and serverMin < 60 then UpdateTime(8) end
        end

        if serverHour == 2 or serverHour == 8 or serverHour == 14 or serverHour == 20 then
            if serverMin >=  0 and serverMin < 15 then UpdateTime(9) end
            if serverMin >= 15 and serverMin < 30 then UpdateTime(10) end
            if serverMin >= 30 and serverMin < 45 then UpdateTime(11) end
            if serverMin >= 45 and serverMin < 60 then UpdateTime(12) end
        end

        if serverHour == 3 or serverHour == 9 or serverHour == 15 or serverHour == 21 then
            if serverMin >=  0 and serverMin < 15 then UpdateTime(13) end
            if serverMin >= 15 and serverMin < 30 then UpdateTime(14) end
            if serverMin >= 30 and serverMin < 45 then UpdateTime(15) end
            if serverMin >= 45 and serverMin < 60 then UpdateTime(16) end
        end

        if serverHour == 4 or serverHour == 10 or serverHour == 16 or serverHour == 22 then
            if serverMin >=  0 and serverMin < 15 then UpdateTime(17) end
            if serverMin >= 15 and serverMin < 30 then UpdateTime(18) end
            if serverMin >= 30 and serverMin < 45 then UpdateTime(19) end
            if serverMin >= 45 and serverMin < 60 then UpdateTime(20) end
        end

        if serverHour == 5 or serverHour == 11 or serverHour == 17 or serverHour == 23 then
            if serverMin >=  0 and serverMin < 15 then UpdateTime(21) end
            if serverMin >= 15 and serverMin < 30 then UpdateTime(22) end
            if serverMin >= 30 and serverMin < 45 then UpdateTime(23) end
            if serverMin >= 45 and serverMin < 60 then UpdateTime(0) end
        end
        
        Wait(10000)
    end
end)

lib.callback.register('AdvancedWeather:server:GetServerTime', function()
    return hour
end)

RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    TriggerClientEvent('AdvancedWeather:client:UpdateTime', player, hour)
end)
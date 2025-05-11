RegisterNetEvent('FactionSalary:client:UpdatePlayerSalary', function(data)
    LocalPlayer.state:set('Salary', {hours = data.hours, minutes = data.minutes, seconds = data.seconds}, true)
end)

Citizen.CreateThread(function()
    while true do
        local IsLoaded = ESX.IsPlayerLoaded()
        local Sleep = 1000
        -- print(LocalPlayer.state.factionDuty)
        if IsLoaded and LocalPlayer.state.factionDuty then
            local salary = LocalPlayer.state.Salary

            local data = {
                hours   = tonumber(salary.hours) or 0,
                minutes = tonumber(salary.minutes) or 0,
                seconds = tonumber(salary.seconds) or 0,
            }
            
            if data.seconds < 60 then
                data.seconds += 1
            else
                data.seconds = 0

                if data.minutes < 60 then
                    data.minutes += 1
                else
                    data.minutes = 0
                    data.hours += 1
                end
            end
            LocalPlayer.state:set('Salary', {hours = data.hours, minutes = data.minutes, seconds = data.seconds}, true)
        end
        Citizen.Wait(Sleep)
    end
end)